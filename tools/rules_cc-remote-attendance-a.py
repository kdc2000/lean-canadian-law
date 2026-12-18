#!/usr/bin/env python3
"""Check and render Criminal Code ss. 715.21–715.233, claim #1385."""

import json
import re
from collections import Counter
from pathlib import Path

from accounting import find_labelled, load_sections


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-remote-attendance-a"
MODULE = "CcRemoteAttendanceA"
SCOPE = ("715.21", "715.22", "715.221", "715.222", "715.23", "715.231", "715.232", "715.233")
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
PROVIDER = "CcAppealsSupremeCourt"
DEFINITIONS = {
    "CC-2-PERSON": "rule_CC_2_PERSON",
    "CC-2-PROSECUTOR": "rule_CC_2_PROSECUTOR",
}
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=(),
         definitions=()):
    return {
        "id": f"CC-{provision.replace('(', '-').replace(')', '')}{suffix}",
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


ON_TRIAL = "The trial is for a summary conviction offence."
ACCUSED_CONSENTS = "The accused consents to appearing by videoconference."
PROSECUTOR_CONSENTS = "The prosecutor consents to the accused appearing by videoconference."
JURY_EVIDENCE = "Evidence is being presented to the jury in a jury trial."
JURY_LIMIT = "However, an accused must not appear by videoconference"
CUSTODY_OVERRIDE = (
    " Separately, s. 715.241 authorizes the court to allow or require video for an accused "
    "in custody with access to legal advice, except during any part in which a witness's "
    "evidence is taken."
)
LEGAL_ADVICE_GATE = (
    " If the accused lacks access to legal advice during the proceedings, s. 715.242 "
    "separately requires the court to be satisfied, before allowing remote appearance, "
    "that the accused will be able to understand the proceedings and that any decisions they make "
    "during the proceedings will be voluntary."
)

DATA = [
    rule(
        "715.21", "duty", "a person appearing at, participating in or presiding at a proceeding",
        "The person must appear, participate or preside in person unless the Criminal Code "
        "provides otherwise.",
        "a person who appears at, participates in or presides at a proceeding shall do so in person",
        conditions=("The person appears at, participates in or presides at a proceeding.",
                    "No other provision of the Criminal Code makes a different arrangement applicable."),
        overrides=({"kind": "subjectTo", "target": "this Act",
                    "words": "Except as otherwise provided in this Act",
                    "note": "The default yields where the Criminal Code provides otherwise. "
                            "the full set of such provisions is outside this slice."},),
        definitions=(PERSON,),
    ),
    rule(
        "715.22", "definition", "the Act",
        "The purpose of the provisions allowing a person to appear, participate or preside by "
        "audioconference or videoconference in accordance with rules of court is the proper "
        "administration of justice, including fair and efficient proceedings and better access to justice.",
        "to serve the proper administration of justice, including by ensuring fair and efficient proceedings",
        definitions=(PERSON,),
    ),
    rule(
        "715.221", "duty", "the court",
        "When the court denies a request under Part XXII.01 for a person's appearance or participation "
        "by audioconference or videoconference, it must state the reasons for denial in the record.",
        "it shall include in the record a statement of the reasons for the denial",
        conditions=("The court denies a request about a person's appearance or participation "
                    "by audioconference or videoconference under Part XXII.01.",),
        definitions=(PERSON,),
    ),
    rule(
        "715.222", "power", "the court",
        "After allowing or requiring a person's appearance or participation by audio or video under "
        "Part XXII.01, the court may at any time stop the use of those means and take any measure "
        "it considers appropriate in the circumstances to have that person appear or participate.",
        "it may, at any time, cease the use of those technological means and take any measure that it considers appropriate",
        conditions=("The court allows or requires a person's appearance or participation "
                    "by audioconference or videoconference under Part XXII.01.",),
        definitions=(PERSON,),
    ),
    rule(
        "715.23", "applicationGate", "the court",
        "Before allowing or requiring an accused or offender to appear by audioconference or "
        "videoconference under any of ss. 715.231–715.241, the court must consider appearance by "
        "the proposed means appropriate in all the circumstances. The statutory considerations "
        "include the five listed factors and do not exhaust the circumstances to be considered. "
        "The definition of offender in s. 2 is a source dependency outside this slice, without its "
        "own linked rule record.",
        "the court must be of the opinion that the appearance by those means would be appropriate having regard to all the circumstances, including",
        conditions=("The court is deciding under one of ss. 715.231–715.241 whether to allow "
                    "or require an accused or offender to appear by audioconference or videoconference.",
                    "The court considers the proposed means appropriate, having regard to all the circumstances.",
                    "Consider the accused's or offender's location and personal circumstances.",
                    "Consider the costs that would arise if the accused or offender appeared in person.",
                    "Consider the suitability of the location from which the accused or offender would appear.",
                    "Consider the accused's or offender's right to a fair and public hearing.",
                    "Consider the nature and seriousness of the offence."),
    ),
    rule(
        "715.231", "power", "the court",
        "The court may allow the accused to appear by videoconference at the preliminary inquiry "
        "with the consent of the prosecutor and the accused. The appropriateness gate in s. 715.23 applies."
        + CUSTODY_OVERRIDE + LEGAL_ADVICE_GATE,
        "allow an accused to appear by videoconference at the preliminary inquiry",
        conditions=("The proceeding is the accused's preliminary inquiry.",
                    ACCUSED_CONSENTS, PROSECUTOR_CONSENTS),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "715.232(a)", "power", "the court",
        "At a trial for a summary conviction offence the court may allow an accused who is not "
        "in custody to appear by videoconference with the consent of the accused and prosecutor. "
        "The appropriateness gate in s. 715.23 applies." + CUSTODY_OVERRIDE + LEGAL_ADVICE_GATE,
        "if the accused is not in custody, with the consent of the accused and the prosecutor",
        conditions=(ON_TRIAL, "The accused is not in custody.", ACCUSED_CONSENTS, PROSECUTOR_CONSENTS),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "715.232(b)", "power", "the court",
        "At a trial for a summary conviction offence the court may allow an accused in custody to "
        "appear by videoconference with the accused's consent. The appropriateness gate in s. 715.23 applies."
        + CUSTODY_OVERRIDE + LEGAL_ADVICE_GATE,
        "if the accused is in custody, with the consent of the accused",
        conditions=(ON_TRIAL, "The accused is in custody.", ACCUSED_CONSENTS),
    ),
    rule(
        "715.233", "power", "the court",
        "The court may allow the accused to appear by videoconference at a trial for an indictable "
        "offence with the consent of the prosecutor and the accused, subject to s. 715.23 and to "
        "the prohibition on video appearance while evidence is presented to the jury."
        + CUSTODY_OVERRIDE + LEGAL_ADVICE_GATE,
        "allow an accused to appear by videoconference at a trial for an indictable offence",
        suffix="-POWER",
        conditions=("The trial is for an indictable offence.", ACCUSED_CONSENTS, PROSECUTOR_CONSENTS,
                    "If it is a jury trial, evidence is not then being presented to the jury."),
        definitions=(PROSECUTOR,),
    ),
    rule(
        "715.233", "prohibition", "the accused in a jury trial",
        "Under s. 715.233 the accused must not appear by videoconference while evidence is being "
        "presented to the jury, even if the accused and prosecutor have consented."
        + CUSTODY_OVERRIDE
        + " How that separate provision applies to jury evidence presented without taking evidence "
        "from a witness is outside this encoding.",
        "an accused must not appear by videoconference during a jury trial when evidence is being presented to the jury",
        suffix="-JURY",
        conditions=(JURY_EVIDENCE,),
        overrides=({"kind": "exception", "target": "715.233", "words": JURY_LIMIT,
                    "note": "Limits the consent-based video permission in the first sentence. "
                            "The separate statutory override in s. 715.241 is outside this slice."},),
    ),
]

GOLDEN_KINDS = {
    "CC-715.21": "duty",
    "CC-715.221": "duty",
    "CC-715.23": "applicationGate",
    "CC-715.232-a": "power",
    "CC-715.232-b": "power",
    "CC-715.233-POWER": "power",
    "CC-715.233-JURY": "prohibition",
}
GOLDEN_EDGES = (
    ("CC-715.21", "this Act", "subjectTo"),
    ("CC-715.233-JURY", "715.233", "exception"),
)


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


TYPED_CONDITIONS = {
    "CC-715.21": "inPersonDefault",
    "CC-715.221": "reasonsOnDenial",
    "CC-715.222": "discontinueRemote",
    "CC-715.23": "appropriateness",
    "CC-715.231": "preliminaryVideo",
    "CC-715.232-a": "summaryVideoOutsideCustody",
    "CC-715.232-b": "summaryVideoInCustody",
    "CC-715.233-POWER": "indictableVideo",
    "CC-715.233-JURY": "juryEvidenceVideoBar",
}


LIFT_CASES = """
private def applies (r : Rule) (c : RemoteAccusedCase) : Bool :=
  (r.remoteAccusedCond.map (RemoteAccusedCond.eval c)).getD false

example : applies rule_CC_715_21 { appearsParticipatesOrPresides := true } = true := by decide
example : applies rule_CC_715_21
    { appearsParticipatesOrPresides := true, codeProvidesDifferentArrangement := true } = false := by decide
example : rule_CC_715_22.remoteAccusedCond = none := by decide
example : applies rule_CC_715_221 { partXXIIOneDecision := some .deniedRemoteRequest } = true := by decide
example : applies rule_CC_715_221 { partXXIIOneDecision := some .allowedRemoteAppearanceOrParticipation } = false := by decide
example : applies rule_CC_715_222 { partXXIIOneDecision := some .allowedRemoteAppearanceOrParticipation } = true := by decide
example : applies rule_CC_715_222 { partXXIIOneDecision := some .requiredRemoteAppearanceOrParticipation } = true := by decide
example : applies rule_CC_715_222 { partXXIIOneDecision := some .deniedRemoteRequest } = false := by decide

private def assessed : RemoteAccusedCase :=
  { decidingAccusedOrOffenderRemoteAppearanceUnder715231To241 := true
    courtConsidersMethodAppropriateInAllCircumstances := true
    consideredFactors := [.locationAndPersonalCircumstances, .inPersonCosts, .suitabilityOfLocation,
      .fairAndPublicHearing, .natureAndSeriousnessOfOffence] }

example : applies rule_CC_715_23 assessed = true := by decide
example : applies rule_CC_715_23 { assessed with consideredFactors := [] } = false := by decide
example : applies rule_CC_715_23 { assessed with courtConsidersMethodAppropriateInAllCircumstances := false } = false := by decide

private def consent : RemoteAccusedCase :=
  { stage := some .preliminaryInquiry, accusedConsentsToVideo := true, prosecutorConsentsToVideo := true }

example : applies rule_CC_715_231 consent = true := by decide
example : applies rule_CC_715_231 { consent with prosecutorConsentsToVideo := false } = false := by decide

private def summaryTrial : RemoteAccusedCase :=
  { consent with
    stage := some .summaryConvictionTrial
    accusedInCustody := some false }

example : applies rule_CC_715_232_a summaryTrial = true := by decide
example : applies rule_CC_715_232_a { summaryTrial with accusedInCustody := none } = false := by decide
example : applies rule_CC_715_232_a { summaryTrial with prosecutorConsentsToVideo := false } = false := by decide
example : applies rule_CC_715_232_b summaryTrial = false := by decide
example : applies rule_CC_715_232_b
    { summaryTrial with
      accusedInCustody := some true
      prosecutorConsentsToVideo := false } = true := by decide
example : applies rule_CC_715_232_b
    { summaryTrial with
      accusedInCustody := some true
      accusedConsentsToVideo := false } = false := by decide

example : applies rule_CC_715_233_POWER { consent with stage := some .indictableJudgeTrial } = true := by decide
example : applies rule_CC_715_233_POWER { consent with stage := some .indictableJuryNotReceivingEvidence } = true := by decide
example : applies rule_CC_715_233_POWER { consent with stage := some .indictableJuryReceivingEvidence } = false := by decide
example : applies rule_CC_715_233_JURY { consent with stage := some .indictableJuryReceivingEvidence } = true := by decide
example : applies rule_CC_715_233_JURY { consent with stage := some .indictableJuryNotReceivingEvidence } = false := by decide
"""


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1385, statement hash stmt-bb984339. Criminal Code ss. 715.21–715.233.",
        "import CaLaw.Rules",
        f"import CaLaw.Rules.{PROVIDER}",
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
        if predicate := item.get("remoteAccusedCond"):
            lines.append(f"    remoteAccusedCond := some .{predicate},")
        edges = [
            f"{{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, words := {lean_str(edge['words'])}, "
            f"note := {lean_str(edge['note'])} }}"
            for edge in item["overrides"]
        ]
        lines.extend([
            f"    overrides := [{', '.join(edges)}],",
            f"    quote := {lean_str(item['quote'])},",
            f"    defLinks := {lean_strings(item['defLinks'])} }}",
            "",
        ])
    lines.extend([
        f"def sectionLabels : List String := {lean_strings(SCOPE)}",
        f"def definitionIds : List String := [{', '.join(f'{PROVIDER}.{name}.id' for name in DEFINITIONS.values())}]",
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
    for index, (rid, target, kind) in enumerate(GOLDEN_EDGES, 1):
        lines.append(f"theorem combo_{index} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide")
    for rid, kind in GOLDEN_KINDS.items():
        lines.append(f"theorem golden_{lean_id(rid)} : {lean_id(rid)}.kind = .{kind} := by decide")
    lines.extend([
        "",
        "theorem golden_summary_video_consent :",
        f"  (List.contains rule_CC_715_232_a.conditions {lean_str(PROSECUTOR_CONSENTS)} &&",
        f"   !(List.contains rule_CC_715_232_b.conditions {lean_str(PROSECUTOR_CONSENTS)}) &&",
        f"   List.contains rule_CC_715_232_a.conditions {lean_str(ACCUSED_CONSENTS)} &&",
        f"   List.contains rule_CC_715_232_b.conditions {lean_str(ACCUSED_CONSENTS)}) = true := by decide",
        "",
        LIFT_CASES.strip(),
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    source_paths = [SOURCE / "eng/acts/C-46.xml", SOURCE / "fra/lois/C-46.xml"]
    sources = [load_sections(path, set(SCOPE))[0] for path in source_paths]
    provisions = {item["provision"] for item in DATA}
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Draft must cover each section in the claimed scope")
    if any(set(sections) != set(SCOPE) for sections in sources):
        raise ValueError("Claimed scope differs from pinned bilingual XML")
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule or Lean identifier")
    export = json.loads((ROOT / "results/cc-appeals-supreme-court-rules.json").read_text(encoding="utf-8"))
    available = {item["id"] for item in export if item["kind"] == "definition"}
    if not DEFINITIONS.keys() <= available:
        raise ValueError("Expected external definition record is missing")
    for item in DATA:
        section = item["section"]
        designations = re.findall(r"\((\w+)\)", item["provision"][len(section):])
        elements = []
        for sections in sources:
            element = sections[section]
            for designation in designations:
                element = find_labelled(element, designation)
                if element is None:
                    raise ValueError(f"Missing bilingual designation {item['provision']}")
            elements.append(element)
        english = " ".join("".join(elements[0].itertext()).split())
        if " ".join(item["quote"].split()) not in english:
            raise ValueError(f"Quote missing from its English provision: {item['id']}")
        for edge in item["overrides"]:
            if " ".join(edge["words"].split()) not in english:
                raise ValueError(f"Override words missing from its English provision: {item['id']}")
            edge["targetEncoded"] = edge["kind"] != "deeming" and edge["target"] in provisions
        if set(item["defLinks"]) - DEFINITIONS.keys():
            raise ValueError(f"Unresolved definition link: {item['id']}")
    if set(TYPED_CONDITIONS) != {item["id"] for item in DATA if item["conditions"]}:
        raise ValueError("Typed conditions must cover every conditional rule")
    for item in DATA:
        if predicate := TYPED_CONDITIONS.get(item["id"]):
            item["remoteAccusedCond"] = predicate
    render()
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [edge for item in DATA for edge in item["overrides"]]
    resolved = sum(edge["targetEncoded"] for edge in edges)
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {len(edges)} edges, {resolved} internal; "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(GOLDEN_EDGES)} combination theorems, {len(GOLDEN_KINDS) + 1} golden theorems")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

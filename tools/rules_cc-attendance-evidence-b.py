#!/usr/bin/env python3
"""Check and render Criminal Code ss. 714–714.8 (claim #1384)."""

import json
import re
from collections import Counter
from pathlib import Path

from accounting import find_labelled, load_sections, packet_element


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-attendance-evidence-b"
MODULE = "AttendanceEvidenceB"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("714", "714.1", "714.2", "714.3", "714.4", "714.41",
         "714.5", "714.6", "714.7", "714.8")
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"


def rule(provision, kind, actor, statement, quote, *, conditions=(), overrides=()):
    return {
        "id": "CC-" + provision.replace("(", "-").replace(")", ""),
        "provision": provision,
        "section": provision.split("(")[0],
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "defLinks": [],
        "amounts": [],
        "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


COURT = "the court hearing the proceeding"
OUTSIDE = "The witness is physically outside Canada."
RECEPTION_EXCEPTION = "unless one of the parties satisfies the court that the reception of such testimony would be contrary to the principles of fundamental justice"
NOTICE_CONDITION = "Give notice at least 10 days before the witness is scheduled to testify to the court before which the evidence will be given and to the other parties."
REMOTE_ORDERS = "A technological means referred to in section 714.1, 714.2 or 714.3 is in use for witness evidence."
DEEMING_ROUTE = "The witness gives evidence under section 714.2 or 714.3."
DEEMING_SCOPE = "The deemings apply only for the laws relating to evidence, procedure, perjury and contempt of court."
CONSENT_CONDITION = "The parties consent to the court receiving witness evidence by audioconference or videoconference."
FACTORS = (
    "Consider all the circumstances, including the location and personal circumstances of the witness.",
    "Consider the costs if the witness were to appear in person.",
    "Consider the nature of the anticipated evidence.",
    "Consider whether the place from which the witness would testify is suitable.",
    "Consider the accused’s right to a fair and public hearing.",
    "Consider the nature and seriousness of the offence.",
    "If the contemplated order is for audioconference, consider potential prejudice to the parties from their inability to see the witness.",
)

DATA = [
    rule(
        "714", "duty", "the court and commissioners acting under Part XXII",
        "As far as possible, use the equivalent civil practice and procedure in the superior court of the province where the proceedings are taken for appointing commissioners under Part XXII, taking evidence by commissioners, certifying and returning that evidence, and using the evidence in the proceedings.",
        "shall, as far as possible, be the same as those that govern like matters in civil proceedings in the superior court of the province",
        conditions=(
            "The matter concerns a commissioner under Part XXII.",
            "Equivalent procedure applies as far as possible and where Part XXII or rules of court do not provide otherwise.",
        ),
        overrides=(
            edge("exception", "contrary provisions in Part XXII", "Except where otherwise provided by this Part or by rules of court",
                 "The statutory default yields to a contrary provision within Part XXII. The full set of contrary provisions is outside this slice."),
            edge("exception", "contrary rules of court", "Except where otherwise provided by this Part or by rules of court",
                 "The relevant rules of court depend on the proceeding and are outside this slice."),
        ),
    ),
    rule(
        "714.1", "power", COURT,
        "The court may order that a witness in Canada testify by audioconference or videoconference if the court considers that appropriate having regard to all the circumstances, including the listed factors.",
        "A court may order that a witness in Canada give evidence by audioconference or videoconference",
        conditions=("The witness is in Canada.", "The court considers the proposed method appropriate having regard to all the circumstances.", *FACTORS),
    ),
    rule(
        "714.2(1)", "duty", COURT,
        "The court must receive evidence given by a witness outside Canada by videoconference unless a party satisfies the court that receiving that testimony would be contrary to the principles of fundamental justice.",
        "A court shall receive evidence given by a witness outside Canada by videoconference",
        conditions=(OUTSIDE, "The witness gives evidence by videoconference.",
                    "No party satisfies the court that receiving the testimony would be contrary to the principles of fundamental justice."),
        overrides=(edge("exception", "duty to receive foreign videoconference testimony", RECEPTION_EXCEPTION,
                        "The exception is to the court’s duty to receive evidence. A party must satisfy the court."),),
    ),
    rule(
        "714.2(2)", "duty", "the party wishing to call the witness",
        "The calling party must notify the receiving court and the other parties of its intention to call the witness under subsection 714.2(1), at least 10 days before the witness is scheduled to testify.",
        "not less than 10 days before the witness is scheduled to testify",
        conditions=("The party wishes to call a witness under subsection 714.2(1).", NOTICE_CONDITION),
    ),
    rule(
        "714.3", "power", COURT,
        "The court may receive evidence from a witness outside Canada by audioconference if the court considers that appropriate in all the circumstances, including the circumstances specified in paragraphs 714.1(a) to (g).",
        "The court may receive evidence given by a witness outside Canada by audioconference",
        conditions=(OUTSIDE, "The court considers audioconference appropriate having regard to all the circumstances, including paragraphs 714.1(a) to (g).", *FACTORS),
    ),
    rule(
        "714.4", "duty", COURT,
        "The court must state its reasons on the record when it decides against making an order under section 714.1 or against receiving evidence under section 714.2 or 714.3.",
        "it shall include in the record a statement of the reasons for not doing so",
        conditions=("The court decides against making an order under section 714.1 or against receiving evidence under section 714.2 or 714.3.",),
    ),
    rule(
        "714.41", "power", COURT,
        "The court may at any time discontinue the use of the witness technology under section 714.1, 714.2 or 714.3 and take any measure it considers appropriate in the circumstances so the witness can give evidence.",
        "take any measure that the court considers appropriate in the circumstances to have the witness give evidence",
        conditions=(REMOTE_ORDERS,),
    ),
    rule(
        "714.5", "duty", "the witness outside Canada",
        "Give the evidence under an oath or affirmation under Canadian law, under an oath or affirmation under the law of the place where the witness is physically present, or in another manner demonstrating that the witness understands the obligation to tell the truth. The French text expressly places the two oath or affirmation routes before testimony and requires the instrument used for testimony. Situations turning on an oath or affirmation given at a different time or through a different instrument are reserved.",
        "that is given by a witness who is outside of Canada, shall be given",
        conditions=(
            OUTSIDE, DEEMING_ROUTE,
            "Give the evidence under oath or affirmation in accordance with Canadian law, under oath or affirmation in accordance with the law of the place where the witness is physically present, or in another manner demonstrating that the witness understands the obligation to tell the truth.",
            "Only for the two oath or affirmation alternatives, the shared reading uses the testimony instrument before the witness gives evidence. The French text expressly contains those qualifications.",
        ),
    ),
    rule(
        "714.6", "definition", "the Act",
        "For the laws relating to evidence, procedure, perjury and contempt of court, treat testimony of a witness outside Canada under section 714.2 or 714.3 as given in Canada under oath or affirmation in accordance with Canadian law.",
        "the evidence is deemed to be given in Canada",
        conditions=(OUTSIDE, DEEMING_ROUTE, DEEMING_SCOPE),
        overrides=(
            edge("deeming", "evidence given in Canada", "the evidence is deemed to be given in Canada"),
            edge("deeming", "evidence given under oath or affirmation in accordance with Canadian law",
                 "given under oath or affirmation in accordance with Canadian law"),
        ),
    ),
    rule(
        "714.7", "duty", "the party calling the witness",
        "The party calling a witness to testify by technology referred to in section 714.1, 714.2 or 714.3 pays the costs associated with using it unless the court orders otherwise.",
        "shall pay any costs associated with the use of the technology",
        conditions=("The party calls a witness to give evidence by the technology in section 714.1, 714.2 or 714.3.", "The court has not ordered otherwise."),
        overrides=(edge("exception", "default duty to pay the technology costs", "Unless the court orders otherwise",
                        "The court’s contrary order displaces the default allocation of costs."),),
    ),
    rule(
        "714.8", "saving", COURT,
        "Where the parties consent, preserve the court’s ability to receive evidence by audioconference or videoconference against a construction of sections 714.1 to 714.7 that would prevent it.",
        "Nothing in sections 714.1 to 714.7 is to be construed as preventing a court from receiving evidence by audioconference or videoconference",
        conditions=(CONSENT_CONDITION,),
        overrides=(edge("exception", "court’s ability to receive consensual remote evidence",
                        "Nothing in sections 714.1 to 714.7 is to be construed as preventing",
                        "Preserves the court’s discretion with party consent. The provision does not direct the court to receive the evidence or declare every duty in the range inapplicable."),),
    ),
]

COMBINATIONS = [
    ("CC-714", "contrary provisions in Part XXII", "exception"),
    ("CC-714.2-1", "duty to receive foreign videoconference testimony", "exception"),
    ("CC-714.6", "evidence given in Canada", "deeming"),
    ("CC-714.6", "evidence given under oath or affirmation in accordance with Canadian law", "deeming"),
    ("CC-714.7", "default duty to pay the technology costs", "exception"),
    ("CC-714.8", "court’s ability to receive consensual remote evidence", "exception"),
]

GOLDEN_KINDS = [
    ("civil_default", "CC-714", "duty"),
    ("foreign_video", "CC-714.2-1", "duty"),
    ("notice_minimum", "CC-714.2-2", "duty"),
    ("cease_witness_technology", "CC-714.41", "power"),
    ("deeming", "CC-714.6", "definition"),
    ("party_consent", "CC-714.8", "saving"),
]

GOLDEN_CONDITIONS = [
    ("notice_recipients_and_minimum", "CC-714.2-2",
     "Give notice at least 10 days before the witness is scheduled to testify to the court before which the evidence will be given and to the other parties."),
    ("technology_in_use", "CC-714.41",
     "A technological means referred to in section 714.1, 714.2 or 714.3 is in use for witness evidence."),
    ("deeming_scoped", "CC-714.6",
     "The deemings apply only for the laws relating to evidence, procedure, perjury and contempt of court."),
    ("consent", "CC-714.8",
     "The parties consent to the court receiving witness evidence by audioconference or videoconference."),
]


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


TYPED_CONDITIONS = {
    "CC-714": "equivalentCivilProcedure",
    "CC-714.1": "domesticOrder",
    "CC-714.2-1": "receiveForeignVideo",
    "CC-714.2-2": "noticeDuty",
    "CC-714.3": "receiveForeignAudio",
    "CC-714.4": "reasonsOnRecord",
    "CC-714.41": "discontinueTechnology",
    "CC-714.5": "testimonyAssuranceDuty",
    "CC-714.6": "deemedCanadianTestimony",
    "CC-714.7": "callingPartyCosts",
    "CC-714.8": "consentSaving",
}


LIFT_CASES = """
private def applies (r : Rule) (c : RemoteWitnessCase) : Bool :=
  (r.remoteWitnessCond.map (RemoteWitnessCond.eval c)).getD false

private def commissioner : RemoteWitnessCase :=
  { partXXIICommissionerMatter := true, civilPracticeCanBeFollowed := true }

example : applies rule_CC_714 commissioner = true := by decide
example : applies rule_CC_714 { commissioner with partXXIIOrCourtRulesProvideOtherwise := true } = false := by decide
example : applies rule_CC_714 { commissioner with civilPracticeCanBeFollowed := false } = false := by decide

private def assessed : RemoteWitnessCase :=
  { route := some .domesticVideo, courtFindsMethodAppropriateInAllCircumstances := true
    consideredFactors := [.witnessLocationAndCircumstances, .inPersonCosts, .natureOfEvidence,
      .suitabilityOfPlace, .fairAndPublicHearing, .natureAndSeriousnessOfOffence] }

example : applies rule_CC_714_dot_1 assessed = true := by decide
example : applies rule_CC_714_dot_1 { assessed with route := some .domesticAudio } = false := by decide
example : applies rule_CC_714_dot_1 { assessed with consideredFactors := [] } = false := by decide
example : applies rule_CC_714_dot_1 { assessed with courtFindsMethodAppropriateInAllCircumstances := false } = false := by decide
example : applies rule_CC_714_dot_3 { assessed with route := some .foreignAudio } = false := by decide
example : applies rule_CC_714_dot_3
    { assessed with
      route := some .foreignAudio
      consideredFactors := .prejudiceFromInabilityToSee :: assessed.consideredFactors } = true := by decide

private def foreignVideo : RemoteWitnessCase :=
  { route := some .foreignVideo, witnessRouteUnder714OneToThree := true }

example : applies rule_CC_714_dot_2_1 foreignVideo = true := by decide
example : applies rule_CC_714_dot_2_1
    { foreignVideo with contraryToFundamentalJusticeEstablishedByParty := true } = false := by decide
example : applies rule_CC_714_dot_2_1 { foreignVideo with route := some .foreignAudio } = false := by decide

private def notice : RemoteWitnessCase :=
  { intendsToCallUnder714TwoOne := true, noticeToReceivingCourt := true
    noticeToAllOtherParties := true, daysFromNoticeToScheduledTestimony := 10 }

example : applies rule_CC_714_dot_2_2 { intendsToCallUnder714TwoOne := true } = true := by decide
example : applies rule_CC_714_dot_2_2 {} = false := by decide
example : notice.noticeComplies = true := by decide
example : ({ notice with daysFromNoticeToScheduledTestimony := 9 }).noticeComplies = false := by decide
example : ({ notice with daysFromNoticeToScheduledTestimony := -1 }).noticeComplies = false := by decide
example : ({ notice with noticeToReceivingCourt := false }).noticeComplies = false := by decide
example : ({ notice with noticeToAllOtherParties := false }).noticeComplies = false := by decide

example : applies rule_CC_714_dot_4 { refusal := some .refuseForeignAudio } = true := by decide
example : applies rule_CC_714_dot_4 {} = false := by decide
-- The court may stop technology in use before testimony starts.
example : applies rule_CC_714_dot_41
    { witnessRouteUnder714OneToThree := true, technologyInUse := true } = true := by decide
example : applies rule_CC_714_dot_41 { technologyInUse := true } = false := by decide
example : applies rule_CC_714_dot_41 foreignVideo = false := by decide

private def sworn : RemoteWitnessCase :=
  { foreignVideo with
    assurance := some .canadianOathOrAffirmation
    oathOrAffirmationBeforeTestimony := true
    oathOrAffirmationThroughTestimonyInstrument := true }

example : applies rule_CC_714_dot_5 foreignVideo = true := by decide
example : applies rule_CC_714_dot_5 { foreignVideo with route := some .domesticVideo } = false := by decide
example : sworn.assuranceComplies = true := by decide
example : ({ sworn with assurance := some .localOathOrAffirmation }).assuranceComplies = true := by decide
example : ({ sworn with oathOrAffirmationBeforeTestimony := false }).assuranceComplies = false := by decide
example : ({ sworn with oathOrAffirmationThroughTestimonyInstrument := false }).assuranceComplies = false := by decide
example : ({ foreignVideo with assurance := some .demonstratesDutyOfTruth }).assuranceComplies = true := by decide
example : foreignVideo.assuranceComplies = false := by decide

example : applies rule_CC_714_dot_6 { foreignVideo with legalPurpose := some .perjury } = true := by decide
example : applies rule_CC_714_dot_6 foreignVideo = false := by decide
example : applies rule_CC_714_dot_7 { foreignVideo with callingPartyUsesTechnology := true } = true := by decide
example : applies rule_CC_714_dot_7
    { foreignVideo with
      callingPartyUsesTechnology := true
      courtOrdersDifferentCostAllocation := true } = false := by decide
example : applies rule_CC_714_dot_8 { partiesConsentToAudioOrVideoEvidence := true } = true := by decide
example : applies rule_CC_714_dot_8 {} = false := by decide
"""


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1384, stmt-bb984339. Criminal Code ss. 714–714.8.",
        "import CaLaw.Rules",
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
        lines.append(f"def {lean_name(item['id'])} : Rule :=")
        lines.append(f"  {{ id := {lean_str(item['id'])},")
        lines.append(f"    provision := {lean_str(item['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(item['section'])},")
        lines.append(f"    kind := .{item['kind']},")
        for field in ("actor", "statement"):
            lines.append(f"    {field} := {lean_str(item[field])},")
        conditions = ", ".join(map(lean_str, item["conditions"]))
        lines.append(f"    conditions := [{conditions}],")
        predicate = item["remoteWitnessCond"]
        lines.append(f"    remoteWitnessCond := some .{predicate},")
        edges = []
        for override in item["overrides"]:
            encoded = str(override["targetEncoded"]).lower()
            edges.append(
                f"{{ kind := .{override['kind']}, target := {lean_str(override['target'])}, "
                f"targetEncoded := {encoded}, words := {lean_str(override['words'])}, "
                f"note := {lean_str(override['note'])} }}"
            )
        lines.append(f"    overrides := [{', '.join(edges)}],")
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
    lines.extend(["", LIFT_CASES.strip(), "", f"end CaLaw.Rules.{MODULE}", ""])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    sources = {
        lang: load_sections(SOURCE / folder / "C-46.xml", set(SCOPE))
        for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois"))
    }
    for sections, _ in sources.values():
        if set(sections) != set(SCOPE):
            raise ValueError(f"Pinned XML scope mismatch: {sorted(sections)}")
    rules = {item["id"]: item for item in DATA}
    if len(rules) != len(DATA) or len({lean_name(rid) for rid in rules}) != len(DATA):
        raise ValueError("Duplicate rule or Lean name")
    definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    for item in DATA:
        section = item["section"]
        subsections = re.findall(r"\(([\w.]+)\)", item["provision"][len(section):])
        for sections, _ in sources.values():
            element = sections[section]
            for component in subsections:
                element = find_labelled(element, component)
                if element is None:
                    raise ValueError(f"Missing bilingual provision: {item['provision']}")
        sections, parents = sources["en"]
        packet = packet_element(sections[section], parents, item)
        if packet is None:
            raise ValueError(f"No provision text for {item['id']}")
        text = words(" ".join(packet.itertext()))
        if words(item["quote"]) not in text:
            raise ValueError(f"Quote missing from {item['id']}: {item['quote']}")
        for override in item["overrides"]:
            if words(override["words"]) not in text:
                raise ValueError(f"Override words missing from {item['id']}: {override['words']}")
            override["targetEncoded"] = (
                override["kind"] != "deeming"
                and any(other is not item and other["provision"] == override["target"] for other in DATA)
            )
        if set(item["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link: {item['id']}")
    for rid, target, kind in COMBINATIONS:
        if not any(o["target"] == target and o["kind"] == kind for o in rules[rid]["overrides"]):
            raise ValueError(f"Missing golden edge: {rid} -> {target}")
    for name, rid, kind in GOLDEN_KINDS:
        if rules[rid]["kind"] != kind:
            raise ValueError(f"Wrong golden kind: {name}")
    for name, rid, condition in GOLDEN_CONDITIONS:
        if condition not in rules[rid]["conditions"]:
            raise ValueError(f"Missing golden condition: {name}")
    if set(TYPED_CONDITIONS) != set(rules):
        raise ValueError("Typed conditions must account for each conditional rule")
    for rule_id, predicate in TYPED_CONDITIONS.items():
        rules[rule_id]["remoteWitnessCond"] = predicate
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [o for item in DATA for o in item["overrides"]]
    resolved = sum(o["targetEncoded"] for o in edges)
    kinds = Counter(item["kind"] for item in DATA)
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(kinds.items()))}; "
          f"{len(edges)} edges ({resolved} resolved, {len(edges)-resolved} marked unencoded); "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combinations; {len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS)} golden theorems")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

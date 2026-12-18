#!/usr/bin/env python3
"""Check and render Criminal Code ss. 715–715.2 (claim #1323)."""

import json
from collections import Counter
from pathlib import Path
import re

from accounting import find_labelled, load_sections, packet_element


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-attendance-evidence-c"
MODULE = "AttendanceEvidence"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ('715', '715.01', '715.1', '715.2')
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXTERNAL_DEFINITIONS = {'cc-foundations-general': {'CC-2-VICTIM'}}


def rule(suffix, provision, kind, actor, statement, quote, *, conditions=(), overrides=(), definitions=()):
    return {
        "id": f"CC-{suffix}", "provision": provision,
        "section": provision.split("(")[0], "kind": kind, "actor": actor,
        "statement": statement, "conditions": list(conditions),
        "overrides": list(overrides), "quote": quote, "defLinks": list(definitions),
        "amounts": [], "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


COURT = "the trial court"
VID_COURT = "the court hearing the proceeding"
SAME = "Evidence was given at a previous trial on the same charge or was taken in the investigation of that charge or its preliminary inquiry."
UNAVAILABLE = "The witness refuses to be sworn or to testify, or facts proved on oath support a reasonable inference that the witness is dead, has since become and remains insane (the statutory wording), is too ill to travel or testify, or is outside Canada."
TRIAL_NOTICE = "The party intending to produce the transcript has given the party against whom the transcript is intended to be produced reasonable notice of the intention and a copy of the transcript."
AUTHORIZED = "The accused was absent from the preliminary inquiry pursuant to permission granted by a justice under paragraph 537(1)(j.1)."
DEEM = "the accused is deemed to have been present during the taking of the evidence and to have had full opportunity to cross-examine the witness"
EXCLUDED = "The evidence was received under subsection 540(7)."
CROSS = "unless the accused proves that the accused did not have full opportunity to cross-examine the witness"
VIDEO = "A video was made within a reasonable time after the alleged offence and shows the victim or witness describing the acts complained of."
ADOPT = "The victim or witness adopts the contents while testifying."
JUSTICE = "unless the presiding judge or justice is of the opinion that admission of the video recording in evidence would interfere with the proper administration of justice"
VID_LIMIT = "The presiding judge or justice does not consider admission to interfere with the proper administration of justice."
VICTIM = "CC-2-VICTIM"

DATA = [
    rule("715-1", "715(1)", "permission", COURT,
         "At trial the court may receive the earlier evidence without further proof when the prescribed unavailability and presence conditions are established.",
         "it may be admitted as evidence in the proceedings without further proof",
         conditions=(SAME, UNAVAILABLE, "It is proved that the evidence was taken in the accused’s presence.", "The accused has not proved a lack of full opportunity to cross-examine."),
         overrides=(edge("exception", "715(1)", CROSS, "The accused may establish the lack of a full opportunity to cross-examine."),)),
    rule("715-2", "715(2)", "permission", COURT,
         "In prosecuting another offence against the same accused, the court may receive evidence taken on the preliminary inquiry or other investigation of the original charge on the same proof and in the same manner in all respects as would be lawful for the original prosecution.",
         "on the same proof and in the same manner in all respects",
         conditions=("The evidence was taken at the preliminary inquiry or other investigation of a charge against the same accused.", "The proof and manner of admission are the same in all respects as would be lawful on prosecution of the original offence charged when the evidence was taken.")),
    rule("715-2.1", "715(2.1)", "permission", COURT,
         "For purposes of subsections (1) and (2), preliminary-inquiry testimony taken during an absence pursuant to a justice’s permission may be admitted despite the accused’s actual absence.",
         "Despite subsections (1) and (2)",
         conditions=(AUTHORIZED, "The testimony was given by a witness at that preliminary inquiry in the accused’s absence."),
         overrides=(edge("notwithstanding", "715(1)", "Despite subsections (1) and (2)", "Displaces the actual-presence requirement for a justice-authorized absence."), edge("notwithstanding", "715(2)", "Despite subsections (1) and (2)"))),
    rule("715-3", "715(3)", "definition", "the Act",
         "For section 715, deem the absconding accused both present during the taking of the evidence and to have had a full opportunity to cross-examine the witness.",
         "the accused is deemed to have been present during the taking of the evidence and to have had full opportunity to cross-examine the witness",
         conditions=("The accused absconded and was therefore absent when evidence was taken at a previous trial, preliminary hearing or other proceeding in respect of the accused.",),
         overrides=(edge("deeming", "presence during the taking of the evidence", "deemed to have been present during the taking of the evidence"),
                    edge("deeming", "full opportunity to cross-examine", DEEM))),
    rule("715-4", "715(4)", "applicationGate", COURT,
         "Subsections (1) to (3), including (2.1), do not apply to evidence received under subsection 540(7).",
         "Subsections (1) to (3) do not apply",
         conditions=(EXCLUDED,),
         overrides=tuple(edge("exception", target, "Subsections (1) to (3) do not apply") for target in ("715(1)", "715(2)", "715(2.1)", "715(3)"))),
    rule("715.01-1", "715.01(1)", "permission", COURT,
         "The transcript of testimony by a section 183 police officer is admissible at the accused’s trial under this route when its terms are met, despite section 715.",
         "the transcript of testimony given by a police officer",
         conditions=("The witness meets the definition of police officer in section 183.", "The testimony was given in the accused’s presence at a voir dire or preliminary inquiry held in relation to that trial."),
         overrides=(edge("notwithstanding", "715(1)", "Despite section 715", "The transcript route applies independently of the prior-evidence route."),
                    *(edge("notwithstanding", target, "Despite section 715") for target in ("715(2)", "715(2.1)", "715(3)", "715(4)")))),
    rule("715.01-2", "715.01(2)", "applicationGate", "the party intending to produce the transcript",
         "The transcript may be received only after reasonable notice of the intention to produce it and a copy have been given to the party against whom it is to be produced.",
         "reasonable notice of that intention together with a copy of the transcript",
         conditions=(TRIAL_NOTICE,),
         overrides=(edge("exception", "715.01(1)", "No transcript is to be received in evidence unless"),)),
    rule("715.01-3", "715.01(3)", "power", COURT,
         "The court may require the police officer to attend for examination or cross-examination, as appropriate.",
         "The court may require the attendance of the police officer",
         conditions=("The transcript proceeding concerns testimony of a police officer within section 183.",)),
    rule("715.01-4", "715.01(4)", "permission", COURT,
         "Under the subsection (1) police-officer transcript route, the accused’s trial court may receive testimony from the related preliminary inquiry taken while the accused was absent pursuant to a justice’s authorization.",
         "Despite subsection (1)",
         conditions=(AUTHORIZED, "The transcript concerns testimony of the section 183 police officer taken during that absence at the preliminary inquiry held in relation to the trial."),
         overrides=(edge("notwithstanding", "715.01(1)", "Despite subsection (1)", "Displaces the actual-presence requirement."),)),
    rule("715.01-5", "715.01(5)", "definition", "the Act",
         "For section 715.01, deem the absconding accused both present during the taking of evidence and to have had a full opportunity to cross-examine the witness.",
         "the accused is deemed to have been present during the taking of the evidence and to have had full opportunity to cross-examine the witness",
         conditions=("The accused absconded and was therefore absent when evidence was taken during a voir dire or preliminary inquiry.",),
         overrides=(edge("deeming", "presence during the taking of the evidence", "deemed to have been present during the taking of the evidence"),
                    edge("deeming", "full opportunity to cross-examine", DEEM))),
    rule("715.01-6", "715.01(6)", "applicationGate", COURT,
         "Section 715.01 does not apply to any evidence received under subsection 540(7).",
         "This section does not apply",
         conditions=(EXCLUDED,),
         overrides=tuple(edge("exception", f"715.01({n})", "This section does not apply") for n in range(1, 6))),
    rule("715.1-1", "715.1(1)", "permission", VID_COURT,
         "The victim’s or other witness’s video recording is admissible when the age, timing, content and adoption requirements are met and admission would not interfere with the proper administration of justice in the presiding judge’s or justice’s opinion.",
         "is admissible in evidence if the victim or witness, while testifying, adopts the contents of the video recording",
         conditions=("This is a proceeding against an accused, and the victim or other witness was under eighteen when the offence was allegedly committed.", VIDEO, ADOPT, VID_LIMIT),
         overrides=(edge("exception", "715.1(1)", JUSTICE),), definitions=(VICTIM,)),
    rule("715.1-2", "715.1(2)", "power", "the presiding judge or justice",
         "The presiding judge or justice may prohibit any other use of a recording referred to in subsection (1).",
         "may prohibit any other use of a video recording referred to in subsection (1)",
         conditions=("The video recording is one referred to in subsection (1).",)),
    rule("715.2-1", "715.2(1)", "permission", VID_COURT,
         "A recording of a victim or witness who can communicate evidence but has difficulty doing so because of a mental or physical disability is admissible when the timing and description requirements are met and the witness adopts it during testimony, subject to the judicial exception. French describes actual difficulty communicating and English also contemplates possible difficulty. Cases with only possible difficulty are reserved.",
         "is able to communicate evidence but may have difficulty doing so by reason of a mental or physical disability",
         conditions=("This is a proceeding against an accused.", "The victim or other witness can communicate evidence but has difficulty doing so because of a mental or physical disability, satisfying both language texts.", VIDEO, ADOPT, VID_LIMIT),
         overrides=(edge("exception", "715.2(1)", JUSTICE),), definitions=(VICTIM,)),
    rule("715.2-2", "715.2(2)", "power", "the presiding judge or justice",
         "The presiding judge or justice may prohibit any other use of a recording referred to in subsection (1).",
         "may prohibit any other use of a video recording referred to in subsection (1)",
         conditions=("The video recording is one referred to in subsection (1).",)),
]

COMBINATIONS = [
    ("CC-715-2.1", "715(1)", "notwithstanding"),
    ("CC-715-2.1", "715(2)", "notwithstanding"),
    ("CC-715-4", "715(2.1)", "exception"),
    ("CC-715.01-2", "715.01(1)", "exception"),
    ("CC-715.01-4", "715.01(1)", "notwithstanding"),
    ("CC-715.01-6", "715.01(4)", "exception"),
    ("CC-715.1-1", "715.1(1)", "exception"),
    ("CC-715.2-1", "715.2(1)", "exception"),
]

GOLDEN_KINDS = [
    ("prior_evidence", "CC-715-1", "permission"),
    ("authorized_absence", "CC-715-2.1", "permission"),
    ("transcript_notice", "CC-715.01-2", "applicationGate"),
    ("witness_under_eighteen", "CC-715.1-1", "permission"),
    ("witness_disability", "CC-715.2-1", "permission"),
]


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


TYPED_CONDITIONS = {
    "CC-715-1": "priorEvidence",
    "CC-715-2": "originalChargeEvidence",
    "CC-715-2.1": "permittedInquiryAbsence",
    "CC-715-3": "abscondedPrior",
    "CC-715-4": "evidenceReceivedUnder540",
    "CC-715.01-1": "officerTranscript",
    "CC-715.01-2": "officerNotice",
    "CC-715.01-3": "officerAttendance",
    "CC-715.01-4": "permittedOfficerAbsence",
    "CC-715.01-5": "abscondedOfficer",
    "CC-715.01-6": "officerEvidenceReceivedUnder540",
    "CC-715.1-1": "youthRecording",
    "CC-715.1-2": "youthRecordingOrder",
    "CC-715.2-1": "disabilityRecording",
    "CC-715.2-2": "disabilityRecordingOrder",
}


LIFT_CASES = """
private def applies (r : Rule) (c : RecordedEvidenceCase) : Bool :=
  (r.recordedEvidenceCond.map (RecordedEvidenceCond.eval c)).getD false

private def prior : RecordedEvidenceCase :=
  { atTrialOfAccused := true, evidenceFromPriorTrialInvestigationOrInquiryOfSameCharge := true
    swornFactsSupportStatutoryUnavailability := true, presenceProved := true }

example : applies rule_CC_715_1 prior = true := by decide
example : applies rule_CC_715_1 { prior with atTrialOfAccused := false } = false := by decide
example : applies rule_CC_715_1 { prior with accusedProvedLackOfFullCrossExamination := true } = false := by decide
example : applies rule_CC_715_1
    { prior with
      swornFactsSupportStatutoryUnavailability := false
      refusesOathOrTestimony := true } = true := by decide
example : applies rule_CC_715_4 { prior with receivedUnder540Seven := true } = true := by decide

private def originalCharge : RecordedEvidenceCase :=
  { prosecutionForAnotherOffence := true
    evidenceFromInquiryOrInvestigationAgainstSameAccused := true
    proofAndAdmissionMatchOriginalCharge := true }

example : applies rule_CC_715_2 originalCharge = true := by decide
example : applies rule_CC_715_2 { originalCharge with prosecutionForAnotherOffence := false } = false := by decide

private def permitted : RecordedEvidenceCase :=
  { absencePermittedUnder537 := true, evidenceTakenAtThatInquiryDuringAbsence := true }

example : applies rule_CC_715_2_dot_1 permitted = true := by decide
example : applies rule_CC_715_2_dot_1 { permitted with absencePermittedUnder537 := false } = false := by decide
example : applies rule_CC_715_3
    { absentWhenEvidenceTakenBecauseAbsconded := true, atPriorTrialInquiryOrProceedingRespectingAccused := true } = true := by decide

private def officer : RecordedEvidenceCase :=
  { atTrialOfAccused := true, isSection183PoliceOfficer := true
    givenInPresenceAtVoirDireOrInquiryForTrial := true, officerTranscriptAtIssueUnder715Point01 := true }

example : applies rule_CC_715_dot_01_1 officer = true := by decide
example : applies rule_CC_715_dot_01_1 { officer with atTrialOfAccused := false } = false := by decide
example : applies rule_CC_715_dot_01_2 officer = false := by decide
example : applies rule_CC_715_dot_01_2
    { producingPartyGaveReasonableNoticeToOpposingParty := true, producingPartyGaveCopyToOpposingParty := true } = true := by decide
example : applies rule_CC_715_dot_01_3 officer = true := by decide
example : applies rule_CC_715_dot_01_3 { officer with officerTranscriptAtIssueUnder715Point01 := false } = false := by decide
example : applies rule_CC_715_dot_01_4
    { permitted with
      isSection183PoliceOfficer := true
      inquiryHeldInRelationToTrial := true } = true := by decide
example : applies rule_CC_715_dot_01_4 { permitted with isSection183PoliceOfficer := true } = false := by decide
example : applies rule_CC_715_dot_01_5
    { absentWhenEvidenceTakenBecauseAbsconded := true, atVoirDireOrInquiry := true } = true := by decide
example : applies rule_CC_715_dot_01_6 { officer with receivedUnder540Seven := true } = true := by decide

private def recording : RecordedEvidenceCase :=
  { proceedingAgainstAccused := true, witnessAgeAtAllegedOffence := some 17
    videoMadeWithinReasonableTimeAfterAllegedOffence := true
    videoDescribesActsComplainedOf := true, adoptsVideoWhileTestifying := true }

example : applies rule_CC_715_dot_1_1 recording = true := by decide
example : applies rule_CC_715_dot_1_1 { recording with witnessAgeAtAllegedOffence := some 18 } = false := by decide
example : applies rule_CC_715_dot_1_1 { recording with witnessAgeAtAllegedOffence := none } = false := by decide
example : applies rule_CC_715_dot_1_1 { recording with videoMadeWithinReasonableTimeAfterAllegedOffence := false } = false := by decide
example : applies rule_CC_715_dot_1_1 { recording with adoptsVideoWhileTestifying := false } = false := by decide
example : applies rule_CC_715_dot_1_1
    { recording with presidingJudgeOrJusticeConsidersAdmissionWouldInterfere := true } = false := by decide
example : applies rule_CC_715_dot_1_2 { recordingReferredToIn715OneOne := true } = true := by decide
example : applies rule_CC_715_dot_2_1 { recording with canCommunicateEvidence := true } = false := by decide
example : applies rule_CC_715_dot_2_1
    { recording with
      canCommunicateEvidence := true
      communicationDifficultBecauseOfMentalOrPhysicalDisability := true } = true := by decide
example : applies rule_CC_715_dot_2_2 { recordingReferredToIn715TwoOne := true } = true := by decide
"""


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1323, stmt-8f0e6a1e. Criminal Code ss. 715–715.2.",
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
        predicate = item["recordedEvidenceCond"]
        lines.append(f"    recordedEvidenceCond := some .{predicate},")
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
    for block, links in EXTERNAL_DEFINITIONS.items():
        export = json.loads((ROOT / "results" / f"{block}-rules.json").read_text())
        if not links <= {entry["id"] for entry in export if entry["kind"] == "definition"}:
            raise ValueError(f"Missing external definitions in {block}: {links}")
        definitions.update(links)
    provisions = {item["provision"] for item in DATA}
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
                override["kind"] != "deeming" and override["target"] in provisions
            )
        if set(item["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link: {item['id']}")
    for rid, target, kind in COMBINATIONS:
        if not any(o["target"] == target and o["kind"] == kind for o in rules[rid]["overrides"]):
            raise ValueError(f"Missing golden edge: {rid} -> {target}")
    for name, rid, kind in GOLDEN_KINDS:
        if rules[rid]["kind"] != kind:
            raise ValueError(f"Wrong golden kind: {name}")
    if set(TYPED_CONDITIONS) != {item["id"] for item in DATA}:
        raise ValueError("Typed conditions must cover every rule")
    for item in DATA:
        item["recordedEvidenceCond"] = TYPED_CONDITIONS[item["id"]]
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [o for item in DATA for o in item["overrides"]]
    resolved = sum(o["targetEncoded"] for o in edges)
    kinds = Counter(item["kind"] for item in DATA)
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(kinds.items()))}; "
          f"{len(edges)} edges ({resolved} resolved, {len(edges)-resolved} marked unencoded); "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combinations; {len(GOLDEN_KINDS)} golden kind theorems")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

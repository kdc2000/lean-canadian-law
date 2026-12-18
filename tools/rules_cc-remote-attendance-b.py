#!/usr/bin/env python3
# Drafter: Google Gemini (google/gemini-4-neon), original work by djennings016.
# Original reader: Google Gemini (google/gemini-4-neon), as reported in the original fork.
# Corrective author: OpenAI Codex GPT-6. Reader: separate OpenAI Codex GPT-6 Steward.
"""Rules layer: Criminal Code (C-46), block cc-remote-attendance-b:
Part XXII.01, ss. 715.234 to 715.27 — remote plea (s. 715.234), remote
sentencing (s. 715.235), residual proceedings (s. 715.24), accused in
custody where no evidence taken (s. 715.241), conditions where no access
to legal advice (s. 715.242), private communication with counsel (s. 715.243),
participant remote participation and costs (s. 715.25; ss. 715.25(3)-(4)
repealed), judge/justice remote presiding (s. 715.26), and prospective
juror videoconference participation in jury selection (s. 715.27).

Current claim #1533, canonical stmt-44141a53. References #1332, #1221 and #975.
Original fork c3f4faafc6416d46753d4a3ddc736fa794a962da used #1332 and
parent stmt-bb984339 and reported a point in time of 2026-10-29.
Corrective source: bilingual Justice Canada XML 855cdfc65207a6906c414e09a77d7f93267c5356,
point in time 2026-07-18, current-date 2026-07-21.

Inventory: 9 live sections in ss. 715.234-715.27 (20 subsections/sections
total, 2 repealed: ss. 715.25(3) and (4)), yielding 18 live operative rules
(2 local definitions + 16 operative rules). No closed-form arithmetic
formulas appear in ss. 715.234-715.27.

Run: python3 tools/rules_cc-remote-attendance-b.py
Then: lake build CaLaw.Rules.CcRemoteAttendanceB
"""

from hashlib import sha256
import json
import os
from pathlib import Path
import re
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCE = Path(ROOT) / "src-data" / "laws-lois-xml"
SCOPE = ("715.234", "715.235", "715.24", "715.241", "715.242", "715.243", "715.25", "715.26", "715.27")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE_PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
AMENDMENTS = (
    ("en/2022/2022-c17_E.xml", "f0f44b483463bb612942646bcd8f8067079fdf46e971deb8ff4453b24e4dc9e0"),
    ("fr/2022/2022-c17_F.xml", "2e1269cc17937a7f4c05191e114d45c386a86d91ecad029ea3a827b421e530ab"),
)
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"
EXTERNAL_DEFINITIONS = {
    PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
    PROSECUTOR: "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
}
APPROPRIATE = "The court considers the proposed appearance appropriate in all the circumstances under section 715.23."
PLEA_CONSENT = "The prosecutor and the accused consent to the proposed modality for the plea."
SENTENCE_CONSENT = "The prosecutor and the offender consent to the proposed modality for sentencing."
CONSENT_JURY = "The prosecutor and the accused consent to videoconference participation in jury selection."
JURY_APPROPRIATENESS = "The court considers the proposed participation appropriate having regard to all the circumstances, including paragraphs (2)(a) to (f)."
UNAVAILABLE_VIDEO = "Videoconferencing is not readily available."
NO_WITNESS = "The relevant part of the proceeding is outside any part in which the evidence of a witness is taken."
APPROVED_JUROR_SITE = "The court has approved a location that will be provided to the prospective jurors for their participation and has videoconferencing technology available."

CHAPTER = "C-46"
BLOCK = "cc-remote-attendance-b"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcRemoteAttendanceB.lean")
NAMESPACE = "CaLaw.Rules.CcRemoteAttendanceB"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def pinned_xml(path, digest):
    raw = path.read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Incorrect pinned source for {path}")
    return ET.fromstring(raw)


def text(node):
    if node.tag in {"MarginalNote", "HistoricalNote"}:
        return ""
    chunks = [node.text or ""]
    for child in node:
        chunks.extend([text(child), child.tail or ""])
    return " ".join(chunks)


def normalize_anchor(value):
    return re.sub(r"\s+([.,;:])", r"\1", norm(value))


def load_sections():
    languages = []
    for path, digest in SOURCE_PINS:
        root = pinned_xml(SOURCE / path, digest)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Incorrect source date for {path}")
        sections = {node.findtext("Label"): node
                    for node in root.findall("Body/Section")
                    if node.findtext("Label") in SCOPE}
        if tuple(sections) != SCOPE:
            raise ValueError("Unexpected operative block section labels")
        for label in SCOPE:
            expected = "2019-09-19" if label in {"715.25", "715.26"} else "2023-01-14"
            if sections[label].get(LIMS + "inforce-start-date") != expected:
                raise ValueError(f"Unexpected operative version for {label} in {path}")
        participant = sections["715.25"]
        repeals = {node.findtext("Label") for node in participant.findall("Subsection")
                   if node.find("Text/Repealed") is not None}
        if repeals != {"(3)", "(4)"}:
            raise ValueError("Unexpected section 715.25 repeals")
        operative = find_labelled(participant, "2")
        paragraph_b = find_labelled(operative, "b")
        if operative.find("Text").get(LIMS + "inforce-start-date") != "2023-01-14":
            raise ValueError(f"Unexpected participant chapeau date for {path}")
        expected_b = "2023-01-14" if path.startswith("eng/") else "2019-09-19"
        if paragraph_b.get(LIMS + "inforce-start-date") != expected_b:
            raise ValueError(f"Unexpected paragraph 715.25(2)(b) date for {path}")
        languages.append(sections)
    for path, digest in AMENDMENTS:
        root = pinned_xml(SOURCE / "annual-statutes-lois-annuelles" / path, digest)
        labels = {n.findtext("Label") for n in root.findall("Body/Section")}
        if not {"46", "47", "48", "76", "77", "78", "79"} <= labels:
            raise ValueError(f"Incomplete annual act for {path}")
    return languages


def rule(
    rid, section, provision, kind, actor, statement,
    conditions=(), amounts=(), overrides=(),
    quote="", def_links=(),
):
    return {
        "id": rid,
        "section": section,
        "provision": provision,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "formula": None,
        "amounts": [list(a) for a in amounts],
        "overrides": [
            {"kind": k, "target": t, "words": w, "note": n}
            for (k, t, w, *notes) in overrides
            for n in [notes[0] if notes else ""]
        ],
        "quote": quote,
        "defLinks": list(def_links),
    }


DATA = [
    # --- s. 715.234: Plea ---
    rule(
        "RAB-715.234-1", "715.234", "715.234(1)", "power",
        "court",
        "The court may allow an accused to appear by audioconference or videoconference to make a plea, with the consent of the prosecutor and the accused. The appropriateness requirement in s. 715.23 applies, and subsection (2) separately restricts audioconference.",
        conditions=[
            PLEA_CONSENT,
            APPROPRIATE,
            "If the proposed appearance is by audioconference, the court is satisfied under subsection (2) that videoconferencing is not readily available and that audio would allow the section 606(1.1) inquiry despite its inability to see the accused.",
        ],
        def_links=[PROSECUTOR],
        quote="The court may, with the consent of the prosecutor and the accused, allow an accused to appear by audioconference or videoconference for the purpose of making a plea.",
    ),
    rule(
        "RAB-715.234-2", "715.234", "715.234(2)", "applicationGate",
        "court",
        "Within the plea authority in subsection (1), the court may allow audioconference only if satisfied that videoconferencing is not readily available and that audio would let it inquire into the s. 606(1.1) guilty-plea conditions despite being unable to see the accused. Both consents and the general s. 715.23 requirement remain applicable.",
        conditions=[
            "The court is considering an audioconference appearance by the accused to make a plea under subsection (1).",
            PLEA_CONSENT,
            APPROPRIATE,
            "The court is satisfied that videoconferencing is not readily available and that audio would allow the s. 606(1.1) inquiry despite its inability to see the accused.",
        ],
        def_links=[PROSECUTOR],
        quote="The court may allow the accused to appear by audioconference only if it is satisfied that (a) videoconferencing is not readily available; and (b) the appearance by audioconference would permit the court to inquire into the conditions for accepting a plea of guilty under subsection 606(1.1) despite the fact that the court would not be able to see the accused.",
    ),

    # --- s. 715.235: Sentencing ---
    rule(
        "RAB-715.235-1", "715.235", "715.235(1)", "power",
        "court",
        "The court may allow an offender to appear by audioconference or videoconference for sentencing with the consent of the prosecutor and the offender. Section 715.23 applies, and subsection (2) separately restricts audioconference.",
        conditions=[
            SENTENCE_CONSENT,
            APPROPRIATE,
            "If the proposed appearance is by audioconference, videoconferencing is not readily available as required by subsection (2).",
        ],
        def_links=[PROSECUTOR],
        quote="The court may, with the consent of the prosecutor and the offender, allow an offender to appear by audioconference or videoconference for sentencing purposes.",
    ),
    rule(
        "RAB-715.235-2", "715.235", "715.235(2)", "applicationGate",
        "court",
        "Within the sentencing authority in subsection (1), the court may allow audioconference only if videoconferencing is not readily available. Both consents and the general s. 715.23 requirement remain applicable.",
        conditions=[
            "The court is considering the offender’s appearance by audioconference for sentencing under subsection (1).",
            SENTENCE_CONSENT,
            APPROPRIATE,
            UNAVAILABLE_VIDEO,
        ],
        def_links=[PROSECUTOR],
        quote="The court may allow the offender to appear by audioconference only if videoconferencing is not readily available.",
    ),

    # --- ss. 715.24 to 715.243 ---
    rule(
        "RAB-715.24", "715.24", "715.24", "power",
        "court",
        "Subject to section 715.23, the court may allow an accused or offender to appear by audioconference or videoconference in a proceeding where the Code does not expressly authorize the court to allow their appearance by those means or limit or prohibit appearance by those means.",
        conditions=[
            "For the proceeding, the Code neither expressly authorizes the court to allow the accused or offender to appear by these means nor limits or prohibits appearance by them.",
            APPROPRIATE,
        ],
        quote="In any proceedings in respect of which this Act does not expressly authorize the court to allow an accused or offender to appear by audioconference or videoconference or limit or prohibit their appearance by those means, the court may allow the accused or offender to appear by either of those means.",
    ),
    rule(
        "RAB-715.241", "715.241", "715.241", "power",
        "court",
        "Despite sections 715.231 to 715.233 and subject to section 715.23, the court may allow or require video appearance for an accused in custody who has access to legal advice in a proceeding referred to in those sections, outside any part in which a witness’s evidence is taken. French describes presentation of testimonial evidence. A case turning on the boundary between taking and presenting testimonial evidence is reserved.",
        conditions=[
            "The accused is in custody and has access to legal advice.",
            "The proceeding is one referred to in section 715.231, 715.232 or 715.233.",
            NO_WITNESS,
            APPROPRIATE,
        ],
        overrides=[
            ("notwithstanding", "715.231", "Despite sections 715.231 to 715.233",
             "The custodial video authority is confined to the named proceedings and excludes the taking of witness evidence."),
            ("notwithstanding", "715.232", "Despite sections 715.231 to 715.233"),
            ("notwithstanding", "715.233", "Despite sections 715.231 to 715.233"),
            ("exception", "the custodial video appearance authority under section 715.241",
             "other than a part in which the evidence of a witness is taken"),
        ],
        quote="Despite sections 715.231 to 715.233, the court may allow or require an accused who is in custody and who has access to legal advice to appear by videoconference in any proceeding referred to in those sections, other than a part in which the evidence of a witness is taken.",
    ),
    rule(
        "RAB-715.242", "715.242", "715.242", "duty",
        "court",
        "Despite anything in the Code, before allowing an accused or offender who lacks access to legal advice during the proceedings to appear by audio or video, the court must be satisfied that they will be able to understand the proceedings and that any decisions they make during the proceedings will be voluntary. French refers to understanding the nature of the proceeding and places au cours de l’instance after the proposed appearance. Cases turning on that wording are reserved.",
        conditions=[
            "The court is considering allowing an accused or offender to appear by audioconference or videoconference.",
            "The accused or offender lacks access to legal advice during the proceedings in the shared case.",
        ],
        overrides=[
            ("notwithstanding", "Criminal Code", "Despite anything in this Act"),
        ],
        quote="Despite anything in this Act, before allowing an accused or offender who does not have access to legal advice during the proceedings to appear by audioconference or videoconference, the court must be satisfied that they will be able to understand the proceedings and that any decisions made by them during the proceedings will be voluntary.",
    ),
    rule(
        "RAB-715.243", "715.243", "715.243", "duty",
        "court / proceeding authority",
        "The court or authority responsible for the remote proceeding must give an accused or offender who appears by audioconference or videoconference and is represented by counsel the opportunity to communicate privately with counsel.",
        conditions=[
            "Accused or offender appears by audioconference or videoconference",
            "Accused or offender is represented by counsel",
        ],
        quote="An accused or offender who appears by audioconference or videoconference must be given the opportunity to communicate privately with counsel if they are represented by counsel.",
    ),

    # --- s. 715.25: Participant ---
    rule(
        "RAB-715.25-1", "715.25", "715.25(1)", "definition",
        "the Act",
        "For section 715.25, a participant is a person who may participate in a proceeding and is outside all six excluded roles: accused, offender, witness, juror, judge and justice. The English uses a judge or a justice and the French du juge ou juge de paix. Cases turning on that role wording remain reserved.",
        conditions=[
            "The person may participate in a proceeding.",
            "The person's role is outside the six exclusions in this subsection.",
        ],
        def_links=[PERSON],
        quote="In this section, participant means any person, other than an accused, an offender, a witness, a juror, a judge or a justice, who may participate in a proceeding.",
    ),
    rule(
        "RAB-715.25-2", "715.25", "715.25(2)", "power",
        "court",
        "Except as otherwise provided in the Criminal Code, the court may allow a participant to participate by audioconference or videoconference if it considers that appropriate in all the circumstances, including the participant’s location and personal circumstances, in-person costs, the nature of participation, the suitability of the remote location, the accused’s right to a fair and public hearing, and the nature and seriousness of the offence. French expresses the fair-public factor as a procès public et équitable. A case turning on that wording is reserved.",
        conditions=[
            "The proposed appearance is remote participation by a person within the subsection (1) participant definition.",
            "The court considers remote participation appropriate in all the circumstances, including paragraphs (2)(a) to (f).",
            "No contrary provision of the Code otherwise governs the proposed participation.",
        ],
        overrides=[
            ("exception", "the general audio or video participation power under subsection 715.25(2)", "Except as otherwise provided in this Act"),
        ],
        def_links=["RAB-715.25-1"],
        quote="Except as otherwise provided in this Act, the court may allow a participant to participate in a proceeding by audioconference or videoconference, if the court is of the opinion that it would be appropriate having regard to all the circumstances, including (a) the location and personal circumstances of the participant; (b) the costs that would be incurred if the participant were to participate in person; (c) the nature of the participation; (d) the suitability of the location from where the participant will participate; (e) the accused’s right to a fair and public hearing; and (f) the nature and seriousness of the offence.",
    ),
    rule(
        "RAB-715.25-5", "715.25", "715.25(5)", "duty",
        "party who has a participant participate by audioconference or videoconference",
        "Unless the court orders otherwise, the party who has a participant participate by audioconference or videoconference must pay the costs associated with use of that technology.",
        conditions=[
            "The party has a participant participate by audioconference or videoconference.",
            "The court has not ordered otherwise with respect to the technology costs.",
        ],
        overrides=[
            ("exception", "the party’s default duty to pay the technology costs under subsection 715.25(5)",
             "Unless the court orders otherwise"),
        ],
        def_links=["RAB-715.25-1"],
        quote="Unless the court orders otherwise, a party who has a participant participate by audioconference or videoconference shall pay any costs associated with the use of that technology.",
    ),

    # --- s. 715.26: Presiding remotely ---
    rule(
        "RAB-715.26-1", "715.26", "715.26(1)", "power",
        "judge or justice",
        "Except as otherwise provided in the Code, a judge or justice may preside by audio or video if they consider it necessary in all the circumstances, including the accused’s right to a fair and public hearing, the nature of anticipated witness evidence, the nature and seriousness of the offence, and the suitability of the presiding location. French refers to a fair and public trial and the nature of the witnesses’ testimony. Cases turning on those formulations are reserved.",
        conditions=[
            "The judge or justice is deciding whether to preside by audioconference or videoconference.",
            "The judge or justice considers use of the technology necessary in all the circumstances, including paragraphs (a) to (d).",
            "No contrary provision of the Code otherwise governs the proposed remote presiding.",
        ],
        overrides=[
            ("exception", "the general remote presiding power under subsection 715.26(1)", "Except as otherwise provided in this Act"),
        ],
        quote="Except as otherwise provided in this Act, the judge or justice may preside at the proceeding by audioconference or videoconference, if the judge or justice considers it necessary having regard to all the circumstances, including (a) the accused’s right to a fair and public hearing; (b) the nature of the witness’ anticipated evidence; (c) the nature and seriousness of the offence; and (d) the suitability of the location from where the judge or justice will preside.",
    ),
    rule(
        "RAB-715.26-2", "715.26", "715.26(2)", "duty",
        "judge or justice",
        "Shall include in the record a statement of the judge or justice's reasons for the decision to preside at the proceeding by audioconference or videoconference.",
        conditions=[
            "Judge or justice decides to preside by audioconference or videoconference",
        ],
        quote="The judge or justice shall include in the record a statement of the judge or justice’s reasons for the decision to preside at the proceeding by audioconference or videoconference.",
    ),
    rule(
        "RAB-715.26-3", "715.26", "715.26(3)", "power",
        "judge or justice",
        "May, at any time, cease the use of the technological means referred to in s. 715.26(1) and take any measure considered appropriate in the circumstances to preside at the proceeding.",
        conditions=[
            "The judge or justice is presiding by the technological means used under subsection (1).",
        ],
        quote="The judge or justice may, at any time, cease the use of the technological means referred to in subsection (1) and take any measure that the judge or justice considers appropriate in the circumstances to preside at the proceeding.",
    ),

    # --- s. 715.27: Prospective juror ---
    rule(
        "RAB-715.27-1", "715.27", "715.27(1)", "definition",
        "the Act",
        'Defines "prospective juror" for s. 715.27 as a person who has been summoned as a juror and who has not yet been sworn in accordance with Part XX.',
        def_links=[PERSON],
        quote="In this section, prospective juror means a person who has been summoned as a juror and who has not yet been sworn in accordance with Part XX.",
    ),
    rule(
        "RAB-715.27-2", "715.27", "715.27(2)", "power",
        "court",
        "With the consent of the prosecutor and accused, the court may allow or require any or all prospective jurors to participate in jury selection by video if it considers that appropriate in all the circumstances. Relevant factors include the challenges of in-person participation, the nature of the participation, the suitability of the remote location, prospective jurors’ privacy and security, the accused’s right to a fair and public hearing, and the nature and seriousness of the offence. French uses procès public et équitable. Cases turning on that wording are reserved. Any requirement is additionally subject to subsection (3).",
        conditions=[
            "The proposed videoconference is for prospective jurors to participate in jury selection.",
            CONSENT_JURY,
            JURY_APPROPRIATENESS,
            "If the court requires participation rather than allowing it, the subsection (3) location condition is met.",
        ],
        def_links=["RAB-715.27-1", PROSECUTOR],
        quote="The court may, with the consent of the prosecutor and the accused, allow or require any or all prospective jurors to participate in the jury selection process by videoconference if the court is of the opinion that it would be appropriate having regard to all the circumstances, including (a) the challenges related to the in-person participation of prospective jurors; (b) the nature of the participation; (c) the suitability of the location from where the prospective jurors will participate; (d) the privacy and security of the prospective jurors; (e) the accused’s right to a fair and public hearing; and (f) the nature and seriousness of the offence.",
    ),
    rule(
        "RAB-715.27-3", "715.27", "715.27(3)", "applicationGate",
        "court",
        "For an order requiring prospective jurors to participate in jury selection by videoconference under subsection (2), the court must also have approved a location that will be provided for their participation and has the technology available. Both consents and the appropriateness decision under subsection (2) remain applicable.",
        conditions=[
            "The court is considering requiring prospective jurors to participate by videoconference in jury selection.",
            CONSENT_JURY,
            JURY_APPROPRIATENESS,
            APPROVED_JUROR_SITE,
        ],
        def_links=["RAB-715.27-1", PROSECUTOR],
        quote="The court may require prospective jurors to participate by videoconference only if the court has approved a location that will be provided for their participation where the technology for videoconferencing is available.",
    ),
    rule(
        "RAB-715.27-4", "715.27", "715.27(4)", "duty",
        "court",
        "Shall give prospective jurors the option to participate in person if it allows for their participation by videoconference but no court-approved location is provided for their participation by those means.",
        conditions=[
            "Court allows prospective jurors to participate by videoconference",
            "No court-approved location is provided for their participation by videoconference",
        ],
        def_links=["RAB-715.27-1"],
        quote="The court shall give prospective jurors the option to participate in person if it allows for their participation by videoconference but no location approved by the court is provided for their participation by those means.",
    ),
]


COMBOS = [
    ("RAB-715.241", "715.231", "notwithstanding"),
    ("RAB-715.241", "715.232", "notwithstanding"),
    ("RAB-715.241", "715.233", "notwithstanding"),
    ("RAB-715.241", "the custodial video appearance authority under section 715.241", "exception"),
    ("RAB-715.25-5", "the party’s default duty to pay the technology costs under subsection 715.25(5)", "exception"),
]
GOLDEN_CONDITIONS = (
    ("plea_audio_keeps_both_consents", "RAB-715.234-2", PLEA_CONSENT),
    ("sentencing_audio_keeps_offender_consent", "RAB-715.235-2", SENTENCE_CONSENT),
    ("sentencing_audio_unavailable_video", "RAB-715.235-2", UNAVAILABLE_VIDEO),
    ("residual_appearance_appropriateness", "RAB-715.24", APPROPRIATE),
    ("custodial_appearance_excludes_witness_stage", "RAB-715.241", NO_WITNESS),
    ("cessation_requires_use_under_presiding_rule", "RAB-715.26-3", "The judge or justice is presiding by the technological means used under subsection (1)."),
    ("juror_compulsion_needs_provided_site", "RAB-715.27-3", APPROVED_JUROR_SITE),
    ("voluntary_juror_video_without_site", "RAB-715.27-4", "No court-approved location is provided for their participation by videoconference"),
)



def lean_str(s: str) -> str:
    esc = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n")
    return f'"{esc}"'


def lean_name(rid: str) -> str:
    return "rule_" + re.sub(r"[^A-Za-z0-9]", "_", rid.replace(".", "p")).lower()


TYPED_CONDITIONS = {
    "RAB-715.234-1": "plea",
    "RAB-715.234-2": "pleaAudio",
    "RAB-715.235-1": "sentencing",
    "RAB-715.235-2": "sentencingAudio",
    "RAB-715.24": "residualAppearance",
    "RAB-715.241": "custodyVideo",
    "RAB-715.242": "adviceSafeguard",
    "RAB-715.243": "privateCounsel",
    "RAB-715.25-1": "participantDefinition",
    "RAB-715.25-2": "participantPermission",
    "RAB-715.25-5": "participantCosts",
    "RAB-715.26-1": "presidePermission",
    "RAB-715.26-2": "presideReasons",
    "RAB-715.26-3": "presideDiscontinue",
    "RAB-715.27-2": "juryVideo",
    "RAB-715.27-3": "requireJuryVideo",
    "RAB-715.27-4": "juryInPersonOption",
}


LIFT_CASES = """
private def applies (r : Rule) (c : RemoteProceedingCase) : Bool :=
  (r.remoteProceedingCond.map (RemoteProceedingCond.eval c)).getD false

private def consent : RemoteProceedingCase :=
  { method := some .video, purpose := some .accusedMakingPlea
    prosecutorConsents := true, accusedOrOffenderConsents := true
    accusedOrOffenderAssessment :=
      { stage := some .preliminaryInquiry
        decidingAccusedOrOffenderRemoteAppearanceUnder715231To241 := true
        courtConsidersMethodAppropriateInAllCircumstances := true
        consideredFactors := [.locationAndPersonalCircumstances, .inPersonCosts,
          .suitabilityOfLocation, .fairAndPublicHearing, .natureAndSeriousnessOfOffence] } }

private def audio : RemoteProceedingCase :=
  { consent with
    method := some .audio
    courtSatisfiedVideoNotReadilyAvailableForPlea := true
    videoEstablishedNotReadilyAvailable := true
    courtSatisfiedAudioPermitsGuiltyPleaInquiry := true }

example : applies rule_rab_715p234_1 consent = true := by decide
example : applies rule_rab_715p234_1 { consent with prosecutorConsents := false } = false := by decide
example : applies rule_rab_715p234_1 { consent with accusedOrOffenderAssessment := {} } = false := by decide
example : applies rule_rab_715p234_2 audio = true := by decide
example : applies rule_rab_715p234_2 { audio with courtSatisfiedVideoNotReadilyAvailableForPlea := false } = false := by decide
example : applies rule_rab_715p234_2 { audio with courtSatisfiedAudioPermitsGuiltyPleaInquiry := false } = false := by decide
private def sentencing : RemoteProceedingCase :=
  { audio with purpose := some .offenderAppearingForSentencing }

example : applies rule_rab_715p235_1 { sentencing with method := some .video } = true := by decide
example : applies rule_rab_715p235_1 consent = false := by decide
example : applies rule_rab_715p234_2 sentencing = false := by decide
example : applies rule_rab_715p235_2 { sentencing with courtSatisfiedAudioPermitsGuiltyPleaInquiry := false } = true := by decide
example : applies rule_rab_715p235_2 { sentencing with videoEstablishedNotReadilyAvailable := false } = false := by decide
example : applies rule_rab_715p24 consent = true := by decide
example : applies rule_rab_715p24 { consent with codeExpresslyAuthorizesRemoteAppearance := true } = false := by decide
example : applies rule_rab_715p24 { consent with codeLimitsOrProhibitsRemoteAppearance := true } = false := by decide

private def custody : RemoteProceedingCase :=
  { consent with
    accusedInCustody := true
    hasAccessToAdvice := some true
    noWitnessEvidenceBeingTakenOrPresented := true }

example : applies rule_rab_715p241 custody = true := by decide
example : applies rule_rab_715p241 { custody with noWitnessEvidenceBeingTakenOrPresented := false } = false := by decide
example : applies rule_rab_715p241 { custody with hasAccessToAdvice := none } = false := by decide
example : applies rule_rab_715p242
    { method := some .audio, courtConsideringAllowingAccusedOrOffender := true, hasAccessToAdvice := some false } = true := by decide
example : applies rule_rab_715p242 { custody with courtConsideringAllowingAccusedOrOffender := true } = false := by decide
example : RemoteProceedingCase.adviceSafeguardComplies
    { courtSatisfiedPersonCanUnderstandProceedings := true, courtSatisfiedDecisionsWillBeVoluntary := true } = true := by decide
example : RemoteProceedingCase.adviceSafeguardComplies
    { courtSatisfiedPersonCanUnderstandProceedings := true } = false := by decide
example : applies rule_rab_715p243
    { method := some .video, accusedOrOffenderAppearsRemotely := true, representedByCounsel := true } = true := by decide

private def participant : RemoteProceedingCase :=
  { method := some .audio, mayParticipate := true, participantRoleChecked := true
    courtFindsParticipantMethodAppropriate := true }

example : applies rule_rab_715p25_1 participant = true := by decide
example : applies rule_rab_715p25_1 { participant with excludedParticipantRoles := [.witness] } = false := by decide
example : applies rule_rab_715p25_2 participant = true := by decide
example : applies rule_rab_715p25_2 { participant with contraryCodeProvision := true } = false := by decide
example : applies rule_rab_715p25_5 { participant with partyHasParticipantParticipateRemotely := true } = true := by decide
example : applies rule_rab_715p25_5
    { participant with
      partyHasParticipantParticipateRemotely := true
      contraryCostOrder := true } = false := by decide

example : applies rule_rab_715p26_1
    { method := some .video, judgeOrJusticeConsideringRemotePresiding := true, judgeOrJusticeFindsRemotePresidingNecessary := true } = true := by decide
example : applies rule_rab_715p26_1
    { method := some .video, judgeOrJusticeConsideringRemotePresiding := true } = false := by decide
example : applies rule_rab_715p26_2 { method := some .audio, judgeOrJusticeDecidedToPresideRemotely := true } = true := by decide
example : applies rule_rab_715p26_3 { method := some .audio, judgeOrJusticePresidingUnder715TwentySixOne := true } = true := by decide
example : rule_rab_715p27_1.remoteProceedingCond = none := by decide

private def jury : RemoteProceedingCase :=
  { consent with
    prospectiveJurorSelection := true
    juryParticipationOrder := some .allow
    courtFindsJuryVideoAppropriate := true }

example : applies rule_rab_715p27_2 jury = true := by decide
example : applies rule_rab_715p27_2 { jury with juryParticipationOrder := some .require } = false := by decide
example : applies rule_rab_715p27_3
    { jury with
      juryParticipationOrder := some .require
      approvedJuryLocationWillBeProvided := true
      videoTechnologyAvailableAtApprovedLocation := true } = true := by decide
example : applies rule_rab_715p27_3
    { jury with
      juryParticipationOrder := some .require
      approvedJuryLocationWillBeProvided := true } = false := by decide
example : applies rule_rab_715p27_4 jury = true := by decide
example : applies rule_rab_715p27_4 { jury with approvedJuryLocationWillBeProvided := true } = false := by decide
"""


def render(rules, labels, definition_ids, combos, out_path):
    sorted_labels = sorted(labels)
    lines = [
        "-- Generated by tools/rules_cc-remote-attendance-b.py from its encoded rule data. Do not edit by hand.",
        f"-- Criminal Code ({CHAPTER}): rules block {BLOCK},",
        "-- Part XXII.01 (ss. 715.234-715.27): remote plea, sentencing, participants, presiding, and jury selection.",
        "import CaLaw.Rules.CcAppealsSupremeCourt",
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in sorted_labels)}]",
        "",
        "def definitionIds : List String := [" + ", ".join(definition_ids) + "]",
        "",
    ]

    for r in rules:
        nm = lean_name(r["id"])
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)"
            for a in r["amounts"]
        )
        ovrs = ", ".join(
            "{ kind := ." + o["kind"]
            + ", target := " + lean_str(o["target"])
            + ", targetEncoded := " + ("true" if o["targetEncoded"] else "false")
            + ", words := " + lean_str(o["words"])
            + ", note := " + lean_str(o["note"]) + " }"
            for o in r["overrides"]
        )
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        predicate = r.get("remoteProceedingCond")
        typed = [f"    remoteProceedingCond := some .{predicate},"] if predicate else []
        lines.extend([
            f"def {nm} : Rule :=",
            f"  {{ id := {lean_str(r['id'])},",
            f"    provision := {lean_str(r['provision'])},",
            f"    sectionLabel := {lean_str(r['section'])},",
            f"    kind := .{r['kind']},",
            f"    actor := {lean_str(r['actor'])},",
            f"    statement := {lean_str(r['statement'])},",
            f"    conditions := [{conds}],",
            *typed,
            f"    overrides := [{ovrs}],",
            f"    quote := {lean_str(r['quote'])},",
            f"    formula := none,",
            f"    amounts := [{amts}],",
            f"    defLinks := [{links}] }}",
            "",
        ])

    rule_names = ", ".join(lean_name(r["id"]) for r in rules)
    lines.extend([
        f"def rules : List Rule := [{rule_names}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    for i, (rid, target, kind) in enumerate(combos, 1):
        lines.append(f"theorem combo_{i} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide")
    for label, rid, condition in GOLDEN_CONDITIONS:
        lines.append(f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_name(rid)}.conditions := by decide")
    lines.extend(["", LIFT_CASES.strip(), "", f"end {NAMESPACE}", ""])
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))


def main():
    sources = load_sections()
    rules = DATA
    ids = {r["id"] for r in rules}
    names = {lean_name(r["id"]) for r in rules}
    if len(ids) != len(rules) or len(names) != len(rules) or {r["section"] for r in rules} != set(SCOPE):
        raise ValueError("Duplicate rule identifiers or incomplete section coverage")
    local_definitions = [r["id"] for r in rules if r["kind"] == "definition"]
    definitions = set(local_definitions) | EXTERNAL_DEFINITIONS.keys()
    for r in rules:
        parts = re.findall(r"\(([^()]+)\)", r["provision"][len(r["section"]):])
        nodes = []
        for sections in sources:
            node = sections[r["section"]]
            for part in parts:
                node = find_labelled(node, part)
                if node is None or node.find("Text/Repealed") is not None:
                    raise ValueError(f"Missing live paired provision for {r['id']}")
            nodes.append(node)
        en, fr = (normalize_anchor(text(node)) for node in nodes)
        if not fr or normalize_anchor(r["quote"]) not in en:
            raise ValueError(f"Missing paired body or operative quote for {r['id']}")
        if set(r["defLinks"]) - definitions or r["kind"] not in KINDS:
            raise ValueError(f"Invalid kind or definition link for {r['id']}")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS or normalize_anchor(o["words"]) not in en:
                raise ValueError(f"Wrong source anchor for {r['id']}: {o['words']}")
            o["targetEncoded"] = any(other is not r and other["provision"] == o["target"] for other in rules)
    compiled_defs = [*(lean_str(id) for id in local_definitions), *EXTERNAL_DEFINITIONS.values()]
    if set(TYPED_CONDITIONS) != {r["id"] for r in rules if r["conditions"]}:
        raise ValueError("Typed conditions must cover every conditional rule")
    for r in rules:
        if predicate := TYPED_CONDITIONS.get(r["id"]):
            r["remoteProceedingCond"] = predicate
    render(rules, SCOPE, compiled_defs, COMBOS, SLICE)
    Path(EXPORT).write_text(json.dumps(rules, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [o for r in rules for o in r["overrides"]]
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(local_definitions)} local definitions), "
        f"{len(edges)} edges ({sum(o['targetEncoded'] for o in edges)} resolved inside the block), "
        f"{sum(len(r['defLinks']) for r in rules)} definition links, "
        f"{sum(len(r['conditions']) for r in rules)} prose conditions, "
        f"{len(COMBOS)} combination and {len(GOLDEN_CONDITIONS)} golden checks."
    )
    print("All paired source, repeal, statement quote, override words and section checks passed.")


if __name__ == "__main__":
    main()

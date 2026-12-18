#!/usr/bin/env python3
"""Generate CaLaw/Rules/CcConditionalSentenceConditions.lean and results/cc-conditional-sentence-conditions-rules.json.

Criminal Code (R.S.C., 1985, c. C-46), Part XXIII, ss. 742.3 and 742.31.
Claim #1488 (split from cc-sentencing-custody per Steward's decision on #1451, Ref #975).
Statement hash: stmt-eaea42af.
Drafter: google/gemini-4-neon (Antigravity), contribution by djennings016.
Correction: OpenAI Codex GPT-6. Reader: independent OpenAI Codex GPT-6 Steward.
"""

from __future__ import annotations

from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree

from accounting import find_labelled, norm

ROOT = Path(__file__).resolve().parent.parent
LEAN_OUT = ROOT / "CaLaw" / "Rules" / "CcConditionalSentenceConditions.lean"
JSON_OUT = ROOT / "results" / "cc-conditional-sentence-conditions-rules.json"

SECTION_LABELS = ["742.3", "742.31"]
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LIMS = "{http://justice.gc.ca/lims}"
SOURCE_RECORDS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518", "2026-07-18", "2026-07-21"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679", "2026-07-18", "2026-07-21"),
    ("eng/regulations/SOR-2014-304.xml", "dee05360f4d9ec62b7f6a3743508a61f2572b64110057df6926f9e371e5377ba", "2018-11-23", "2025-07-24"),
    ("fra/reglements/DORS-2014-304.xml", "f628473b7c263748321e305dad3510a2a38db8573905dce96242de1e18e48b76", "2018-11-23", "2025-07-24"),
)
REPEALED = {"(1.1)", "(1.2)", "(1.3)"}
REGULATORY_SECTIONS = {"1", "9", "10", "11", "12", "13", "14", "15"}


DEFINITION_REFS = {
    "CC-716-COURT": "SentencingProcedureCommencement.rule_CC_716_COURT.id",
    "CC-742-SUPERVISOR": "CcConditionalSentenceEligibility.rule_CC_742_SUPERVISOR.id",
    "CC-742-OPTIONAL-CONDITIONS": "CcConditionalSentenceEligibility.rule_CC_742_OPTIONAL_CONDITIONS.id",
    "CC-742-CHANGE": "CcConditionalSentenceEligibility.rule_CC_742_CHANGE.id",
    "CC-2-AG": "FoundationsGeneral.rule_CC_2_AG.id",
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
    "CC-2-PO": "CcAssaults.rule_CC_2_PO.id",
    "CC-2-VICTIM": "FoundationsGeneral.rule_CC_2_VICTIM.id",
    "CC-2-WPN": "PartiesDefences.rule_CC_2_WPN.id",
}


RULES = [
    {
        "id": "CC-742.3-1",
        "provision": "742.3(1)",
        "section": "742.3",
        "kind": "duty",
        "actor": "the court",
        "statement": (
            "The court must prescribe, as compulsory conditions of every conditional sentence order, "
            "that the offender: (a) keep the peace and be of good behaviour; (b) appear before the court "
            "when required to do so by the court; (c) report to a supervisor within two working days "
            "(or such longer period as the court directs) after the making of the order, and thereafter "
            "when required by the supervisor and in the manner directed by the supervisor; (d) remain "
            "within the jurisdiction of the court unless written permission to go outside that jurisdiction "
            "is obtained from the court or the supervisor; and (e) notify the court or the supervisor in "
            "advance of any change of name or address, and promptly notify the court or the supervisor of "
            "any change of employment or occupation. The English says advance notice for changes of name or address; French requires notice with prévenir and no express advance qualifier. Cases turning on that wording are reserved."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [
            ["initial_reporting_working_days", 2, 1]
        ],
        "overrides": [
            {
                "kind": "exception",
                "target": "the default initial two-working-day reporting deadline",
                "words": "or such longer period as the court directs",
                "note": "A court direction may lengthen the initial reporting period.",
            },
            {
                "kind": "exception",
                "target": "the condition to remain within the jurisdiction of the court",
                "words": "unless written permission to go outside that jurisdiction is obtained from the court or the supervisor",
                "note": "The required permission is written, and either named actor may grant it.",
            },
        ],
        "quote": "The court shall prescribe, as conditions of a conditional sentence order, that the offender do all of the following",
        "defLinks": ["CC-716-COURT", "CC-742-SUPERVISOR"],
    },
    {
        "id": "CC-742.3-2-a",
        "provision": "742.3(2)(a)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from the consumption of drugs except in accordance with a medical prescription, "
            "of alcohol, or of any other intoxicating substance."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "the optional condition against consuming drugs",
                "words": "except in accordance with a medical prescription",
                "note": "The exception applies to drugs; this paragraph states no comparable exception for alcohol or other intoxicating substances.",
            },
        ],
        "quote": "abstain from the consumption of drugs except in accordance with a medical prescription, of alcohol or of any other intoxicating substance",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.1",
        "provision": "742.3(2)(a.1)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide a prescribed bodily-substance sample for analysis. Under an imposed condition, "
            "the offender provides the sample at the place, time and day specified in a demand made by a "
            "peace officer, the supervisor or a person designated under subsection 742.3(7), if that "
            "demand-maker has reasonable grounds to suspect the offender has breached an abstention "
            "condition covering drugs, alcohol or another intoxicating substance. The demand and the grounds "
            "govern operation of the condition once imposed."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation on the demand of a peace officer, the supervisor or someone designated under subsection (7)",
        "defLinks": ["CC-716-COURT", "CC-2-PO", "CC-2-PERSON", "CC-742-SUPERVISOR", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.2",
        "provision": "742.3(2)(a.2)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide, for the purpose of analysis, a sample of a bodily substance prescribed by "
            "regulation at regular intervals specified by the supervisor in a notice in Form 51 served on "
            "the offender, if a condition of the order requires the offender to abstain from the consumption "
            "of drugs, alcohol, or any other intoxicating substance."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "A condition of the order requires the offender to abstain from the consumption of drugs, alcohol, or any other intoxicating substance."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide, for the purpose of analysis, a sample of a bodily substance prescribed by regulation at regular intervals that are specified by the supervisor in a notice in Form 51 served on the offender",
        "defLinks": ["CC-716-COURT", "CC-742-SUPERVISOR", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-a.3",
        "provision": "742.3(2)(a.3)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from communicating, directly or indirectly, with any victim, witness, or "
            "other person identified in the order, or from going to any place or geographic area specified "
            "in the order, except in accordance with any specified conditions that the justice (French: "
            "le tribunal, the court) considers necessary. Cases turning on the identity of that decision-maker are reserved."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "the optional order conditions restricting communications and attendance",
                "words": "except in accordance with any specified conditions that the justice considers necessary",
                "note": "The permitted conduct must accord with the specified conditions. The English justice and French court wording is reserved where outcome-sensitive.",
            },
        ],
        "quote": "abstain from communicating, directly or indirectly, with any victim, witness or other person identified in the order or from going to any place or geographic area specified in the order",
        "defLinks": ["CC-716-COURT", "CC-2-VICTIM", "CC-2-PERSON", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-b",
        "provision": "742.3(2)(b)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender abstain from owning, possessing, or carrying a weapon."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "abstain from owning, possessing or carrying a weapon",
        "defLinks": ["CC-716-COURT", "CC-2-WPN", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-c",
        "provision": "742.3(2)(c)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender provide for the support or care of dependants (French: prendre soin des personnes "
            "à sa charge et de subvenir à leurs besoins, expressed conjunctively). Cases turning on whether one component suffices are reserved."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "provide for the support or care of dependants",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-d",
        "provision": "742.3(2)(d)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender perform up to 240 hours of community service over a period not exceeding 18 months."
        ),
        "conditions": [
            "The court makes a conditional sentence order."
        ],
        "amounts": [
            ["max_community_service_hours", 240, 1],
            ["max_community_service_months", 18, 1]
        ],
        "overrides": [],
        "quote": "perform up to 240 hours of community service over a period not exceeding eighteen months",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-e",
        "provision": "742.3(2)(e)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender attend a treatment program approved by the province."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "The treatment program is approved by the province."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "attend a treatment program approved by the province",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-2-f",
        "provision": "742.3(2)(f)",
        "section": "742.3",
        "kind": "power",
        "actor": "the court",
        "statement": (
            "The court may prescribe, as an optional condition of a conditional sentence order, that the "
            "offender comply with such other reasonable conditions as the court considers desirable, "
            "subject to any regulations made under subsection 738(2), for securing the good conduct of "
            "the offender and for preventing a repetition by the offender of the same offence or the "
            "commission of other offences."
        ),
        "conditions": [
            "The court makes a conditional sentence order.",
            "The court considers the reasonable conditions desirable for securing the offender's good conduct and preventing repetition of the same offence or commission of other offences."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "regulations made under Criminal Code subsection 738(2)",
                "words": "subject to any regulations made under subsection 738(2)",
                "note": "Residual optional conditions under s. 742.3(2)(f) are subject to any regulations made under s. 738(2)."
            }
        ],
        "quote": "comply with such other reasonable conditions as the court considers desirable, subject to any regulations made under subsection 738(2)",
        "defLinks": ["CC-716-COURT", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-3",
        "provision": "742.3(3)",
        "section": "742.3",
        "kind": "duty",
        "actor": "the court",
        "statement": (
            "A court that makes an order under section 742.3 must: (a) cause a copy of the order to be "
            "given to the offender and, on request, to the victim; (b) explain the substance of "
            "subsection 742.3(1) and sections 742.4 and 742.6 to the offender; (c) cause an explanation "
            "to be given to the offender of the procedure for applying under section 742.4 for a change "
            "to the optional conditions; and (d) take reasonable measures to ensure that the offender "
            "understands the order and the explanations."
        ),
        "conditions": [
            "The court makes an order under section 742.3."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "A court that makes an order under this section shall",
        "defLinks": ["CC-716-COURT", "CC-2-VICTIM", "CC-742-CHANGE", "CC-742-OPTIONAL-CONDITIONS"],
    },
    {
        "id": "CC-742.3-4",
        "provision": "742.3(4)",
        "section": "742.3",
        "kind": "saving",
        "actor": "the court",
        "statement": (
            "For greater certainty, a failure to comply with the court's delivery and explanation "
            "obligations in subsection 742.3(3) does not affect the validity of the conditional sentence order."
        ),
        "conditions": [
            "There is a failure to comply with subsection 742.3(3)."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "forGreaterCertainty",
                "target": "validity of the conditional sentence order despite non-compliance with subsection 742.3(3)",
                "words": "For greater certainty, a failure to comply with subsection (3) does not affect the validity of the order",
                "note": "The preserved effect is the validity of the order. The delivery and explanation duties in subsection (3) still apply."
            }
        ],
        "quote": "For greater certainty, a failure to comply with subsection (3) does not affect the validity of the order.",
        "defLinks": [],
    },
    {
        "id": "CC-742.3-5",
        "provision": "742.3(5)",
        "section": "742.3",
        "kind": "duty",
        "actor": "the supervisor and any person taking samples under paragraph 742.3(6)(a)",
        "statement": (
            "The notice in Form 51 referred to in paragraph 742.3(2)(a.2) must specify the places, times, "
            "and days on which the offender must provide samples of a bodily substance. The first sample "
            "may not be taken earlier than 24 hours after the offender is served with the notice, and "
            "subsequent samples must be taken at regular intervals of at least seven days."
        ),
        "conditions": [
            "Sampling is scheduled under paragraph 742.3(2)(a.2) through the Form 51 notice. Timing of the first sample runs from service of the notice."
        ],
        "amounts": [
            ["first_sample_min_delay_hours", 24, 1],
            ["subsequent_sample_min_interval_days", 7, 1]
        ],
        "overrides": [],
        "quote": "The first sample may not be taken earlier than 24 hours after the offender is served with the notice, and subsequent samples must be taken at regular intervals of at least seven days.",
        "defLinks": ["CC-742-SUPERVISOR", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-6",
        "provision": "742.3(6)",
        "section": "742.3",
        "kind": "duty",
        "actor": "the Attorney General of a province or the minister of justice of a territory",
        "statement": (
            "For the purposes of paragraphs 742.3(2)(a.1) and (a.2) and subject to the regulations, the "
            "Attorney General of a province or the minister of justice of a territory must, with respect "
            "to that province or territory: (a) designate persons or classes of persons who may take "
            "samples; (b) designate places or classes of places where samples are to be taken; (c) specify "
            "the manner of taking samples; (d) specify the manner of analyzing samples; (e) specify the "
            "manner of storing, handling, and destroying samples; (f) specify the manner of protecting and "
            "destroying records of analysis results; (g) designate persons or classes of persons who may "
            "destroy samples; and (h) designate persons or classes of persons who may destroy records of "
            "analysis results."
        ),
        "conditions": [
            "Applies for the purposes of paragraphs 742.3(2)(a.1) and (a.2) with respect to the province or territory."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "applicable regulations under Criminal Code subsection 742.3(10)",
                "words": "subject to the regulations",
                "note": "Provincial/territorial designations and specifications under s. 742.3(6) are subject to Governor in Council regulations under s. 742.3(10)."
            }
        ],
        "quote": "For the purposes of paragraphs (2)(a.1) and (a.2) and subject to the regulations, the Attorney General of a province or the minister of justice of a territory shall",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-7",
        "provision": "742.3(7)",
        "section": "742.3",
        "kind": "power",
        "actor": "the Attorney General of a province or the minister of justice of a territory",
        "statement": (
            "For the purpose of paragraph 742.3(2)(a.1) and subject to the regulations, the Attorney "
            "General of a province or the minister of justice of a territory may, with respect to that "
            "province or territory, designate persons or classes of persons to make a demand for a sample "
            "of a bodily substance."
        ),
        "conditions": [
            "Applies for the purpose of paragraph 742.3(2)(a.1) with respect to the province or territory."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "applicable regulations under Criminal Code subsection 742.3(10)",
                "words": "subject to the regulations",
                "note": "Discretionary demand-maker designations under s. 742.3(7) are subject to Governor in Council regulations under s. 742.3(10)."
            }
        ],
        "quote": "may, with respect to the province or territory, designate persons or classes of persons to make a demand for a sample of a bodily substance",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-8",
        "provision": "742.3(8)",
        "section": "742.3",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "Samples of bodily substances referred to in paragraphs 742.3(2)(a.1) and (a.2) may not be "
            "taken, analyzed, stored, handled, or destroyed, and records of the results of the analysis "
            "of those samples may not be protected or destroyed, except in accordance with the designations "
            "and specifications made under subsection 742.3(6)."
        ),
        "conditions": [
            "The sample is one referred to in paragraph 742.3(2)(a.1) or (a.2), or the record contains its analysis results.",
            "The action is outside the designations and specifications made under subsection 742.3(6)."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "the handling and records prohibitions for the samples and analysis results",
                "words": "except in accordance with the designations and specifications made under subsection (6)",
                "note": "Handling of bodily substance samples and analysis result records must conform to s. 742.3(6) designations and specifications."
            }
        ],
        "quote": "may not be taken, analyzed, stored, handled or destroyed, and the records of the results of the analysis of the samples may not be protected or destroyed, except in accordance with the designations and specifications made under subsection (6)",
        "defLinks": [],
    },
    {
        "id": "CC-742.3-9",
        "provision": "742.3(9)",
        "section": "742.3",
        "kind": "duty",
        "actor": "the Attorney General of a province or the minister of justice of a territory, or an authorized person",
        "statement": (
            "The Attorney General of a province or the minister of justice of a territory, or a person "
            "authorized by either of them, must cause all samples of bodily substances provided under a "
            "conditional sentence order to be destroyed within the periods prescribed by regulation, "
            "unless the samples are reasonably expected to be used as evidence in proceedings under "
            "section 742.6. For samples provided under paragraph (2)(a.1) or (a.2), section 15 of "
            "SOR/2014-304 prescribes destruction within one year after the day the sample is provided."
        ),
        "conditions": [
            "A sample of a bodily substance has been provided under a conditional sentence order.",
            "The sample is not reasonably expected to be used as evidence in proceedings under section 742.6."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "the duty to destroy the sample within the period prescribed by regulation",
                "words": "unless the samples are reasonably expected to be used as evidence in proceedings under section 742.6",
                "note": "The reasonable expectation is of evidentiary use in a section 742.6 proceeding.",
            },
        ],
        "quote": "shall cause all samples of bodily substances provided under a conditional sentence order to be destroyed within the periods prescribed by regulation, unless the samples are reasonably expected to be used as evidence in proceedings under section 742.6",
        "defLinks": ["CC-2-AG", "CC-2-PERSON"],
    },
    {
        "id": "CC-742.3-10",
        "provision": "742.3(10)",
        "section": "742.3",
        "kind": "power",
        "actor": "the Governor in Council",
        "statement": (
            "The Governor in Council may make regulations: (a) prescribing bodily substances for the "
            "purposes of paragraphs 742.3(2)(a.1) and (a.2); (b) respecting the designations and "
            "specifications referred to in subsections 742.3(6) and (7); (c) prescribing the periods "
            "within which samples of bodily substances are to be destroyed under subsection 742.3(9); "
            "and (d) respecting any other matters relating to the samples of bodily substances."
        ),
        "conditions": [],
        "amounts": [],
        "overrides": [],
        "quote": "The Governor in Council may make regulations",
        "defLinks": [],
    },
    {
        "id": "CC-742.31-1",
        "provision": "742.31(1)",
        "section": "742.31",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "No person may use a bodily substance provided under a conditional sentence order except for "
            "the purpose of determining whether an offender is complying with a condition of the order "
            "that they abstain from the consumption of drugs, alcohol, or any other intoxicating substance."
        ),
        "conditions": [
            "A bodily substance was provided under a conditional sentence order.",
            "The use is for a purpose other than checking compliance with that order's abstention condition."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "the prohibition on using the bodily substance itself",
                "words": "except for the purpose of determining whether an offender is complying with a condition of the order that they abstain from the consumption of drugs, alcohol or any other intoxicating substance",
                "note": "This purpose is confined to checking compliance with the same order’s abstention condition; subsection (3) concerns results.",
            },
        ],
        "quote": "No person shall use a bodily substance provided under a conditional sentence order except for the purpose of determining whether an offender is complying with a condition of the order",
        "defLinks": ["CC-2-PERSON"],
    },
    {
        "id": "CC-742.31-2",
        "provision": "742.31(2)",
        "section": "742.31",
        "kind": "prohibition",
        "actor": "any person",
        "statement": (
            "Subject to subsection 742.31(3), no person may use, disclose, or allow the disclosure of "
            "the results of the analysis of a bodily substance provided under a conditional sentence order."
        ),
        "conditions": [
            "The results are from the analysis of a bodily substance provided under a conditional sentence order."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "subjectTo",
                "target": "742.31(3)",
                "words": "Subject to subsection (3)",
                "note": "Prohibition on use or disclosure of analysis results is subject to the statutory exceptions in s. 742.31(3)."
            }
        ],
        "quote": "Subject to subsection (3), no person shall use, disclose or allow the disclosure of the results of the analysis of a bodily substance provided under a conditional sentence order.",
        "defLinks": ["CC-2-PERSON"],
    },
    {
        "id": "CC-742.31-3",
        "provision": "742.31(3)",
        "section": "742.31",
        "kind": "permission",
        "actor": "a person disclosing or using analysis results for a permitted purpose",
        "statement": (
            "The results of the analysis of a bodily substance provided under a conditional sentence order "
            "may be disclosed to the offender to whom they relate, and may also be used or disclosed in "
            "the course of proceedings under section 742.6 or, if the results are made anonymous, for "
            "statistical or other research purposes."
        ),
        "conditions": [
            "The results are from analyzing a bodily substance provided under a conditional sentence order.",
            "Disclosure is to the offender to whom the results relate, or use/disclosure is in the course of proceedings under section 742.6, or the results are made anonymous and used/disclosed for statistical or other research purposes."
        ],
        "amounts": [],
        "overrides": [
            {
                "kind": "exception",
                "target": "742.31(2)",
                "words": "may be disclosed to the offender to whom they relate",
                "note": "Disclosure to the offender concerned is separate from the proceeding and anonymized research permissions."
            },
            {
                "kind": "exception",
                "target": "742.31(2)",
                "words": "may also be used or disclosed in the course of proceedings under section 742.6",
                "note": "The proceeding-based permission does not carry the separate anonymity requirement."
            },
            {
                "kind": "exception",
                "target": "742.31(2)",
                "words": "if the results are made anonymous, for statistical or other research purposes",
                "note": "Anonymization conditions the statistical or other research permission."
            }
        ],
        "quote": "The results of the analysis of a bodily substance provided under a conditional sentence order may be disclosed to the offender to whom they relate, and may also be used or disclosed in the course of proceedings under section 742.6 or, if the results are made anonymous, for statistical or other research purposes.",
        "defLinks": [],
    },
    {
        "id": "CC-742.31-4",
        "provision": "742.31(4)",
        "section": "742.31",
        "kind": "penalty",
        "actor": "every person who contravenes subsection 742.31(1) or (2)",
        "statement": (
            "Every person who contravenes subsection 742.31(1) or (2) is guilty of an offence punishable "
            "on summary conviction."
        ),
        "conditions": [
            "The person contravenes subsection 742.31(1) or subsection 742.31(2)."
        ],
        "amounts": [],
        "overrides": [],
        "quote": "Every person who contravenes subsection (1) or (2) is guilty of an offence punishable on summary conviction.",
        "defLinks": ["CC-2-PERSON"],
    },
]


def source_sections(path, digest, pit_date, current_date, labels):
    raw = (SOURCE / path).read_bytes()
    root = ElementTree.fromstring(raw)
    if sha256(raw).hexdigest() != digest or (
        root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")
    ) != (pit_date, current_date):
        raise ValueError(f"Unrecognized source version for {path}")
    sections = {
        node.findtext("Label"): node
        for node in root.findall("Body/Section")
        if node.findtext("Label") in labels
    }
    if set(sections) != set(labels):
        raise ValueError(f"Incomplete source section inventory for {path}")
    return sections


def body_text(node):
    # Exclude display headings and amendment history from anchor checks.
    text = []
    for child in node:
        if child.tag in {"Text", "Continued", "ContinuedSectionSubsection"}:
            text.append("".join(child.itertext()))
        elif child.tag in {"Paragraph", "Subparagraph", "Clause", "Subclause"}:
            text.append(body_text(child))
    return norm(" ".join(text))


def check_sources():
    en, fr = [source_sections(*record, SECTION_LABELS) for record in SOURCE_RECORDS[:2]]
    for record in SOURCE_RECORDS[2:]:
        sections = source_sections(*record, REGULATORY_SECTIONS)
        if any(s.get(LIMS + "inforce-start-date") != "2015-03-31" for s in sections.values()):
            raise ValueError(f"Unexpected regulatory interval for {record[0]}")
    for language in (en, fr):
        markers = {
            node.findtext("Label")
            for node in language["742.3"].findall("Subsection")
            if node.find("Text/Repealed") is not None
        }
        if markers != REPEALED:
            raise ValueError(f"Unexpected 742.3 repeal inventory: {markers}")
    for rule in RULES:
        label = rule["section"]
        components = re.findall(r"\(([^()]+)\)", rule["provision"][len(label):])
        scoped = [en[label], fr[label]]
        for component in components:
            scoped = [find_labelled(node, component) for node in scoped]
            if any(node is None for node in scoped):
                raise ValueError(f"Missing paired designation for {rule['id']}")
        en_body, fr_body = (body_text(node) for node in scoped)
        if norm(rule["quote"]) not in en_body or not fr_body:
            raise ValueError(f"Unverified paired operative source for {rule['id']}")
        if set(rule["defLinks"]) - DEFINITION_REFS.keys():
            raise ValueError(f"Unresolved definition for {rule['id']}")
        for edge in rule["overrides"]:
            if norm(edge["words"]) not in en_body:
                raise ValueError(f"Nonoperative override words for {rule['id']}: {edge['words']}")
            edge["targetEncoded"] = any(
                other is not rule and other["provision"] == edge["target"] for other in RULES
            )


def lean_name(rule_id: str) -> str:
    return "rule_" + rule_id.replace("-", "_").replace(".", "p")


def lean_str(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def lean_str_list(items: list[str]) -> str:
    if not items:
        return "[]"
    return "[" + ", ".join(lean_str(x) for x in items) + "]"


def lean_amounts(items: list[list]) -> str:
    if not items:
        return "[]"
    return "[" + ", ".join(f"({lean_str(k)}, ⟨{numerator}, {denominator}⟩)" for k, numerator, denominator in items) + "]"


def lean_overrides(items: list[dict]) -> str:
    if not items:
        return "[]"
    parts = []
    for ov in items:
        parts.append(
            "{ "
            f"kind := .{ov['kind']}, "
            f"target := {lean_str(ov['target'])}, "
            f"targetEncoded := {'true' if ov['targetEncoded'] else 'false'}, "
            f"words := {lean_str(ov['words'])}, "
            f"note := {lean_str(ov['note'])} "
            "}"
        )
    return "[" + ", ".join(parts) + "]"


def build_lean() -> str:
    lines = [
        "-- Generated by tools/rules_cc-conditional-sentence-conditions.py. Do not edit by hand.",
        "-- Criminal Code Part XXIII, ss. 742.3 and 742.31. Claim #1488 (Ref #1451, Ref #975), statement hash stmt-eaea42af.",
        "import CaLaw.Rules",
        *[f"import CaLaw.Rules.{provider}" for provider in dict.fromkeys(
            ref.split(".")[0] for ref in DEFINITION_REFS.values()
        )],
        "",
        "set_option maxRecDepth 16384",
        "",
        "namespace CaLaw.Rules.CcConditionalSentenceConditions",
        "open CaLaw.Rules",
        "",
    ]

    rule_names = []
    for r in RULES:
        name = lean_name(r["id"])
        rule_names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        lines.append(f"    conditions := {lean_str_list(r['conditions'])},")
        lines.append(f"    amounts := {lean_amounts(r['amounts'])},")
        lines.append(f"    overrides := {lean_overrides(r['overrides'])},")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        lines.append(f"    defLinks := {lean_str_list(r['defLinks'])} }}")
        lines.append("")

    lines.append(f"def sectionLabels : List String := {lean_str_list(SECTION_LABELS)}")
    lines.append("def definitionIds : List String := [" + ", ".join(DEFINITION_REFS.values()) + "]")
    lines.append(f"def rules : List Rule := [{', '.join(rule_names)}]")
    lines.append("")
    lines.append("theorem ids_unique : idsUnique rules = true := by decide")
    lines.append("theorem sections_exist : sectionsExist sectionLabels rules = true := by decide")
    lines.append("theorem provisions_match_sections : provisionsMatchSections rules = true := by decide")
    lines.append("theorem quotes_present : quotesPresent rules = true := by decide")
    lines.append("theorem overrides_resolve : overridesResolve rules = true := by decide")
    lines.append("theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide")
    lines.append("")
    lines.append("theorem court_obligations_failure_preserves_validity :")
    lines.append('  edgeExists rules "CC-742.3-4" "validity of the conditional sentence order despite non-compliance with subsection 742.3(3)" .forGreaterCertainty = true := by decide')
    lines.append("")
    lines.append("theorem analysis_results_prohibition_and_exception_paired :")
    lines.append('  edgeExists rules "CC-742.31-2" "742.31(3)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.31-3" "742.31(2)" .exception = true := by decide')
    lines.append("")
    lines.append("theorem sample_handling_subject_to_designations_and_regulations :")
    lines.append('  edgeExists rules "CC-742.3-6" "applicable regulations under Criminal Code subsection 742.3(10)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.3-7" "applicable regulations under Criminal Code subsection 742.3(10)" .subjectTo = true ∧')
    lines.append('  edgeExists rules "CC-742.3-8" "the handling and records prohibitions for the samples and analysis results" .exception = true := by decide')
    lines.append("")
    lines.append("theorem residual_conditions_subject_to_738_2 :")
    lines.append('  edgeExists rules "CC-742.3-2-f" "regulations made under Criminal Code subsection 738(2)" .subjectTo = true := by decide')
    lines.append("")
    lines.append("end CaLaw.Rules.CcConditionalSentenceConditions")
    lines.append("")
    return "\n".join(lines)


def main() -> None:
    check_sources()
    LEAN_OUT.write_text(build_lean(), encoding="utf-8", newline="\n")
    JSON_OUT.parent.mkdir(parents=True, exist_ok=True)
    JSON_OUT.write_text(
        json.dumps([{**r, "formula": None} for r in RULES], indent=2, ensure_ascii=False)
        + "\n",
        encoding="utf-8",
        newline="\n",
    )
    print(f"Wrote {LEAN_OUT} ({len(RULES)} rules) and {JSON_OUT}")


if __name__ == "__main__":
    main()

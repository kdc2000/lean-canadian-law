#!/usr/bin/env python3
"""Check and render Criminal Code Part XXIII ss. 745–745.52."""

from pathlib import Path
from xml.etree import ElementTree as ET
import json
import re

from accounting import find_labelled, packet_element

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-parole-ineligibility-orders"
MODULE = "ParoleIneligibilityOrders"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("745", "745.01", "745.1", "745.2", "745.21", "745.3", "745.4", "745.5", "745.51", "745.52")
CLAIM = 1604
STATEMENT_HASH = "stmt-ac0610ae"
EN_SHA256 = "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"
FR_SHA256 = "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"
LEAN = ROOT / "CaLaw/Rules/ParoleIneligibilityOrders.lean"
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"

# The only in-scope definition provider is the pilot's indictable-offence term.
DEFINITION_PROVIDERS = {"CC-2-IND": '"CC-2-IND"'}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), def_links=(), overrides=()):
    flat = provision.replace(".", "-").replace("(", "-").replace(")", "")
    return {"id": "CC-" + flat + suffix, "provision": provision,
            "section": provision.split("(")[0], "kind": kind, "actor": actor,
            "statement": statement, "conditions": [conditions] if isinstance(conditions, str) else list(conditions), "overrides": list(overrides),
            "quote": quote, "defLinks": list(def_links), "amounts": [], "formula": None}


DATA = [
    rule("745", "applicationGate", "the sentencing court",
         "Subject to section 745.1, section 745 sets in paragraphs (a) to (d) the parole-eligibility consequence of a life sentence. The French chapeau frames parole eligibility as conditional on serving the applicable period, while English directs the sentence to be pronounced.",
         "Subject to section 745.1, the sentence to be pronounced against a person who is to be sentenced to imprisonment for life shall be",
         conditions=("The person is to be sentenced to imprisonment for life.",),
         overrides=(edge("subjectTo", "745.1", "Subject to section 745.1", "The under-18 life-sentence periods in section 745.1 govern within their scope."),)),
    rule("745(a)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for high treason or first-degree murder must serve 25 years before becoming eligible for parole.",
         "in respect of a person who has been convicted of high treason or first degree murder",
         conditions=("The person is sentenced to imprisonment for life.", "The conviction is for high treason or first-degree murder.")),
    rule("745(b)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for second-degree murder, with a prior conviction for culpable homicide that is murder however described in the Act, must serve 25 years before parole eligibility. French refers to a prior conviction for causing death and culpable homicide equivalent to murder.",
         "where that person has previously been convicted of culpable homicide that is murder, however described in this Act",
         conditions=("The person is sentenced to imprisonment for life for second-degree murder.", "English: the person was previously convicted of culpable homicide that is murder, however described in the Act. French: the person was previously convicted of causing death and culpable homicide equivalent to murder.")),
    rule("745(b.1)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for second-degree murder, with a prior conviction under section 4 or 6 of the Crimes Against Humanity and War Crimes Act, must serve 25 years before parole eligibility where the offence had as its basis an intentional killing, whether planned and deliberate or not in English, or an intentional murder, premeditated or not in French.",
         "an offence under section 4 or 6 of the Crimes Against Humanity and War Crimes Act that had as its basis an intentional killing, whether or not it was planned and deliberate, that that person be sentenced to imprisonment for life without eligibility for parole until the person has served twenty-five years of the sentence",
         conditions=("The person is sentenced to imprisonment for life for second-degree murder.", "The prior conviction is under section 4 or 6 of the Crimes Against Humanity and War Crimes Act. English: its basis is an intentional killing, whether planned and deliberate or not. French: its basis is an intentional murder, premeditated or not.")),
    rule("745(c)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for second-degree murder must serve at least 10 years before parole eligibility, or the greater period up to 25 years substituted by an order under section 745.4.",
         "in respect of a person who has been convicted of second degree murder",
         conditions=("The person is sentenced to imprisonment for life for second-degree murder.", "Absent a substitution under section 745.4, the person serves at least 10 years before parole eligibility.", "Any substituted period under section 745.4 must be greater than 10 and no more than 25 years.")),
    rule("745(c.1)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for manslaughter in a circumstance described in subsection 236(2)(a) to (d) must serve at least 10 years before parole eligibility, or the greater period up to 25 years substituted under paragraph 745.52(1)(a).",
         "in respect of a person who has been convicted of manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d)",
         conditions=("The person is sentenced to imprisonment for life for manslaughter in a circumstance described in subsection 236(2)(a) to (d).", "Any substituted period under paragraph 745.52(1)(a) must be greater than 10 and no more than 25 years.")),
    rule("745(d)", "penalty", "the sentencing court",
         "A person sentenced to life imprisonment for any other offence is sentenced with normal eligibility for parole. The French says the normal conditions apply, without expressly repeating the English phrase 'eligibility for parole'.",
         "in respect of a person who has been convicted of any other offence",
         conditions=("The person is sentenced to imprisonment for life.", "The offence is not within paragraphs 745(a) to (c.1).")),

    rule("745.01(1)", "duty", "the judge who presided at the offender's trial",
         "Except where subsection 745.6(2) applies, at sentencing under paragraph 745(a), (b), or (c), the trial judge must state for the record the prescribed declaration: the offence and guilty finding, life sentence, date parole eligibility begins, the possibility of applying under section 745.6 after at least 15 years for a reduction, and the possibility of applying for parole under the Corrections and Conditional Release Act at the end of a reduced period.",
         "at the time of sentencing under paragraph 745(a), (b) or (c), the judge who presided at the trial of the offender shall state the following, for the record",
         conditions=("Sentencing is under paragraph 745(a), (b), or (c).", "Subsection 745.6(2) does not apply."),
         overrides=(edge("exception", "745.6(2)", "Except where subsection 745.6(2) applies", "The record duty is displaced in the case specified by subsection 745.6(2), which is outside this block."),)),
    rule("745.01(2)", "applicationGate", "the section 745.01(1) record duty",
         "The subsection (1) record duty does not apply if the offender was convicted of an offence committed on or after the day subsection (2) came into force.",
         "does not apply if the offender is convicted of an offence committed on or after the day on which this subsection comes into force",
         conditions=("The offender is convicted of the offence, and that offence was committed on or after the day subsection 745.01(2) came into force.",),
         overrides=(edge("exception", "745.01(1)", "does not apply", "This subsection excludes the record duty in subsection (1) for the specified offence-date class."),)),

    rule("745.1(a)", "penalty", "the sentencing judge",
         "For a life sentence for a listed conviction committed when the person was under 18, paragraph (a) sets parole ineligibility at a period from five to seven years specified by the trial judge if the person was under 16, or five years if no period is specified. French states five years, which the judge may increase to no more than seven.",
         "such period between five and seven years of the sentence as is specified by the judge presiding at the trial, or if no period is specified by the judge presiding at the trial, five years",
         conditions=("The person was under 18 when the offence was committed and is to be sentenced to life imprisonment.", "The conviction is for first-degree murder, second-degree murder, or qualifying manslaughter.", "For paragraph (a), the person was under 16 when the offence was committed.", "English: the judge specifies a period between five and seven years, or five years if none is specified.", "French: the period is five years, which the judge may increase to no more than seven.")),
    rule("745.1(b)", "penalty", "the sentencing court",
         "For a life sentence for first-degree murder committed when the person was 16 or 17, parole ineligibility is 10 years.",
         "ten years, in the case of a person convicted of first degree murder who was sixteen or seventeen years of age at the time of the commission of the offence",
         conditions=("The person was under 18 when the offence was committed and is to be sentenced to life imprisonment.", "The person was 16 or 17 when the offence was committed and was convicted of first-degree murder.")),
    rule("745.1(c)", "penalty", "the sentencing court",
         "For a life sentence for second-degree murder or qualifying manslaughter committed when the person was 16 or 17, parole ineligibility is seven years.",
         "seven years, in the case of a person who was convicted of second degree murder or of manslaughter",
         conditions=("The person was under 18 when the offence was committed and is to be sentenced to life imprisonment.", "The person was 16 or 17 when the offence was committed and was convicted of second-degree murder or qualifying manslaughter.")),

    rule("745.2", "duty", "the judge presiding at the trial",
         "Subject to section 745.3, where a jury finds an accused guilty of second-degree murder, the judge must ask before discharging it whether the jury recommends the years to serve before parole eligibility. The judge considers a recommendation when deciding whether to substitute for 10 years a period greater than 10 and no more than 25 years. French describes the normal 10-year period and an increase to no more than 25 years.",
         "where a jury finds an accused guilty of second degree murder, the judge presiding at the trial shall, before discharging the jury, put to them the following question",
         conditions=("The jury finds the accused guilty of second-degree murder.",),
         overrides=(edge("subjectTo", "745.3", "Subject to section 745.3", "Section 745.3 supplies the under-16 route."),)),
    rule("745.2", "permission", "the jury",
         "The jury need not recommend a period. Any recommendation is considered by the judge when deciding whether to substitute for 10 years a period greater than 10 and no more than 25 years; French says the period may be increased to no more than 25 years.",
         "You are not required to make any recommendation but if you do, your recommendation will be considered by me",
         suffix="-rec", conditions=("The jury has been asked the question under section 745.2.",)),

    rule("745.21(1)", "duty", "the judge presiding at the trial",
         "Where a jury finds an accused guilty of murder and the accused has previously been convicted of murder, the judge must ask before discharging the jury whether it recommends that the current parole-ineligibility period be served consecutively to the period imposed for the previous murder. The judge considers any recommendation in making the determination. French describes the accused as already found guilty of another murder.",
         "Where a jury finds an accused guilty of murder and that accused has previously been convicted of murder",
         conditions=("The jury finds the accused guilty of murder.", "The accused was previously convicted of murder.")),
    rule("745.21(2)", "applicationGate", "the section 745.21(1) recommendation procedure",
         "Subsection (1) applies to the named murder convictions and sentences when the murders meet the commencement boundary. English refers to a day after this section came into force; French refers to no earlier than the day after this subsection came into force.",
         "applies to an offender who is convicted of murders committed on a day after the day on which this section comes into force",
         conditions=("English: the murders were committed on a day after the day section 745.21 came into force. French: they were committed no earlier than the day after subsection 745.21(2) came into force.", "The offender is convicted of those murders and sentenced under the Criminal Code, National Defence Act, or Crimes Against Humanity and War Crimes Act.")),

    rule("745.3", "duty", "the judge presiding at the trial",
         "Where a jury finds an accused guilty of first- or second-degree murder and the accused was under 16 when the offence was committed, the judge must ask before discharging it whether the jury recommends the period to serve before parole. The judge considers any recommendation in fixing the period from five to seven years.",
         "Where a jury finds an accused guilty of first degree murder or second degree murder and the accused was under the age of sixteen at the time of the commission of the offence",
         conditions=("The jury finds the accused guilty of first- or second-degree murder.", "The accused was under 16 when the offence was committed.")),
    rule("745.3", "permission", "the jury",
         "The jury need not recommend a period. Any recommendation is considered by the judge when fixing the period to serve before parole eligibility from five to seven years; French specifies no less than five and no more than seven years.",
         "You are not required to make any recommendation but if you do, your recommendation will be considered by me",
         suffix="-rec", conditions=("The jury has been asked the question under section 745.3.",)),

    rule("745.4", "power", "the trial judge or, if unavailable, a judge of the same court",
         "At sentencing under section 745 for second-degree murder, the judge may by order substitute for 10 years a period greater than 10 and no more than 25 years without parole eligibility, as the judge considers fit, after considering the offender's character, the nature and circumstances of the offence, and any section 745.2 recommendation.",
         "may, having regard to the character of the offender, the nature of the offence and the circumstances surrounding its commission",
         conditions=("Sentencing is under section 745 for second-degree murder.", "The judge considers the listed factors and any section 745.2 recommendation.", "The substituted period is more than 10 and no more than 25 years."),
         overrides=(edge("subjectTo", "745.5", "Subject to section 745.5", "The under-16 rule in section 745.5 governs within its scope."),)),
    rule("745.5", "power", "the trial judge or, if unavailable, a judge of the same court",
         "At sentencing under section 745.1 for a person convicted of first- or second-degree murder while under 16, the judge may order a parole-ineligibility period from five to seven years, considering age, character, the offence and its circumstances, and any section 745.3 recommendation.",
         "may, having regard to the age and character of the offender, the nature of the offence and the circumstances surrounding its commission",
         conditions=("Sentencing is under section 745.1 for first- or second-degree murder.", "The offender was under 16 when the offence was committed.", "The period is from five to seven years.", "The judge considers age and character, the nature and circumstances of the offence, and any section 745.3 recommendation; the period is fixed as the judge considers fit.")),

    rule("745.51(1)", "power", "the trial judge or, if unable, any judge of the same court (historical statutory text)",
         "As enacted, at sentencing under section 745 for a person convicted of murder who has already been convicted of one or more other murders, the trial judge or, if unable, any judge of the same court could by order decide that the periods of parole ineligibility be served consecutively, considering the offender's character, the offence and its circumstances, and any section 745.21 recommendation. This rule records the printed statutory text only; current legal status is an external legal-status question and is not derived from this provision.",
         "decide that the periods without eligibility for parole for each murder conviction are to be served consecutively",
         conditions=("Historical statutory text only.", "Sentencing is under section 745.", "The offender is convicted of murder and has already been convicted of one or more other murders.", "The judge considers the offender's character, the nature of the offence and its circumstances, and any section 745.21 recommendation.", "The current legal status of section 745.51 is not determined from the provision text.")),
    rule("745.51(2)", "duty", "the trial judge or, if unable, any judge of the same court (historical statutory text)",
         "As enacted, subsection 745.51(2) required reasons for a decision to make or not make a subsection (1) order. This rule records the printed statutory text only; current legal status is an external legal-status question and is not derived from this provision.",
         "shall give, either orally or in writing, reasons for the decision to make or not to make an order under subsection (1)",
         conditions=("Historical statutory text only.", "The judge has decided whether to make an order under subsection 745.51(1).", "The current legal status of section 745.51 is not determined from the provision text.")),
    rule("745.51(3)", "applicationGate", "the historical subsections 745.51(1) and (2)",
         "As enacted, subsections (1) and (2) applied to an offender convicted of murders committed on a day after the day section 745.51 came into force and sentenced under the Criminal Code, National Defence Act, or Crimes Against Humanity and War Crimes Act. This rule records the printed statutory text only; actual commencement and current legal status are external questions not determined from this provision.",
         "apply to an offender who is convicted of murders committed on a day after the day on which this section comes into force",
         conditions=("Historical statutory text only.", "The offender is convicted of murders committed on a day after the day section 745.51 came into force.", "The sentence is under the Criminal Code, National Defence Act, or Crimes Against Humanity and War Crimes Act.", "The actual commencement date and current legal status of section 745.51 are not determined from the provision text.")),

    rule("745.52(1)", "power", "the trial judge or, if unable, any judge of the same court",
         "At sentencing under paragraph 745(c.1) or 745.1(a) for qualifying manslaughter, the trial judge or, if unable, any judge of the same court may by order and as fit in the circumstances make either order in paragraph (a) or (b). The applicable order depends on the sentencing route; the judge must consider subsection (2)'s factors.",
         "At the time of sentencing under paragraph 745(c.1) or 745.1(a) of an offender who is convicted of manslaughter in the circumstances set out in any of paragraphs 236(2)(a) to (d)",
         conditions=("Sentencing is under paragraph 745(c.1) or 745.1(a).", "The conviction is for manslaughter in a circumstance in subsection 236(2)(a) to (d).", "The judge considers the factors in subsection (2), including age for a paragraph (1)(b) order.")),
    rule("745.52(1)(a)", "power", "the trial judge or, if unavailable, a judge of the same court",
         "For sentencing under paragraph 745(c.1), the judge may substitute a period greater than 10 and up to 25 years without parole eligibility for 10 years.",
         "substitute for 10 years a greater number of years, of up to 25",
         conditions=("The sentencing is under paragraph 745(c.1).", "The offender is convicted of manslaughter in a circumstance in subsection 236(2)(a) to (d).", "The substituted period is greater than 10 and no more than 25 years.")),
    rule("745.52(1)(b)", "power", "the trial judge or, if unavailable, a judge of the same court",
         "For sentencing under paragraph 745.1(a), the judge may set the parole-ineligibility period from five to seven years.",
         "decide the period of imprisonment the offender is to serve that is between five and seven years without eligibility for parole",
         conditions=("The sentencing is under paragraph 745.1(a).", "The offender is convicted of manslaughter in a circumstance in subsection 236(2)(a) to (d).", "The period is from five to seven years.")),
    rule("745.52(2)", "duty", "the sentencing judge",
         "When exercising the subsection (1) power, the judge must consider the offender's character, the nature of the offence, and the circumstances surrounding its commission; for a paragraph (1)(b) decision, the judge must also consider the offender's age.",
         "the judge shall have regard to the character of the offender, the nature of the offence and the circumstances surrounding its commission and, in respect of a decision under paragraph (1)(b), the age of the offender",
         conditions=("The judge is deciding whether and how to exercise subsection 745.52(1).", "For a decision under paragraph (1)(b), the judge also considers the offender's age.")),
]

GOLDEN = [
    ("first_degree_25_years", "CC-745-a", "penalty"),
    ("second_degree_default", "CC-745-c", "penalty"),
    ("young_offender_range", "CC-745-1-a", "penalty"),
    ("jury_recommendation_not_mandatory", "CC-745-2-rec", "permission"),
    ("multiple_murder_historical_power", "CC-745-51-1", "power"),
    ("manslaughter_special_power", "CC-745-52-1-a", "power"),
]

GOLDEN_CONDITIONS = [
    ("first_degree_gate", "CC-745-a", "The conviction is for high treason or first-degree murder."),
    ("second_degree_floor", "CC-745-c", "Absent a substitution under section 745.4, the person serves at least 10 years before parole eligibility."),
    ("young_offender_age_gate", "CC-745-1-a", "For paragraph (a), the person was under 16 when the offence was committed."),
    ("jury_recommendation_optional", "CC-745-2-rec", "The jury has been asked the question under section 745.2."),
    ("745_51_status_marked", "CC-745-51-1", "The current legal status of section 745.51 is not determined from the provision text."),
    ("manslaughter_gate", "CC-745-52-1", "The conviction is for manslaughter in a circumstance in subsection 236(2)(a) to (d)."),
]


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^A-Za-z0-9]+", "_", rule_id).strip("_").lower()


def main():
    if EN_SHA256 not in __import__("hashlib").sha256((SOURCE / "eng/acts/C-46.xml").read_bytes()).hexdigest():
        raise ValueError("English source hash mismatch")
    if FR_SHA256 not in __import__("hashlib").sha256((SOURCE / "fra/lois/C-46.xml").read_bytes()).hexdigest():
        raise ValueError("French source hash mismatch")
    sources = {}
    for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois")):
        root = ET.parse(SOURCE / folder / "C-46.xml").getroot()
        sections = {s.findtext("Label"): s for s in root.find("Body").findall("Section") if s.findtext("Label")}
        sources[lang] = (sections, {el: parent for parent in root.iter() for el in parent})
    if {r["section"] for r in DATA} != set(SCOPE) or len({r["id"] for r in DATA}) != len(DATA):
        raise ValueError("Duplicate IDs or incomplete scope")
    for r in DATA:
        for sections, _ in sources.values():
            sec = sections[r["section"]]
            for part in re.findall(r"\(([^()]*)\)", r["provision"][len(r["section"]):]):
                found = find_labelled(sec, part)
                if found is None:
                    found = find_labelled(sec, part + ")")
                sec = found
                if sec is None:
                    raise ValueError(f"Missing bilingual provision {r['provision']}")
        sections, parents = sources["en"]
        packet = packet_element(sections[r["section"]], parents, r)
        if packet is None or " ".join(r["quote"].split()) not in " ".join(" ".join(packet.itertext()).split()):
            raise ValueError(f"Quote not anchored in {r['provision']}: {r['quote']}")
        packet_text = " ".join(" ".join(packet.itertext()).split())
        for e in r["overrides"]:
            if " ".join(e["words"].split()) not in packet_text:
                raise ValueError(f"Override words not anchored in {r['provision']}: {e['words']}")
        if any(link not in DEFINITION_PROVIDERS for link in r["defLinks"]):
            raise ValueError(f"Unknown definition link in {r['id']}")

    out = ["-- Generated by tools/rules_cc-parole-ineligibility-orders.py.",
           f"-- Claim #{CLAIM}, statement hash {STATEMENT_HASH}; Criminal Code ss. 745–745.52.",
           "import CaLaw.Rules", "", "set_option maxRecDepth 16384", "",
           f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
           "def definitionIds : List String := [" + ", ".join(DEFINITION_PROVIDERS.values()) + "]", ""]
    for r in DATA:
        out += [f"def {lean_name(r['id'])} : Rule :=",
                f"  {{ id := {lean_str(r['id'])},", f"    provision := {lean_str(r['provision'])},",
                f"    sectionLabel := {lean_str(r['section'])},", f"    kind := .{r['kind']},",
                f"    actor := {lean_str(r['actor'])},", f"    statement := {lean_str(r['statement'])},",
                "    conditions := [" + ", ".join(map(lean_str, r["conditions"])) + "],",
                "    overrides := [" + ", ".join(
                    "{ kind := ." + e["kind"] + ", target := " + lean_str(e["target"])
                    + ", targetEncoded := " + ("true" if any(x["provision"] == e["target"] for x in DATA) else "false")
                    + ", words := " + lean_str(e["words"]) + ", note := " + lean_str(e["note"]) + " }"
                    for e in r["overrides"]) + "],", "    quote := " + lean_str(r["quote"]) + ",",
                "    defLinks := [" + ", ".join(map(lean_str, r["defLinks"])) + "] }", ""]
    out += ["def sectionLabels : List String := [" + ", ".join(map(lean_str, SCOPE)) + "]",
            "def rules : List Rule := [" + ", ".join(lean_name(r["id"]) for r in DATA) + "]", "",
            "theorem ids_unique : idsUnique rules = true := by decide",
            "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
            "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
            "theorem quotes_present : quotesPresent rules = true := by decide",
            "theorem overrides_resolve : overridesResolve rules = true := by decide",
            "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for label, rid, kind in GOLDEN:
        out.append(f"theorem golden_{label} : {lean_name(rid)}.kind = .{kind} := by decide")
    for label, rid, condition in GOLDEN_CONDITIONS:
        out.append(f"theorem golden_{label} : {lean_str(condition)} ∈ {lean_name(rid)}.conditions := by decide")
    out += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(out), encoding="utf-8")
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"C-46 {BLOCK}: {len(DATA)} rules; {sum(len(r['conditions']) for r in DATA)} prose conditions; {sum(len(r['overrides']) for r in DATA)} override edges; {len(GOLDEN) + len(GOLDEN_CONDITIONS)} golden theorems")
    print("all quote, override-words, bilingual section and scope checks pass")


if __name__ == "__main__":
    main()

#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 785–790, retained claim #1512.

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
BLOCK = "cc-summary-conviction-commencement"
MODULE = "CcSummaryConvictionCommencement"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("785", "786", "787", "788", "789", "790")
SOURCE_DATES = ("2018-12-18", "2003-01-01", "2019-09-19", "2003-01-01", "2003-01-01", "2003-01-01")
LIMS = "{http://justice.gc.ca/lims}"
PINNED_FILES = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
     "annual-statutes-lois-annuelles/en/2019/2019-c25_E.xml", "c49e501565b9d3e4f50efbc7c7a7cfc71d55217c57d8a67d3ccc78c77566395b",
     "annual-statutes-lois-annuelles/en/2022/2022-c17_E.xml", "f0f44b483463bb612942646bcd8f8067079fdf46e971deb8ff4453b24e4dc9e0", "FORM 2"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
     "annual-statutes-lois-annuelles/fr/2019/2019-c25_F.xml", "777bc90b3bd40abc05ce3c3f87703027833b212eaa27bc05048770635bd6746f",
     "annual-statutes-lois-annuelles/fr/2022/2022-c17_F.xml", "2e1269cc17937a7f4c05191e114d45c386a86d91ecad029ea3a827b421e530ab", "FORMULE 2"),
)
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"

PERSON = "CC-2-PERSON"
PROVINCIAL_COURT_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
ATTORNEY_GENERAL = "CC-2-AG"
INFORMANT = "CC-785-INFORMANT"
INFORMATION = "CC-785-INFORMATION"
ORDER = "CC-785-ORDER"
PROCEEDINGS = "CC-785-PROCEEDINGS"
PROSECUTOR = "CC-785-PROSECUTOR"
TRIAL = "CC-785-TRIAL"
COURT_DEF = "CC-785-SUMMARY-CONVICTION-COURT"
EXTERNAL_DEFINITIONS = {
    "cc-appeals-supreme-court": {PERSON, PROVINCIAL_COURT_JUDGE},
    "cc-foundations-general": {ATTORNEY_GENERAL},
}

def rule(provision, kind, actor, statement, quote, *, suffix="", conditions=(), overrides=(), definitions=(), amounts=()):
    return {
        "id": "CC-" + provision.replace("(", "-").replace(")", "") + suffix,
        "provision": provision,
        "section": provision.split("(")[0],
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


def term(suffix, statement, quote, *, definitions=()):
    return rule("785", "definition", "Part XXVII of the Criminal Code",
                statement, quote, suffix=suffix, definitions=definitions)


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


PART_CASE = "The proceeding is governed by Part XXVII."
NO_AGREEMENT = "The prosecutor and the defendant have not both agreed to depart from the filing limit."
CURRENT_TIME = "Proceedings are instituted more than 12 calendar months after the subject matter arose."
LEGACY_TIME = "Proceedings are instituted more than six calendar months after the subject matter arose."
LEGACY_OFFENCE = "The summary-conviction offence was committed before September 19, 2019."
OTHER_LAW = "Except where otherwise provided by law"
CONSENT_WORDS = "unless the prosecutor and the defendant so agree"
CAP = (("years in the ceiling before deducting one day", 2, 1), ("days to deduct from that ceiling", 1, 1))
MULTIPLE = "The information charges more than one offence or relates to more than one matter of complaint."
REPEAT = "A greater punishment for the offence may be imposed by reason of previous convictions."
TWO_OR_MORE = "Two or more justices have jurisdiction with respect to the proceeding."


DATA = [
    term("-CLERK-OF-APPEAL-COURT",
         "For Part XXVII, clerk of the appeal court includes a local clerk of the appeal court.",
         "includes a local clerk of the appeal court"),
    term("-INFORMANT", "For Part XXVII, the informant is the person who lays the information.",
         "means a person who lays an information", definitions=(PERSON, INFORMATION)),
    term("-INFORMATION",
         "For Part XXVII, information includes a count in an information and a complaint in respect of which a justice is authorized by an Act of Parliament or an enactment made under one to make an order.",
         "a complaint in respect of which a justice is authorized by an Act of Parliament",
         definitions=(ORDER,)),
    term("-ORDER", "For Part XXVII, order means any order, including one for the payment of money.",
         "means any order, including an order for the payment of money"),
    term("-PROCEEDINGS",
         "For Part XXVII, proceedings are either for offences declared punishable on summary conviction by an Act of Parliament or an enactment made under one, or proceedings in which a justice is authorized by such an Act or enactment to make an order.",
         "proceedings in respect of offences that are declared by an Act of Parliament",
         definitions=(ORDER,)),
    term("-PROSECUTOR",
         "For Part XXVII, prosecutor means the Attorney General or, when the Attorney General does not intervene, the informant. It includes counsel or an agent acting for either.",
         "includes counsel or an agent acting on behalf of either of them",
         definitions=(ATTORNEY_GENERAL, INFORMANT)),
    term("-SENTENCE",
         "For Part XXVII, sentence includes declarations under subsection 199(3); orders under subsections 109(1) or 110(1), section 320.24, subsection 730(1) or 737(2.1) or (3), or sections 738, 739, 742.1 or 742.3; dispositions under sections 731 or 732 or subsections 732.2(3) or (5), 742.4(3) or 742.6(9); and orders under subsection 16(1) of the Controlled Drugs and Substances Act or subsection 94(1) of the Cannabis Act.",
         "an order made under subsection 109(1) or 110(1), section 320.24",
         definitions=(ORDER,)),
    term("-SUMMARY-CONVICTION-COURT",
         "For Part XXVII a summary conviction court is a person with jurisdiction in the territorial division where the subject matter is alleged to have arisen. Within that territory, the governing enactment’s express grant determines the authorized person under paragraph (a), read with the separate paragraph (c) rule for a grant to two or more justices. Under (b), a justice or provincial court judge qualifies where the enactment does not expressly give jurisdiction to any person or class. Under (c), a provincial court judge qualifies where the enactment gives jurisdiction to two or more justices.",
         "has jurisdiction in the territorial division where the subject-matter of the proceedings is alleged to have arisen",
         definitions=(PERSON, PROVINCIAL_COURT_JUDGE, PROCEEDINGS)),
    term("-TRIAL", "For Part XXVII, trial includes the hearing of a complaint.",
         "includes the hearing of a complaint"),
    rule(
        "786(1)", "applicationGate", "Part XXVII of the Criminal Code",
        "Part XXVII applies to proceedings as defined for that Part, except where otherwise provided by law.",
        "this Part applies to proceedings as defined in this Part",
        conditions=("The matter falls within the section 785 proceedings definition.", "No applicable law otherwise provides."),
        overrides=(edge("exception", "the application of Part XXVII to the defined proceedings", OTHER_LAW),),
        definitions=(PROCEEDINGS,),
    ),
    rule(
        "786(2)", "prohibition", "any person instituting proceedings under Part XXVII",
        "The general limitation bars institution of proceedings more than 12 months after the subject matter arose, unless the prosecutor and the defendant agree. Section 360 of S.C. 2019, c. 25 preserves the six-month rule for the specified older offences.",
        "No proceedings shall be instituted more than 12 months after the time when the subject matter of the proceedings arose",
        conditions=(PART_CASE, "The proceedings are outside the legacy offence class preserved by section 360 of S.C. 2019, c. 25.", CURRENT_TIME, NO_AGREEMENT),
        overrides=(edge("exception", "the general 12-month filing limit", CONSENT_WORDS,
                        "Mutual agreement of the prosecutor and the defendant is the exception in this subsection."),),
        definitions=(PERSON, PROCEEDINGS, PROSECUTOR), amounts=(("general limit in calendar months", 12, 1),),
    ),
    rule(
        "786(2)", "prohibition", "any person instituting summary proceedings for a saved older offence",
        "By S.C. 2019, c. 25, s. 360, a proceeding for a summary-conviction offence committed before September 19, 2019 must not be instituted more than six months after its subject matter arose unless the prosecutor and the defendant agree. The transition turns on the offence date and the clock runs from the subject matter.",
        "no proceedings shall be instituted more than six months after the time when the subject matter of the proceedings arose",
        suffix="-LEGACY", conditions=(PART_CASE, LEGACY_OFFENCE, LEGACY_TIME, NO_AGREEMENT),
        overrides=(
            edge("exception", "786(2)", "For any offence punishable on summary conviction committed before the coming into force of section 315",
                 "S.C. 2019, c. 25, s. 360 displaces the current 12-month limit for this saved offence class. Section 315, commenced by s. 406, sets the transition date."),
            edge("exception", "the legacy six-month filing limit", CONSENT_WORDS),
        ),
        definitions=(PERSON, PROCEEDINGS, PROSECUTOR), amounts=(("legacy limit in calendar months", 6, 1),),
    ),
    rule(
        "787(1)", "penalty", "every person convicted of an offence punishable on summary conviction",
        "Unless law otherwise provides, a person convicted of a summary-conviction offence is liable to a fine up to $5,000, imprisonment up to two years less one day, or both. This is the penalty in the pinned text. The statutory version and any lesser-punishment right under Charter s. 11(i) must be assessed for an offence crossing the amendment date.",
        "a fine of not more than $5,000 or to a term of imprisonment of not more than two years less a day, or to both",
        conditions=("The person is convicted of an offence punishable on summary conviction.", "No applicable law otherwise provides the punishment."),
        overrides=(edge("exception", "the general summary penalty under subsection 787(1)", "Unless otherwise provided by law"),),
        definitions=(PERSON,), amounts=(("maximum fine in dollars", 5000, 1), *CAP),
    ),
    rule(
        "787(2)", "power", "the court dealing with a legally authorized fine or monetary order",
        "Where a fine or payment order is authorized by law and the law does not provide for imprisonment upon default in payment of the fine or compliance with the order, as applicable, the court may order that the defendant be imprisoned in the event of the corresponding default. The term must not exceed two years less one day under the pinned text. Historical default imprisonment and case-specific restrictions remain reserved.",
        "the court may order that in default of payment of the fine or compliance with the order",
        conditions=("The law authorizes imposing the fine or making the order for payment.",
                    "The law does not provide for imprisonment upon the corresponding default."),
        definitions=(ORDER,), amounts=CAP,
    ),
    rule(
        "788(1)", "duty", "the informant commencing Part XXVII proceedings",
        "Proceedings under Part XXVII commence by laying an information in Form 2. The form identifies the territorial division, informant and offence and calls for a sworn and signed information. An informant without personal knowledge states their belief on reasonable grounds. The birthdate note is permissive. Section 789 supplies the separate information formalities.",
        "shall be commenced by laying an information in Form 2",
        conditions=(PART_CASE,), definitions=(INFORMATION, INFORMANT, PROCEEDINGS),
    ),
    *[
        rule(
            f"788(2)({clause})", "power", "one justice before trial",
            f"Despite any other law requiring an information to be laid before or tried by two or more justices, one justice acting before trial may {action}.",
            quote, conditions=(PART_CASE,),
            definitions=links,
            overrides=(edge("notwithstanding", "a law requiring an information to be laid before or tried by two or more justices",
                            "Notwithstanding any other law that requires an information to be laid before or to be tried by two or more justices",
                            "This is preliminary authority and does not displace the joint trial rule in subsection 790(2)." if clause == "a" else ""),),
        )
        for clause, action, quote, links in (
            ("a", "receive the information", "receive the information", (INFORMATION, PROCEEDINGS, TRIAL)),
            ("b", "issue a summons or warrant with respect to the information", "issue a summons or warrant with respect to the information", (INFORMATION, PROCEEDINGS, TRIAL)),
            ("c", "do all other things preliminary to the trial", "do all other things preliminary to the trial", (PROCEEDINGS, TRIAL)),
        )
    ],
    rule(
        "789(1)(a)", "duty", "the informant laying the information",
        "For proceedings subject to Part XXVII, the information must be in writing and under oath.",
        "shall be in writing and under oath",
        conditions=(PART_CASE,), definitions=(INFORMANT, INFORMATION, PROCEEDINGS),
    ),
    rule(
        "789(1)(b)", "permission", "the informant laying the information",
        "One information in Part XXVII proceedings may charge more than one offence or relate to more than one matter of complaint. Each must be stated in a separate count when the information contains multiple offences or multiple matters of complaint.",
        "may charge more than one offence or relate to more than one matter of complaint",
        suffix="-MULTIPLE", conditions=(PART_CASE,),
        definitions=(INFORMANT, INFORMATION, PROCEEDINGS),
    ),
    rule(
        "789(1)(b)", "duty", "the informant laying multiple offences or matters of complaint",
        "When a Part XXVII information charges multiple offences or relates to multiple matters of complaint, each offence or matter, as applicable, must be stated in a separate count.",
        "shall be set out in a separate count",
        suffix="-COUNTS", conditions=(PART_CASE, MULTIPLE), definitions=(INFORMANT, INFORMATION, PROCEEDINGS),
    ),
    rule(
        "789(2)", "prohibition", "the informant laying the information",
        "An information for an offence for which a greater punishment may be imposed by reason of previous convictions must not refer to previous convictions.",
        "No information in respect of an offence for which, by reason of previous convictions, a greater punishment may be imposed",
        conditions=(PART_CASE, REPEAT), definitions=(INFORMANT, INFORMATION, PROCEEDINGS),
    ),
    rule(
        "790(1)", "saving", "a justice before whom proceedings commence or who issues process",
        "Starting the proceedings before a justice, or that justice issuing process before or after the trial, does not by itself require that justice to be the justice, or one of the justices, before whom the trial is held.",
        "Nothing in this Act or any other law shall be deemed to require",
        conditions=("The justice is the justice before whom proceedings commence or who issues process before or after the trial.",),
        overrides=(edge("forGreaterCertainty", "a purported requirement that the justice who starts the proceedings or issues process also act at the trial",
                        "Nothing in this Act or any other law shall be deemed to require",
                        "The provision rules out an inferred identity requirement from the specified procedural role."),),
        definitions=(PROCEEDINGS, TRIAL),
    ),
    rule(
        "790(2)", "duty", "the two or more justices having jurisdiction",
        "When two or more justices have jurisdiction with respect to the proceeding, they must be present and act together at the trial.",
        "they shall be present and act together at the trial",
        suffix="-TRIAL", conditions=(TWO_OR_MORE,), definitions=(PROCEEDINGS, TRIAL),
    ),
    rule(
        "790(2)", "power", "one justice after a trial in proceedings with joint jurisdiction",
        "After a trial in proceedings in which two or more justices have jurisdiction, one justice may perform any act required or authorized in connection with the proceedings.",
        "one justice may thereafter do anything that is required or is authorized",
        suffix="-AFTER", conditions=(TWO_OR_MORE, "The trial has taken place."), definitions=(PROCEEDINGS, TRIAL),
    ),
]


COMBINATIONS = (
    ("CC-786-2-LEGACY", "786(2)", "exception"),
    ("CC-788-2-a", "a law requiring an information to be laid before or tried by two or more justices", "notwithstanding"),
    ("CC-790-1", "a purported requirement that the justice who starts the proceedings or issues process also act at the trial", "forGreaterCertainty"),
)
GOLDEN_KINDS = (
    ("form_two_duty", "CC-788-1", "duty"),
    ("multiple_matters_permitted", "CC-789-1-b-MULTIPLE", "permission"),
    ("separate_counts_required", "CC-789-1-b-COUNTS", "duty"),
    ("joint_trial_duty", "CC-790-2-TRIAL", "duty"),
    ("one_justice_after_trial", "CC-790-2-AFTER", "power"),
)
GOLDEN_CONDITIONS = (
    ("older_offence_selects_legacy_branch", "CC-786-2-LEGACY", LEGACY_OFFENCE),
    ("legacy_clock_runs_from_subject_matter", "CC-786-2-LEGACY", LEGACY_TIME),
    ("both_sides_agree_to_disapply_general_limit", "CC-786-2", NO_AGREEMENT),
    ("prior_convictions_trigger_information_bar", "CC-789-2", REPEAT),
)
GOLDEN_AMOUNTS = (
    ("general_limit", "CC-786-2", ("general limit in calendar months", 12, 1)),
    ("legacy_limit", "CC-786-2-LEGACY", ("legacy limit in calendar months", 6, 1)),
    ("default_fine_ceiling", "CC-787-1", ("maximum fine in dollars", 5000, 1)),
    ("general_imprisonment_day_deduction", "CC-787-1", CAP[1]),
    ("default_imprisonment_day_deduction", "CC-787-2", CAP[1]),
)


def pinned_xml(path, digest):
    raw = (SOURCE / path).read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Incorrect pin for {path}")
    return ET.fromstring(raw)


def text(node):
    """Extract statutory text without marginal notes or editorial history."""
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
    for code_path, code_digest, old_path, old_digest, new_path, new_digest, form_label in PINNED_FILES:
        root = pinned_xml(code_path, code_digest)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Incorrect consolidation dates for {code_path}")
        sections = {n.findtext("Label"): n for n in root.findall("Body/Section") if n.findtext("Label") in SCOPE}
        if tuple(sections) != SCOPE or tuple(n.get(LIMS + "inforce-start-date") for n in sections.values()) != SOURCE_DATES:
            raise ValueError(f"Wrong operative section labels or dates for {code_path}")
        if len(sections["785"].findall("Definition")) != 9:
            raise ValueError("Incorrect Part XXVII definition inventory")
        repeal = [n for n in sections["790"].findall("Subsection") if n.find("Text/Repealed") is not None]
        if len(repeal) != 1 or not {"3", "4"} <= set(re.findall(r"[34]", repeal[0].findtext("Label") or "")):
            raise ValueError("Missing grouped subsection 790 repeal marker")
        if find_labelled(sections["786"], "2").get(LIMS + "inforce-start-date") != "2019-09-19":
            raise ValueError("Wrong commencement metadata for subsection 786(2)")
        if not any(n.findtext("ScheduleFormHeading/Label") == form_label for n in root.findall("Schedule")):
            raise ValueError("Missing paired Form 2")
        old_act = pinned_xml(old_path, old_digest)
        new_act = pinned_xml(new_path, new_digest)
        old = {n.findtext("Label"): n for n in old_act.findall("Body/Section")}
        new = {n.findtext("Label"): n for n in new_act.findall("Body/Section")}
        if not {"314", "315", "316", "360", "405", "406"} <= old.keys() or not {"51", "76", "79"} <= new.keys():
            raise ValueError("Incomplete annual-act chronology")
        if "320.24" not in operative(new["51"]) or "320.24" not in operative(sections["785"]):
            raise ValueError("Missing current sentence definition amendment")
        languages.append((sections, old["360"]))
    return languages


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Retained claim #1512, stmt-972498b6. Criminal Code Part XXVII, ss. 785–790.",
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
    rules = {item["id"]: item for item in DATA}
    if len(rules) != len(DATA) or len({lean_name(rid) for rid in rules}) != len(DATA):
        raise ValueError("Duplicate rule or Lean name")
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Rules do not cover the authorized section labels")
    definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    for block, links in EXTERNAL_DEFINITIONS.items():
        export = json.loads((ROOT / "results" / f"{block}-rules.json").read_text(encoding="utf-8"))
        existing = {entry["id"] for entry in export if entry["kind"] == "definition"}
        if not links <= existing:
            raise ValueError(f"Missing external definitions in {block}: {sorted(links - existing)}")
        definitions.update(links)
    for item in DATA:
        section = item["section"]
        components = re.findall(r"\(([^()]+)\)", item["provision"][len(section):])
        nodes = []
        for sections, transition in sources:
            node = sections[section]
            for component in components:
                node = find_labelled(node, component)
                if node is None:
                    raise ValueError(f"Missing bilingual provision for {item['id']}")
            nodes.append(transition if item["id"] == "CC-786-2-LEGACY" else node)
        en, fr = map(operative, nodes)
        if norm(item["quote"]) not in en or not fr:
            raise ValueError(f"Missing paired source or operative quote: {item['id']}: {item['quote']}")
        override_text = en
        if section == "788" and len(components) == 2:
            override_text = operative(find_labelled(sources[0][0][section], "2"))
        for override in item["overrides"]:
            if norm(override["words"]) not in override_text:
                raise ValueError(f"Override words missing for {item['id']}: {override['words']}")
            override["targetEncoded"] = any(
                other is not item and other["provision"] == override["target"] for other in DATA
            )
        if set(item["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link: {item['id']}")
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [edge for item in DATA for edge in item["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(Counter(item['kind'] for item in DATA).items()))}; "
          f"{len(edges)} edges ({sum(edge['targetEncoded'] for edge in edges)} resolved); "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combinations; "
          f"{len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS) + len(GOLDEN_AMOUNTS)} golden theorems")
    print("All pinned source, quote, override-words and section checks pass.")


if __name__ == "__main__":
    main()

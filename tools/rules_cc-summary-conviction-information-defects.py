#!/usr/bin/env python3
"""Check and render Criminal Code ss. 794(1) and 795 within the approved 791–797 child.

Drafter: OpenAI Codex GPT-6.
Reader: separate OpenAI Codex GPT-6 Steward.
Source: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356.
"""
import json
from hashlib import sha256
from pathlib import Path
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-summary-conviction-information-defects"
MODULE = "CcSummaryConvictionInformationDefects"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
LIMS = "{http://justice.gc.ca/lims}"
LIVE = ("794", "795")
SOURCE_PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
     "796 and 797", ("132700", "132701", "132703", "132704", "1390192", "132715")),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
     "796 et 797", ("129254", "129255", "129257", "129258", "1379505", "129269")),
)
AMENDMENT_PINS = (
    ("en/2018/2018-c29_E.xml", "0fb66d163572e5b914ebe9d2e1c65add43ee7ef69e6c2ba87a8b621c02eaabdf", ("68",)),
    ("fr/2018/2018-c29_F.xml", "e1928aa3581d4a94fb7b774bc7f358893734bb275ea0b5c07cb00a2e80794542", ("68",)),
    ("en/2022/2022-c17_E.xml", "f0f44b483463bb612942646bcd8f8067079fdf46e971deb8ff4453b24e4dc9e0", ("52", "76", "77", "78", "79")),
    ("fr/2022/2022-c17_F.xml", "2e1269cc17937a7f4c05191e114d45c386a86d91ecad029ea3a827b421e530ab", ("52", "76", "77", "78", "79")),
)
PROVIDER = "CcSummaryConvictionCommencement"
INFORMATION = "CC-785-INFORMATION"
PROCEEDINGS = "CC-785-PROCEEDINGS"
DEFINITION_IDS = (INFORMATION, PROCEEDINGS)
LOCAL_PART = "The matter is a proceeding under Part XXVII."
APPEARANCE = "The incorporated provision concerns compelling the appearance of an accused before a justice."
CONSISTENCY = "The incorporated provision is not inconsistent with Part XXVII."
LIMIT_WORDS = "insofar as they are not inconsistent with this Part"
APPEARANCE_WORDS = "The provisions of Parts XVI and XVIII with respect to compelling the appearance of an accused before a justice"
CONSISTENCY_WORDS = "the provisions of Parts XVIII.1, XX and XX.1, insofar as they are not inconsistent with this Part"
REMOTE_WORDS = "the provisions of Part XXII.01, apply, with any necessary modifications, to proceedings under this Part"
PARTS = (
    ("XVI", APPEARANCE_WORDS, APPEARANCE),
    ("XVIII", APPEARANCE_WORDS, APPEARANCE),
    ("XVIII.1", CONSISTENCY_WORDS, CONSISTENCY),
    ("XX", CONSISTENCY_WORDS, CONSISTENCY),
    ("XX.1", CONSISTENCY_WORDS, CONSISTENCY),
    ("XXII.01", REMOTE_WORDS, None),
)


TYPED_PARTS = {
    "XVI": "xvi",
    "XVIII": "xviii",
    "XVIII.1": "xviiiOne",
    "XX": "xx",
    "XX.1": "xxOne",
    "XXII.01": "xxiiPoint01",
}


def bridge(part, quote, gate):
    conditions = [LOCAL_PART]
    if gate is None:
        statement = (
            "The provisions of Part XXII.01 apply to proceedings under Part XXVII, with any necessary modifications. "
            "The incorporated provision retains its own scope and conditions for remote attendance."
        )
        edges = []
    elif gate == APPEARANCE:
        statement = (
            f"The provisions of Part {part} concerning compelling the appearance of an accused before a justice apply to "
            "proceedings under Part XXVII, with any necessary modifications."
        )
        conditions.append(gate)
        edges = []
    else:
        statement = (
            f"The provisions of Part {part} apply to proceedings under Part XXVII, with any necessary modifications, "
            "insofar as they are not inconsistent with Part XXVII."
        )
        conditions.append(gate)
        edges = [{
            "kind": "exception",
            "target": f"application in Part XXVII of inconsistent provisions of Part {part}",
            "words": LIMIT_WORDS,
            "note": "The inconsistency qualifier governs Parts XVIII.1, XX and XX.1. It does not alter the other incorporation branches." if part == "XVIII.1" else "",
        }]
    return {
        "id": f"CC-795-{part}",
        "section": "795",
        "provision": "795",
        "kind": "applicationGate",
        "actor": "the authority applying the incorporated procedure in a Part XXVII proceeding",
        "statement": statement,
        "conditions": conditions,
        "summaryConvictionInformationCond": f"incorporation .{TYPED_PARTS[part]}",
        "overrides": edges,
        "quote": quote,
        "defLinks": [PROCEEDINGS],
        "amounts": [],
        "formula": None,
    }


RULES = [
    {
        "id": "CC-794-1",
        "section": "794",
        "provision": "794(1)",
        "kind": "permission",
        "actor": "the drafter of the information or the authority evaluating it",
        "statement": (
            "An information governed by Part XXVII need not set out or negative, as the case may be, "
            "an exception, exemption, proviso, excuse or qualification prescribed by law. "
            "The French lists exception, exemption, limitation, excuse and réserve. "
            "The clause concerns the content of the information and leaves any substantive defence or burden to its applicable law. "
            "A case turning on a difference between the lists remains reserved."
        ),
        "conditions": ["The information is governed by Part XXVII.",
                       "The question concerns whether the information must set out or negate one of the specified matters prescribed by law."],
        "summaryConvictionInformationCond": "omission",
        "overrides": [],
        "quote": "No exception, exemption, proviso, excuse or qualification prescribed by law is required to be set out or negatived",
        "defLinks": [INFORMATION],
        "amounts": [],
        "formula": None,
    },
    *(bridge(*part) for part in PARTS),
]


def pinned_xml(path, digest):
    raw = path.read_bytes()
    if sha256(raw).hexdigest() != digest:
        raise ValueError(f"Wrong source pin for {path}")
    return ET.fromstring(raw)


def code_source(path, digest, grouped, ids):
    root = pinned_xml(SOURCE / path, digest)
    dates = root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")
    if dates != ("2026-07-18", "2026-07-21"):
        raise ValueError(f"Wrong consolidation dates for {path}: {dates}")
    labels = ("791", "792", "793", "794", "795", grouped)
    scoped = {n.findtext("Label"): n for n in root.findall("Body/Section") if n.findtext("Label") in labels}
    if tuple(scoped) != labels or tuple(n.get(LIMS + "id") for n in scoped.values()) != ids:
        raise ValueError(f"Unexpected approved section inventory in {path}")
    for label in ("791", "792", "793", grouped):
        if scoped[label].find("Text/Repealed") is None:
            raise ValueError(f"Missing repeal marker {label} in {path}")
    omission = find_labelled(scoped["794"], "1")
    former = find_labelled(scoped["794"], "2")
    if omission is None or former is None or former.find("Text/Repealed") is None:
        raise ValueError(f"Missing distinct subsection scope in {path}")
    if len(scoped["794"].findall("Subsection")) != 2 or scoped["795"].find("Subsection") is not None:
        raise ValueError(f"Unexpected live subsection inventory in {path}")
    if omission.get(LIMS + "inforce-start-date") != "2018-12-13" or scoped["795"].get(LIMS + "inforce-start-date") != "2023-01-14":
        raise ValueError(f"Wrong operative versions in {path}")
    return {"794": omission, "795": scoped["795"]}


def operative_text(node):
    return norm(" ".join("".join(item.itertext()) for item in node.findall("Text")))


def check_source():
    en, fr = [code_source(*pin) for pin in SOURCE_PINS]
    for path, digest, sections in AMENDMENT_PINS:
        root = pinned_xml(SOURCE / "annual-statutes-lois-annuelles" / path, digest)
        if not set(sections) <= {n.findtext("Label") for n in root.findall("Body/Section")}:
            raise ValueError(f"Missing amending schedule for {path}")
    if {r["section"] for r in RULES} != set(LIVE) or len({r["id"] for r in RULES}) != len(RULES):
        raise ValueError("Rule coverage differs from the approved operative section list")
    provider = json.loads((ROOT / "results" / "cc-summary-conviction-commencement-rules.json").read_text())
    if not set(DEFINITION_IDS) <= {r["id"] for r in provider if r["kind"] == "definition"}:
        raise ValueError("Missing landed Part XXVII definition")
    for row in RULES:
        section = row["section"]
        en_body, fr_body = operative_text(en[section]), operative_text(fr[section])
        if norm(row["quote"]) not in en_body or not fr_body:
            raise ValueError(f"Missing bilingual body or operative quote for {row['id']}")
        for edge in row["overrides"]:
            if norm(edge["words"]) not in en_body:
                raise ValueError(f"Wrong source anchor for {row['id']}")
            edge["targetEncoded"] = any(
                other is not row and other["provision"] == edge["target"] for other in RULES
            )


def lean_string(text):
    return json.dumps(text, ensure_ascii=False)


def lean_list(values):
    return "[" + ", ".join(map(lean_string, values)) + "]"


def lean_rule(id):
    return "rule_" + id.replace("-", "_").replace(".", "_dot_")


LIFT_CASES = """
private def applies (r : Rule) (c : SummaryConvictionInformationCase) : Bool :=
  (r.summaryConvictionInformationCond.map (SummaryConvictionInformationCond.eval c)).getD false

private def scope : SummaryConvictionInformationCase := { underPartXXVII := true }

example : applies rule_CC_794_1 { scope with concernsOmissionOfPrescribedMatter := true } = true := by decide
example : applies rule_CC_794_1 scope = false := by decide
example : applies rule_CC_794_1 { concernsOmissionOfPrescribedMatter := true } = false := by decide

private def appearance : SummaryConvictionInformationCase :=
  { scope with
    incorporatedPart := some .xvi
    concernsCompellingAccusedAppearanceBeforeJustice := true }

example : applies rule_CC_795_XVI appearance = true := by decide
example : applies rule_CC_795_XVIII { appearance with incorporatedPart := some .xviii } = true := by decide
example : applies rule_CC_795_XVI { appearance with concernsCompellingAccusedAppearanceBeforeJustice := false } = false := by decide
example : applies rule_CC_795_XVIII appearance = false := by decide

private def consistent : SummaryConvictionInformationCase :=
  { scope with
    incorporatedPart := some .xviiiOne
    notInconsistentWithPartXXVII := true }

example : applies rule_CC_795_XVIII_dot_1 consistent = true := by decide
example : applies rule_CC_795_XX { consistent with incorporatedPart := some .xx } = true := by decide
example : applies rule_CC_795_XX_dot_1 { consistent with incorporatedPart := some .xxOne } = true := by decide
example : applies rule_CC_795_XVIII_dot_1 { consistent with notInconsistentWithPartXXVII := false } = false := by decide
example : applies rule_CC_795_XX_dot_1 consistent = false := by decide
example : applies rule_CC_795_XXII_dot_01 { scope with incorporatedPart := some .xxiiPoint01 } = true := by decide
example : applies rule_CC_795_XXII_dot_01 { incorporatedPart := some .xxiiPoint01 } = false := by decide
example : applies rule_CC_795_XXII_dot_01 consistent = false := by decide
"""


def render():
    definitions = ", ".join(f"{PROVIDER}.{lean_rule(id)}.id" for id in DEFINITION_IDS)
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1520, stmt-03cf8ffd, under retained #1512/#975.",
        f"import CaLaw.Rules.{PROVIDER}",
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
        f"def definitionIds : List String := [{definitions}]",
        "",
    ]
    for row in RULES:
        lines.append(f"def {lean_rule(row['id'])} : Rule :=")
        for i, field in enumerate(("id", "provision", "section", "kind", "actor", "statement", "conditions")):
            label = "sectionLabel" if field == "section" else field
            prefix = "  { " if i == 0 else "    "
            value = "." + row[field] if field == "kind" else lean_list(row[field]) if field == "conditions" else lean_string(row[field])
            lines.append(f"{prefix}{label} := {value},")
        predicate = row["summaryConvictionInformationCond"]
        lines.append(f"    summaryConvictionInformationCond := some (.{predicate}),")
        edges = ", ".join(
            f"{{ kind := .{edge['kind']}, target := {lean_string(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, "
            f"words := {lean_string(edge['words'])}, note := {lean_string(edge['note'])} }}"
            for edge in row["overrides"]
        )
        lines.extend([
            f"    overrides := [{edges}],",
            f"    quote := {lean_string(row['quote'])},",
            f"    defLinks := {lean_list(row['defLinks'])} }}",
            "",
        ])
    lines.extend([
        "def rules : List Rule := [" + ", ".join(lean_rule(row["id"]) for row in RULES) + "]",
        f"def sectionLabels : List String := {lean_list(LIVE)}",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
        "theorem golden_information_content_permission : rule_CC_794_1.kind = .permission := by decide",
        "theorem golden_appearance_branch :",
        f"  {lean_string(APPEARANCE)} ∈ rule_CC_795_XVI.conditions ∧",
        f"  {lean_string(APPEARANCE)} ∈ rule_CC_795_XVIII.conditions := by decide",
        "theorem golden_consistency_branch :",
        f"  {lean_string(CONSISTENCY)} ∈ rule_CC_795_XVIII_dot_1.conditions ∧",
        f"  {lean_string(CONSISTENCY)} ∈ rule_CC_795_XX.conditions ∧",
        f"  {lean_string(CONSISTENCY)} ∈ rule_CC_795_XX_dot_1.conditions := by decide",
        "theorem golden_remote_branch :",
        f"  rule_CC_795_XXII_dot_01.conditions = [{lean_string(LOCAL_PART)}] := by decide",
        "",
        LIFT_CASES.strip(),
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check_source()
    render()
    EXPORT.write_text(json.dumps(RULES, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(
        f"C-46 {BLOCK}: {len(RULES)} rules, {sum(len(r['overrides']) for r in RULES)} edges, "
        f"{sum(len(r['defLinks']) for r in RULES)} definition links, "
        f"{sum(len(r['conditions']) for r in RULES)} prose conditions, four golden checks. "
        "All paired source, repeal, quote and section checks passed."
    )


if __name__ == "__main__":
    main()

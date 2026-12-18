#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 804–809, claim #1558.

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
BLOCK = "cc-summary-conviction-adjudication"
MODULE = "CcSummaryConvictionAdjudication"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("804", "805", "806", "807", "808", "809")
LIMS = "{http://justice.gc.ca/lims}"
PINNED_FILES = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
RULE_JSON = ROOT / "results" / f"{BLOCK}-rules.json"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"

COURT = "CC-785-SUMMARY-CONVICTION-COURT"
INFORMANT = "CC-785-INFORMANT"
INFORMATION = "CC-785-INFORMATION"
ORDER = "CC-785-ORDER"
PROSECUTOR = "CC-785-PROSECUTOR"
PERSON = "CC-2-PERSON"
CLERK = "CC-2-CLERK"
COSTS = "CC-809-5"
EXTERNAL_DEFINITIONS = {
    "cc-summary-conviction-commencement": {COURT, INFORMANT, INFORMATION, ORDER, PROSECUTOR},
    "cc-appeals-supreme-court": {PERSON},
    "cc-jury-qualifications-empanelling": {CLERK},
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


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_name(rule_id):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", rule_id.replace(".", "_dot_"))


def words(value):
    return " ".join(value.split())


TYPED_CONDITIONS = {
    "CC-804": "adjudicate",
    "CC-806-1-MINUTE": "minute",
    "CC-806-1-COPY": "certifiedConvictionOrOrder",
    "CC-806-2": "committalWarrant",
    "CC-806-3": "admitCertifiedForm21",
    "CC-807-CAP": "disbursementCap",
    "CC-807-RESIDUE": "disbursementResidue",
    "CC-808-1-ORDER": "dismissalOrder",
    "CC-808-1-CERTIFIED-COPY": "deliverDismissalCopy",
    "CC-808-2": "dismissalBar",
    "CC-809-1-a": "defendantCosts",
    "CC-809-1-b": "informantCosts",
    "CC-809-2": "recordCosts",
    "CC-809-3-DEFAULT": "defaultTerm",
    "CC-809-3-DEEMING": "costsDeeming",
    "CC-809-4": "costsOnlyDefault",
}


LIFT_CASES = """
private def applies (r : Rule) (c : SummaryAdjudicationCase) : Bool :=
  (r.summaryAdjudicationCond.map (SummaryAdjudicationCond.eval c)).getD false

example : applies rule_CC_804
    { heardProsecutorDefendantAndWitnesses := true, consideredMatter := true } = true := by decide
example : applies rule_CC_804 { heardProsecutorDefendantAndWitnesses := true } = false := by decide

private def relatedOrder : SummaryAdjudicationCase := { outcome := some .orderInRelationToDefendant }

example : applies rule_CC_806_1_MINUTE relatedOrder = true := by decide
example : applies rule_CC_806_1_COPY relatedOrder = false := by decide
example : applies rule_CC_806_1_COPY
    { relatedOrder with convictionOrOrderRequested := true } = true := by decide
example : applies rule_CC_806_2 relatedOrder = false := by decide
example : applies rule_CC_806_2 { outcome := some .orderAgainstDefendant } = true := by decide
example : applies rule_CC_806_3
    { courtClerkSignedForm21 := true, sameClerkCertifiedCopy := true } = true := by decide
example : applies rule_CC_806_3 { courtClerkSignedForm21 := true } = false := by decide

private def joined : SummaryAdjudicationCase :=
  { joinedInCommittingSameOffence := true, eachAdjudgedOnConvictionToPayAggrievedPerson := true }

example : applies rule_CC_807_CAP joined = true := by decide
example : applies rule_CC_807_CAP { joined with joinedInCommittingSameOffence := false } = false := by decide
example : applies rule_CC_807_RESIDUE joined = false := by decide
example : applies rule_CC_807_RESIDUE { joined with residueRemains := true } = true := by decide

private def dismissed : SummaryAdjudicationCase := { outcome := some .dismissal }

example : applies rule_CC_808_1_ORDER dismissed = false := by decide
example : applies rule_CC_808_1_ORDER { dismissed with defendantRequestedDismissalOrder := true } = true := by decide
example : applies rule_CC_808_1_CERTIFIED_COPY dismissed = false := by decide
example : applies rule_CC_808_1_CERTIFIED_COPY
    { dismissed with courtDrewUpDismissalOrderUnder808One := true } = true := by decide
example : applies rule_CC_808_2 { dismissalOrderCopyCertifiedUnder808One := true } = false := by decide
example : applies rule_CC_808_2
    { dismissalOrderCopyCertifiedUnder808One := true, laterProceedingAgainstSameDefendantForSameCause := true } = true := by decide

private def costs : SummaryAdjudicationCase :=
  { outcome := some .conviction, courtConsidersCostsReasonableAndConsistentWith840 := true }

example : applies rule_CC_809_1_a costs = true := by decide
example : applies rule_CC_809_1_a { costs with outcome := some .dismissal } = false := by decide
example : applies rule_CC_809_1_b costs = false := by decide
example : applies rule_CC_809_1_b { costs with outcome := some .dismissal } = true := by decide
example : applies rule_CC_809_2 { courtMadeCostsOrderUnder809One := true } = true := by decide

private def defaultTerm : SummaryAdjudicationCase :=
  { fineOrSumAdjudgedPayableByDefendant := some true, imprisonmentTermInDefaultImposed := true }

example : applies rule_CC_809_3_DEFAULT defaultTerm = false := by decide
example : applies rule_CC_809_3_DEFAULT
    { defaultTerm with defendantDefaultedOnAdjudgedPaymentIncludingApplicableCosts := true } = true := by decide
example : applies rule_CC_809_3_DEEMING { defaultTerm with costsAwardedAgainst := some .defendant } = true := by decide
example : applies rule_CC_809_3_DEEMING { defaultTerm with costsAwardedAgainst := some .informant } = false := by decide

private def costsOnlyDefault : SummaryAdjudicationCase :=
  { fineOrSumAdjudgedPayableByDefendant := some false, costsAwardedAgainst := some .informant
    costsPayerDefaulted := true }

example : applies rule_CC_809_4 costsOnlyDefault = true := by decide
example : applies rule_CC_809_4 { costsOnlyDefault with costsAwardedAgainst := some .defendant } = true := by decide
example : applies rule_CC_809_4 { costsOnlyDefault with fineOrSumAdjudgedPayableByDefendant := none } = false := by decide
example : applies rule_CC_809_4 { costsOnlyDefault with fineOrSumAdjudgedPayableByDefendant := some true } = false := by decide
example : rule_CC_809_5.summaryAdjudicationCond = none := by decide
"""


def render(rules, definitions):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Claim #1558, stmt-f38e170c. Criminal Code Part XXVII, ss. 804–809.",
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
        if predicate := item.get("summaryAdjudicationCond"):
            lines.append(f"    summaryAdjudicationCond := some .{predicate},")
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
    lines.extend(["", LIFT_CASES.strip(), "", f"end CaLaw.Rules.{MODULE}", ""])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


SUMMARY = "Summary conviction court"
JOINT_PAYMENT = (
    "Several persons joined in committing the same offence.",
    "On conviction each was adjudged to pay an amount to the aggrieved person.",
)
RECORD = "A defendant is convicted or an order is made in relation to the defendant."
REQUEST = "The defendant, prosecutor or another person requests the record."
DISMISSED = "The summary conviction court dismisses the information."
TARIFF = "The court considers the costs reasonable and not inconsistent with the section 840 fees that may be taken or allowed in proceedings before it."
IMP_SUM = "A fine, sum of money or both are adjudged payable by the defendant."
TERM = "A term of imprisonment in default of payment is imposed."
DATA = [
    rule("804", "duty", SUMMARY,
         "After hearing the prosecutor, defendant and witnesses and considering the matter, the court must convict the defendant, discharge the defendant under section 730, make an order against the defendant or dismiss the information, as applicable.",
         "it shall, after considering the matter, convict the defendant, discharge the defendant under section 730, make an order against the defendant or dismiss the information, as the case may be.",
         conditions=("The court has heard the prosecutor, defendant and witnesses.", "The court has considered the matter."),
         definitions=(COURT, PROSECUTOR, ORDER, INFORMATION)),
    rule("806(1)", "duty", SUMMARY,
         "The court must make a minute or memorandum of the conviction or order indicating that it dealt with the matter under Part XXVII. The French text expressly specifies that this minute or memorandum is made without charge.",
         "a minute or memorandum of the conviction or order must be made by the summary conviction court indicating that the matter was dealt with under this Part",
         suffix="-MINUTE", conditions=(RECORD,), definitions=(COURT, ORDER)),
    rule("806(1)", "duty", SUMMARY,
         "The court must draw up the conviction or order in Form 35 or 36, as appropriate, draw up a certified copy, and deliver it to the requester.",
         "a conviction or order in Form 35 or 36, as the case may be, and a certified copy of the conviction or order must be drawn up and the certified copy must be delivered to the person making the request.",
         suffix="-COPY", conditions=(RECORD, REQUEST), definitions=(COURT, PROSECUTOR, PERSON, ORDER)),
    rule("806(2)", "duty", SUMMARY,
         "The court must issue a warrant of committal in Form 21 or 22. Section 528 applies to that warrant.",
         "shall issue a warrant of committal in Form 21 or 22, and section 528 applies in respect of a warrant of committal issued under this subsection.",
         conditions=("A defendant is convicted or an order is made against the defendant.",),
         definitions=(COURT, ORDER)),
    rule("806(3)", "applicationGate", "Parties and courts in any proceeding",
         "A copy of the Form 21 warrant of committal is admissible in evidence in any proceeding if it was signed by a clerk of a court and the copy is certified by that clerk.",
         "a copy of the warrant of committal, certified by the clerk, is admissible in evidence in any proceeding.",
         conditions=("A clerk of a court signed a Form 21 warrant of committal.", "That clerk certified the copy."),
         definitions=(CLERK,)),
    rule("807", "prohibition", "Person disbursing amounts adjudged payable",
         "The aggregate disbursement to the aggrieved person must not exceed the applicable value of the destroyed or injured property or the amount of the injury done, together with costs, if any.",
         "no more shall be paid to that person than an amount equal to the value of the property destroyed or injured or the amount of the injury done, together with costs, if any",
         suffix="-CAP", conditions=JOINT_PAYMENT, definitions=(PERSON,)),
    rule("807", "duty", "Person applying the residue",
         "Any residue of the amount adjudged to be paid must be applied in the manner directed for other penalties imposed by law.",
         "the residue of the amount adjudged to be paid shall be applied in the manner in which other penalties imposed by law are directed to be applied.",
         suffix="-RESIDUE", conditions=JOINT_PAYMENT + ("There is a residue of the amount adjudged to be paid.",),
         definitions=(PERSON,)),
    rule("808(1)", "power", SUMMARY,
         "The court may draw up a dismissal order at the defendant's request.",
         "it may, if requested by the defendant, draw up an order of dismissal",
         suffix="-ORDER", conditions=(DISMISSED, "The defendant requests the order."),
         definitions=(COURT, INFORMATION, ORDER)),
    rule("808(1)", "duty", SUMMARY,
         "The court must give the defendant a certified copy of the dismissal order it draws up under subsection 808(1).",
         "shall give to the defendant a certified copy of the order of dismissal.",
         suffix="-CERTIFIED-COPY", conditions=("The court has drawn up a dismissal order under subsection 808(1).",),
         definitions=(COURT, ORDER)),
    rule("808(2)", "prohibition", "Subsequent proceedings against the defendant",
         "A dismissal order copy certified under subsection 808(1) bars subsequent proceedings against the same defendant for the same cause, without further proof.",
         "is, without further proof, a bar to any subsequent proceedings against the defendant in respect of the same cause.",
         conditions=("The dismissal order copy is certified in accordance with subsection 808(1).",
                     "The subsequent proceedings are against the defendant for the same cause."),
         definitions=(ORDER,)),
    rule("809(1)(a)", "power", SUMMARY,
         "The court may in its discretion award reasonable costs not inconsistent with the applicable section 840 fees and order the defendant to pay them to the informant.",
         "to the informant by the defendant, where the summary conviction court convicts or makes an order against the defendant",
         conditions=("The court convicts the defendant or makes an order against the defendant.", TARIFF),
         definitions=(COURT, INFORMANT, ORDER, COSTS)),
    rule("809(1)(b)", "power", SUMMARY,
         "The court may in its discretion award reasonable costs not inconsistent with the applicable section 840 fees and order the informant to pay them to the defendant.",
         "to the defendant by the informant, where the summary conviction court dismisses an information.",
         conditions=(DISMISSED, TARIFF), definitions=(COURT, INFORMANT, INFORMATION, COSTS)),
    rule("809(2)", "duty", SUMMARY,
         "The court must set out an order under subsection 809(1) in the conviction, order or order of dismissal, as applicable.",
         "An order under subsection (1) shall be set out in the conviction, order or order of dismissal, as the case may be.",
         conditions=("The court made an order under subsection 809(1).",), definitions=(COURT, ORDER)),
    rule("809(3)", "penalty", "Defendant",
         "When a fine, sum of money or both are adjudged payable by the defendant and a default term is imposed, the defendant is liable to serve that term on default. For this subsection, costs awarded against the defendant form part of the adjudged fine or sum.",
         "the defendant is, in default of payment, liable to serve the term of imprisonment imposed",
         suffix="-DEFAULT", conditions=(IMP_SUM, TERM, "The defendant defaults on payment of the adjudged fine or sum, which includes awarded costs for this subsection."),
         definitions=(COSTS,)),
    rule("809(3)", "definition", "Subsection 809(3)",
         "For subsection 809(3), costs awarded against the defendant are deemed part of the adjudged fine or sum of money.",
         "any costs that are awarded against the defendant shall be deemed to be part of the fine or sum of money adjudged to be paid.",
         suffix="-DEEMING", conditions=(IMP_SUM, TERM, "Costs are awarded against the defendant."),
         overrides=({"kind": "deeming", "target": "costs awarded against the defendant, deemed part of the adjudged fine or sum", "targetEncoded": False,
                     "words": "shall be deemed to be part of the fine or sum of money adjudged to be paid",
                     "note": "Applies solely for subsection 809(3)."},), definitions=(COSTS,)),
    rule("809(4)", "penalty", "Defendant or informant liable to pay costs",
         "Where no fine or sum of money is adjudged payable by the defendant, the defendant or informant ordered to pay costs is liable to one month of imprisonment on default.",
         "the person who is liable to pay them is, in default of payment, liable to imprisonment for one month.",
         conditions=("No fine or sum of money is adjudged payable by the defendant.",
                     "Costs are awarded against the defendant or the informant.", "The liable person defaults on payment."),
         definitions=(INFORMANT, PERSON, COSTS), amounts=(("default imprisonment (months)", 1, 1),)),
    rule("809(5)", "definition", "Section 809",
         "For section 809, costs include the ascertained costs and charges of committing and conveying the person against whom costs were awarded to prison.",
         "costs includes the costs and charges, after they have been ascertained, of committing and conveying to prison the person against whom costs have been awarded.",
         definitions=(PERSON,)),
]
COMBINATIONS = (("CC-809-3-DEEMING", "costs awarded against the defendant, deemed part of the adjudged fine or sum", "deeming"),)
GOLDEN_KINDS = (
    ("inquiry_disposition", "CC-804", "duty"),
    ("minute_duty", "CC-806-1-MINUTE", "duty"),
    ("warrant_copy_gate", "CC-806-3", "applicationGate"),
    ("joint_limit", "CC-807-CAP", "prohibition"),
    ("residue_duty", "CC-807-RESIDUE", "duty"),
    ("optional_dismissal_order", "CC-808-1-ORDER", "power"),
    ("certificate_required", "CC-808-1-CERTIFIED-COPY", "duty"),
    ("same_cause_bar", "CC-808-2", "prohibition"),
)
GOLDEN_CONDITIONS = (
    ("copy_trigger", "CC-806-1-COPY", REQUEST),
    ("cost_tariff_conviction", "CC-809-1-a", TARIFF),
    ("cost_tariff_dismissal", "CC-809-1-b", TARIFF),
    ("default_term", "CC-809-3-DEFAULT", TERM),
    ("cost_default", "CC-809-4", "The liable person defaults on payment."),
)
GOLDEN_AMOUNTS = (("cost_default_duration", "CC-809-4", ("default imprisonment (months)", 1, 1)),)


def load_sources():
    sources = []
    for path, digest in PINNED_FILES:
        root = pinned_xml(path, digest)
        if (root.get(LIMS + "pit-date"), root.get(LIMS + "current-date")) != ("2026-07-18", "2026-07-21"):
            raise ValueError(f"Incorrect consolidation dates for {path}")
        sections = {n.findtext("Label"): n for n in root.findall(".//Body//Section") if n.findtext("Label") in SCOPE}
        if tuple(sections) != SCOPE or sections["805"].find("Text/Repealed") is None:
            raise ValueError(f"Incomplete approved scope or missing repeal marker: {path}")
        sources.append(sections)
    return sources


def provision_node(sections, provision):
    section, *components = re.findall(r"[^()]+", provision)
    node = sections[section]
    for component in components:
        node = find_labelled(node, component)
        if node is None:
            raise ValueError(f"Unknown bilingual provision {provision}")
    return node


def main():
    english, french = load_sources()
    if {entry["section"] for entry in DATA} != set(SCOPE) - {"805"}:
        raise ValueError("Rule coverage does not match the operative sections")
    if len({entry["id"] for entry in DATA}) != len(DATA):
        raise ValueError("Duplicate rule ID")
    definitions = {entry["id"] for entry in DATA if entry["kind"] == "definition"}
    for block, links in EXTERNAL_DEFINITIONS.items():
        export = json.loads((ROOT / "results" / f"{block}-rules.json").read_text())
        existing = {entry["id"] for entry in export if entry["kind"] == "definition"}
        if not links <= existing:
            raise ValueError(f"Missing external definitions in {block}: {links - existing}")
        definitions.update(links)
    for entry in DATA:
        provision = entry["provision"]
        en = operative(provision_node(english, provision))
        fr = operative(provision_node(french, provision))
        if norm(entry["quote"]) not in en or not fr:
            raise ValueError(f"Missing operative quote or French provision: {provision}")
        for edge in entry["overrides"]:
            if norm(edge["words"]) not in en:
                raise ValueError(f"Missing override words in {provision}")
        if set(entry["defLinks"]) - definitions:
            raise ValueError(f"Unresolved definition link in {provision}")

    if set(TYPED_CONDITIONS) != {item["id"] for item in DATA if item["conditions"]}:
        raise ValueError("Typed conditions must cover every conditional rule")
    for item in DATA:
        if predicate := TYPED_CONDITIONS.get(item["id"]):
            item["summaryAdjudicationCond"] = predicate
    render(DATA, definitions)
    RULE_JSON.write_text(json.dumps(DATA, indent=1, ensure_ascii=False) + "\n")
    edges = [edge for entry in DATA for edge in entry["overrides"]]
    print(f"{BLOCK}: {len(DATA)} rules {dict(Counter(entry['kind'] for entry in DATA))}; "
          f"{len(edges)} edges ({sum(edge['targetEncoded'] for edge in edges)} resolved); "
          f"{sum(len(entry['defLinks']) for entry in DATA)} definition links; "
          f"{sum(len(entry['conditions']) for entry in DATA)} prose conditions; "
          f"{len(COMBINATIONS)} combinations; "
          f"{len(GOLDEN_KINDS) + len(GOLDEN_CONDITIONS) + len(GOLDEN_AMOUNTS)} golden theorems")
    print("All pinned source, quote, override-words and section checks pass.")


if __name__ == "__main__":
    main()

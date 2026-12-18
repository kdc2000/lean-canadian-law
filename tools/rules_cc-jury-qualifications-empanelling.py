#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 626–635."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-qualifications-empanelling"
MODULE = "CcJuryQualificationsEmpanelling"
SCOPE = ("626", "626.1", "627", "628", "629", "630", "631", "631.1", "632", "633", "634", "635")
DEFINITION_SCOPE = ("2",)
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), overrides=(), definitions=()):
    designation = provision.replace("(", "-").replace(")", "")
    identifier = f"CC-{designation}-{limb}" if limb else f"CC-{designation}"
    return {"id": identifier, "provision": provision, "section": provision.partition("(")[0],
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides), "quote": quote,
            "defLinks": list(definitions), "amounts": [], "formula": None}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule("2", "definition", "the Act",
         "In the Criminal Code, for proceedings under the Act, Attorney General means the Attorney General or Solicitor General of the province where proceedings are taken, including their lawful deputy; for proceedings referred to in subsection 2.3(1), it also includes the Attorney General of Canada and their lawful deputy. For Yukon, the Northwest Territories and Nunavut, and for proceedings commenced at the instance of the Government of Canada and conducted by or on behalf of that Government for offences under a federal Act other than this Act or the Canada Elections Act, or under regulations made under such an Act, it means the Attorney General of Canada and their lawful deputy. For proceedings about an offence under the Canada Elections Act, it means the Director of Public Prosecutions appointed under subsection 3(1) of the Director of Public Prosecutions Act.",
         "with respect to proceedings to which this Act applies", limb="AG"),
    rule("2", "definition", "the Act",
         "In the Criminal Code, count means a charge in an information or indictment.",
         "count means a charge in an information or indictment", limb="COUNT",
         definitions=("CC-2-IND",)),
    rule("2", "definition", "the Act",
         "In the Criminal Code, organization means a public body, body corporate, society, company, firm, partnership, trade union or municipality, or an association of persons created for a common purpose, with an operational structure, that holds itself out to the public as an association of persons.",
         "organization means", limb="ORGANIZATION", definitions=("CC-2-PERSON",)),
    rule("2", "definition", "the Act",
         "In the Criminal Code, every one, person, owner and similar expressions include Her Majesty and an organization.",
         "include Her Majesty and an organization",
         limb="PERSON", definitions=("CC-2-ORGANIZATION",)),
    rule("2", "definition", "the Act",
         "In the Criminal Code, indictment includes an information or a count in it, a plea, replication or other pleading, and any record.",
         "indictment includes", limb="IND", definitions=("CC-2-COUNT",)),
    rule("2", "definition", "the Act",
         "In the Criminal Code, prosecutor means the Attorney General or, where the Attorney General does not intervene, the person who institutes proceedings under the Act, and includes counsel acting for either.",
         "prosecutor means the Attorney General or", limb="PROSECUTOR",
         definitions=("CC-2-AG", "CC-2-COUNSEL", "CC-2-PERSON")),
    rule("2", "definition", "the Act",
         "In the Criminal Code, clerk of the court includes a person, by any name or title, who from time to time performs a court clerk's duties.",
         "clerk of the court includes a person, by whatever name or title he may be designated, who from time to time performs the duties of a clerk of the court",
         limb="CLERK", definitions=("CC-2-PERSON",)),
    rule("2", "definition", "the Act",
         "In the Criminal Code, counsel means a barrister or solicitor in respect of matters or things that provincial law authorizes barristers and solicitors, respectively, to do or perform in legal proceedings.",
         "counsel means a barrister or solicitor, in respect of the matters or things that barristers and solicitors, respectively, are authorized by the law of a province to do or perform in relation to legal proceedings",
         limb="COUNSEL"),
    rule("626(1)", "definition", "the Act",
         "A person qualified as a juror under provincial law and summoned as one under that law is qualified to serve as a juror in criminal proceedings in that province.",
         "is qualified to serve as a juror in criminal proceedings in that province", definitions=("CC-2-PERSON",)),
    rule("626(2)", "prohibition", "a person",
         "A person may not be disqualified, exempted or excused from criminal jury service on the ground of sex, notwithstanding the provincial law described in subsection (1). The French says prevented or exempted and does not separately state excusal; reserve outcomes turning on that wording difference.",
         "no person may be disqualified, exempted or excused from serving as a juror in criminal proceedings",
         overrides=(edge("notwithstanding", "any law of a province referred to in subsection (1)", "Notwithstanding any law of a province referred to in subsection (1)"),),
         definitions=("CC-2-PERSON",)),
    rule("626.1", "permission", "the judge before whom the accused is tried",
         "The trial judge may be the judge who presided over jury-selection matters before trial began or another judge of the same court. The French describes the judge who participated in constituting the jury or another judge of the same jurisdiction; reserve outcomes turning on those descriptions.",
         "may be either the judge who presided over matters pertaining to the selection of a jury"),
    rule("627", "permission", "the judge",
         "The judge may permit a juror with a physical disability who is otherwise qualified to serve to receive technical, personal, interpretative or other support services. The French lists technical, personal or other support and interpretation services; reserve outcomes turning on the category wording.",
         "may permit a juror with a physical disability"),
    rule("629(1)", "prohibition", "the accused or prosecutor",
         "The accused or prosecutor may challenge the jury panel only for partiality, fraud or wilful misconduct by the sheriff or other officer who returned it; a challenge on another ground is barred.",
         "may challenge the jury panel only on the ground of partiality, fraud or wilful misconduct",
         definitions=("CC-2-PROSECUTOR",)),
    rule("629(2)", "duty", "the person making the challenge",
         "A challenge under subsection (1) must be in writing and state the applicable allegation about the person who returned the panel.",
         "shall be in writing and shall state", definitions=("CC-2-PERSON",)),
    rule("629(3)", "permission", "the person challenging the panel",
         "A challenge under section 629 may use Form 40.", "may be in Form 40"),
    rule("630", "duty", "the judge",
         "When a section 629 challenge is made, the judge must determine whether its alleged ground is true.",
         "the judge shall determine whether the alleged ground of challenge is true or not",
         conditions=("A challenge is made under section 629.",)),
    rule("630", "duty", "the judge", "If satisfied that a section 629 challenge ground is true, the judge must direct a new panel to be returned.",
         "he shall direct a new panel to be returned", limb="NEW-PANEL",
         conditions=("A challenge under section 629 has been made.", "The judge is satisfied that its alleged ground is true.")),
    rule("631(1)", "duty", "the person preparing the jury-panel cards",
         "Each juror's name, panel number and address must be written on a separate card; as far as possible, the cards must be of equal size. The French requires cards of identical dimensions without the English qualification; reserve that difference.",
         "The name of each juror on a panel of jurors that has been returned, his number on the panel and his address shall be written on a separate card, and all the cards shall, as far as possible, be of equal size"),
    rule("631(2)", "duty", "the sheriff or other officer returning the panel and the clerk of the court",
         "The returning officer must deliver the subsection (1) cards to the clerk, who must place them together in a purpose-provided box and thoroughly shake them.",
         "shall deliver the cards referred to in subsection (1) to the clerk of the court",
         definitions=("CC-2-CLERK",)),
    rule("631(2.1)", "duty", "the judge",
         "If the judge considers one or two alternate jurors advisable in the interests of justice, the judge must order them before the clerk draws cards under subsection (3) or (3.1).",
         "the judge shall so order before the clerk of the court draws out the cards",
         conditions=("The judge considers one or two alternate jurors advisable in the interests of justice.",)),
    rule("631(2.2)", "permission", "the judge",
         "If the judge considers it advisable in the interests of justice, the judge may order 13 or 14 jurors instead of 12 to be sworn under this Part before the clerk draws cards under subsection (3) or (3.1).",
         "may order that 13 or 14 jurors, instead of 12, be sworn",
         conditions=("The judge considers the order advisable in the interests of justice.",)),
    rule("631(3)", "duty", "the clerk of the court",
         "If the array is not challenged, or is challenged without a direction for a new panel, the clerk draws cards one after another in open court, calls each number, confirms each respondent is the person named on that card, and continues until the judge considers enough persons have answered for a full jury and any alternate jurors ordered, after accounting for excusals, challenges and stand-by directions.",
         "the clerk of the court shall, in open court, draw out one after another the cards referred to in subsection (1), call out the number on each card as it is drawn and confirm with the person who responds that he or she is the person whose name appears on the card drawn, until the number of persons who have answered is, in the opinion of the judge, sufficient to provide a full jury and any alternate jurors ordered by the judge after allowing for orders to excuse, challenges and directions to stand by",
         conditions=("The array is not challenged, or it is challenged and the judge does not direct a new panel.",), definitions=("CC-2-CLERK", "CC-2-PERSON")),
    rule("631(3.1)", "permission", "the court or a judge of the court for the jury trial",
         "The court or a judge before which the jury trial is to be held may, if satisfied it is necessary for the proper administration of justice, order the clerk to call out each card's name and number. The French says the name may be called if it serves the proper administration of justice; it does not specify the number or the same necessity test. Reserve those differences.",
         "order the clerk of the court to call out the name and the number on each card",
         conditions=("The court or judge before which the jury trial is to be held is satisfied this is necessary for the proper administration of justice; the French states that calling the name would serve proper administration of justice.",), definitions=("CC-2-CLERK",)),
    rule("631(4)", "duty", "the clerk of the court",
         "The clerk must swear each jury member and alternate in card-draw order, and must swear any other person providing technical, personal, interpretative or other support services to a juror with a physical disability. The French describes technical, personal or other assistance and interpretation services.",
         "The clerk of the court shall swear each member of the jury, and any alternate jurors, in the order in which his or her card was drawn and shall swear any other person providing technical, personal, interpretative or other support services to a juror with a physical disability",
         definitions=("CC-2-CLERK", "CC-2-PERSON")),
    rule("631(5)", "duty", "the clerk of the court",
         "If the respondents under subsection (3) or (3.1) are insufficient for a full jury and ordered alternates, the clerk must repeat the card-drawing, calling, confirmation and swearing process until the required 12, 13 or 14 jurors and any alternates are sworn.",
         "the clerk of the court shall proceed in accordance with subsections (3), (3.1) and (4)",
         conditions=("The number of people who answer under subsection (3) or (3.1) is insufficient to provide a full jury and any alternate jurors ordered.",),
         definitions=("CC-2-CLERK", "CC-2-PERSON")),
    rule("631(6)(a)", "power", "the court or judge for the jury trial",
         "On the prosecutor's application or on its own motion, the court or judge may, if satisfied an order is necessary for the proper administration of justice, prohibit publication of a juror's identity or information that could disclose it.",
         "directing that the identity of a juror or any information that could disclose their identity shall not be published",
         conditions=("The prosecutor applies or the court or judge acts on its own motion.", "The court or judge is satisfied the order is necessary for the proper administration of justice.")),
    rule("631(6)(b)", "power", "the court or judge for the jury trial",
         "On the prosecutor's application or on its own motion, the court or judge may, if satisfied an order is necessary for the proper administration of justice, limit access to or use of information that could disclose a juror's identity.",
         "limiting access to or the use of that information",
         conditions=("The prosecutor applies or the court or judge acts on its own motion.", "The court or judge is satisfied the order is necessary for the proper administration of justice.")),
    rule("631.1", "permission", "the authority selecting jurors",
         "Electronic or other automated means may be used to select jurors if the selection remains random as required by the process in subsections 631(1) to (5).",
         "Any electronic or other automated means may be used to select jurors",
         conditions=("Jurors are selected randomly as required by the process in subsections 631(1) to (5).",)),
    rule("632", "permission", "the judge",
         "At any time before trial begins, the judge may excuse any juror from service, whether or not called under subsection 631(3) or (3.1) or challenged, for personal interest in the matter; relationship with the jury-selection judge, trial judge, prosecutor, accused, accused's counsel or a prospective witness; or personal hardship or another reasonable cause that the judge considers warrants excusal. English includes a prospective witness and any reasonable cause the judge considers warrants excusal; French refers to a witness and any valid reason the judge considers acceptable, including serious personal inconvenience. Reserve outcomes turning on these differences.",
         "The judge may, at any time before the commencement of a trial, order that any juror be excused",
         conditions=("Trial has not commenced.", "The juror has a personal interest in the matter; a relationship with the jury-selection judge, trial judge, prosecutor, accused, accused's counsel or a prospective witness; or personal hardship or another reasonable cause that, in the judge's opinion, warrants excusal. The French refers to a witness and any valid reason accepted by the judge, including serious personal inconvenience."), definitions=("CC-2-COUNSEL", "CC-2-PROSECUTOR",)),
    rule("633", "permission", "the judge",
         "The judge may direct a juror called under subsection 631(3) or (3.1) to stand by for personal hardship, maintaining public confidence in the administration of justice, or another reasonable cause. The French states any valid cause and gives serious hardship and public confidence as examples; reserve outcomes turning on the scope difference.",
         "The judge may direct a juror who has been called under subsection 631(3) or (3.1) to stand by",
         conditions=("The juror has been called under subsection 631(3) or (3.1).", "There is personal hardship, a need to maintain public confidence in the administration of justice, or another reasonable cause; French states any valid cause, with serious hardship and public confidence as examples.")),
    rule("635(1)", "duty", "the court",
         "The accused is called before the prosecutor for the first juror's challenge-for-cause declaration; for each remaining juror, the prosecutor and accused are called alternately, with the prosecutor first.",
         "The accused shall be called on before the prosecutor is called on to declare",
         definitions=("CC-2-PROSECUTOR",)),
    rule("635(2)", "duty", "jointly tried accused",
         "For a joint trial, the accused exercise defence challenges in turn, in indictment-name order or another order they agree: for the first juror before the prosecutor, and for each remaining juror before or after the prosecutor under subsection (1).",
         "all of the accused shall exercise the challenges of the defence in turn",
         conditions=("Two or more accused are to be tried together.", "The accused exercise defence challenges in indictment order or another order they agree on."),
         definitions=("CC-2-IND", "CC-2-PERSON", "CC-2-PROSECUTOR")),
]

GOLDEN = {"CC-626-1": "definition", "CC-629-1": "prohibition", "CC-631-2.2": "permission",
          "CC-631-6-a": "power", "CC-631.1": "permission", "CC-635-2": "duty"}


def lean_str(value): return json.dumps(value, ensure_ascii=False)
def lean_id(value): return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value.replace(".", "_DOT_"))
def lean_strings(values): return "[" + ", ".join(map(lean_str, values)) + "]"
def text_of(element): return " ".join("".join(element.itertext()).split())


def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for subdivision in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        node = find_labelled(node, subdivision)
        if node is None: raise ValueError(f"Missing official designation {provision}")
    return node


def load_body(path):
    root = ElementTree.parse(path).getroot()
    rows = {label: [section for section in root.findall("Body/Section") if section.findtext("Label") == label]
            for label in (*SCOPE, *DEFINITION_SCOPE)}
    if any(len(nodes) != 1 for nodes in rows.values()): raise ValueError(f"Unexpected section inventory in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    repealed = {label for label, node in body.items() if node.find("Text/Repealed") is not None}
    if repealed != {"628", "634"}: raise ValueError(f"Unexpected repeal inventory {repealed}")
    return body


def check():
    sources = [load_body(SOURCE / path) for path in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA if item["section"] in SCOPE} != set(SCOPE) - {"628", "634"}: raise ValueError("Incomplete operative scope")
    if len({item["id"] for item in DATA}) != len(DATA): raise ValueError("Duplicate rule identifier")
    provisions = {item["provision"] for item in DATA}
    local_definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    available_definitions = local_definitions
    for item in DATA:
        english, french = [provision_node(source, item["provision"]) for source in sources]
        if not text_of(french): raise ValueError(f"Missing French text for {item['id']}")
        if item["quote"] not in text_of(english): raise ValueError(f"Quote missing: {item['id']}")
        if set(item["defLinks"]) - available_definitions: raise ValueError(f"Unresolved definition link: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in text_of(english): raise ValueError(f"Override words missing: {item['id']}")
            override["targetEncoded"] = override["target"] in provisions


def render():
    lines = [f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
             "-- Criminal Code Part XX ss. 626–635. Claim #1545, inherited statement hash stmt-fac3c78f.",
             "import CaLaw.Rules", "", "set_option maxRecDepth 16384", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", ""]
    for item in DATA:
        edges = [f"{{ kind := .{e['kind']}, target := {lean_str(e['target'])}, targetEncoded := {str(e['targetEncoded']).lower()}, words := {lean_str(e['words'])}, note := {lean_str(e['note'])} }}" for e in item["overrides"]]
        lines += [f"def {lean_id(item['id'])} : Rule :=", f"  {{ id := {lean_str(item['id'])},",
                  f"    provision := {lean_str(item['provision'])},", f"    sectionLabel := {lean_str(item['section'])},",
                  f"    kind := .{item['kind']},", f"    actor := {lean_str(item['actor'])},",
                  f"    statement := {lean_str(item['statement'])},", f"    conditions := {lean_strings(item['conditions'])},",
                  "    amounts := [],", f"    overrides := [{', '.join(edges)}],", f"    quote := {lean_str(item['quote'])},",
                  f"    defLinks := {lean_strings(item['defLinks'])} }}", ""]
    local_definitions = ", ".join(f"{lean_id(item['id'])}.id" for item in DATA if item["kind"] == "definition")
    lines += [f"def sectionLabels : List String := {lean_strings((*SCOPE, *DEFINITION_SCOPE))}",
              f"def definitionIds : List String := [{local_definitions}]",
              f"def rules : List Rule := [{', '.join(lean_id(i['id']) for i in DATA)}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for rid, kind in GOLDEN.items(): lines.append(f"theorem golden_{lean_id(rid)} : {lean_id(rid)}.kind = .{kind} := by decide")
    lines += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check(); render(); EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {sum(len(i['overrides']) for i in DATA)} edges; {sum(len(i['conditions']) for i in DATA)} prose conditions")
    print("all bilingual designation, repeal, quote, override-words and section checks pass")


if __name__ == "__main__": main()

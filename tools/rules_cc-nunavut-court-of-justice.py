#!/usr/bin/env python3
"""Check and render Criminal Code Part XIX.1, Nunavut Court of Justice.

Statement hash stmt-2549595d. Scope: ss. 573, 573.1 and 573.2.
Golden cases were recorded before the rule data below: the s. 573(3)
Charter-remedy limit on a preliminary-inquiry judge; the s. 573.1(2)
review bar where another statutory right of review exists; the
s. 573.1(3)(c)(ii) committal ground; the s. 573.2(2) constitutional
exception to the habeas corpus exclusions; and the s. 573.2(3)
application of ss. 784(2) to (6). No formulas are present in this block.
"""

from collections import Counter
import json
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

from accounting import norm, packet_element

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-nunavut-court-of-justice"
MODULE = "CcNunavutCourtOfJustice"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("573", "573.1", "573.2")
CLAIM = None  # filled once the claim issue exists
HASH = "stmt-2549595d"


def rule(suffix, provision, kind, actor, statement, quote, conditions=(), overrides=(), links=()):
    section = provision.split("(")[0]
    return {"id": f"CC-{suffix}", "provision": provision, "section": section,
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides),
            "quote": quote, "formula": None, "amounts": [], "defLinks": list(links)}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "targetEncoded": False,
            "words": words, "note": note}


NCJ = "a judge of the Nunavut Court of Justice"
CA = "a judge of the Court of Appeal of Nunavut"

GOLDEN = [
 {"id": "charter_remedy_preliminary_inquiry", "facts": "A judge of the Nunavut Court of Justice presiding at a preliminary inquiry is asked to exclude evidence as a remedy under section 24 of the Canadian Charter of Rights and Freedoms.",
  "expected": "Subsection 573(2), under which the judge acts as a judge of a superior court, does not authorize the judge presiding at a preliminary inquiry to grant a remedy under section 24 of the Charter.", "rules": ["CC-573-3"]},
 {"id": "other_statutory_review", "facts": "The Attorney General applies under subsection 573.1(1) for review of a decision of a judge of the Nunavut Court of Justice relating to a subpoena, and another statutory right of review of that decision is available.",
  "expected": "The decision may not be reviewed under section 573.1 because another statutory right of review is available (paragraph 573.1(2)(b)).", "rules": ["CC-573.1-2", "CC-573.1-1"]},
 {"id": "committal_no_evidence", "facts": "At a preliminary inquiry in Nunavut the judge ordered the accused to stand trial. The accused applies for review and shows that no evidence was adduced on which a properly instructed jury acting reasonably could convict.",
  "expected": "The order to stand trial is a paragraph 573.1(1)(b) decision, and subparagraph 573.1(3)(c)(ii) supplies a ground on which the judge of the Court of Appeal of Nunavut may grant relief under subsection (4), if satisfied of it.", "rules": ["CC-573.1-1", "CC-573.1-3-C-II"]},
 {"id": "habeas_constitutional_challenge", "facts": "A person brings habeas corpus proceedings before a judge of the Court of Appeal of Nunavut against a warrant of a judge of the Nunavut Court of Justice of a kind that, in a province or territory other than Nunavut, could only be issued by a superior court of criminal jurisdiction or a judge as defined in section 552. The proceedings challenge the constitutionality of the person's detention.",
  "expected": "Paragraph 573.2(1)(a) would exclude the proceedings, but subsection 573.2(2), despite subsection (1), allows them because they challenge the constitutionality of the person's detention or confinement.", "rules": ["CC-573.2-1", "CC-573.2-2"]},
 {"id": "habeas_784_applies", "facts": "Habeas corpus proceedings are brought under subsection 573.2(2).",
  "expected": "Subsections 784(2) to (6) apply to the proceedings.", "rules": ["CC-573.2-3"]},
]

DATA = [
 rule("573-1", "573(1)", "power", NCJ,
      "A judge of the Nunavut Court of Justice may exercise the powers and perform the duties and functions that this Act assigns to a court of criminal jurisdiction, a summary conviction court, a judge, a provincial court judge, a justice or a justice of the peace.",
      "may be exercised or performed by a judge of the Nunavut Court of Justice",
      ("The power, duty or function is one to be exercised or performed under this Act by a court of criminal jurisdiction, a summary conviction court, a judge, a provincial court judge, a justice or a justice of the peace.",),
      links=("CC-2-PROVINCIAL-COURT-JUDGE", "CC-2-JUSTICE")),
 rule("573-2", "573(2)", "definition", "the Act",
      "A power exercised, or a duty or function performed, by a judge of the Nunavut Court of Justice under subsection 573(1) is exercised or performed by that judge as a judge of a superior court.",
      "is exercised or performed by that judge as a judge of a superior court",
      ("The power, duty or function is exercised or performed under subsection 573(1).",)),
 rule("573-3", "573(3)", "prohibition", NCJ + " presiding at a preliminary inquiry",
      "Subsection 573(2) does not authorize a judge of the Nunavut Court of Justice who is presiding at a preliminary inquiry to grant a remedy under section 24 of the Canadian Charter of Rights and Freedoms.",
      "does not authorize a judge of the Nunavut Court of Justice who is presiding at a preliminary inquiry to grant a remedy under section 24",
      ("The judge of the Nunavut Court of Justice is presiding at a preliminary inquiry.",),
      overrides=(edge("exception", "573(2)", "Subsection (2) does not authorize",
                      "Limits the superior-court status conferred by subsection 573(2) for a judge presiding at a preliminary inquiry."),)),

 rule("573.1-1", "573.1(1)", "permission", "the Attorney General, the accused, or any person directly affected by the decision or order",
      "The Attorney General, the accused, or any person directly affected by the decision or order may apply to a judge of the Court of Appeal of Nunavut for review of a decision or order of a judge of the Nunavut Court of Justice that (a) relates to a warrant or summons; (b) relates to the conduct of a preliminary inquiry, including an order under subsection 548(1); (c) relates to a subpoena; (d) relates to the publication or broadcasting of information or access to the court room for all or part of the proceedings; (e) refuses to quash an information or indictment; or (f) relates to the detention, disposal or forfeiture of any thing seized under a warrant or order.",
      "An application for review may be made by the Attorney General or the accused, or by any person directly affected by the decision or order",
      ("The decision or order is one of a judge of the Nunavut Court of Justice.",
       "The decision or order falls within one of paragraphs 573.1(1)(a) to (f).",
       "The applicant is the Attorney General, the accused, or a person directly affected by the decision or order."),
      links=("CC-2-AG", "CC-2-PERSON", "CC-2-IND")),
 rule("573.1-2", "573.1(2)", "prohibition", "the Act",
      "A decision or order may not be reviewed under section 573.1 if (a) it is of a kind that could only be made in a province or a territory other than Nunavut by a superior court of criminal jurisdiction or a judge as defined in section 552, or (b) another statutory right of review is available.",
      "A decision or order may not be reviewed under this section if",
      ("The decision or order is of a kind that could only be made elsewhere than Nunavut by a superior court of criminal jurisdiction or a judge as defined in section 552, or another statutory right of review is available.",),
      overrides=(edge("exception", "573.1(1)", "may not be reviewed under this section",
                      "Bars review under section 573.1 in the two paragraph 573.1(2)(a) and (b) cases."),)),
]

G3 = "The decision or order under review is one mentioned in subsection 573.1(1)."
def ground(suffix, provision, scope_cond, text, quote, links=()):
    return rule(suffix, provision, "applicationGate", CA,
                "Ground for relief on review: the judge of the Court of Appeal of Nunavut may grant relief under subsection 573.1(4) only if the judge is satisfied that, " + text,
                quote, (G3, scope_cond), links=links)

DATA += [
 ground("573.1-3-A-I", "573.1(3)(a)(i)", "The ground is relied on for any decision or order mentioned in subsection 573.1(1).",
        "in the case of any decision or order mentioned in subsection (1), the judge of the Nunavut Court of Justice failed to observe a principle of natural justice or failed or refused to exercise the judge's jurisdiction.",
        "failed to observe a principle of natural justice or failed or refused to exercise the judge's jurisdiction"),
 ground("573.1-3-A-II", "573.1(3)(a)(ii)", "The ground is relied on for any decision or order mentioned in subsection 573.1(1).",
        "in the case of any decision or order mentioned in subsection (1), the decision or order was made as a result of an irrelevant consideration or for an improper purpose.",
        "the decision or order was made as a result of an irrelevant consideration or for an improper purpose"),
 ground("573.1-3-B-I", "573.1(3)(b)(i)", "The decision or order is one mentioned in paragraph 573.1(1)(a) (relating to a warrant or summons).",
        "in the case of a decision or order mentioned in paragraph (1)(a), the judge failed to comply with a statutory requirement for the making of the decision or order.",
        "the judge failed to comply with a statutory requirement for the making of the decision or order"),
 ground("573.1-3-B-II", "573.1(3)(b)(ii)", "The decision or order is one mentioned in paragraph 573.1(1)(a) (relating to a warrant or summons).",
        "in the case of a decision or order mentioned in paragraph (1)(a), the decision or order was made in the absence of any evidence that a statutory requirement for the making of the decision or order was met.",
        "the decision or order was made in the absence of any evidence that a statutory requirement for the making of the decision or order was met"),
 ground("573.1-3-B-III", "573.1(3)(b)(iii)", "The decision or order is one mentioned in paragraph 573.1(1)(a) (relating to a warrant or summons).",
        "in the case of a decision or order mentioned in paragraph (1)(a), the decision or order was made as a result of reckless disregard for the truth, fraud, intentional misrepresentation of material facts or intentional omission to state material facts.",
        "reckless disregard for the truth, fraud, intentional misrepresentation of material facts or intentional omission to state material facts"),
 ground("573.1-3-B-IV", "573.1(3)(b)(iv)", "The decision or order is one mentioned in paragraph 573.1(1)(a) (relating to a warrant or summons).",
        "in the case of a decision or order mentioned in paragraph (1)(a), the warrant is so vague or lacking in particularity that it authorizes an unreasonable search.",
        "the warrant is so vague or lacking in particularity that it authorizes an unreasonable search"),
 ground("573.1-3-B-V", "573.1(3)(b)(v)", "The decision or order is one mentioned in paragraph 573.1(1)(a) (relating to a warrant or summons).",
        "in the case of a decision or order mentioned in paragraph (1)(a), the warrant lacks a material term or condition that is required by law.",
        "the warrant lacks a material term or condition that is required by law"),
 ground("573.1-3-C-I", "573.1(3)(c)(i)", "The decision or order is one mentioned in paragraph 573.1(1)(b) (relating to the conduct of a preliminary inquiry).",
        "in the case of a decision or order mentioned in paragraph (1)(b), the judge of the Nunavut Court of Justice failed to follow a mandatory provision of this Act relating to the conduct of a preliminary inquiry.",
        "failed to follow a mandatory provision of this Act relating to the conduct of a preliminary inquiry"),
 ground("573.1-3-C-II", "573.1(3)(c)(ii)", "The decision or order is one mentioned in paragraph 573.1(1)(b) (relating to the conduct of a preliminary inquiry).",
        "in the case of a decision or order mentioned in paragraph (1)(b), the judge of the Nunavut Court of Justice ordered the accused to stand trial when there was no evidence adduced on which a properly instructed jury acting reasonably could convict.",
        "ordered the accused to stand trial when there was no evidence adduced on which a properly instructed jury acting reasonably could convict"),
 ground("573.1-3-C-III", "573.1(3)(c)(iii)", "The decision or order is one mentioned in paragraph 573.1(1)(b) (relating to the conduct of a preliminary inquiry).",
        "in the case of a decision or order mentioned in paragraph (1)(b), the judge of the Nunavut Court of Justice discharged the accused when there was some evidence adduced on which a properly instructed jury acting reasonably could convict.",
        "discharged the accused when there was some evidence adduced on which a properly instructed jury acting reasonably could convict"),
 ground("573.1-3-D", "573.1(3)(d)", "The decision or order is one mentioned in paragraph 573.1(1)(c) or (d) (relating to a subpoena, or to publication, broadcasting or access to the court room).",
        "in the case of a decision or order mentioned in paragraph (1)(c) or (d), the judge of the Nunavut Court of Justice erred in law.",
        "the judge of the Nunavut Court of Justice erred in law"),
 ground("573.1-3-E-I", "573.1(3)(e)(i)", "The decision or order is one mentioned in paragraph 573.1(1)(e) (a refusal to quash an information or indictment).",
        "in the case of a decision or order mentioned in paragraph (1)(e), the information or indictment failed to give the accused notice of the charge.",
        "the information or indictment failed to give the accused notice of the charge", links=("CC-2-IND",)),
 ground("573.1-3-E-II", "573.1(3)(e)(ii)", "The decision or order is one mentioned in paragraph 573.1(1)(e) (a refusal to quash an information or indictment).",
        "in the case of a decision or order mentioned in paragraph (1)(e), the judge of the Nunavut Court of Justice did not have jurisdiction to try the offence.",
        "the judge of the Nunavut Court of Justice did not have jurisdiction to try the offence"),
 ground("573.1-3-E-III", "573.1(3)(e)(iii)", "The decision or order is one mentioned in paragraph 573.1(1)(e) (a refusal to quash an information or indictment).",
        "in the case of a decision or order mentioned in paragraph (1)(e), the provision creating the offence alleged to have been committed by the accused is unconstitutional.",
        "the provision creating the offence alleged to have been committed by the accused is unconstitutional"),
 ground("573.1-3-F-I", "573.1(3)(f)(i)", "The decision or order is one mentioned in paragraph 573.1(1)(f) (relating to detention, disposal or forfeiture of a thing seized).",
        "in the case of a decision or order mentioned in paragraph (1)(f), the judge failed to comply with a statutory requirement for the making of the decision or order.",
        "the judge failed to comply with a statutory requirement for the making of the decision or order"),
 ground("573.1-3-F-II", "573.1(3)(f)(ii)", "The decision or order is one mentioned in paragraph 573.1(1)(f) (relating to detention, disposal or forfeiture of a thing seized).",
        "in the case of a decision or order mentioned in paragraph (1)(f), the decision or order was made in the absence of any evidence that a statutory requirement for the making of the decision or order was met.",
        "the decision or order was made in the absence of any evidence that a statutory requirement for the making of the decision or order was met"),
 ground("573.1-3-F-III", "573.1(3)(f)(iii)", "The decision or order is one mentioned in paragraph 573.1(1)(f) (relating to detention, disposal or forfeiture of a thing seized).",
        "in the case of a decision or order mentioned in paragraph (1)(f), the decision or order was made as a result of reckless disregard for the truth, fraud, intentional misrepresentation of material facts or intentional omission to state material facts.",
        "reckless disregard for the truth, fraud, intentional misrepresentation of material facts or intentional omission to state material facts"),
]

H4 = "The application for review is being heard."
def power4(suffix, provision, text, quote, extra=()):
    return rule(suffix, provision, "power", CA,
                "On the hearing of the application for review, the judge of the Court of Appeal of Nunavut may " + text + " Subsection 573.1(4) permits the judge to do one or more of the things listed in its paragraphs.",
                quote, (H4, "The judge may grant relief under subsection 573.1(4) only if satisfied of a ground in subsection 573.1(3).") + tuple(extra))

DATA += [
 power4("573.1-4-A", "573.1(4)(a)", "order a judge of the Nunavut Court of Justice to do any act or thing that the judge or any other judge of that court failed or refused to do or has delayed in doing.",
        "order a judge of the Nunavut Court of Justice to do any act or thing that the judge or any other judge of that court failed or refused to do or has delayed in doing"),
 power4("573.1-4-B", "573.1(4)(b)", "prohibit or restrain a decision, order or proceeding of a judge of the Nunavut Court of Justice.",
        "prohibit or restrain a decision, order or proceeding of a judge of the Nunavut Court of Justice"),
 power4("573.1-4-C", "573.1(4)(c)", "declare invalid or unlawful, quash or set aside, in whole or in part, a decision, order or proceeding of a judge of the Nunavut Court of Justice.",
        "declare invalid or unlawful, quash or set aside, in whole or in part, a decision, order or proceeding of a judge of the Nunavut Court of Justice"),
 power4("573.1-4-D", "573.1(4)(d)", "refer back for determination, in accordance with any directions that the judge considers appropriate, a decision, order or proceeding of a judge of the Nunavut Court of Justice.",
        "refer back for determination in accordance with any directions that the judge considers to be appropriate"),
 power4("573.1-4-E", "573.1(4)(e)", "grant any remedy under subsection 24(1) of the Canadian Charter of Rights and Freedoms.",
        "grant any remedy under subsection 24(1) of the"),
 power4("573.1-4-F", "573.1(4)(f)", "refuse to grant any relief if the judge is of the opinion that no substantial wrong or miscarriage of justice has occurred or that the subject-matter of the application should be determined at trial or on appeal.",
        "refuse to grant any relief if the judge is of the opinion that no substantial wrong or miscarriage of justice has occurred",
        ("The judge is of the opinion that no substantial wrong or miscarriage of justice has occurred, or that the subject-matter of the application should be determined at trial or on appeal.",)),
 power4("573.1-4-G", "573.1(4)(g)", "dismiss the application.", "dismiss the application"),

 rule("573.1-5", "573.1(5)", "power", CA,
      "If an application for review is made, a judge of the Court of Appeal of Nunavut may make any interim order that the judge considers appropriate pending the final disposition of the application for review.",
      "may make any interim order that the judge considers appropriate pending the final disposition of the application for review",
      ("An application for review is made.", "The interim order operates pending the final disposition of the application for review.")),
 rule("573.1-6", "573.1(6)", "duty", "a person who proposes to make an application for review",
      "A person who proposes to make an application for review shall do so in the manner and within the period that may be directed by rules of court, subject to the power of a judge of the Court of Appeal of Nunavut to extend any period specified in the rules at any time.",
      "shall do so in the manner and within the period that may be directed by rules of court",
      ("The person proposes to make an application for review under section 573.1.",),
      overrides=(edge("exception", "the period specified in the rules of court", "except that a judge of the Court of Appeal of Nunavut may at any time extend any period specified in the rules",
                      "The extension power qualifies the duty to apply within the period directed by the rules of court."),)),
 rule("573.1-6-EXT", "573.1(6)", "power", CA,
      "A judge of the Court of Appeal of Nunavut may at any time extend any period specified in the rules of court for making an application for review.",
      "may at any time extend any period specified in the rules"),
 rule("573.1-7", "573.1(7)", "permission", "a person appealing a decision or order made under subsection 573.1(4)",
      "An appeal lies to the Court of Appeal of Nunavut against a decision or order made under subsection 573.1(4). The provisions of Part XXI apply, with any modifications that the circumstances require, to the appeal.",
      "An appeal lies to the Court of Appeal of Nunavut against a decision or order made under subsection (4)",
      ("The decision or order appealed from was made under subsection 573.1(4).",)),

 rule("573.2-1", "573.2(1)", "permission", "a person bringing habeas corpus proceedings",
      "Habeas corpus proceedings may be brought before a judge of the Court of Appeal of Nunavut in respect of an order made or warrant issued by a judge of the Nunavut Court of Justice, except where (a) the order or warrant is of a kind that could only be made or issued in a province or a territory other than Nunavut by a superior court of criminal jurisdiction or a judge as defined in section 552, or (b) another statutory right of review or appeal is available. Subsection 573.2(2) preserves the proceedings despite these exclusions where they challenge the constitutionality of a person's detention or confinement.",
      "proceedings may be brought before a judge of the Court of Appeal of Nunavut in respect of an order made or warrant issued by a judge of the Nunavut Court of Justice",
      ("The proceedings concern an order made or warrant issued by a judge of the Nunavut Court of Justice.",
       "Neither exclusion in paragraph 573.2(1)(a) or (b) applies, unless subsection 573.2(2) applies."),
      overrides=(edge("exception", "573.2(1)(a) and (b)", "except where",
                      "The two exclusions are stated in paragraphs 573.2(1)(a) and (b); subsection 573.2(2) overrides them for constitutional challenges."),)),
 rule("573.2-2", "573.2(2)", "saving", "a person bringing habeas corpus proceedings",
      "Despite subsection 573.2(1), habeas corpus proceedings may be brought before a judge of the Court of Appeal of Nunavut with respect to an order or warrant of a judge of the Nunavut Court of Justice if the proceedings are brought to challenge the constitutionality of a person's detention or confinement.",
      "proceedings may be brought before a judge of the Court of Appeal of Nunavut with respect to an order or warrant of a judge of the Nunavut Court of Justice",
      ("The proceedings are brought to challenge the constitutionality of a person's detention or confinement.",),
      overrides=(edge("notwithstanding", "573.2(1)", "Despite subsection (1)",
                      "Preserves habeas corpus proceedings for a constitutional challenge to detention or confinement despite the subsection (1) exclusions."),),
      links=("CC-2-PERSON",)),
 rule("573.2-3", "573.2(3)", "applicationGate", "the Act",
      "Subsections 784(2) to (6) apply in respect of any proceedings brought under subsection 573.2(1) or (2).",
      "apply in respect of any proceedings brought under subsection (1) or (2)",
      ("The proceedings were brought under subsection 573.2(1) or (2).",)),
]

COMBOS = [
 ("CC-573-3", "573(2)", "exception"),
 ("CC-573.1-2", "573.1(1)", "exception"),
 ("CC-573.1-6", "the period specified in the rules of court", "exception"),
 ("CC-573.2-1", "573.2(1)(a) and (b)", "exception"),
 ("CC-573.2-2", "573.2(1)", "notwithstanding"),
]

def lean_str(s): return json.dumps(s, ensure_ascii=False)
def lname(s): return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", s)


def render(rules, labels, definition_ids):
    claim = f"Claim #{CLAIM}, " if CLAIM else ""
    lines = [f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
             f"-- {claim}{HASH}. Criminal Code Part XIX.1, ss. 573, 573.1 and 573.2.",
             "import CaLaw.Rules", "import CaLaw.Rules.FoundationsGeneral",
             "import CaLaw.Rules.CcAppealsSupremeCourt",
             "import CaLaw.Rules.CcJuryQualificationsEmpanelling",
             "import CaLaw.Rules.CcJuryPriorConvictionsJurisdiction", "",
             "set_option maxRecDepth 16384", "set_option maxHeartbeats 0", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", "",
             f"def sectionLabels : List String := [{', '.join(map(lean_str, labels))}]",
             "def definitionIds : List String := [" + ", ".join(definition_ids) + "]", ""]
    for r in rules:
        lines += [f"def {lname(r['id'])} : Rule :=", f"  {{ id := {lean_str(r['id'])},",
                  f"    provision := {lean_str(r['provision'])},",
                  f"    sectionLabel := {lean_str(r['section'])},", f"    kind := .{r['kind']},",
                  f"    actor := {lean_str(r['actor'])},", f"    statement := {lean_str(r['statement'])},",
                  "    conditions := [" + ", ".join(map(lean_str, r['conditions'])) + "],",
                  "    overrides := [" + ", ".join("{ kind := ."+e['kind']+", target := "+lean_str(e['target'])+
                  ", targetEncoded := "+str(e['targetEncoded']).lower()+", words := "+lean_str(e['words'])+
                  ", note := "+lean_str(e['note'])+" }" for e in r['overrides']) + "],",
                  f"    quote := {lean_str(r['quote'])},", "    formula := none,", "    amounts := [],",
                  "    defLinks := [" + ", ".join(map(lean_str, r['defLinks'])) + "] }", ""]
    lines += ["def rules : List Rule := [" + ", ".join(lname(r['id']) for r in rules) + "]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for i, (rid, target, kind) in enumerate(COMBOS, 1):
        lines += [f"theorem combo_{i} : edgeExists rules {lean_str(rid)} {lean_str(target)} .{kind} = true := by decide", ""]
    lines += [f"end CaLaw.Rules.{MODULE}", ""]
    out = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
    out.parent.mkdir(parents=True, exist_ok=True); out.write_text("\n".join(lines), encoding="utf-8")


DEFS = {
    "CC-2-AG": "FoundationsGeneral.rule_CC_2_AG.id",
    "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
    "CC-2-PROVINCIAL-COURT-JUDGE": "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id",
    "CC-2-COURT-OF-APPEAL": "CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL.id",
    "CC-2-IND": "CcJuryQualificationsEmpanelling.rule_CC_2_IND.id",
    "CC-2-JUSTICE": "CcJuryPriorConvictionsJurisdiction.rule_CC_2_JUSTICE.id",
}


def main():
    sources = {}
    for lang, folder in (("en", "eng/acts"), ("fr", "fra/lois")):
        root = ET.parse(SOURCE / folder / "C-46.xml").getroot()
        parents = {child: parent for parent in root.iter() for child in parent}
        sections = {}
        for el in root.iter("Section"):
            lab = next((c.text for c in el if c.tag == "Label"), None)
            if lab in SCOPE: sections[lab] = el
        sources[lang] = sections, parents
    def_ids = set(DEFS)
    provisions = {r["provision"] for r in DATA}
    failures = []
    for r in DATA:
        for lang in ("en", "fr"):
            sections, parents = sources[lang]
            el = sections.get(r["section"])
            if el is None: failures.append(f"{r['id']}: missing {lang} section"); continue
            packet = packet_element(el, parents, r)
            # French paragraph 573.1(3)a) is not subdivided into (i) and (ii);
            # both English subparagraphs sit in that one French paragraph.
            fr_unsplit = lang == "fr" and r["provision"] in ("573.1(3)(a)(i)", "573.1(3)(a)(ii)")
            if packet is None and fr_unsplit:
                packet = packet_element(el, parents, {**r, "provision": "573.1(3)(a)"})
            if packet is None and (lang == "en" or "(" in r["provision"]):
                failures.append(f"{r['id']}: missing {lang} provision")
            if lang == "en" and (packet is None or norm(r["quote"]) not in norm(" ".join(packet.itertext()))):
                failures.append(f"{r['id']}: quote not in {lang} provision")
            for e in r["overrides"]:
                if lang == "en" and (packet is None or norm(e["words"]) not in norm(" ".join(packet.itertext()))):
                    failures.append(f"{r['id']}: override words not in {lang} provision")
        if set(r["defLinks"]) - def_ids: failures.append(f"{r['id']}: unresolved definition link")
        for e in r["overrides"]:
            e["targetEncoded"] = e["kind"] != "deeming" and e["target"] in provisions
    ids = [r["id"] for r in DATA]
    if len(ids) != len(set(ids)): failures.append("duplicate rule ids")
    if len(DATA) > 60: failures.append("estimated rule sizing trigger exceeded")
    if len(GOLDEN) < 3 or len({c["id"] for c in GOLDEN}) != len(GOLDEN):
        failures.append("golden corpus must contain at least three unique cases")
    rule_ids = set(ids)
    for case in GOLDEN:
        if not case.get("facts") or not case.get("expected") or set(case.get("rules", [])) - rule_ids:
            failures.append(f"{case.get('id')}: incomplete golden case or unknown rule reference")
    for r in DATA:
        if r["provision"] != r["section"] and not r["provision"].startswith(r["section"] + "("):
            failures.append(f"{r['id']}: provision/section mismatch")
    covered = {r["section"] for r in DATA}
    if covered != set(SCOPE): failures.append(f"sections covered {sorted(covered)} != scope")
    if failures:
        print("CHECK FAILURES:\n" + "\n".join("- " + x for x in failures)); sys.exit(1)
    used = sorted({d for r in DATA for d in r["defLinks"]})
    render(DATA, list(SCOPE), [DEFS[d] for d in used])
    (ROOT / "results" / f"{BLOCK}-rules.json").write_text(json.dumps(DATA, indent=1, ensure_ascii=False)+"\n", encoding="utf-8")
    (ROOT / "results" / f"{BLOCK}-golden.json").write_text(json.dumps(GOLDEN, indent=2, ensure_ascii=False)+"\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    kinds = Counter(r["kind"] for r in DATA)
    ncond = sum(len(r["conditions"]) for r in DATA)
    print(f"{BLOCK}: {len(DATA)} rules ({dict(sorted(kinds.items()))}); {len(edges)} override edges ({sum(e['targetEncoded'] for e in edges)} resolved inside the block, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in DATA)} definition links; 0 formulas; {len(COMBOS)} combinations; {len(GOLDEN)} golden cases; {ncond} prose conditions")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__": main()

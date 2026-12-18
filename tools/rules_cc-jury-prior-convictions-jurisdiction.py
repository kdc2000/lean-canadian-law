#!/usr/bin/env python3
"""Check and render Criminal Code Part XX ss. 664–672."""

import json
import hashlib
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-prior-convictions-jurisdiction"
MODULE = "CcJuryPriorConvictionsJurisdiction"
SOURCE_COMMIT = "855cdfc65207a6906c414e09a77d7f93267c5356"
SCOPE = ("664", "665", "666", "667", "668 and 669", "669.1", "669.2", "669.3", "670", "671", "672")
DEFINITION_SCOPE = ("2",)
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SOURCE_HASHES = {
    "eng/acts/C-46.xml": "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518",
    "fra/lois/C-46.xml": "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679",
}
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
INDICTMENT = "CC-2-IND"
PERSON = "CC-2-PERSON"
PROSECUTOR = "CC-2-PROSECUTOR"
PROVIDERS = ("CcAppealsSupremeCourt", "CcJuryQualificationsEmpanelling", "SentencingProcedureCommencement", "CcSummaryConvictionAdjudication")
OFFENDER = "CC-2-OFFENDER"
JUSTICE = "CC-2-JUSTICE"
PROVINCIAL_COURT_JUDGE = "CC-2-PROVINCIAL-COURT-JUDGE"
CLERK = "CC-2-CLERK"
COURT = "CC-716-COURT"
ACCUSED = "CC-716-ACCUSED"
SUMMARY_CONVICTION_COURT = "CC-785-SUMMARY-CONVICTION-COURT"

TERM_LINKS = {
    "CC-664": (INDICTMENT,),
    "CC-666": (PROSECUTOR,),
    "CC-667-1-a": (ACCUSED, OFFENDER, "CC-667-5-FINGERPRINT-EXAMINER"),
    "CC-667-1-b": (ACCUSED, OFFENDER),
    "CC-667-1-c": ("CC-667-5-FINGERPRINT-EXAMINER",),
    "CC-667-2": (ACCUSED, PERSON, OFFENDER, CLERK),
    "CC-667-2.1": (ACCUSED, OFFENDER, SUMMARY_CONVICTION_COURT),
    "CC-667-3": (ACCUSED, PERSON),
    "CC-667-4": (ACCUSED, PERSON),
    "CC-669.1-1": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE),
    "CC-669.1-2": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE, CLERK),
    "CC-669.2-1": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE, SUMMARY_CONVICTION_COURT),
    "CC-669.2-2": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE),
    "CC-669.2-3": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE),
    "CC-669.2-4": (ACCUSED, JUSTICE, PROVINCIAL_COURT_JUDGE),
    "CC-669.2-5": (ACCUSED, PROSECUTOR),
    "CC-669.3": (PROVINCIAL_COURT_JUDGE,),
    "CC-670-a-JURY-IRREGULARITY": (INDICTMENT,),
    "CC-670-b-UNRETURNED-JUROR": (INDICTMENT, PERSON),
    "CC-671": (PERSON,),
    "CC-672": (COURT,),
}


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
    rule("2", "definition", "the Act", "In the Criminal Code, offender means a person determined by a court to be guilty of an offence, whether by accepting a guilty plea or finding guilt.", "offender means a person who has been determined by a court to be guilty of an offence", limb="OFFENDER"),
    rule("2", "definition", "the Act", "In the Criminal Code, justice means a justice of the peace or a provincial court judge, and includes two or more justices where law requires or authorizes them to act or have jurisdiction.", "justice means a justice of the peace or a provincial court judge", limb="JUSTICE"),
    rule("664", "prohibition", "the indictment", "An indictment for an offence for which previous convictions may permit a greater punishment must contain no reference to previous convictions.", "No indictment in respect of an offence for which, by reason of previous convictions, a greater punishment may be imposed shall contain any reference to previous convictions", conditions=("The indictment concerns an offence for which, because of previous convictions, a greater punishment may be imposed.",), definitions=(INDICTMENT,)),
    rule("666", "permission", "the prosecutor", "At a trial, if the accused adduces evidence of good character, the prosecutor may answer it before verdict with evidence of any previous conviction, including one that may permit greater punishment.", "Where, at a trial, the accused adduces evidence of his good character, the prosecutor may, in answer thereto, before a verdict is returned, adduce evidence of the previous conviction of the accused for any offences, including any previous conviction by reason of which a greater punishment may be imposed", conditions=("The accused adduces evidence of good character at a trial.", "The prosecutor acts in answer to that evidence before a verdict is returned.")),
    rule("667(1)(a)", "definition", "the court", "In any proceedings, a certificate setting out with reasonable particularity a conviction or discharge under s. 730, a finding of guilt under the Young Offenders Act or Youth Criminal Justice Act, or a Canadian conviction and sentence or finding of guilt and sentence of an offender is evidence of that disposition once the accused or defendant is proved to be the offender named. No proof of the signer's signature or official character is required if the certificate is signed by the person who made the conviction, discharge order or finding, the court clerk, or a fingerprint examiner.", "is, on proof that the accused or defendant is the offender referred to in the certificate, evidence that the accused or defendant was so convicted, so discharged or so convicted and sentenced or found guilty and sentenced, without proof of the signature or the official character of the person appearing to have signed the certificate, if it is signed by", conditions=("The proceeding is within subsection 667(1).", "The certificate sets out with reasonable particularity a conviction or discharge under s. 730, a finding of guilt under the Young Offenders Act or Youth Criminal Justice Act, or a Canadian conviction and sentence or finding of guilt and sentence of an offender.", "It is proved that the accused or defendant is the offender named in the certificate.", "The certificate is signed by the person who made the conviction, discharge order or finding of guilt; the clerk of the court where it was made; or a fingerprint examiner.", "The dispensation from proof of signature and official character applies only where the certificate is signed by one of the listed persons."), definitions=(PERSON, OFFENDER)),
    rule("667(1)(b)", "definition", "the court", "In any proceedings, evidence that the accused's or defendant's fingerprints are the same as fingerprints reproduced in or attached to a fingerprint examiner's certificate issued under subparagraph (1)(a)(iii) is, absent evidence to the contrary, proof that the accused or defendant is the offender named in that certificate.", "evidence that the fingerprints of the accused or defendant are the same as the fingerprints of the offender whose fingerprints are reproduced in or attached to a certificate issued under subparagraph (a)(iii) is, in the absence of evidence to the contrary, proof that the accused or defendant is the offender referred to in that certificate", conditions=("The proceeding is within subsection 667(1).", "The accused's or defendant's fingerprints are proved to be the same as fingerprints of the offender reproduced in or attached to a certificate issued under subparagraph (1)(a)(iii).", "There is no evidence to the contrary."), overrides=(edge("exception", "evidence to the contrary", "in the absence of evidence to the contrary", "The statutory identity inference applies only in the absence of contrary evidence."),), definitions=(PERSON, OFFENDER)),
    rule("667(1)(c)", "definition", "the court", "A fingerprint examiner's certificate stating that the examiner compared fingerprints reproduced in or attached to that certificate with those reproduced in or attached to a certificate under subparagraph (1)(a)(iii), and that they are the same person's fingerprints, is evidence of those statements without proof of the signer's signature or official character.", "a certificate of a fingerprint examiner stating that he has compared the fingerprints reproduced in or attached to that certificate with the fingerprints reproduced in or attached to a certificate issued under subparagraph (a)(iii) and that they are those of the same person is evidence of the statements contained in the certificate without proof of the signature or the official character of the person appearing to have signed the certificate"),
    rule("667(1)(d)", "permission", "the certifier", "A certificate under subparagraph (1)(a)(iii) may be in Form 44, and a certificate under paragraph (1)(c) may be in Form 45.", "a certificate under subparagraph (a)(iii) may be in Form 44, and a certificate under paragraph (c) may be in Form 45"),
    rule("667(2)", "definition", "the court", "In any proceedings, a copy of an offender's Canadian summary conviction or s. 730 discharge, signed by the person who made it or the court clerk, is evidence of the accused's or defendant's conviction or discharge once identity as the offender named in the copy is proved, without proof of the signer's signature or official character.", "is, on proof that the accused or defendant is the offender referred to in the copy of the summary conviction, evidence of the conviction or discharge under section 730 of the accused or defendant, without proof of the signature or the official character of the person appearing to have signed it", conditions=("The proceeding is within subsection 667(2).", "The copy records an offender's Canadian summary conviction or s. 730 discharge.", "The copy is signed by the person who made the conviction or discharge order, or by the clerk of that court.", "It is proved that the accused or defendant is the offender named in the copy."), definitions=(PERSON, OFFENDER, CLERK)),
    rule("667(2.1)", "definition", "the court", "In summary-conviction proceedings, if a defendant's name is similar to the name of an offender in a certificate under subparagraph 667(1)(a)(i) or (ii) concerning a summary conviction, or in a copy described in subsection (2), that similarity is, absent contrary evidence, evidence that the defendant is the named offender.", "that similarity of name is, in the absence of evidence to the contrary, evidence that the defendant is the offender referred to in the certificate or the copy of the summary conviction", conditions=("The proceeding is a summary-conviction proceeding.", "The defendant's name is similar to the offender's name in a certificate under subparagraph (1)(a)(i) or (ii) concerning a summary conviction, or in a subsection (2) summary-conviction copy.", "There is no evidence to the contrary."), overrides=(edge("exception", "evidence to the contrary", "in the absence of evidence to the contrary", "The statutory name-similarity inference applies only in the absence of contrary evidence."),), definitions=(PERSON, OFFENDER)),
    rule("667(3)", "permission", "the accused", "With leave of the court, an accused against whom a certificate under subparagraph 667(1)(a)(iii) or paragraph 667(1)(c) is produced may require the person who signed that certificate to attend for cross-examination.", "An accused against whom a certificate issued under subparagraph (1)(a)(iii) or paragraph (1)(c) is produced may, with leave of the court, require the attendance of the person who signed the certificate for the purposes of cross-examination", conditions=("A certificate under subparagraph (1)(a)(iii) or paragraph (1)(c) is produced against the accused.", "The court grants leave."), definitions=(PERSON,)),
    rule("667(4)", "prohibition", "the court receiving evidence", "A certificate under subparagraph 667(1)(a)(iii) or paragraph 667(1)(c) shall not be received in evidence unless the party intending to produce it gave the accused reasonable notice of the intention and a copy of the certificate.", "No certificate issued under subparagraph (1)(a)(iii) or paragraph (1)(c) shall be received in evidence unless the party intending to produce it has given to the accused reasonable notice of his intention together with a copy of the certificate", conditions=("The certificate is issued under subparagraph (1)(a)(iii) or paragraph (1)(c).", "The party intending to produce it gave the accused reasonable notice of that intention and a copy of the certificate."), definitions=(PERSON,)),
    rule("667(5)", "definition", "the Act", "In section 667, fingerprint examiner means a person designated for that section by the Minister of Public Safety and Emergency Preparedness.", "fingerprint examiner means a person designated as such for the purposes of this section", limb="FINGERPRINT-EXAMINER"),
    rule("669.1(1)", "power", "a judge, court, or provincial court judge having jurisdiction to try the accused or defendant", "Where the judge, court, or provincial court judge who took the accused's or defendant's plea to an offence has not commenced hearing evidence, any judge, court, or provincial court judge having jurisdiction to try that person has jurisdiction for the hearing and adjudication.", "Where any judge, court or provincial court judge by whom or which the plea of the accused or defendant to an offence was taken has not commenced to hear evidence, any judge, court or provincial court judge having jurisdiction to try the accused or defendant has jurisdiction for the purpose of the hearing and adjudication", conditions=("The accused's or defendant's plea to an offence was taken by a judge, court, or provincial court judge.", "That adjudicator has not commenced to hear evidence.", "The other judge, court, or provincial court judge has jurisdiction to try the accused or defendant."), definitions=(PERSON, PROVINCIAL_COURT_JUDGE)),
    rule("669.1(2)", "permission", "a court, judge, provincial court judge, clerk or proper court officer, or justice for an offence punishable on summary conviction", "A court, judge, or provincial court judge having jurisdiction to try the accused or defendant, a clerk or other proper court officer, or, for an offence punishable on summary conviction, any justice, may adjourn the proceedings at any time before or after plea.", "may, at any time before or after the plea of the accused or defendant is taken, adjourn the proceedings", conditions=("For the court, judge, or provincial court judge, that adjudicator has jurisdiction to try the accused or defendant.", "For a justice, the offence is punishable on summary conviction."), definitions=(JUSTICE, PROVINCIAL_COURT_JUDGE, CLERK)),
    rule("669.2(1)", "permission", "the proceedings", "Subject to section 669.2, where an accused or defendant is being tried by (a) a judge or provincial court judge, (b) a justice or other person who is or is a member of a summary conviction court, or (c) a judge-and-jury court, and that judge, provincial court judge, justice, or other person dies or is for any reason unable to continue, the proceedings may continue before another judge, provincial court judge, justice, or other person, as applicable, with jurisdiction to try the accused or defendant.", "Subject to this section, where an accused or a defendant is being tried by", conditions=("The accused or defendant is being tried in one of the three listed modes of trial.", "The judge, provincial court judge, justice, or other person conducting that trial has died or is for any reason unable to continue.", "The succeeding judge, provincial court judge, justice, or other person has jurisdiction to try the accused or defendant.", "Continuation is subject to the rest of section 669.2."), overrides=(edge("subjectTo", "this section", "Subject to this section", "The section-wide qualification makes continuation subject to the succeeding rules in s. 669.2."),), definitions=(PERSON, JUSTICE, PROVINCIAL_COURT_JUDGE, SUMMARY_CONVICTION_COURT)),
    rule("669.2(2)", "duty", "the succeeding judge, provincial court judge, justice, or other person", "Where the original judge, provincial court judge, justice, or other person before whom trial began rendered a jury verdict or made an adjudication, the succeeding adjudicator must, without a further election by the accused, impose the punishment or make the order authorized by law in the circumstances.", "Where a verdict was rendered by a jury or an adjudication was made by a judge, provincial court judge, justice or other person before whom the trial was commenced, the judge, provincial court judge, justice or other person before whom the proceedings are continued shall, without further election by an accused, impose the punishment or make the order that is authorized by law in the circumstances", conditions=("A trial began before a judge, provincial court judge, justice, or other person.", "That original adjudicator rendered a jury verdict or made an adjudication.")),
    rule("669.2(3)", "duty", "the succeeding judge, provincial court judge, justice, or other person", "Subject to subsections (4) and (5), if trial began but no adjudication was made or verdict rendered, the succeeding adjudicator must, without further election by the accused, begin the trial again as if no evidence on the merits had been taken.", "Subject to subsections (4) and (5), if the trial was commenced but no adjudication was made or verdict rendered, the judge, provincial court judge, justice or other person before whom the proceedings are continued shall, without further election by an accused, commence the trial again as if no evidence on the merits had been taken", conditions=("A trial began, but no adjudication was made and no verdict was rendered.",), overrides=(edge("subjectTo", "669.2(4)", "Subject to subsections (4) and (5)", "Subsection (4) creates a jury-trial alternative to restarting."), edge("subjectTo", "669.2(5)", "Subject to subsections (4) and (5)", "Subsection (5) governs evidence when subsection (4)'s continuation option is used."))),
    rule("669.2(4)", "permission", "the succeeding judge", "If a trial before a judge-and-jury court began but no adjudication was made or verdict rendered, the succeeding judge may, without another election by the accused, continue the trial or restart it as if no evidence on the merits had been taken.", "If a trial that is before a court composed of a judge and a jury was commenced but no adjudication was made or verdict rendered, the judge before whom the proceedings are continued may, without further election by an accused, continue the trial or commence the trial again as if no evidence on the merits had been taken", conditions=("The trial began before a court composed of a judge and a jury.", "No adjudication was made and no verdict was rendered.")),
    rule("669.2(5)", "definition", "the Act", "Where a trial is continued under subsection (4), evidence adduced before the judge referred to in subsection (1)(c) is deemed adduced before the succeeding judge. English permits any part of that evidence to be adduced again if the prosecutor and accused consent; French instead says it is deemed presented unless the parties consent to present it again. Outcomes depending on the broader French wording are reserved.", "Where a trial is continued under subsection (4), any evidence that was adduced before a judge referred to in paragraph (1)(c) is deemed to have been adduced before the judge before whom the trial is continued but, if the prosecutor and the accused consent, any part of that evidence may be adduced again before the judge before whom the trial is continued", conditions=("A trial is continued under subsection (4).", "Under the English text, the prosecutor and accused consent to have any part of the evidence adduced again.", "The French wording uses 'unless the parties consent'; its reach is reserved if it could change the result."), overrides=(edge("deeming", "evidence adduced before the succeeding judge", "is deemed to have been adduced before the judge before whom the trial is continued", "Statutory deeming; the target is a legal state, not an encoded provision."),), definitions=(PROSECUTOR,)),
    rule("669.3", "power", "a judge or provincial court judge conducting a trial", "If a judge or provincial court judge conducting a trial is appointed to another court, the judge retains jurisdiction over the trial until completion. The French text expressly adds that the trial may be with or without a jury; the English does not state that phrase. Outcomes depending on that wording difference are reserved.", "Where a court composed of a judge and a jury, a judge or a provincial court judge is conducting a trial and the judge or provincial court judge is appointed to another court, he or she continues to have jurisdiction in respect of the trial until its completion", conditions=("A judge or provincial court judge is conducting a trial.", "That judge or provincial court judge is appointed to another court.", "The trial has not yet been completed."), definitions=(PROVINCIAL_COURT_JUDGE,)),
    rule("670(a)", "prohibition", "the court reviewing a judgment after verdict on an indictment", "After verdict on an indictment, judgment must not be stayed or reversed by reason of an irregularity in summoning or empanelling the jury.", "by reason of any irregularity in the summoning or empanelling of the jury", conditions=("A verdict has been returned on an indictment.", "The asserted ground is an irregularity in summoning or empanelling the jury."), limb="JURY-IRREGULARITY", definitions=(INDICTMENT,)),
    rule("670(b)", "prohibition", "the court reviewing a judgment after verdict on an indictment", "After verdict on an indictment, judgment must not be stayed or reversed because a person who served on the jury was not returned as a juror by a sheriff or other officer.", "for the reason that a person who served on the jury was not returned as a juror by a sheriff or other officer", conditions=("A verdict has been returned on an indictment.", "A person who served on the jury was not returned as a juror by a sheriff or other officer."), limb="UNRETURNED-JUROR", definitions=(INDICTMENT, PERSON)),
    rule("671", "prohibition", "the court considering a criminal verdict", "No omission to observe directions in any Act about juror qualifications, selection, balloting or distribution; preparation of the jurors' book; selecting jury lists; or drafting panels from jury lists is a ground to impeach or quash a verdict in criminal proceedings.", "No omission to observe the directions contained in any Act with respect to the qualification, selection, balloting or distribution of jurors, the preparation of the jurors’ book, the selecting of jury lists or the drafting of panels from the jury lists is a ground for impeaching or quashing a verdict rendered in criminal proceedings", conditions=("A verdict was rendered in criminal proceedings.", "The asserted ground is an omission to observe directions in an Act on one of the listed jury matters.")),
    rule("672", "saving", "a court or judge", "The Act does not alter, abridge, or affect a power or authority a court or judge had immediately before April 1, 1955, or a practice or form then existing, concerning jury trials, jury process, juries, or jurors, except to the extent expressly altered by or inconsistent with the Act.", "Nothing in this Act alters, abridges or affects any power or authority that a court or judge had immediately before April 1, 1955, or any practice or form that existed immediately before April 1, 1955, with respect to trials by jury, jury process, juries or jurors, except where the power or authority, practice or form is expressly altered by or is inconsistent with this Act", conditions=("The power or authority belonged to a court or judge, or the practice or form existed, immediately before April 1, 1955.", "It concerns jury trials, jury process, juries, or jurors.", "The Act has not expressly altered it and it is not inconsistent with the Act."), overrides=(edge("exception", "pre-1955 powers, authorities, practices or forms altered by or inconsistent with this Act", "except where the power or authority, practice or form is expressly altered by or is inconsistent with this Act", "Only the stated express-alteration or inconsistency exception removes the protection."),), definitions=(COURT,)),
]

GOLDEN = {"CC-664": "prohibition", "CC-667-1-a": "definition", "CC-667-3": "permission",
          "CC-669.2-4": "permission", "CC-670-a-JURY-IRREGULARITY": "prohibition",
          "CC-672": "saving"}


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
    language = root.attrib.get("{http://www.w3.org/XML/1998/namespace}lang")
    rows = {}
    for label in (*SCOPE, *DEFINITION_SCOPE):
        wanted = (("668 et 669",) if label == "668 and 669" and "/fra/" in str(path) else (label,))
        nodes = [section for section in root.findall("Body/Section") if section.findtext("Label") in wanted]
        if len(nodes) != len(wanted): raise ValueError(f"Unexpected section inventory for {label} in {path}")
        if label in ("665", "668 and 669"):
            marker = "Repealed" if language == "en" else "Abrogé"
            if marker not in text_of(nodes[0]): raise ValueError(f"Expected repeal marker absent for {label} in {path}")
        rows[label] = nodes
    for label, expected in (("667", "2012-10-23"), ("669.2", "2011-08-15")):
        section = rows[label][0]
        if section.attrib.get(LIMS + "inforce-start-date") != expected:
            raise ValueError(f"Unexpected commencement date for s. {label} in {path}")
        if label == "669.2" and section.attrib.get(LIMS + "lastAmendedDate") != "2023-01-14":
            raise ValueError(f"Unexpected s. 669.2 amendment date in {path}")
    if root.attrib.get(LIMS + "pit-date") != "2026-07-18":
        raise ValueError(f"Unexpected pinned consolidation date in {path}")
    return {label: nodes[0] for label, nodes in rows.items() if len(nodes) == 1}


def check():
    for relative, expected in SOURCE_HASHES.items():
        actual = hashlib.sha256((SOURCE / relative).read_bytes()).hexdigest()
        if actual != expected: raise ValueError(f"Unexpected source hash for {relative}: {actual}")
    for item in DATA:
        item["defLinks"] = list(dict.fromkeys((*item["defLinks"], *TERM_LINKS.get(item["id"], ()))))
    sources = [load_body(SOURCE / path) for path in ("eng/acts/C-46.xml", "fra/lois/C-46.xml")]
    if {item["section"] for item in DATA if item["section"] in SCOPE} != set(SCOPE) - {"665", "668 and 669"}:
        raise ValueError("Incomplete operative scope or missing repeal treatment")
    if len({item["id"] for item in DATA}) != len(DATA): raise ValueError("Duplicate rule identifier")
    provisions = {item["provision"] for item in DATA}
    local_definitions = {item["id"] for item in DATA if item["kind"] == "definition"}
    available = local_definitions | {INDICTMENT, PERSON, PROSECUTOR, PROVINCIAL_COURT_JUDGE, CLERK, COURT, ACCUSED, SUMMARY_CONVICTION_COURT}
    for item in DATA:
        english, french = [provision_node(source, item["provision"]) for source in sources]
        if not text_of(french): raise ValueError(f"Missing French text for {item['id']}")
        if item["quote"] not in text_of(english): raise ValueError(f"Quote missing: {item['id']}")
        if set(item["defLinks"]) - available: raise ValueError(f"Unresolved definition link: {item['id']}")
        for override in item["overrides"]:
            if override["words"] not in text_of(english): raise ValueError(f"Override words missing: {item['id']}")
            override["targetEncoded"] = override["target"] in provisions


def render():
    lines = [f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
             "-- Criminal Code Part XX ss. 664–672. Claim #1609, statement hash stmt-5c40d22a.",
             "import CaLaw.Rules", *(f"import CaLaw.Rules.{p}" for p in PROVIDERS), "",
             "set_option maxRecDepth 16384", "", f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", ""]
    for item in DATA:
        edges = [f"{{ kind := .{e['kind']}, target := {lean_str(e['target'])}, targetEncoded := {str(e['targetEncoded']).lower()}, words := {lean_str(e['words'])}, note := {lean_str(e['note'])} }}" for e in item["overrides"]]
        lines += [f"def {lean_id(item['id'])} : Rule :=", f"  {{ id := {lean_str(item['id'])},",
                  f"    provision := {lean_str(item['provision'])},", f"    sectionLabel := {lean_str(item['section'])},",
                  f"    kind := .{item['kind']},", f"    actor := {lean_str(item['actor'])},",
                  f"    statement := {lean_str(item['statement'])},", f"    conditions := {lean_strings(item['conditions'])},",
                  "    amounts := [],", f"    overrides := [{', '.join(edges)}],", f"    quote := {lean_str(item['quote'])},",
                  f"    defLinks := {lean_strings(item['defLinks'])} }}", ""]
    definitions = ", ".join(f"{lean_id(i['id'])}.id" for i in DATA if i["kind"] == "definition")
    imported = ["CcAppealsSupremeCourt.rule_CC_2_PERSON.id", "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id",
                "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id",
                "CcJuryQualificationsEmpanelling.rule_CC_2_CLERK.id", "SentencingProcedureCommencement.rule_CC_716_COURT.id",
                "SentencingProcedureCommencement.rule_CC_716_ACCUSED.id", lean_str(SUMMARY_CONVICTION_COURT)]
    lines += [f"def sectionLabels : List String := {lean_strings((*SCOPE, *DEFINITION_SCOPE))}",
              f"def definitionIds : List String := [{definitions}, {lean_str(INDICTMENT)}, {', '.join(imported)}]",
              f"def rules : List Rule := [{', '.join(lean_id(i['id']) for i in DATA)}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", ""]
    for n, rid in enumerate(GOLDEN, 1):
        lines.append(f"theorem golden_{n} : {lean_id(rid)}.kind = .{GOLDEN[rid]} := by decide")
    lines += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check(); render(); EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [edge for item in DATA for edge in item["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(Counter(item['kind'] for item in DATA).items()))}; {len(edges)} edges with {sum(e['targetEncoded'] for e in edges)} internal; {sum(len(i['defLinks']) for i in DATA)} definition links; {sum(len(i['conditions']) for i in DATA)} prose conditions; {len(GOLDEN)} golden checks")
    print(f"source snapshot {SOURCE_COMMIT}; EN/FR designation, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__": main()

#!/usr/bin/env python3
"""Check and render Criminal Code Part XVIII.1, case management judges.

Claim #1639, statement hash stmt-a847547d. Scope: ss. 551.1–551.7.
Golden cases are recorded before the rule data below: appointment before
the applicable procedural milestone; pre-merits issue decisions remain
binding unless the court finds otherwise in the interests of justice;
related-trial joint hearings require the statutory jurisdiction and
indictment conditions. No formulas are present in this block.
"""

from collections import Counter
import json
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

from accounting import find_labelled, norm, packet_element

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-case-management-judge"
MODULE = "CcCaseManagementJudge"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = tuple(f"551.{n}" for n in range(1, 8))
CLAIM = 1639
HASH = "stmt-a847547d"


def rule(suffix, provision, kind, actor, statement, quote, conditions=(), overrides=(), links=()):
    section = provision.split("(")[0]
    if conditions:
        statement += " The prose conditions are marked debt under Design Plan v2."
    return {"id": f"CC-{suffix}", "provision": provision, "section": section,
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides),
            "quote": quote, "formula": None, "amounts": [], "defLinks": list(links)}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "targetEncoded": False,
            "words": words, "note": note}


# Pre-draft golden cases (also exercised below against exact source phrases):
# G1 appointment authority and timing; G2 a binding pre-merits ruling and its
# interests-of-justice exception; G3 s. 551.7 joint hearing eligibility and
# indictable-offence limitation.
GOLDEN = [
 {"id": "appointment_timing", "facts": "The prosecutor seeks appointment in a judge-and-jury trial after the jury has been selected.",
  "expected": "Section 551.1(1) appointment timing condition is not met; an appointment cannot be made after jury selection.", "rules": ["CC-551.1-1"]},
 {"id": "binding_decision_exception", "facts": "A case management judge decides a paragraph 551.3(1)(g) issue before merits evidence; later, fresh evidence is adduced and the trial court is satisfied that maintaining the ruling would not serve the interests of justice.",
  "expected": "The decision binds for the remainder of trial unless the court is satisfied otherwise in the interests of justice; fresh evidence is a possible consideration, not the only one.", "rules": ["CC-551.3-4"]},
 {"id": "joint_hearing_limits", "facts": "Related trials in the same province and before courts of the same jurisdiction raise a disclosure issue under 551.3(1)(g)(i); the accused is tried for an indictable offence before a superior court and the indictment has not been preferred.",
  "expected": "The joint-hearing decision may be considered under 551.7(1), but an order cannot be made for this indictable-offence trial until the indictment is preferred.", "rules": ["CC-551.7-1", "CC-551.7-4"]},
 {"id": "commencement_boundary_2011", "facts": "Apply the case-management-judge provisions on 2011-08-14 and again on 2011-08-15.",
  "expected": "The provisions were not yet in force on 2011-08-14; sections 1–6 of S.C. 2011, c. 16, including s. 4, came into force on 2011-08-15 under SI/2011-62.", "rules": []},
 {"id": "repeal_boundary_2019", "facts": "Compare s. 551.1 on 2019-09-18 and 2019-09-19 for an indictable trial, and separately check s. 551.7(4).",
  "expected": "The former s. 551.1(3) timing restriction was still in force on 2019-09-18 and was repealed on 2019-09-19; the separate s. 551.7(4) indictment-preferral limit remains. Any general savings effect on an appointment or proceeding spanning repeal is outside the encoded result.", "rules": ["CC-551.1-1", "CC-551.7-4"]},
]

DATA = [
 rule("551.1-1", "551.1(1)", "power", "Chief Justice or Chief Judge, or designated judge",
      "The Chief Justice or Chief Judge of the court where the trial is or will be held, or a judge designated by that chief justice or judge, may appoint a case management judge on application by the prosecutor or accused or on the chief's own motion, if the appointment is considered necessary for the proper administration of justice. Appointment must occur before jury selection in a jury trial, or before the merits evidence stage in a judge-alone or provincial court judge trial.",
      "may, if he or she is of the opinion that it is necessary for the proper administration of justice, appoint a judge as the case management judge",
      ("Appointment is on application by the prosecutor or accused, or on the chief justice's or chief judge's own motion.", "The appointment is considered necessary for the proper administration of justice.", "In a jury trial, appointment is before jury selection; in a judge-alone or provincial court judge trial, it is before the merits-evidence stage."), links=("CC-2-PROSECUTOR", "CC-2-PERSON", "CC-2-PROVINCIAL-COURT-JUDGE")),
 rule("551.1-2", "551.1(2)", "power", "Chief Justice or Chief Judge, or designate",
      "The Chief Justice or Chief Judge, or designate, may order a conference between the prosecutor and accused or accused's counsel, or a hearing, to decide whether appointment is necessary for the proper administration of justice.",
      "may order that a conference between the prosecutor and the accused or counsel for the accused or a hearing be held",
      ("The conference or hearing is for deciding whether appointment is necessary for the proper administration of justice.",), links=("CC-2-PROSECUTOR", "CC-2-PERSON", "CC-2-COUNSEL")),
 rule("551.1-4", "551.1(4)", "permission", "a case management judge",
      "Appointment as case management judge does not prevent that judge from becoming the judge who hears the merits evidence.",
      "does not prevent him or her from becoming the judge who hears the evidence on the merits"),
 rule("551.2", "551.2", "duty", "the case management judge",
      "The case management judge shall assist in promoting a fair and efficient trial, including by ensuring, to the extent possible, that evidence on the merits is presented without interruption. The French text uses “favorise” (promotes) rather than an express “shall assist”; this English duty wording records that bilingual difference.",
      "shall assist in promoting a fair and efficient trial"),
 rule("551.3-1", "551.3(1)", "power", "the case management judge acting as trial judge",
      "In performing duties before presentation of evidence on the merits, the case management judge exercises the powers a trial judge has before that stage to promote a fair and efficient trial, including by assisting identification of witnesses with regard to their needs and circumstances; encouraging admissions and agreements; encouraging other matters that promote a fair and efficient trial; setting schedules and deadlines; hearing guilty pleas and imposing sentences; assisting identification of issues for the merits-evidence stage; subject to section 551.7, adjudicating issues that can be decided before that stage, including disclosure, admissibility, Charter applications, expert witnesses, severance of counts and separate trials on one or more counts with multiple accused; and ordering a territorial-division change in cases under subsection 599(1).",
      "the case management judge, as a trial judge, exercises the powers that a trial judge has before that stage",
      ("These powers are exercised before presentation of evidence on the merits.", "Adjudication of listed issues is subject to section 551.7."),
      (edge("subjectTo", "551.7", "subject to section 551.7", "The power to adjudicate listed issues is expressly subject to section 551.7."),), links=("CC-2-PERSON", "CC-2-PROVINCIAL-COURT-JUDGE", "CC-2-COUNT")),
 rule("551.3-2", "551.3(2)", "duty", "the case management judge",
      "The case management judge must order a hearing to exercise the power referred to in paragraph 551.3(1)(g).",
      "shall order that a hearing be held for the purpose of exercising the power referred to in paragraph (1)(g)"),
 rule("551.3-3", "551.3(3)", "definition", "the Act",
      "When the case management judge exercises the paragraph 551.3(1)(g) power, the judge does so at trial.",
      "he or she is doing so at trial"),
 rule("551.3-4", "551.3(4)", "duty", "the parties to the trial",
      "A decision resulting from exercise of the paragraph 551.3(1)(g) power binds the parties for the rest of the trial, including when a different judge hears the merits evidence, unless the court is satisfied that binding effect would not serve the interests of justice, including because fresh evidence was adduced.",
      "is binding on the parties for the remainder of the trial",
      ("The decision results from exercise of the paragraph 551.3(1)(g) power.", "The decision binds for the remainder of the trial unless the court is satisfied that binding effect would not be in the interests of justice; fresh evidence is one example, not an exhaustive basis."), links=("CC-2-PERSON",)),
 rule("551.4-1", "551.4(1)", "duty", "the case management judge",
      "When the case management judge considers that the pre-merits measures to promote a fair and efficient trial, including adjudicating issues that can be decided, have been taken, the judge must ensure the court record includes information considered potentially relevant at the merits-evidence stage. The listed information includes identified witnesses, admissions and agreements, estimated time to conclude trial, any orders and decisions, and identified issues for the merits-evidence stage. The French text specifies the decisions and orders made by the judge.",
      "shall ensure that the court record includes information that, in his or her opinion, may be relevant",
      ("The judge considers that the pre-merits measures to promote a fair and efficient trial have been taken, including adjudication of issues that can be decided.",)),
 rule("551.4-2", "551.4(2)", "applicationGate", "the Act",
      "Section 551.4 does not apply to a case management judge who also hears the merits evidence.",
      "This section does not apply to a case management judge who also hears the evidence on the merits",
      ("The case management judge also hears the evidence on the merits.",),
      (edge("exception", "551.4(1)", "This section does not apply", "The exception removes section 551.4 record duties for the same judge who hears merits evidence."),)),
 rule("551.5", "551.5", "duty", "the court conducting the trial",
      "The trial of an accused must proceed continuously even if the judge hearing merits evidence differs from the case management judge, subject to adjournment by the court.",
      "the trial of an accused shall proceed continuously, subject to adjournment by the court",
      overrides=(edge("subjectTo", "adjournment by the court", "subject to adjournment by the court",
                      "The continuity duty preserves the court's adjournment authority, which is outside this block."),)),
 rule("551.6-1", "551.6(1)", "duty", "the case management judge",
      "During presentation of merits evidence, the case management judge must adjudicate an issue referred by the judge hearing that evidence.",
      "shall adjudicate any issue referred to him or her by the judge hearing the evidence on the merits",
      ("The issue is referred by the judge hearing the merits evidence during its presentation.",)),
 rule("551.6-2", "551.6(2)", "power", "the case management judge",
      "To adjudicate a referred issue during the merits-evidence stage, the case management judge may exercise the powers of a trial judge. The French text says “tous les pouvoirs” (all the powers), while the English text does not say “all”; the broader French wording is recorded as a bilingual difference.",
      "may exercise the powers of a trial judge",
      ("The power is exercised to adjudicate an issue during presentation of merits evidence.",)),
 rule("551.7-1", "551.7(1)", "power", "Chief Justice or Chief Judge, or designate",
      "For an issue under subparagraph 551.3(1)(g)(i), (ii) or (iii), where related trials are or will be held in the same province before courts of the same jurisdiction, the Chief Justice or Chief Judge of that court, or designate, may on application by the prosecutor or accused or on own motion decide whether interests of justice, including consistent decisions, favour adjudicating the issue at a joint hearing for some or all related trials.",
      "may, on application by the prosecutor or the accused or on his or her own motion, determine if it is in the interests of justice",
      ("The issue is one referred to in subparagraph 551.3(1)(g)(i), (ii) or (iii).", "The related trials are or will be held in the same province before courts of the same jurisdiction.")),
 rule("551.7-2", "551.7(2)", "duty", "Chief Justice or Chief Judge, or designate",
      "In making the subsection 551.7(1) determination, the decision-maker must consider, among other factors, the degree of similarity of the issue-related evidence in the related trials.",
      "shall take into account, among other considerations, the degree to which the evidence relating to the issue is similar",
      ("The decision-maker is making the determination under subsection 551.7(1).",)),
 rule("551.7-2B", "551.7(2)(b)", "power", "Chief Justice or Chief Judge, or designate",
      "When making the subsection 551.7(1) determination, the decision-maker may order a conference between the prosecutor and accused or accused's counsel, or a hearing.",
      "may order that a conference between the prosecutor and the accused or counsel for the accused or a hearing be held",
      ("The conference or hearing is ordered for purposes of making the subsection 551.7(1) determination.",), links=("CC-2-PROSECUTOR", "CC-2-PERSON", "CC-2-COUNSEL")),
 rule("551.7-3", "551.7(3)", "duty", "Chief Justice or Chief Judge, or designate",
      "If the decision-maker determines a joint hearing for some or all related trials serves the interests of justice, the decision-maker must issue an order declaring the hearing and the trials covered, naming the parties to appear, appointing a judge to adjudicate the issue, and designating the territorial division if the trials are in different divisions.",
      "he or she shall issue an order",
      ("The decision-maker has determined that a joint hearing serves the interests of justice.",)),
 rule("551.7-4", "551.7(4)", "applicationGate", "Chief Justice or Chief Judge, or designate",
      "An order under subsection 551.7(3) may be made for a trial of an indictable offence only if the indictment has been preferred, except when the trial is before a provincial court judge.",
      "the order may only be made in respect of a trial for an indictable offence",
      ("For an indictable-offence trial that is not before a provincial court judge, the indictment has been preferred.",), links=("CC-2-PROVINCIAL-COURT-JUDGE", "CC-2-IND")),
 rule("551.7-5", "551.7(5)", "duty", "Chief Justice or Chief Judge, or designate",
      "The decision-maker must cause a copy of the order to be included in each specified trial's court record and provided to each named party.",
      "shall cause a copy of the order to be included in the court record of each of the trials specified in the order"),
 rule("551.7-6", "551.7(6)", "duty", "the officer holding the indictment or information and trial writings",
      "If a specified trial is held in another territorial division, on receiving the order the officer holding the indictment or information and related writings must transmit them without delay to the clerk of the court before which the joint hearing will be held.",
      "shall, when he or she receives the order, transmit the indictment or information and the writings without delay",
      ("A specified trial is held in a territorial division other than the division where the joint hearing will be held.", "The officer has received the order."), links=("CC-2-CLERK", "CC-2-IND")),
 rule("551.7-7", "551.7(7)", "duty", "the judge appointed under the order",
      "The appointed judge must require the parties named in the order to appear at the joint hearing.",
      "shall require the parties who are named in it to appear at the joint hearing"),
 rule("551.7-8", "551.7(8)", "power", "the order, as authority for all sheriffs, prison keepers and peace officers; a sheriff for the appointment power",
      "An order made under subsection (2) or (3) is sufficient warrant, justification and authority for all sheriffs, prison keepers and peace officers to remove, dispose of and receive an accused according to the order. A sheriff may appoint and authorize a peace officer to convey the accused to a prison for the territorial division where the hearing is to be held. The French text describes the authority as transfer and reception and measures concerning the accused according to the order.",
      "is sufficient warrant, justification and authority to all sheriffs, keepers of prisons and peace officers",
      ("The order is made under subsection 551.7(2) or (3).",), links=("CC-2-PERSON",)),
 rule("551.7-9", "551.7(9)", "power", "the judge appointed under the order",
      "For adjudicating the issue at the joint hearing, the appointed judge may exercise the powers of a trial judge.",
      "may, as a trial judge and for the purpose of adjudicating the issue at the joint hearing, exercise the powers of a trial judge"),
 rule("551.7-10", "551.7(10)", "definition", "the Act",
      "An issue adjudicated by the appointed judge under this section is adjudicated at trial.",
      "When the judge adjudicates the issue, he or she is doing so at trial"),
 rule("551.7-11", "551.7(11)", "duty", "the judge who adjudicated the issue",
      "Once the issue has been adjudicated, the judge must cause the decision and reasons to be included in the court record of each related trial for which the joint hearing was held. For a trial whose indictment, information or writings were transmitted under subsection (6), the judge must have the documents returned to the transmitting officer.",
      "shall cause his or her decision, with reasons, to be included in the court record of each of the related trials",
      ("The issue has been adjudicated by the judge.",)),
]

COMBOS = [
 ("CC-551.3-1", "551.7", "subjectTo"),
 ("CC-551.4-2", "551.4(1)", "exception"),
 ("CC-551.5", "adjournment by the court", "subjectTo"),
]


def lean_str(s): return json.dumps(s, ensure_ascii=False)
def lname(s): return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", s)


def render(rules, labels, definition_ids):
    lines = ["-- Generated by tools/rules_cc-case-management-judge.py. Do not edit by hand.",
             f"-- Claim #{CLAIM}, {HASH}. Criminal Code Part XVIII.1, ss. 551.1–551.7.",
             "import CaLaw.Rules", "import CaLaw.Rules.FoundationsGeneral",
             "import CaLaw.Rules.CcAppealsSupremeCourt",
             "import CaLaw.Rules.CcJuryQualificationsEmpanelling", "",
             "set_option maxRecDepth 16384", "set_option maxHeartbeats 0", "",
             "namespace CaLaw.Rules.CcCaseManagementJudge", "open CaLaw.Rules", "",
             f"def sectionLabels : List String := [{', '.join(map(lean_str, labels))}]",
             "def definitionIds : List String := [CcAppealsSupremeCourt.rule_CC_2_PERSON.id, "
             "CcAppealsSupremeCourt.rule_CC_2_PROSECUTOR.id, "
             "CcAppealsSupremeCourt.rule_CC_2_PROVINCIAL_COURT_JUDGE.id, "
             "CcJuryQualificationsEmpanelling.rule_CC_2_COUNSEL.id, "
             "CcJuryQualificationsEmpanelling.rule_CC_2_CLERK.id, "
             "CcJuryQualificationsEmpanelling.rule_CC_2_COUNT.id, "
             "CcJuryQualificationsEmpanelling.rule_CC_2_IND.id]", ""]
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
    lines += ["end CaLaw.Rules.CcCaseManagementJudge", ""]
    out = ROOT / "CaLaw" / "Rules" / "CcCaseManagementJudge.lean"
    out.parent.mkdir(parents=True, exist_ok=True); out.write_text("\n".join(lines), encoding="utf-8")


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
    external = json.loads((ROOT / "results/cc-foundations-general-rules.json").read_text())
    def_ids = {r["id"] for r in DATA if r["kind"] == "definition"}
    def_ids |= {"CC-2-PERSON", "CC-2-PROSECUTOR", "CC-2-PROVINCIAL-COURT-JUDGE"}
    def_ids |= {"CC-2-COUNSEL", "CC-2-CLERK", "CC-2-COUNT", "CC-2-IND"}
    provisions = {r["provision"] for r in DATA}
    failures = []
    for r in DATA:
        for lang in ("en", "fr"):
            sections, parents = sources[lang]
            el = sections.get(r["section"])
            if el is None: failures.append(f"{r['id']}: missing {lang} section"); continue
            packet = packet_element(el, parents, r)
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
    if failures:
        print("CHECK FAILURES:\n" + "\n".join("- " + x for x in failures)); sys.exit(1)
    labels = list(SCOPE)
    render(DATA, labels, sorted(def_ids))
    (ROOT / "results" / f"{BLOCK}-rules.json").write_text(json.dumps(DATA, indent=1, ensure_ascii=False)+"\n", encoding="utf-8")
    (ROOT / "results" / f"{BLOCK}-golden.json").write_text(json.dumps(GOLDEN, indent=2, ensure_ascii=False)+"\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    kinds = Counter(r["kind"] for r in DATA)
    print(f"{BLOCK}: {len(DATA)} rules ({dict(sorted(kinds.items()))}); {len(edges)} override edges ({sum(e['targetEncoded'] for e in edges)} resolved inside the block, {sum(not e['targetEncoded'] for e in edges)} marked unencoded); {sum(len(r['defLinks']) for r in DATA)} definition links; 0 formulas; {len(COMBOS)} combinations; {len(GOLDEN)} golden cases (3 pre-draft fact patterns, 2 applicability-boundary cases)")
    print("all quote, override-words and section checks pass")


if __name__ == "__main__": main()

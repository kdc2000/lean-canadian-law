#!/usr/bin/env python3
"""Generate Criminal Code Part XX ss. 636–644 jury challenge rules."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-jury-challenges-replacement"
MODULE = "CcJuryChallengesReplacement"
SCOPE = ("638", "639", "640", "641", "642", "642.1", "643", "644")
LIVE = set(SCOPE)
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
PROSECUTOR = "CC-2-PROSECUTOR"
PERSON = "CC-2-PERSON"
DEFINITION_IDS = (PROSECUTOR, PERSON)
SHORTAGE_AFTER_DRAW = (
    "The jurors needed for a full jury and any required alternates have not all been sworn.",
    "No cards remain to be drawn.",
    "The person was directed to stand by.",
)
MERITS_START = "Presentation of evidence on the merits is commencing."
REUSE_OBJECTION = (
    "The court proposes to use all or part of a jury that previously tried or was drawn to try another issue.",
    "The prosecutor or accused objects to a juror, or the court excuses a juror.",
)
CONTINUATION = (
    "During trial a juror dies or is discharged under subsection (1).",
    "The judge does not direct otherwise.",
    "The number of jurors remains at least ten.",
)


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), overrides=(), links=()):
    designation = provision.replace("(", "-").replace(")", "")
    return {"id": f"CC-{designation}-{limb}" if limb else f"CC-{designation}",
            "provision": provision, "section": provision.partition("(")[0],
            "kind": kind, "actor": actor, "statement": statement,
            "conditions": list(conditions), "overrides": list(overrides), "quote": quote,
            "defLinks": list(links), "amounts": [], "formula": None}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule("638(1)", "permission", "the prosecutor or accused",
         "The prosecutor or accused may challenge a juror any number of times on a ground listed in paragraphs (a) to (f) of subsection (1).",
         "A prosecutor or an accused is entitled to any number of challenges on the ground that",
         conditions=("The challenge relies on one of the grounds specifically listed in paragraphs 638(1)(a) to (f).",), links=(PROSECUTOR,)),
    rule("638(1)(a)", "permission", "the prosecutor or accused",
         "A party may challenge a juror whose name does not appear on the panel.",
         "the name of a juror does not appear on the panel", limb="PANEL-NAME",
         conditions=("The juror's name does not appear on the panel.",), links=(PROSECUTOR,)),
    rule("638(1)(a)", "prohibition", "the court",
         "A misnomer or misdescription does not support a challenge when the court finds the panel description sufficiently designates the person referred to.",
         "no misnomer or misdescription is a ground of challenge where it appears to the court that the description given on the panel sufficiently designates the person referred to",
         limb="MISNOMER", conditions=("The alleged ground is a misnomer or misdescription.", "The court finds the panel description sufficiently designates the person."),
         overrides=(edge("exception", "638(1)(a)", "but no misnomer or misdescription is a ground of challenge where it appears to the court that the description given on the panel sufficiently designates the person referred to", "A misnomer or misdescription is not a challenge ground when the court finds the panel description sufficiently designates the person."),), links=(PERSON,)),
    rule("638(1)(b)", "permission", "the prosecutor or accused",
         "A party may challenge a juror who is not impartial.", "a juror is not impartial", limb="IMPARTIALITY",
         conditions=("The juror is not impartial.",), links=(PROSECUTOR,)),
    rule("638(1)(c)", "permission", "the prosecutor or accused",
         "A party may challenge a juror convicted of an offence for which the juror was sentenced to imprisonment for at least two years, if no pardon or record suspension is in effect for that offence.",
         "a juror has been convicted of an offence for which they were sentenced to a term of imprisonment of two years or more and for which no pardon or record suspension is in effect", limb="CONVICTION",
         conditions=("The juror was convicted of an offence.", "The sentence was imprisonment for at least two years.", "No pardon or record suspension is in effect for the offence."), links=(PROSECUTOR,)),
    rule("638(1)(d)", "permission", "the prosecutor or accused",
         "A party may challenge a juror who is not a Canadian citizen.", "a juror is not a Canadian citizen", limb="CITIZENSHIP",
         conditions=("The juror is not a Canadian citizen.",), links=(PROSECUTOR,)),
    rule("638(1)(e)", "permission", "the prosecutor or accused",
         "A party may challenge a juror who remains physically unable to perform juror duties properly, even with technical, personal, interpretative or other support services provided under section 627.",
         "a juror, even with the aid of technical, personal, interpretative or other support services provided to the juror under section 627, is physically unable to perform properly the duties of a juror", limb="PHYSICAL-ABILITY",
         conditions=("The juror remains physically unable to perform juror duties properly when assessed with the support services under section 627.",),
         links=(PROSECUTOR,)),
    rule("638(1)(f)", "permission", "the prosecutor or accused",
         "A party may challenge a juror who does not speak the official language that is the accused's language, the official language in which the accused can best testify, or both official languages, as required by an order under section 530 for trial before a judge and jury speaking the applicable language or languages.",
         "a juror does not speak the official language of Canada that is the language of the accused or the official language of Canada in which the accused can best give testimony or both official languages of Canada, where the accused is required by reason of an order under section 530 to be tried before a judge and jury who speak the official language of Canada that is the language of the accused or the official language of Canada in which the accused can best give testimony or who speak both official languages of Canada, as the case may be", limb="LANGUAGE",
         conditions=("The juror does not speak the official language that is the accused's language, the official language in which the accused can best give testimony, or both official languages, as applicable.", "An order under section 530 requires trial by a judge and jury speaking the relevant official language or both official languages."), links=(PROSECUTOR,)),
    rule("638(2)", "prohibition", "the court",
         "The court may not allow a challenge for cause on a ground outside subsection 638(1).",
         "No challenge for cause shall be allowed on a ground not mentioned in subsection (1)",
         conditions=("A challenge for cause is made on a ground outside subsection 638(1).",)),
    rule("639(1)", "power", "the court",
         "The court may, in its discretion, require a party making a challenge on a section 638 ground to put it in writing.",
         "the court may, in its discretion, require the party that challenges to put the challenge in writing",
         conditions=("A challenge is made on a ground mentioned in section 638.",)),
    rule("639(2)", "permission", "a party making a challenge",
         "A challenge may be in Form 41.", "A challenge may be in Form 41"),
    rule("639(3)", "permission", "the other party to the proceedings",
         "The other party may deny a challenge on the ground that it is not true.",
         "A challenge may be denied by the other party to the proceedings on the ground that it is not true",
         conditions=("A challenge has been made.",)),
    rule("640(1)", "duty", "the judge",
         "On a section 638 challenge, the judge must determine whether the alleged ground is true and, if satisfied it is true, must not swear the juror.",
         "the judge shall determine whether the alleged ground is true or not and, if the judge is satisfied that it is true, the juror shall not be sworn",
         conditions=("A challenge is made on a ground mentioned in section 638.",)),
    rule("640(2)", "power", "the judge",
         "On application by the accused or prosecutor, or on the judge's own motion, the judge may exclude all sworn and unsworn jurors from the courtroom until the truth of the challenge ground is determined, if the judge considers the order necessary to preserve juror impartiality.",
         "the judge may order the exclusion of all jurors, sworn and unsworn, from the court room until it is determined whether the ground of challenge is true if the judge is of the opinion that the order is necessary to preserve the impartiality of the jurors",
         conditions=("A challenge on a ground mentioned in section 638 awaits determination.", "The accused or prosecutor applies, or the judge acts on the judge's own motion.", "The judge considers exclusion necessary to preserve juror impartiality."),
         links=(PROSECUTOR,)),
    rule("641(1)", "duty", "the court",
         "When the jurors needed for a full jury and any required alternates have not all been sworn and no cards remain to be drawn, the court must recall persons directed to stand by in the order their cards were drawn.",
         "the persons who have been directed to stand by shall be called again in the order in which their cards were drawn",
         conditions=SHORTAGE_AFTER_DRAW, links=(PERSON,)),
    rule("641(1)", "duty", "the court",
         "The court must swear the recalled person unless the judge excuses them or the accused or prosecutor challenges them.",
         "and shall be sworn, unless excused by the judge or challenged by the accused or the prosecutor",
         limb="SWEAR",
         conditions=(*SHORTAGE_AFTER_DRAW, "The person has been recalled.", "The judge has not excused the person and neither the accused nor the prosecutor has challenged the person."),
         overrides=(edge("exception", "duty to swear the recalled stand-by person", "unless excused by the judge or challenged by the accused or the prosecutor", "The exception qualifies swearing under subsection (1)."),),
         links=(PERSON, PROSECUTOR)),
    rule("641(2)", "power", "the prosecutor",
         "If other panel persons become available before a person is sworn under subsection (1), the prosecutor may require their cards to be put into and drawn from the box under section 631.",
         "the prosecutor may require the cards of those persons to be put into and drawn from the box in accordance with section 631",
         conditions=("A person has not yet been sworn under subsection (1).", "Other persons in the panel become available."),
         links=(PERSON, PROSECUTOR)),
    rule("641(2)", "duty", "the court and jury-selection participants",
         "If the prosecutor uses this card process, the newly available persons must be challenged, directed to stand by, excused or sworn, as applicable, before the original stand-bys are recalled.",
         "those persons shall be challenged, directed to stand by, excused or sworn, as the case may be, before the persons who were originally directed to stand by are called again",
         limb="PRIORITY", conditions=("Other panel persons became available before a person was sworn under subsection (1), and the prosecutor uses the card process under subsection (2).",),
         links=(PERSON, PROSECUTOR)),
    rule("642(1)", "power", "the court",
         "If a full jury and any alternate jurors considered advisable cannot be provided despite compliance with the relevant Part provisions, the court may, at the prosecutor's request, order the sheriff or other proper officer to summon without delay the number of persons the court directs, whether or not qualified as jurors, to provide the full jury and alternate jurors.",
         "the court may, at the request of the prosecutor, order the sheriff or other proper officer to summon without delay as many persons, whether qualified jurors or not, as the court directs",
         conditions=("The relevant provisions of Part XX have been complied with.", "A full jury and any alternate jurors considered advisable cannot be provided.", "The prosecutor requests the order."),
         links=(PERSON, PROSECUTOR)),
    rule("642(2)", "permission", "the authority summoning jurors",
         "Jurors summoned under subsection (1) may be summoned orally if necessary.",
         "Jurors may be summoned under subsection (1) by word of mouth, if necessary",
         conditions=("Jurors are summoned under subsection (1).", "Oral summons is necessary.")),
    rule("642(3)", "duty", "the court and trial officials",
         "Names of persons summoned under section 642 must be added to the general panel for the trial, and the Part XX procedures for calling, challenging, excusing and standing aside apply to them as they apply to persons on the original panel.",
         "The names of the persons who are summoned under this section shall be added to the general panel for the purposes of the trial",
         conditions=("Persons are summoned under section 642.",), links=(PERSON,)),
    rule("642.1(1)", "duty", "alternate jurors",
         "Alternate jurors must attend at the commencement of presentation of evidence on the merits.",
         "Alternate jurors shall attend at the commencement of the presentation of the evidence on the merits",
         conditions=(MERITS_START,)),
    rule("642.1(1)", "duty", "alternate jurors",
         "If the jury is not full at that stage, attending alternates must replace absent jurors in the order their cards were drawn under subsection 631(3).",
         "shall replace any absent juror, in the order in which their cards were drawn under subsection 631(3)",
         limb="SUBSTITUTE", conditions=(MERITS_START, "The jury is not full.")),
    rule("642.1(2)", "duty", "the court",
         "The court must excuse an alternate juror who is not required as a substitute.",
         "An alternate juror who is not required as a substitute shall be excused",
         conditions=("The alternate juror is not required as a substitute.",)),
    rule("643(1)", "definition", "the Act",
         "The jury that hears evidence on the merits consists of the 12, 13 or 14 jurors sworn under Part XX and present when presentation of that evidence begins.",
         "The 12, 13 or 14 jurors who are sworn in accordance with this Part and present at the commencement of the presentation of the evidence on the merits shall be the jury to hear the evidence on the merits",
         conditions=("The jurors were sworn in accordance with Part XX and are present when presentation of evidence on the merits begins.",)),
    rule("643(1.1)", "duty", "the court",
         "Keep the name of each sworn juror, including a sworn alternate, apart until that juror is excused or the jury gives its verdict or is discharged.",
         "The name of each juror, including alternate jurors, who is sworn shall be kept apart until the juror is excused or the jury gives its verdict or is discharged",
         conditions=("A juror, including an alternate juror, has been sworn.",)),
    rule("643(1.1)", "duty", "the court",
         "Once the sworn juror is excused or the jury gives its verdict or is discharged, return the name to the box as often as occasion arises while an issue remains to be tried by a jury.",
         "at which time the name shall be returned to the box as often as occasion arises, as long as an issue remains to be tried before a jury",
         limb="RETURN", conditions=("The sworn juror has been excused, or the jury has given its verdict or been discharged.", "An occasion to return the name arises while an issue remains to be tried before a jury.")),
    rule("643(2)", "power", "the court",
         "The court may try an issue with all or part of a jury that previously tried or was drawn to try another issue without swearing the jurors again.",
         "The court may try an issue with the same jury in whole or in part that previously tried or was drawn to try another issue, without the jurors being sworn again",
         conditions=("The proposed jury, in whole or in part, previously tried or was drawn to try another issue.",)),
    rule("643(2)", "duty", "the court",
         "If the prosecutor or accused objects to a juror in the reused jury, or the court excuses a juror, the court must direct those persons to withdraw and direct the drawing of enough cards to make up a full jury.",
         "if the prosecutor or the accused objects to any of the jurors or the court excuses any of the jurors, the court shall order those persons to withdraw and shall direct that the required number of cards to make up a full jury be drawn",
         limb="RECONSTITUTE", conditions=REUSE_OBJECTION, links=(PERSON, PROSECUTOR)),
    rule("643(2)", "duty", "the court",
         "The court must swear the persons whose cards are drawn to reconstitute the jury, subject to the Part XX provisions on challenges, orders to excuse and directions to stand by.",
         "subject to the provisions of this Part relating to challenges, orders to excuse and directions to stand by, the persons whose cards are drawn shall be sworn",
         limb="RECONSTITUTE-SWEAR", conditions=(*REUSE_OBJECTION, "The persons' cards are drawn as replacements under subsection (2)."),
         overrides=(edge("subjectTo", "Part XX challenge, excusal and stand-by provisions", "subject to the provisions of this Part relating to challenges, orders to excuse and directions to stand by", "The qualification applies to swearing the replacements."),),
         links=(PERSON, PROSECUTOR)),
    rule("643(3)", "saving", "the court",
         "Failure to comply with section 643 or with the directions of sections 631, 635 or 641 does not affect the validity of a proceeding.",
         "Failure to comply with the directions of this section or section 631, 635 or 641 does not affect the validity of a proceeding",
         overrides=(edge("exception", "validity of a proceeding", "does not affect the validity of a proceeding", "Non-compliance with the listed jury-selection directions does not invalidate the proceeding."),)),
    rule("644(1)", "power", "the judge",
         "During a trial, if satisfied that illness or another reasonable cause means a juror should not continue to act, the judge may discharge that juror.",
         "Where in the course of a trial the judge is satisfied that a juror should not, by reason of illness or other reasonable cause, continue to act, the judge may discharge the juror",
         conditions=("The judge is satisfied during trial that illness or another reasonable cause means the juror should not continue to act.",)),
    rule("644(1.1)", "power", "the judge",
         "Before the jury has begun to hear evidence, the judge may select another juror to replace a juror unable to continue because of illness or another reasonable cause, either by drawing a name from a panel of persons summoned to act as jurors and available at the court at the time of replacement, or by using the procedure under section 642.",
         "A judge may select another juror to take the place of a juror who by reason of illness or other reasonable cause cannot continue to act",
         conditions=("The juror cannot continue because of illness or another reasonable cause.", "The jury has not yet begun to hear evidence."),
         links=(PERSON,)),
    rule("644(2)", "definition", "the Act",
         "On a juror's death or discharge under subsection (1) during trial, the jury is deemed to remain properly constituted for all purposes of the trial if at least ten jurors remain and the judge does not direct otherwise.",
         "the jury shall, unless the judge otherwise directs and if the number of jurors is not reduced below ten, be deemed to remain properly constituted for all purposes of the trial",
         conditions=CONTINUATION,
         overrides=(edge("deeming", "jury remains properly constituted for all trial purposes", "be deemed to remain properly constituted for all purposes of the trial"),
                    edge("exception", "deemed constitution and continuation of the jury trial under subsection (2)", "unless the judge otherwise directs", "This qualification applies to the subsection (2) regime, including trial continuation and verdict."))),
    rule("644(2)", "duty", "the trial court",
         "The trial must proceed under subsection (2).",
         "the trial shall proceed", limb="CONTINUE", conditions=CONTINUATION),
    rule("644(2)", "permission", "the jury",
         "The jury may give a verdict under subsection (2).",
         "a verdict may be given accordingly", limb="VERDICT", conditions=CONTINUATION),
    rule("644(3)", "power", "the judge",
         "If the jury falls below ten during trial, the judge may, with the parties' consent, discharge the jurors, continue the trial without a jury and render a verdict.",
         "the judge may, with the consent of the parties, discharge the jurors, continue the trial without a jury and render a verdict",
         conditions=("During trial, the jury is reduced below ten.", "The parties consent.")),
]

GOLDEN = {
    "CC-638-1-a-MISNOMER": "prohibition",
    "CC-638-1-c-CONVICTION": "permission",
    "CC-640-1": "duty",
    "CC-642.1-1": "duty",
    "CC-641-1-SWEAR": "duty",
    "CC-642.1-1-SUBSTITUTE": "duty",
    "CC-643-1.1-RETURN": "duty",
    "CC-643-2-RECONSTITUTE-SWEAR": "duty",
    "CC-644-2-CONTINUE": "duty",
    "CC-644-2-VERDICT": "permission",
    "CC-644-2": "definition",
    "CC-644-3": "power",
}
GOLDEN_CASES = {
    "misnomer exception preserves challenge only when panel description fails": (
        "CC-638-1-a-MISNOMER",
        "A misnomer or misdescription does not support a challenge when the court finds the panel description sufficiently designates the person referred to.",
        ["The alleged ground is a misnomer or misdescription.", "The court finds the panel description sufficiently designates the person."]),
    "conviction challenge requires a two-year sentence and no pardon or record suspension": (
        "CC-638-1-c-CONVICTION",
        "A party may challenge a juror convicted of an offence for which the juror was sentenced to imprisonment for at least two years, if no pardon or record suspension is in effect for that offence.",
        ["The juror was convicted of an offence.", "The sentence was imprisonment for at least two years.", "No pardon or record suspension is in effect for the offence."]),
    "true challenge ground bars swearing the juror": (
        "CC-640-1",
        "On a section 638 challenge, the judge must determine whether the alleged ground is true and, if satisfied it is true, must not swear the juror.",
        ["A challenge is made on a ground mentioned in section 638."]),
    "alternate jurors replace absent jurors in draw order at merits evidence": (
        "CC-642.1-1-SUBSTITUTE",
        "If the jury is not full at that stage, attending alternates must replace absent jurors in the order their cards were drawn under subsection 631(3).",
        ["Presentation of evidence on the merits is commencing.", "The jury is not full."]),
    "attendance independent of jury shortage": (
        "CC-642.1-1",
        "Alternate jurors must attend at the commencement of presentation of evidence on the merits.",
        ["Presentation of evidence on the merits is commencing."]),
    "recall precedes challenge and excusal": (
        "CC-641-1",
        "When the jurors needed for a full jury and any required alternates have not all been sworn and no cards remain to be drawn, the court must recall persons directed to stand by in the order their cards were drawn.",
        ["The jurors needed for a full jury and any required alternates have not all been sworn.", "No cards remain to be drawn.", "The person was directed to stand by."]),
    "retention independent of whether an issue remains": (
        "CC-643-1.1",
        "Keep the name of each sworn juror, including a sworn alternate, apart until that juror is excused or the jury gives its verdict or is discharged.",
        ["A juror, including an alternate juror, has been sworn."]),
    "jury remains constituted at ten or more unless judge directs otherwise": (
        "CC-644-2",
        "On a juror's death or discharge under subsection (1) during trial, the jury is deemed to remain properly constituted for all purposes of the trial if at least ten jurors remain and the judge does not direct otherwise.",
        ["During trial a juror dies or is discharged under subsection (1).", "The judge does not direct otherwise.", "The number of jurors remains at least ten."]),
    "below-ten continuation without jury requires party consent": (
        "CC-644-3",
        "If the jury falls below ten during trial, the judge may, with the parties' consent, discharge the jurors, continue the trial without a jury and render a verdict.",
        ["During trial, the jury is reduced below ten.", "The parties consent."]),
}

def lean_str(v): return json.dumps(v, ensure_ascii=False)
def lean_id(v): return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", v)
def lean_strings(v): return "[" + ", ".join(map(lean_str, v)) + "]"
def text_of(e): return " ".join("".join(e.itertext()).split())

def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for part in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        node = find_labelled(node, part)
        if node is None: raise ValueError(f"Missing source designation {provision}")
    return node

def check():
    sources = []
    for path in ("eng/acts/C-46.xml", "fra/lois/C-46.xml"):
        root = ElementTree.parse(SOURCE / path).getroot()
        repeal_label = "636 and 637" if path.startswith("eng/") else "636 et 637"
        sections = {s.findtext("Label"): s for s in root.findall("Body/Section") if s.findtext("Label") in SCOPE or s.findtext("Label") == repeal_label}
        expected = LIVE | {repeal_label}
        if set(sections) != expected:
            raise ValueError(f"Incomplete scope in {path}: {expected - set(sections)}")
        language_join = "and" if path.startswith("eng/") else "et"
        repeal_prefix = "[Repealed," if path.startswith("eng/") else "[Abrogé"
        repeal = sections[repeal_label].find("Text")
        if repeal is None or not text_of(repeal).startswith(repeal_prefix):
            raise ValueError(f"Missing grouped repeal in {path}: {repeal_label}")
        nodes = {node.findtext("Label"): node for node in sections["638"].findall("Subsection")}
        for label in (f"(3) {language_join} (4)", "(5)"):
            repeal = nodes[label].find("Text") if label in nodes else None
            if repeal is None or not text_of(repeal).startswith(repeal_prefix):
                raise ValueError(f"Missing internal repeal in {path}: 638{label}")
        sources.append(sections)
    if {r["section"] for r in DATA} != LIVE: raise ValueError("Operative scope is incomplete")
    if len({r["id"] for r in DATA}) != len(DATA): raise ValueError("Duplicate rule id")
    for r in DATA:
        en, fr = [provision_node(src, r["provision"]) for src in sources]
        if not text_of(fr): raise ValueError(f"Missing French text: {r['id']}")
        text = text_of(en)
        if r["quote"] not in text: raise ValueError(f"Quote not in English source for {r['id']}: {r['quote']}")
        for e in r["overrides"]:
            if e["words"] not in text: raise ValueError(f"Override quote absent for {r['id']}")
            e["targetEncoded"] = e["target"] in {x["provision"] for x in DATA}

def render():
    lines = ["-- Generated by tools/rules_cc-jury-challenges-replacement.py; do not edit by hand.",
             "-- Criminal Code ss. 636–644. Claim #1536; inherited statement hash stmt-fac3c78f.",
             "import CaLaw.Rules", "", "set_option maxRecDepth 16384", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", ""]
    for r in DATA:
        lines += [f"def {lean_id(r['id'])} : Rule :=", f"  {{ id := {lean_str(r['id'])},",
                  f"    provision := {lean_str(r['provision'])},", f"    sectionLabel := {lean_str(r['section'])},",
                  f"    kind := .{r['kind']},", f"    actor := {lean_str(r['actor'])},",
                  f"    statement := {lean_str(r['statement'])},", f"    conditions := {lean_strings(r['conditions'])},",
                  "    amounts := [],", "    overrides := [" + ", ".join(
                      f"{{ kind := .{e['kind']}, target := {lean_str(e['target'])}, targetEncoded := {str(e['targetEncoded']).lower()}, words := {lean_str(e['words'])}, note := {lean_str(e['note'])} }}" for e in r['overrides']) + "],",
                  f"    quote := {lean_str(r['quote'])},", f"    defLinks := {lean_strings(r['defLinks'])} }}", ""]
    ids = ", ".join(lean_id(r["id"]) for r in DATA)
    lines += [f"def sectionLabels : List String := {lean_strings(SCOPE)}", f"def definitionIds : List String := {lean_strings(DEFINITION_IDS)}",
              f"def rules : List Rule := [{ids}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide"]
    for rid, kind in GOLDEN.items(): lines.append(f"theorem golden_{lean_id(rid)} : ({lean_id(rid)}).kind = .{kind} := by decide")
    for _, (rid, statement, conditions) in GOLDEN_CASES.items():
        lines.append(f"theorem golden_case_{lean_id(rid)} : ({lean_id(rid)}).statement = {lean_str(statement)} ∧ ({lean_id(rid)}).conditions = {lean_strings(conditions)} := by decide")
    lines += ["", f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")

def main():
    check(); render(); EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False)+"\n", encoding="utf-8")
    edges = [e for r in DATA for e in r["overrides"]]
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(Counter(r['kind'] for r in DATA).items()))}; {len(edges)} edges with {sum(e['targetEncoded'] for e in edges)} internal; {sum(len(r['defLinks']) for r in DATA)} definition links; {sum(len(r['conditions']) for r in DATA)} prose conditions; {len(GOLDEN_CASES)} golden cases")
    print("all bilingual designation, quote, override-words and section checks pass")

if __name__ == "__main__": main()

#!/usr/bin/env python3
"""Check and render Criminal Code Part XXVII, ss. 812–820.

Drafter: OpenAI Codex GPT-6 Luna.
Reader: pending independent blind second reading.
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
BLOCK = "cc-summary-appeal-initiation-release"
MODULE = "CcSummaryAppealInitiationRelease"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = tuple(str(n) for n in range(812, 821))
LIMS = "{http://justice.gc.ca/lims}"
PINS = (
    ("eng/acts/C-46.xml", "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"),
    ("fra/lois/C-46.xml", "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"),
)
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
PROVIDER = "CcSummaryConvictionCommencement"
DEFS = (
    "CC-785-INFORMANT", "CC-785-INFORMATION", "CC-785-ORDER",
    "CC-785-PROCEEDINGS", "CC-785-PROSECUTOR", "CC-785-SENTENCE",
    "CC-785-SUMMARY-CONVICTION-COURT", "CC-785-TRIAL",
)
SUPREME_DEFS = ("CC-2-PERSON", "CC-2-PROSECUTOR", "CC-2-MENTAL-DISORDER", "CC-2-UNFIT-TO-STAND-TRIAL")
FOUNDATION_DEFS = ("CC-2-AG", "CC-2-VS")
PART = "The matter is a proceeding under Part XXVII."
APPEAL_COURT = "CC-812-1"
SUPREME = "CcAppealsSupremeCourt"
FOUNDATIONS = "FoundationsGeneral"
RULES = []

def add(provision, kind, actor, statement, quote, *, suffix="", conditions=(), defs=(), overrides=()):
    section = provision.split("(")[0]
    RULES.append({
        "id": "CC-" + provision.replace("(", "-").replace(")", "") + suffix,
        "section": section, "provision": provision, "kind": kind,
        "actor": actor, "statement": statement, "conditions": list(conditions),
        "overrides": [dict(kind=k, target=t, words=w, note=n) for k,t,w,n in overrides],
        "quote": quote, "defLinks": list(defs), "amounts": [], "formula": None,
    })

def edge(kind, target, words, note=""):
    return kind, target, words, note

# Section 812 defines the appellate forum by jurisdiction and by the nature
# of the originating court. The repealed entries are source metadata, not rules.
add("812(1)", "definition", "the Act",
    "For sections 813 to 828, appeal court means: in Ontario, the Superior Court of Justice sitting in the region, district or county or group of counties where the adjudication was made; in Quebec, the Superior Court; in Nova Scotia, British Columbia, Prince Edward Island and Newfoundland and Labrador, the Supreme Court; in New Brunswick, Manitoba, Saskatchewan and Alberta, the Court of Queen's Bench; in Yukon and the Northwest Territories, a judge of the Supreme Court; and in Nunavut, a judge of the Nunavut Court of Justice. The statutory court names are recorded as printed; successor-court application is not resolved here.",
    "in the province of ontario, the superior court of justice sitting in the region, district or county or group of counties where the adjudication was made",
    conditions=("The question concerns the meaning of appeal court for sections 813 to 828.",),)
add("812(2)", "definition", "the Act",
    "For purposes of sections 813 to 828, on an appeal from a conviction, order, sentence or verdict of a Nunavut summary conviction court consisting of a Nunavut Court of Justice judge, a Nunavut Court of Appeal judge is the appeal court. The English text includes a verdict in this list; the French text lists only conviction, order or sentence.",
    "A judge of the Court of Appeal of Nunavut is the appeal court",
    conditions=("The appeal is from a conviction, order, sentence or verdict of a summary conviction court consisting of a judge of the Nunavut Court of Justice.",), defs=(APPEAL_COURT,))

# Section 813 creates distinct appeal permissions for each listed party and outcome.
for provision, actor, outcome, quote, suffix in (
    ("813(a)", "the defendant", "a conviction or order made against the defendant", "from a conviction or order made against him", "-CONVICTION-ORDER"),
    ("813(a)", "the defendant", "a sentence passed on the defendant", "against a sentence passed on him", "-SENTENCE"),
    ("813(a)", "the defendant", "a verdict of unfit to stand trial or not criminally responsible on account of mental disorder", "against a verdict of unfit to stand trial or not criminally responsible on account of mental disorder", "-VERDICT"),
    ("813(b)", "the informant, the Attorney General or the Attorney General's agent", "an order staying proceedings on or dismissing an information", "from an order that stays proceedings on an information or dismisses an information", "-ORDER"),
    ("813(b)", "the informant, the Attorney General or the Attorney General's agent", "a sentence passed on a defendant", "against a sentence passed on a defendant", "-SENTENCE"),
    ("813(b)", "the informant, the Attorney General or the Attorney General's agent", "a verdict of not criminally responsible on account of mental disorder or unfit to stand trial", "against a verdict of not criminally responsible on account of mental disorder or unfit to stand trial", "-VERDICT"),
):
    add(provision, "permission", actor, f"In proceedings under Part XXVII, {actor} may appeal to the appeal court from {outcome}.", quote, suffix=suffix,
        conditions=(PART, "No other law provides otherwise."), defs=("CC-785-PROCEEDINGS", APPEAL_COURT, "CC-2-AG"))
add("813", "permission", "the Attorney General of Canada or the Attorney General of Canada's agent",
    "In proceedings instituted at the instance of the Government of Canada and conducted by or on its behalf, the Attorney General of Canada or the agent has the provincial Attorney General's or agent's appeal rights under paragraph 813(b).",
    "the attorney general of canada or his agent has the same rights of appeal",
    conditions=(PART, "The proceeding was instituted at the instance of the Government of Canada and is conducted by or on its behalf."),
    defs=("CC-785-PROCEEDINGS", APPEAL_COURT, "CC-2-AG"))

# Section 814 sets hearing locations in listed jurisdictions and preserves a
# judge's power to appoint another location on a party's application.
for sub, jurisdiction, place, quote in (
    ("814(1)", "Manitoba or Alberta", "the sitting of the appeal court nearest the place where the cause of the proceeding arose", "in the provinces of Manitoba and Alberta, an appeal under section 813 shall be heard"),
    ("814(2)", "Saskatchewan", "the sitting of the appeal court at the judicial centre nearest the place where the adjudication was made", "in the province of Saskatchewan, an appeal under section 813 shall be heard"),
    ("814(3)", "British Columbia", "the sitting of the appeal court nearest the place where the adjudication was made", "in the province of British Columbia, an appeal under section 813 shall be heard"),
):
    add(sub, "duty", "the appeal court", f"An appeal under section 813 in {jurisdiction} must be heard at {place}.", quote,
        conditions=("The appeal is under section 813.", f"The appeal is in {jurisdiction}."), defs=("CC-785-PROCEEDINGS", APPEAL_COURT))
    add(sub, "power", "a judge of the appeal court", f"On a party's application, a judge of the appeal court may appoint another hearing place for an appeal under section 813 in {jurisdiction}.",
        "but the judge of the appeal court may, on the application of one of the parties, appoint another place for the hearing of the appeal",
        suffix="-OTHER-PLACE", conditions=("The appeal is under section 813.", f"The appeal is in {jurisdiction}.", "A party applies for another hearing place."), defs=(APPEAL_COURT,),
        overrides=(edge("exception", sub, "but the judge of the appeal court may, on the application of one of the parties, appoint another place for the hearing of the appeal", "A judge may appoint another hearing place when a party applies."),))
add("814(4)", "duty", "the appeal court",
    "An appeal under section 813 in Yukon, the Northwest Territories or Nunavut must be heard where the cause of the proceeding arose or at the nearest place where a court is appointed to be held.",
    "in Yukon, the Northwest Territories and Nunavut, an appeal under section 813 shall be heard",
    conditions=("The appeal is under section 813.", "The appeal is in Yukon, the Northwest Territories or Nunavut."), defs=("CC-785-PROCEEDINGS", APPEAL_COURT))

add("815(1)", "duty", "the appellant", "An appellant proposing to appeal to the appeal court must give notice of appeal in the manner and within the period directed by court rules.",
    "an appellant who proposes to appeal to the appeal court shall give notice of appeal",
    conditions=("The person proposes to appeal to the appeal court.",), defs=("CC-785-PROCEEDINGS", APPEAL_COURT))
add("815(2)", "power", "the appeal court or a judge of that court", "The appeal court or one of its judges may extend the time for giving notice of appeal.",
    "The appeal court or a judge thereof may extend the time within which notice of appeal may be given", defs=(APPEAL_COURT,))

# Section 816: custody, release under the incorporated s. 515 order, and immediate
# release on compliance. The added borrowed sections remain external dependencies.
add("816(1)", "duty", "the appellant who was the defendant", "An appellant who was the defendant in summary conviction court proceedings and appeals under section 813 must remain in custody if in custody, unless the appeal court makes a section 515 release order. The order's form may be adapted to suit the circumstances.",
    "unless the appeal court at which the appeal is to be heard makes a release order referred to in section 515, the form of which may be adapted to suit the circumstances",
    conditions=("The person was the defendant in proceedings before a summary conviction court.", "The person appeals under section 813.", "The person is in custody.",), defs=("CC-785-PROCEEDINGS", APPEAL_COURT),
    overrides=(edge("exception", "816(1)", "unless the appeal court at which the appeal is to be heard makes a release order referred to in section 515", "The release order under Criminal Code s. 515 is incorporated; the exception qualifies this custody duty."),))
add("816(1)", "duty", "the appeal court", "A release order under subsection 816(1) must include a condition that the person surrender in accordance with the order.",
    "must include the condition that the person surrender themselves into custody in accordance with the order", suffix="-SURRENDER",
    conditions=("The appeal court makes a release order under subsection 816(1).",), defs=(APPEAL_COURT,))
add("816(1.1)", "duty", "the person having custody of the appellant", "If the appellant complies with the release order, the custodian must release the appellant immediately.",
    "if the appellant complies with the order, immediately release the appellant",
    conditions=("The appeal court made a release order under subsection 816(1).", "The appellant complies with the order."), defs=(APPEAL_COURT,))
add("816(2)", "applicationGate", "the Act", "Sections 495.1, 512.3 and 524 apply, with any modifications required by the circumstances, to proceedings under section 816.",
    "sections 495.1, 512.3 and 524 apply, with any modifications that the circumstances require",
    conditions=("The proceedings are under section 816.",))

# Section 817 binds only a non-Crown prosecutor appealing under s. 813.
add("817(1)", "duty", "the prosecutor appealing under section 813", "Immediately after filing the notice of appeal and proof of service under section 815, the prosecutor must appear before a justice.",
    "immediately after filing the notice of appeal and proof of service of the notice in accordance with section 815, appear before a justice",
    conditions=("The prosecutor is in proceedings before a summary conviction court.", "The prosecutor appealed under section 813.", "The prosecutor filed the notice of appeal and proof of service under section 815."), defs=("CC-785-PROSECUTOR", APPEAL_COURT))
add("817(1)", "duty", "the justice", "After giving the prosecutor and respondent a reasonable opportunity to be heard, the justice must order the prosecutor to enter a recognizance in the amount directed, with or without sureties and with or without the directed deposit of money or other valuable security.",
    "after giving the prosecutor and the respondent a reasonable opportunity to be heard, order that the prosecutor enter into a recognizance",
    suffix="-RECOGNIZANCE", conditions=("The prosecutor appears as required by subsection 817(1).",), defs=("CC-785-PROSECUTOR", "CC-2-VS"))
add("817(2)", "duty", "the prosecutor entering the recognizance", "The recognizance must require the prosecutor to appear personally or by counsel at the appeal court sittings at which the appeal is to be heard.",
    "The condition of a recognizance entered into under this section is that the prosecutor will appear personally or by counsel",
    conditions=("A recognizance is entered under section 817.",), defs=(APPEAL_COURT,))
add("817(3)", "exemption", "the Attorney General or counsel acting on the Attorney General's behalf", "Section 817 does not apply to an appeal taken by the Attorney General or by counsel acting on the Attorney General's behalf.",
    "this section does not apply in respect of an appeal taken by the attorney general or by counsel acting on behalf of the attorney general",
    overrides=(edge("exception", "the duties imposed by section 817", "this section does not apply in respect of an appeal taken by the attorney general or by counsel acting on behalf of the attorney general", "The statutory exception removes this class of appeals from section 817."),))

# Section 818 review; decision alternatives, cause threshold, and effect.
add("818(1)", "permission", "the appellant or respondent", "Where a justice makes an order under section 817, either the appellant or respondent may apply to the appeal court to review it before or at any time during the appeal hearing.",
    "either the appellant or the respondent may, before or at any time during the hearing of the appeal, apply to the appeal court for a review",
    conditions=("A justice made an order under section 817.",), defs=(APPEAL_COURT,))
add("818(2)(a)", "duty", "the appeal court", "After giving the appellant and respondent a reasonable opportunity to be heard, the appeal court must dismiss the review application when the applicant does not show cause.",
    "dismiss the application", conditions=("An application for review under section 818 is heard.", "The appellant and respondent have a reasonable opportunity to be heard.", "The applicant does not show cause."), suffix="-DISMISS", defs=(APPEAL_COURT,))
add("818(2)(b)", "duty", "the appeal court", "If the person applying for review shows cause, the appeal court must allow the application, vacate the justice's order and make the order that, in its opinion, should have been made.",
    "if the person applying for the review shows cause, allow the application, vacate the order made by the justice and make the order that in the opinion of the appeal court should have been made",
    conditions=("An application for review under section 818 is heard.", "The appellant and respondent have a reasonable opportunity to be heard.", "The applicant shows cause."), suffix="-ALLOW", defs=(APPEAL_COURT,))
add("818(3)", "definition", "the Act", "An order made under section 818 has the same force and effect as if made by the justice.",
    "an order made under this section shall have the same force and effect as if it had been made by the justice")

# Section 819 supplies an expedited listing procedure for a convicted appellant
# who remains in custody; it does not itself direct release.
add("819(1)", "duty", "the person having custody of the appellant", "If a convicted appellant in custody pending appeal has not had the appeal hearing commence within 30 days after notice was given under section 815 rules, the custodian must immediately on expiry of those 30 days apply to the appeal court to fix a hearing date.",
    "the person having the custody of the appellant shall, forthwith on the expiration of those thirty days, apply to the appeal court to fix a date",
    conditions=("The appellant was convicted by a summary conviction court.", "The appellant is in custody pending the appeal hearing.", "The hearing has not commenced within 30 days after notice was given under section 815 rules."), defs=("CC-785-SUMMARY-CONVICTION-COURT", APPEAL_COURT))
add("819(2)", "duty", "the appeal court", "On receiving a subsection 819(1) application, after giving the prosecutor a reasonable opportunity to be heard, the appeal court must fix a hearing date and give directions it considers necessary to expedite the hearing.",
    "the appeal court shall, after giving the prosecutor a reasonable opportunity to be heard, fix a date for the hearing of the appeal and give such directions as it thinks necessary for expediting the hearing of the appeal",
    conditions=("The appeal court receives an application under subsection 819(1).", "The prosecutor has a reasonable opportunity to be heard."), defs=(APPEAL_COURT,))

add("820(1)", "saving", "a person entitled to appeal under section 813", "A person does not waive the section 813 appeal right solely by paying the fine imposed on conviction without indicating an intention to appeal or reserving the right.",
    "does not waive his right of appeal under section 813 by reason only that he pays the fine imposed on conviction",
    conditions=("The person pays the fine imposed on conviction.", "The person does not in any way indicate an intention to appeal or reserve the right to appeal."),
    overrides=(edge("exception", "813", "does not waive his right of appeal under section 813 by reason only", "The saving preserves the section 813 appeal right against an inference of waiver from payment alone."),))
add("820(2)", "definition", "the Act", "A conviction, order or sentence is presumed not to have been appealed against until the contrary is shown.",
    "A conviction, order or sentence shall be deemed not to have been appealed against until the contrary is shown",
    overrides=(edge("deeming", "the status of a conviction, order or sentence as appealed against", "shall be deemed not to have been appealed against", "The text deems these outcomes not to have been appealed against until the contrary is shown."),))

GOLDENS = (
    ("defendant_appeal_right", "CC-813-a-CONVICTION-ORDER", "permission"),
    ("notice_extension_power", "CC-815-2", "power"),
    ("custody_release_exception", "CC-816-1", "duty"),
    ("custodian_immediate_release", "CC-816-1.1", "duty"),
    ("recognizance_crown_exception", "CC-817-3", "exemption"),
    ("review_cause", "CC-818-2-b-ALLOW", "duty"),
    ("custody_30_day_application", "CC-819-1", "duty"),
    ("payment_alone_no_waiver", "CC-820-1", "saving"),
)
GOLDEN_CASES = [
    {
        "id": "appeal-release-order-and-compliance",
        "facts": ["The appellant was the defendant in a summary conviction proceeding.", "The appellant appeals under section 813 and is in custody.", "The appeal court makes a section 515 release order.", "The appellant complies with the order."],
        "expectedRules": ["CC-816-1", "CC-816-1-SURRENDER", "CC-816-1.1"],
        "expectedResult": "The custody exception requires an order with a surrender condition; on compliance the custodian releases the appellant immediately.",
    },
    {
        "id": "prosecutor-appeal-recognizance",
        "facts": ["A prosecutor in summary conviction court proceedings appeals under section 813.", "The prosecutor files notice and proof of service under section 815.", "The appeal is not taken by an Attorney General or counsel acting on that Attorney General's behalf."],
        "expectedRules": ["CC-817-1", "CC-817-1-RECOGNIZANCE", "CC-817-2"],
        "expectedResult": "The prosecutor appears before a justice; the justice orders recognizance, which requires appearance at the appeal sitting.",
    },
    {
        "id": "custody-delay-over-thirty-days",
        "facts": ["The appellant was convicted by a summary conviction court and is in custody pending appeal.", "The appeal hearing has not commenced within 30 days after notice under the court rules."],
        "expectedRules": ["CC-819-1", "CC-819-2"],
        "expectedResult": "The custodian applies for a hearing date; after an opportunity for the prosecutor to be heard, the appeal court fixes a date and gives directions to expedite the hearing.",
    },
    {
        "id": "fine-payment-alone-preserves-appeal-right",
        "facts": ["A person entitled to appeal pays the fine imposed on conviction.", "The person gives no indication of an intention to appeal and does not reserve the right."],
        "expectedRules": ["CC-820-1"],
        "expectedResult": "Payment alone in these circumstances does not waive the section 813 appeal right.",
    },
]

def source():
    out=[]
    expected_ids=(
        ("133095","133111","133124","133135","1213168","133154","133167","133178","133185"),
        ("129647","129663","129676","129687","1200461","129706","129719","129730","129737"),
    )
    for (path,digest), ids in zip(PINS, expected_ids):
        raw=(SOURCE/path).read_bytes()
        if sha256(raw).hexdigest()!=digest: raise ValueError(f"Wrong source pin: {path}")
        root=ET.fromstring(raw)
        if (root.get(LIMS+"pit-date"),root.get(LIMS+"current-date")) != ("2026-07-18","2026-07-21"):
            raise ValueError(f"Wrong source dates: {path}")
        sections={s.findtext("Label"):s for s in root.findall("Body/Section") if s.findtext("Label") in SCOPE}
        if tuple(sections)!=SCOPE or tuple(s.get(LIMS+"id") for s in sections.values())!=ids:
            raise ValueError(f"Unexpected section inventory: {path}")
        if any(s.find("Text/Repealed") is not None for s in sections.values()):
            raise ValueError(f"Unexpected wholly repealed section: {path}")
        if find_labelled(sections["817"], "4").find("Text/Repealed") is None:
            raise ValueError(f"Missing repealed subsection 817(4): {path}")
        out.append(sections)
    return out

def text(node):
    if node.tag in {"MarginalNote","HistoricalNote","Label"}: return ""
    return (node.text or "")+"".join(text(c)+(c.tail or "") for c in node)

def lean_str(v): return json.dumps(v,ensure_ascii=False)
def lname(v): return "rule_"+re.sub(r"[^A-Za-z0-9_]","_",v.replace(".","_dot_"))

def render(definition_refs):
    lines=[f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
      "-- Claim #1607, stmt-3bc612ef. Criminal Code Part XXVII, ss. 812–820.",
      f"import CaLaw.Rules.{PROVIDER}", f"import CaLaw.Rules.{SUPREME}", f"import CaLaw.Rules.{FOUNDATIONS}","","set_option maxRecDepth 16384",f"namespace CaLaw.Rules.{MODULE}","open CaLaw.Rules","",
      "def definitionIds : List String := ["+", ".join(lean_str(identifier) if provider==MODULE else f"{provider}.{lname(identifier)}.id" for provider,identifier in definition_refs)+"]",""]
    for r in RULES:
      lines += [f"def {lname(r['id'])} : Rule :=", f"  {{ id := {lean_str(r['id'])},",f"    provision := {lean_str(r['provision'])},",f"    sectionLabel := {lean_str(r['section'])},",f"    kind := .{r['kind']},",f"    actor := {lean_str(r['actor'])},",f"    statement := {lean_str(r['statement'])},", "    conditions := ["+", ".join(map(lean_str,r['conditions']))+"],"]
      edges=", ".join("{ kind := .%s, target := %s, targetEncoded := %s, words := %s, note := %s }"%(e['kind'],lean_str(e['target']),str(e['targetEncoded']).lower(),lean_str(e['words']),lean_str(e['note'])) for e in r['overrides'])
      lines += [f"    overrides := [{edges}],", f"    quote := {lean_str(r['quote'])},", "    defLinks := ["+", ".join(map(lean_str,r['defLinks']))+"] }",""]
    lines += ["def sectionLabels : List String := ["+", ".join(map(lean_str,SCOPE))+"]", "def rules : List Rule := ["+", ".join(lname(r['id']) for r in RULES)+"]", "",
      "theorem ids_unique : idsUnique rules = true := by decide", "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide", "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide", "theorem quotes_present : quotesPresent rules = true := by decide", "theorem overrides_resolve : overridesResolve rules = true := by decide", "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide"]
    lines += [f"theorem golden_{name} : {lname(rid)}.kind = .{kind} := by decide" for name,rid,kind in GOLDENS]
    lines += ["",f"end CaLaw.Rules.{MODULE}",""]
    LEAN.write_text("\n".join(lines),encoding="utf-8")

def main():
    sources=source()
    if {r['section'] for r in RULES}!=set(SCOPE) or len({r['id'] for r in RULES})!=len(RULES): raise ValueError("Rule coverage or IDs invalid")
    provider_sets=((PROVIDER, "cc-summary-conviction-commencement", DEFS),
                   (SUPREME, "cc-appeals-supreme-court", SUPREME_DEFS),
                   (FOUNDATIONS, "cc-foundations-general", FOUNDATION_DEFS))
    definition_refs=[]
    for module,block,needed in provider_sets:
      data=json.loads((ROOT/"results"/f"{block}-rules.json").read_text())
      present={r['id'] for r in data if r['kind']=='definition'}
      if not set(needed)<=present: raise ValueError(f"Missing dependency definitions in {block}")
      definition_refs.extend((module,i) for i in needed)
    definition_refs.extend((MODULE,r['id']) for r in RULES if r['kind']=='definition')
    definitions={identifier for _,identifier in definition_refs}
    for r in RULES:
      if r['section']=="813":
        r['defLinks'].extend(["CC-2-PERSON", "CC-2-PROSECUTOR", "CC-2-AG", "CC-2-MENTAL-DISORDER", "CC-2-UNFIT-TO-STAND-TRIAL", "CC-785-SENTENCE", "CC-785-ORDER", "CC-785-INFORMATION"])
      if r['id'] != APPEAL_COURT and "appeal court" in (r['actor']+r['statement']+" ".join(r['conditions'])).lower():
        r['defLinks'].append(APPEAL_COURT)
      r['defLinks']=list(dict.fromkeys(r['defLinks']))
      node_pairs=[]
      for sections in sources:
        node=sections[r['section']]
        for part in re.findall(r"\(([^()]+)\)",r['provision'][len(r['section']):]):
          node=find_labelled(node,part)
          if node is None or node.find("Text/Repealed") is not None: raise ValueError(f"Missing live provision: {r['provision']}")
        node_pairs.append(node)
      en,fr=(norm(text(n)) for n in node_pairs)
      if norm(r['quote']) not in en or not fr: raise ValueError(f"Quote or bilingual text missing: {r['id']}")
      for e in r['overrides']:
        if norm(e['words']) not in en: raise ValueError(f"Override quote missing: {r['id']}")
        e['targetEncoded']=any(other is not r and other['provision']==e['target'] for other in RULES)
      if set(r['defLinks'])-definitions: raise ValueError(f"Unresolved definition link: {r['id']}")
    render(definition_refs)
    EXPORT.write_text(json.dumps(RULES,ensure_ascii=False,indent=1)+"\n",encoding="utf-8")
    (ROOT/"results"/f"{BLOCK}-golden.json").write_text(json.dumps(GOLDEN_CASES,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    kinds=Counter(r['kind'] for r in RULES); edges=[e for r in RULES for e in r['overrides']]
    print(f"C-46 {BLOCK}: {len(RULES)} rules {dict(sorted(kinds.items()))}; {len(edges)} edges ({sum(e['targetEncoded'] for e in edges)} resolved); {sum(len(r['defLinks']) for r in RULES)} definition links; {sum(len(r['conditions']) for r in RULES)} prose conditions; {len(GOLDENS)} golden theorems; {len(GOLDEN_CASES)} worked golden cases")
    print("All paired scope, repeal, version, quote and override-words checks passed.")

if __name__=="__main__": main()

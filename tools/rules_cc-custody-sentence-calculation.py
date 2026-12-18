#!/usr/bin/env python3
"""Check and render Criminal Code ss. 743–744 for claim #1477.

Drafter: OpenAI Codex GPT-6, 2026-12-17.
Reader: OpenAI Codex gpt-6-luna, blind independent second reading, 2026-12-17.
Source version: Justice Canada laws-lois-xml 855cdfc65207a6906c414e09a77d7f93267c5356.

The section 743.6 parole-ineligibility calculation uses the existing typed
Expr language. Prose conditions remain marked Design Plan v2 debt.
"""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree
from accounting import find_labelled

ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-custody-sentence-calculation"
MODULE = "CustodySentenceCalculation"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
SCOPE = ("743", "743.1", "743.2", "743.21", "743.3", "743.4", "743.5", "743.6", "744")
CLAIM = 1477
STATEMENT_HASH = "stmt-eaea42af"
EN_SHA256 = "acfbc183b0281f0e2817193a002a4a1893bb15abf8ebef5e761d3657b794e518"
FR_SHA256 = "b55a7f16c667b5fbe3c6ba37d79570391e8e50f2bdde1f5c5dcf66c91831a679"
EN_PATH = SOURCE / "eng/acts/C-46.xml"
FR_PATH = SOURCE / "fra/lois/C-46.xml"
LEAN = ROOT / "CaLaw/Rules/CustodySentenceCalculation.lean"
EXPORT = ROOT / "results/cc-custody-sentence-calculation-rules.json"
LIMS = "{http://justice.gc.ca/lims}"

# Shared definition providers. Other statutory and regime terms remain named gaps.
EXTERNAL = {
    "cc-sentencing-procedure-commencement": {
        "CC-716-COURT": "SentencingProcedureCommencement.rule_CC_716_COURT.id",
        "CC-718.4-5": "SentencingProcedureCommencement.rule_CC_718_4_5.id",
        "CC-716-MANDAT": "SentencingProcedureCommencement.rule_CC_716_MANDAT.id",
    },
    "cc-appeals-supreme-court": {
        "CC-2-PERSON": "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        "CC-2-ORGANIZATION": "CcAppealsSupremeCourt.rule_CC_2_ORGANIZATION.id",
    },
    "cc-foundations-general": {
        "CC-2-AG": "FoundationsGeneral.rule_CC_2_AG.id",
        "CC-2-VICTIM": "FoundationsGeneral.rule_CC_2_VICTIM.id",
    },
    "cc-assaults": {"CC-2-PO": "CcAssaults.rule_CC_2_PO.id"},
    "pilot-cc": {"CC-2-IND": '"CC-2-IND"'},
}
PROVIDERS = ("SentencingProcedureCommencement", "CcAppealsSupremeCourt", "FoundationsGeneral", "CcAssaults")
COURT = "CC-716-COURT"
PERSON = "CC-2-PERSON"
AG = "CC-2-AG"
VICTIM = "CC-2-VICTIM"
PO = "CC-2-PO"
IND = "CC-2-IND"
ORG = "CC-2-ORGANIZATION"


def E(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def R(provision, kind, actor, statement, quote, *, suffix=None, conditions=(), overrides=(), definitions=(), amounts=(), formula=None):
    base = provision.replace("(", "-").replace(")", "")
    rid = "CC-" + base + ("-" + suffix if suffix else "")
    return {"id": rid, "provision": provision, "section": provision.split("(")[0], "kind": kind,
            "actor": actor, "statement": statement, "conditions": list(conditions),
            "overrides": list(overrides), "quote": quote, "defLinks": list(definitions),
            "amounts": [list(x) for x in amounts], "formula": formula}


DATA = [
    R("743", "penalty", "every person convicted of an indictable offence for which no punishment is specially provided",
      "Every person convicted of an indictable offence for which no punishment is specially provided is liable to imprisonment for a term not exceeding five years.",
      "Every one who is convicted of an indictable offence for which no punishment is specially provided is liable to imprisonment for a term not exceeding five years",
      conditions=("The person is convicted of an indictable offence.", "No punishment is specially provided for the offence."),
      amounts=(("maximum term of imprisonment, years", 5, 1),), definitions=(PERSON, IND)),

    R("743.1(1)", "duty", "the sentencing court",
      "Except where otherwise provided, a person sentenced to imprisonment for life, for a term of at least two years, or for consecutive terms each shorter than two years whose aggregate is at least two years must be sentenced to imprisonment in a penitentiary.",
      "shall be sentenced to imprisonment in a penitentiary",
      conditions=("No other provision provides otherwise. The French text specifies that the contrary provision is in this Act or another federal Act.", "The person is sentenced to imprisonment for life, to a term of at least two years, or to consecutive terms each shorter than two years whose aggregate is at least two years."),
      overrides=(E("exception", "this Act or another federal Act", "Except where otherwise provided", "The French text expressly limits the contrary provision to this Act or another federal Act; the English text leaves the source unstated."),),
      definitions=(PERSON, COURT), amounts=(("penitentiary threshold, years", 2, 1),)),
    R("743.1(2)", "duty", "the person sentenced to imprisonment in a penitentiary",
      "A person sentenced to imprisonment in a penitentiary must serve in a penitentiary a later term of less than two years imposed before the earlier sentence expires. If the earlier penitentiary sentence is set aside, the person serves the later term under subsection (3).",
      "the person shall serve that term in a penitentiary",
      conditions=("The person was sentenced to imprisonment in a penitentiary.", "Before that sentence expires, the person is sentenced to imprisonment for a term of less than two years."),
      overrides=(E("exception", "the duty to serve the later term in a penitentiary under subsection 743.1(2)", "but if the previous sentence of imprisonment in a penitentiary is set aside", "If the prior penitentiary sentence is set aside, subsection (3) governs service of the later term."),),
      amounts=(("later term ceiling, years", 2, 1),), definitions=(PERSON,)),
    R("743.1(3)", "applicationGate", "a person sentenced to imprisonment who is outside subsections (1) and (2)",
      "A person sentenced to imprisonment who is not required to be sentenced under subsection (1) or (2) is sentenced, unless a special prison is prescribed by law, to a prison or other place of confinement other than a penitentiary, within the province of conviction and where the sentence may lawfully be executed.",
      "shall, unless a special prison is prescribed by law, be sentenced to imprisonment in a prison or other place of confinement",
      conditions=("The person is sentenced to imprisonment.", "The person is not required to be sentenced under subsection (1) or (2).", "No special prison is prescribed by law.", "The provincial prison or other place is one in which the imprisonment may lawfully be executed."),
      overrides=(E("exception", "743.1(1)", "who is not required to be sentenced as provided in subsection (1) or (2)", "The ordinary non-penitentiary placement applies only outside subsection (1)."), E("exception", "743.1(2)", "who is not required to be sentenced as provided in subsection (1) or (2)", "The ordinary non-penitentiary placement applies only outside subsection (2)."), E("exception", "a special prison prescribed by law", "unless a special prison is prescribed by law", "The default provincial placement yields to a specially prescribed prison.")), definitions=(PERSON,)),
    R("743.1(3.1)", "duty", "the sentencing court",
      "Despite subsection (3), an offender subject to long-term supervision under Part XXIV who is sentenced for another offence during that supervision must be sentenced to imprisonment in a penitentiary.",
      "shall be sentenced to imprisonment in a penitentiary",
      conditions=("The offender is subject to long-term supervision under Part XXIV.", "The offender is sentenced for another offence during the supervision period."),
      overrides=(E("notwithstanding", "743.1(3)", "Despite subsection (3)", "Long-term supervision makes penitentiary placement apply despite the ordinary subsection (3) placement."),), definitions=(COURT,)),
    R("743.1(4)", "duty", "the person sentenced to penitentiary imprisonment",
      "Except where otherwise provided, a person sentenced to penitentiary imprisonment while lawfully imprisoned elsewhere must be sent immediately to the penitentiary and serve both the unexpired portion of the sentence already being served and the penitentiary sentence.",
      "shall, except where otherwise provided, be sent immediately to the penitentiary",
      conditions=("The person is lawfully imprisoned in a place other than a penitentiary when sentenced to penitentiary imprisonment.", "No provision provides otherwise."), overrides=(E("exception", "other provisions that provide otherwise", "except where otherwise provided", "The general transfer and service direction yields to an otherwise-applicable statutory provision."),), definitions=(PERSON,)),
    R("743.1(5)", "duty", "a person serving consecutive terms in a prison or other place outside a penitentiary",
      "A person serving two or more consecutive terms, each shorter than two years, in a non-penitentiary place must be transferred to a penitentiary when the aggregate unexpired portions at any time amount to at least two years.",
      "the person shall be transferred to a penitentiary to serve those terms",
      conditions=("The person is imprisoned in a prison or other place of confinement outside a penitentiary.", "The person is subject to two or more consecutive terms, each shorter than two years.", "The aggregate unexpired portions at the time in question amount to at least two years."),
      amounts=(("aggregate transfer threshold, years", 2, 1),)),
    R("743.1(5)", "applicationGate", "the person transferred to a penitentiary",
      "If, after a subsection (5) transfer, one or more terms is set aside or reduced and the unexpired portions of the remaining terms on the day of transfer amounted to less than two years, the person serves those remaining terms in accordance with subsection (3).",
      "that person shall serve that term or terms in accordance with subsection (3)", suffix="REDUCED",
      conditions=("The person was transferred under subsection 743.1(5).", "One or more terms is set aside or reduced.", "The unexpired portions of the remaining terms on the day the person was transferred amounted to less than two years."),
      overrides=(E("exception", "the duty to serve the transferred terms in a penitentiary under subsection 743.1(5)", "but if any one or more of such terms is set aside or reduced", "If the remaining threshold is met on the transfer-date valuation, subsection (3) governs service of the remaining term or terms."),),
      amounts=(("reduced residual threshold, years", 2, 1),)),
    # This rule records the temporary, section-specific meaning of penitentiary.
    R("743.1(6)", "definition", "the Act",
      "For subsection (3), penitentiary excludes the provincial correctional facility identified in subsection 15(2) of the Corrections and Conditional Release Act as Her Majesty’s Penitentiary in Newfoundland and Labrador, until the day fixed by an order of the Governor in Council.",
      "penitentiary” does not, until a day to be fixed by order of the Governor in Council, include the facility mentioned in subsection 15(2)", suffix="PENITENTIARY",
      conditions=("This definition is limited to subsection 743.1(3).", "No order of the Governor in Council under this subsection has fixed a day, or the relevant day precedes the day fixed by that order.")),

    R("743.2", "duty", "a court that sentences or commits a person to penitentiary",
      "A court that sentences or commits a person to penitentiary must forward its reasons and recommendation concerning the sentence or committal, relevant reports submitted to the court, and other information relevant to administering it to the Correctional Service of Canada.",
      "shall forward to the Correctional Service of Canada its reasons and recommendation relating to the sentence or committal",
      conditions=("The court sentences or commits a person to penitentiary.",), definitions=(COURT, PERSON)),
    R("743.21(1)", "power", "the sentencing judge in English; the court (tribunal) in French",
      "During the custodial period of a sentence, the sentencing judge may prohibit an offender from communicating directly or indirectly with a victim, witness or other person identified in the order, except under conditions the judge considers necessary. The English text names the sentencing judge; French says the court. Cases in which that difference changes who may make the order are reserved.",
      "may issue an order prohibiting the offender from communicating, directly or indirectly, with any victim, witness or other person identified in the order",
      conditions=("The order identifies the victim, witness or other person.", "The order operates during the custodial period of the sentence."),
      overrides=(E("exception", "the communication prohibition in the order", "except in accordance with any conditions specified in the order", "The order may authorize communication under conditions the judge considers necessary."),), definitions=(VICTIM, PERSON)),
    R("743.21(2)", "penalty", "a person who fails to comply with the order",
      "A person who, without lawful excuse, fails to comply with a subsection (1) order is guilty of an indictable offence and liable to imprisonment for a term not exceeding two years.",
      "is guilty of an indictable offence and liable to imprisonment for a term not exceeding two years",
      conditions=("The person fails to comply with an order under subsection (1).", "The person has no lawful excuse."), amounts=(("maximum imprisonment, years", 2, 1),), suffix="A"),
    R("743.21(2)", "penalty", "a person who fails to comply with the order",
      "A person who, without lawful excuse, fails to comply with a subsection (1) order is guilty of an offence punishable on summary conviction.",
      "is guilty of an offence punishable on summary conviction",
      conditions=("The person fails to comply with an order under subsection (1).", "The person has no lawful excuse."), suffix="B"),
    R("743.3", "duty", "the prisoner serving a sentence of imprisonment",
      "A sentence of imprisonment must be served in accordance with the enactments and rules governing the institution to which the prisoner is sentenced.",
      "shall be served in accordance with the enactments and rules that govern the institution to which the prisoner is sentenced",
      definitions=(PERSON,)),
    # Section 743.4 is a repeal marker and has no operative rule.

    R("743.5(1)", "definition", "the Act",
      "When a young person or adult is or has been sentenced to imprisonment for an offence while subject to a specified former Young Offenders Act disposition or Youth Criminal Justice Act youth sentence, the remaining disposition or youth sentence is dealt with for all purposes under this Act or another Act of Parliament as if imposed under this Act.",
      "the remaining portion of the disposition or youth sentence shall be dealt with, for all purposes under this Act or any other Act of Parliament, as if it had been a sentence imposed under this Act",
      conditions=("The young person or adult is or has been sentenced to imprisonment for an offence while subject to a disposition under Young Offenders Act paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act sentence under paragraph 42(2)(n), (o), (q) or (r).",),
      overrides=(E("deeming", "the remaining youth disposition or youth sentence as a sentence imposed under the Criminal Code", "as if it had been a sentence imposed under this Act", "Statutory deeming applies for all purposes under the Criminal Code and other federal Acts."),)),
    R("743.5(2)", "definition", "the Act",
      "When a young person or adult under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act becomes subject to a disposition under Young Offenders Act paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r), the disposition or youth sentence is dealt with for all purposes under this Act or another Act of Parliament as if imposed under this Act.",
      "the disposition or youth sentence shall be dealt with, for all purposes under this Act or any other Act of Parliament, as if it had been a sentence imposed under this Act",
      conditions=("The person is a young person or adult under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act.", "While that sentence is in force, the person becomes subject to a disposition under paragraphs 20(1)(k) or (k.1) of the Young Offenders Act, or a youth sentence under paragraphs 42(2)(n), (o), (q) or (r) of the Youth Criminal Justice Act."),
      overrides=(E("deeming", "the youth disposition or sentence as a sentence imposed under the Criminal Code", "as if it had been a sentence imposed under this Act", "Statutory deeming applies for all purposes under the Criminal Code and other federal Acts."),)),
    R("743.5(3)", "definition", "the Act",
      "For section 139 of the Corrections and Conditional Release Act, the remainder of the youth disposition or sentence and the later imprisonment term under subsection (1) are deemed to be one sentence of imprisonment.",
      "the remainder of the youth sentence or disposition and the subsequent term of imprisonment",
      conditions=("The rule is applied for section 139 of the Corrections and Conditional Release Act.", "The person is or has been sentenced to imprisonment for an offence while subject to a Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r).", "This is the paragraph (a) pairing: the remainder of that youth disposition or sentence and the subsequent imprisonment term are deemed to be one sentence."), suffix="A",
      overrides=(E("deeming", "the youth sentence remainder and subsequent imprisonment term as one sentence of imprisonment", "are deemed to constitute one sentence of imprisonment", "The deeming is expressly limited to CCRA section 139."),)),
    R("743.5(3)", "definition", "the Act",
      "For section 139 of the Corrections and Conditional Release Act, the imprisonment term and later youth disposition or sentence under subsection (2) are deemed to be one sentence of imprisonment.",
      "the term of imprisonment and the subsequent youth sentence or disposition",
      conditions=("The rule is applied for section 139 of the Corrections and Conditional Release Act.", "The young person or adult is under a sentence of imprisonment imposed under a federal Act other than the Youth Criminal Justice Act.", "A Young Offenders Act disposition under paragraph 20(1)(k) or (k.1), or a Youth Criminal Justice Act youth sentence under paragraph 42(2)(n), (o), (q) or (r), is imposed while that imprisonment sentence is in force.", "This is the paragraph (b) pairing: that imprisonment term and the subsequent youth disposition or sentence are deemed to be one sentence."), suffix="B",
      overrides=(E("deeming", "the imprisonment term and subsequent youth disposition or sentence as one sentence of imprisonment", "are deemed to constitute one sentence of imprisonment", "The deeming is expressly limited to CCRA section 139."),)),

    R("743.6(1)", "power", "the sentencing court",
      "For a qualifying offence sentenced on or after November 1, 1992, the court may order that the portion served before full parole is the lesser of one half of the sentence and ten years, if the statutory offence, sentence and indictment conditions hold and the court is satisfied that denunciation or specific or general deterrence so requires. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. English refers to specific or general deterrence, while French refers to the deterrent effect of the order. Cases turning on that wording are reserved. The typed formula covers finite sentence terms; life sentences are within the statutory trigger but are not represented by a finite sentenceYears input.",
      "the court may, if satisfied, having regard to the circumstances of the commission of the offence and the character and circumstances of the offender, that the expression of society’s denunciation of the offence or the objective of specific or general deterrence so requires, order that the portion of the sentence that must be served before the offender may be released on full parole is one half of the sentence or ten years, whichever is less",
      conditions=("The offender receives the sentence on or after November 1, 1992.", "The sentence is at least two years, including life imprisonment that is not a minimum punishment.", "The offence is set out in Schedule I or II to the Corrections and Conditional Release Act and was prosecuted by indictment.", "Having regard to the offence circumstances and the offender's character and circumstances, the court is satisfied that denunciation or specific or general deterrence so requires."),
      overrides=(E("notwithstanding", "Corrections and Conditional Release Act subsection 120(1)", "Notwithstanding subsection 120(1) of the Corrections and Conditional Release Act", "The Code power operates notwithstanding the ordinary full-parole eligibility rule."),),
      definitions=(COURT, PERSON, IND), amounts=(("sentence threshold, years", 2, 1), ("parole ineligibility cap, years", 10, 1)),
      formula={"lesser": [{"rate": ["1/2", {"var": "sentenceYears"}]}, {"lit": 10}]}),
    R("743.6(1.1)", "power", "the sentencing court",
      "On conviction for a criminal organization offence other than an offence under sections 467.11, 467.111, 467.12 or 467.13, where the offender receives a sentence of at least two years, the court may order that the portion served before full parole is the lesser of one half of the sentence and ten years. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. The typed formula covers finite sentence terms; a life sentence is within the statutory trigger but is not represented by a finite sentenceYears input.",
      "the court may order that the portion of the sentence that must be served before the offender may be released on full parole is one half of the sentence or ten years, whichever is less",
      conditions=("The sentence is at least two years, including life imprisonment imposed otherwise than as a minimum punishment.", "The offence is a criminal organization offence other than an offence under sections 467.11, 467.111, 467.12 or 467.13."),
      overrides=(E("notwithstanding", "Corrections and Conditional Release Act section 120", "Notwithstanding section 120 of the Corrections and Conditional Release Act", "The Code power operates notwithstanding the ordinary full-parole eligibility rule."),),
      definitions=(COURT, ORG), amounts=(("sentence threshold, years", 2, 1), ("parole ineligibility cap, years", 10, 1)),
      formula={"lesser": [{"rate": ["1/2", {"var": "sentenceYears"}]}, {"lit": 10}]}),
    R("743.6(1.2)", "duty", "the sentencing court",
      "For an offender sentenced to at least two years for a terrorism offence or an offence under sections 467.11, 467.111, 467.12 or 467.13, the court must order that the portion served before full parole is the lesser of one half of the sentence and ten years unless it is satisfied that denunciation and specific and general deterrence would be adequately served by the period under the Corrections and Conditional Release Act. English refers to when the offender may be released on full parole, while French expressly refers to eligibility. The common minimum-service rule is preserved and cases turning on that wording are reserved. English refers to specific and general deterrence, while French refers to the deterrent effect of the order. Cases turning on that wording are reserved. The typed formula covers finite sentence terms; a life sentence is within the statutory trigger but is not represented by a finite sentenceYears input.",
      "the court shall order that the portion of the sentence that must be served before the offender may be released on full parole is one half of the sentence or ten years, whichever is less",
      conditions=("The sentence is at least two years, including life imprisonment.", "The offence is a terrorism offence or an offence under sections 467.11, 467.111, 467.12 or 467.13.", "The court is not satisfied, having regard to the offence circumstances and offender's character and circumstances, that denunciation and specific and general deterrence would be adequately served by a period determined under the Corrections and Conditional Release Act."),
      overrides=(E("notwithstanding", "Corrections and Conditional Release Act section 120", "Notwithstanding section 120 of the Corrections and Conditional Release Act", "The Code duty displaces the ordinary full-parole eligibility rule, subject to its express exception."),
                 E("exception", "mandatory order under subsection 743.6(1.2)", "unless the court is satisfied", "The court does not make the mandatory order when the statutory adequacy exception is met.")),
      definitions=(COURT, ORG), amounts=(("sentence threshold, years", 2, 1), ("parole ineligibility cap, years", 10, 1)),
      formula={"lesser": [{"rate": ["1/2", {"var": "sentenceYears"}]}, {"lit": 10}]}),
    R("743.6(2)", "definition", "the Act",
      "The paramount principles guiding the court under section 743.6 are denunciation and specific or general deterrence; rehabilitation is subordinate to them in every case. The French text states denunciation and deterrence generally without the English specific-or-general distinction; a case turning on that difference is reserved.",
      "the paramount principles which are to guide the court under this section are denunciation and specific or general deterrence, with rehabilitation of the offender, in all cases, being subordinate to these paramount principles",
      conditions=("This priority applies to the court's section 743.6 function.",),
      overrides=()),

    R("744", "duty", "a peace officer or other person to whom a warrant of committal is directed",
      "A person to whom a warrant of committal authorized by this or another federal Act is directed must arrest the person named or described in it when arrest is necessary to take that person into custody.",
      "shall arrest the person named or described therein, if it is necessary to do so in order to take that person into custody",
      suffix="ARREST", conditions=("A warrant of committal authorized by this or another federal Act is directed to the person.", "Arrest is necessary to take the named or described person into custody."), definitions=(PO, PERSON, "CC-716-MANDAT")),
    R("744", "duty", "a peace officer or other person executing the warrant",
      "A person executing the warrant must convey the person named or described in it to the prison mentioned in the warrant.",
      "convey that person to the prison mentioned in the warrant", suffix="CONVEY", conditions=("The person is the peace officer or other person to whom the warrant of committal is directed.",), definitions=(PO, PERSON, "CC-716-MANDAT")),
    R("744", "duty", "a peace officer or other person executing the warrant",
      "A person executing the warrant must deliver the prisoner together with the warrant to the keeper of the prison named in the warrant.",
      "deliver that person, together with the warrant, to the keeper of the prison", suffix="DELIVER", conditions=("The person is the peace officer or other person to whom the warrant of committal is directed.",), definitions=(PO, PERSON, "CC-716-MANDAT")),
    R("744", "duty", "the keeper of the prison",
      "When the prisoner and warrant are delivered, the keeper must give the delivering person a Form 43 receipt stating the prisoner's state and condition when delivered into custody.",
      "shall thereupon give to the peace officer or other person who delivers the prisoner a receipt in Form 43 setting out the state and condition of the prisoner when delivered into custody",
      suffix="RECEIPT", conditions=("The prisoner and warrant have been delivered to the keeper." ,)),
]

# Formula cases are evaluated independently of the statutory text in the pre-draft record.
GOLDEN_FORMULA_CASES = ((18, 9), (30, 10))

def label(node):
    return node.findtext("Label")

def text_of(node):
    return " ".join("".join(node.itertext()).split())

def operative_quote(node):
    """Extract operative words while excluding marginal notes and history."""
    excluded = {"MarginalNote", "HistoricalNote"}
    parts = []
    def visit(current):
        if current.tag in excluded:
            return
        if current.text:
            parts.append(current.text)
        for child in current:
            visit(child)
            if child.tail:
                parts.append(child.tail)
    visit(node)
    return " ".join("".join(parts).split())

def load(path):
    root = ElementTree.parse(path).getroot()
    rows = {s.findtext("Label"): s for s in root.findall("Body/Section") if s.findtext("Label") in SCOPE}
    if set(rows) != set(SCOPE):
        raise ValueError(f"Scope mismatch in {path}: {sorted(rows)}")
    return rows

def check():
    if sha256(EN_PATH.read_bytes()).hexdigest() != EN_SHA256 or sha256(FR_PATH.read_bytes()).hexdigest() != FR_SHA256:
        raise ValueError("Criminal Code XML digest differs from pinned source packet")
    en_root, fr_root = ElementTree.parse(EN_PATH).getroot(), ElementTree.parse(FR_PATH).getroot()
    for root in (en_root, fr_root):
        if root.get(LIMS + "pit-date") != "2026-07-18" or root.get(LIMS + "current-date") != "2026-07-21":
            raise ValueError("Criminal Code consolidation dates differ from pinned source packet")
    en, fr = load(EN_PATH), load(FR_PATH)
    if len(DATA) != len({r["id"] for r in DATA}):
        raise ValueError("Duplicate rule identifiers")
    actual_sections = {r["section"] for r in DATA}
    if actual_sections != set(SCOPE) - {"743.4"}:
        raise ValueError(f"Encoded section scope differs: {actual_sections}")
    defs = {r["id"] for r in DATA if r["kind"] == "definition"}
    ext = {k for rows in EXTERNAL.values() for k in rows}
    all_defs = defs | ext
    for r in DATA:
        e, f = en[r["section"]], fr[r["section"]]
        if not text_of(f):
            raise ValueError(f"Missing French text for section {r['section']}")
        # Store the full source provision node as the quote, excluding XML
        # marginal notes and history so only operative text is cited.
        quote_provision = r.get("_quoteProvision", r["provision"])
        qnode = e.find("Text") if quote_provision == r["section"] else e
        if quote_provision != r["section"]:
            rest = quote_provision[len(r["section"]):]
            for component in re.findall(r"\(([^()]+)\)", rest):
                qnode = find_labelled(qnode, component)
                if qnode is None:
                    raise ValueError(f"Missing quote node {quote_provision} for {r['id']}")
        if qnode is None:
            raise ValueError(f"Missing quote node {quote_provision} for {r['id']}")
        r["quote"] = operative_quote(qnode)
        if r["quote"] not in text_of(e):
            raise ValueError(f"English quote not in source for {r['id']}: {r['quote']}")
        if set(r["defLinks"]) - all_defs:
            raise ValueError(f"Unresolved definition link for {r['id']}: {set(r['defLinks']) - all_defs}")
        for edge in r["overrides"]:
            if edge["words"] not in text_of(e):
                raise ValueError(f"Override words not in English source for {r['id']}: {edge['words']}")
            edge["targetEncoded"] = edge["target"] in {x["provision"] for x in DATA}
    # Bilingual anchors for the load-bearing thresholds and exception.
    required_fr = {
        "743.1": ("deux ans", "pénitencier"),
        "743.6": ("la moitié de sa peine", "dix ans", "sauf s’il est convaincu"),
        "744": ("mandat d’incarcération", "reçu"),
    }
    for section, phrases in required_fr.items():
        raw = text_of(fr[section])
        for phrase in phrases:
            if phrase not in raw:
                raise ValueError(f"French source anchor missing in s. {section}: {phrase}")
    if "[Repealed" not in text_of(en["743.4"]) or "[Abrogé" not in text_of(fr["743.4"]):
        raise ValueError("Section 743.4 repeal marker missing")
    # The prospective alternate is inspected and deliberately remains outside
    # this child's Body-only scope; it adds victim contact information.
    future = [s for s in ElementTree.parse(EN_PATH).getroot().findall(".//Schedule[@id='NifProvs']//Section") if s.findtext("Label") == "743.2"]
    if len(future) != 1 or "name and contact information for any victim" not in text_of(future[0]):
        raise ValueError("Unexpected prospective s. 743.2 text; re-review scope")

def lean_str(s):
    return json.dumps(s, ensure_ascii=False)

def lname(rid):
    return "rule_" + re.sub(r"[^A-Za-z0-9_]", "_", rid)

def formula_lean(node):
    if not isinstance(node, dict) or len(node) != 1:
        raise ValueError(f"Bad formula node {node}")
    op, arg = next(iter(node.items()))
    if op == "var": return f".var {lean_str(arg)}"
    if op == "lit": return f".lit (Amount.ofInt {int(arg)})"
    if op == "rate":
        n, d = map(int, Fraction(arg[0]).as_integer_ratio())
        return f".rate ⟨{n}, {d}⟩ ({formula_lean(arg[1])})"
    if op == "lesser": return f".lesser ({formula_lean(arg[0])}) ({formula_lean(arg[1])})"
    raise ValueError(f"Unsupported formula operation: {op}")

def render():
    lines = [f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
             f"-- Criminal Code ss. 743–744. Claim #{CLAIM}, statement hash {STATEMENT_HASH}.",
             "import CaLaw.Rules", *(f"import CaLaw.Rules.{p}" for p in PROVIDERS), "",
             "set_option maxRecDepth 16384", "set_option maxHeartbeats 0", "",
             f"namespace CaLaw.Rules.{MODULE}", "open CaLaw.Rules", ""]
    for r in DATA:
        lines += [f"def {lname(r['id'])} : Rule :=", f"  {{ id := {lean_str(r['id'])},",
                  f"    provision := {lean_str(r['provision'])},", f"    sectionLabel := {lean_str(r['section'])},",
                  f"    kind := .{r['kind']},", f"    actor := {lean_str(r['actor'])},",
                  f"    statement := {lean_str(r['statement'])},", f"    conditions := {lean_str(r['conditions'])},",
                  f"    formula := {('some (' + formula_lean(r['formula']) + ')') if r['formula'] else 'none'},",
                  f"    amounts := [{', '.join(f'({lean_str(label)}, ⟨{n}, {d}⟩)' for label, n, d in r['amounts'])}],"]
        edges = [f"{{ kind := .{x['kind']}, target := {lean_str(x['target'])}, targetEncoded := {str(x['targetEncoded']).lower()}, words := {lean_str(x['words'])}, note := {lean_str(x['note'])} }}" for x in r["overrides"]]
        lines += [f"    overrides := [{', '.join(edges)}],", f"    quote := {lean_str(r['quote'])},", f"    defLinks := {lean_str(r['defLinks'])} }}", ""]
    imported = [expr for mp in EXTERNAL.values() for expr in mp.values()]
    local_defs = [lname(r['id']) + ".id" for r in DATA if r['kind'] == 'definition']
    lines += [f"def sectionLabels : List String := {lean_str(list(SCOPE))}",
              f"def definitionIds : List String := [{', '.join(local_defs + imported)}]",
              f"def rules : List Rule := [{', '.join(lname(r['id']) for r in DATA)}]", "",
              "theorem ids_unique : idsUnique rules = true := by decide",
              "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
              "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
              "theorem quotes_present : quotesPresent rules = true := by decide",
              "theorem overrides_resolve : overridesResolve rules = true := by decide",
              "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide", "",
              "theorem penitentiary_aggregate_threshold_is_two_years :",
              f"  amountEq ({lname('CC-743.1-1')}.amounts.headD (\"\", Amount.ofInt 0)).2 (Amount.ofInt 2) = true := by decide", "",
              "theorem parole_half_sentence_cap_cases :",
              f"  amountEq (evalExpr [(\"sentenceYears\", Amount.ofInt 18)] ({formula_lean(DATA[[r['id'] for r in DATA].index('CC-743.6-1')]['formula'])})) (Amount.ofInt 9) = true ∧",
              f"  amountEq (evalExpr [(\"sentenceYears\", Amount.ofInt 30)] ({formula_lean(DATA[[r['id'] for r in DATA].index('CC-743.6-1')]['formula'])})) (Amount.ofInt 10) = true := by decide", "",
              "theorem parole_ceiling_never_exceeds_ten_years (sentenceYears : Amount) :",
              f"  amountLe (evalExpr [(\"sentenceYears\", sentenceYears)] ({formula_lean(DATA[[r['id'] for r in DATA].index('CC-743.6-1')]['formula'])})) (Amount.ofInt 10) = true := by",
              "  simp only [evalExpr, lookupAmount]",
              "  change amountLe (amountMin (amountMul ⟨1, 2⟩ sentenceYears) (Amount.ofInt 10)) (Amount.ofInt 10) = true",
              "  unfold amountLe amountMin Amount.ofInt",
              "  split",
              "  · rename_i h",
              "    simpa [amountLe] using h",
              "  · simp", "",
              "theorem mandatory_parole_order_has_statutory_exception :",
              f"  edgeExists rules \"CC-743.6-1.2\" \"mandatory order under subsection 743.6(1.2)\" .exception = true := by decide", "",
              f"end CaLaw.Rules.{MODULE}", ""]
    LEAN.write_text("\n".join(lines), encoding="utf-8")

def main():
    check()
    render()
    EXPORT.write_text(json.dumps([{k: v for k, v in r.items() if not k.startswith("_")} for r in DATA], indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [e for r in DATA for e in r['overrides']]
    formulas = sum(bool(r['formula']) for r in DATA)
    print(f"C-46 {BLOCK}: {len(DATA)} rules {dict(sorted(Counter(r['kind'] for r in DATA).items()))}; {len(edges)} edges with {sum(bool(e['targetEncoded']) for e in edges)} internal; {sum(len(r['defLinks']) for r in DATA)} definition links; {sum(len(r['conditions']) for r in DATA)} prose conditions; {formulas} typed formulas; 3 Lean golden checks")
    print("all bilingual designation, repeal, quote, override-words and section checks pass")

if __name__ == "__main__":
    main()

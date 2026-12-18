#!/usr/bin/env python3
"""Check and render C-46 ss. 745.6 and 745.61 for claim #1504."""

import json
import re
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree

from accounting import find_labelled


ROOT = Path(__file__).resolve().parents[1]
BLOCK = "cc-parole-ineligibility-review-application"
MODULE = "CcParoleIneligibilityReviewApplication"
SCOPE = ("745.6", "745.61")
LIMS = "{http://justice.gc.ca/lims}"
SOURCE = ROOT / "src-data" / "laws-lois-xml"
LEAN = ROOT / "CaLaw" / "Rules" / f"{MODULE}.lean"
EXPORT = ROOT / "results" / f"{BLOCK}-rules.json"
CJ = "CC-745.6-3"
AG = "CC-2-AG"
PERSON = "CC-2-PERSON"
COURT_OF_APPEAL = "CC-2-COURT-OF-APPEAL"
VICTIM = "CC-2-VICTIM"
PARTNER = "CC-2-CLP"
EXTERNAL = {
    "cc-foundations-general": {
        AG: "FoundationsGeneral.rule_CC_2_AG.id",
        VICTIM: "FoundationsGeneral.rule_CC_2_VICTIM.id",
        PARTNER: "FoundationsGeneral.rule_CC_2_CLP.id",
    },
    "cc-appeals-supreme-court": {
        PERSON: "CcAppealsSupremeCourt.rule_CC_2_PERSON.id",
        COURT_OF_APPEAL: "CcAppealsSupremeCourt.rule_CC_2_COURT_OF_APPEAL.id",
    },
}
PROVIDERS = ("FoundationsGeneral", "CcAppealsSupremeCourt")
APPLICANT = "the person applying for review of parole ineligibility"
CHIEF = "the appropriate Chief Justice"
SCREENER = "the appropriate Chief Justice or the designated screening judge"
RECEIVED = "An application under subsection 745.6(1) has been received."
PRINTED_NEGATIVE = (
    "Under the governing printed screening route, the Chief Justice or judge determines that the "
    "applicant did not show a substantial likelihood of success."
)
STANDARDS = (
    "Apply the governing historic version and constitutional limits. In Ontario, Dell, 2018 ONCA 674, "
    "bars imposing the screening requirement on applicants who committed murder before January 9, 1997. "
    "Joseph, 2026 ONCA 317, applied the earlier reasonable-prospect threshold to its pre-2011 offence "
    "and confirms the offence-date screening standard. The printed 2011 threshold is not universal."
)
HISTORICAL = (
    "S.C. 2011, c. 2, subsection 7(1) preserves the earlier Code for a pre-commencement application still "
    "not finally disposed of on December 2, 2011. Associated subsections 7(2) and (3) preserve separately "
    "specified 180-day further windows. Establish applicable historic and constitutional rules before "
    "assigning a particular application or a reapplication deadline."
)
INITIAL_90 = (("ordinary filing interval in days", 90, 1),)
FIVE_YEARS = (("five-year interval in years", 5, 1),)
INITIAL_FILED = "The person made an application under the applicable subsection 745.6(2.1), (2.2) or (2.3)."
REPEAT_WINDOW = (
    "The window is reached directly under subsection (2.5) after the applicable initial filing, "
    "or is used through the distinct incorporation in subsection (2.6)."
)


def rule(provision, kind, actor, statement, quote, *, limb=None, conditions=(), overrides=(),
         definitions=(), amounts=()):
    designation = provision.replace("(", "-").replace(")", "")
    identifier = f"CC-{designation}-{limb}" if limb else f"CC-{designation}"
    return {
        "id": identifier, "provision": provision, "section": provision.partition("(")[0],
        "kind": kind, "actor": actor, "statement": statement, "conditions": list(conditions),
        "overrides": list(overrides), "quote": quote, "defLinks": list(definitions),
        "amounts": list(amounts), "formula": None,
    }


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


DATA = [
    rule(
        "745.6(1)", "permission", APPLICANT,
        "A person meeting paragraphs (a), (a.1), (b) and (c) may apply in writing to the appropriate "
        "Chief Justice in the province of conviction to reduce their imprisonment period without "
        "parole eligibility, subject to subsections (2) to (2.6) and applicable transitional law. "
        "The application seeks a reduction of ineligibility time, independently of a later release decision. " + HISTORICAL,
        "a person may apply, in writing, to the appropriate Chief Justice in the province in which their conviction took place",
        conditions=("The person meets all four statutory criteria in paragraphs (a), (a.1), (b) and (c).",
                    "The multiple-murder limit and applicable application window permit filing."),
        overrides=tuple(
            edge("subjectTo", f"745.6({component})", "Subject to subsections (2) to (2.6)",
                 "The linked bar and timing subsections govern the filing power." if component == "2" else "")
            for component in ("2", "2.1", "2.2", "2.3", "2.4", "2.5", "2.6")
        ),
        definitions=(CJ, PERSON),
    ),
    rule(
        "745.6(1)(a)", "applicationGate", APPLICANT,
        "The applicant must have been convicted of murder or high treason.",
        "has been convicted of murder or high treason",
        conditions=("The applicant was convicted of murder or high treason.",),
    ),
    rule(
        "745.6(1)(a.1)", "applicationGate", APPLICANT,
        "The murder or high treason for the application must have been committed before December 2, 2011, "
        "when this paragraph came into force under S.C. 2011, c. 2, section 8 and SI/2011-108.",
        "before the day on which this paragraph comes into force",
        conditions=("The applicant committed the qualifying murder or high treason before December 2, 2011.",),
    ),
    rule(
        "745.6(1)(b)", "applicationGate", APPLICANT,
        "The applicant must have received a sentence of life imprisonment with a parole ineligibility "
        "period of more than 15 years.",
        "imprisonment for life without eligibility for parole until more than fifteen years of their sentence has been served",
        conditions=("The life sentence requires more than 15 years to be served before parole eligibility.",),
        amounts=(("exclusive parole-ineligibility threshold in years", 15, 1),),
    ),
    rule(
        "745.6(1)(c)", "applicationGate", APPLICANT,
        "The applicant must have served at least 15 years of the sentence. Section 746 separately governs "
        "the inclusion of qualifying custody in the calculation.",
        "has served at least fifteen years of their sentence",
        conditions=("The applicant has served 15 years or more of the sentence.",),
        amounts=(("minimum portion served in years", 15, 1),),
    ),
    rule(
        "745.6(2)", "prohibition", APPLICANT,
        "A person convicted of more than one murder cannot apply under subsection (1) within the "
        "scope of this bar, regardless of whether proceedings for any of the murders were commenced "
        "before another murder was committed. S.C. 1996, c. 34, section 6 applies the bar only if at "
        "least one murder of conviction occurred after the subsection came into force, January 9, 1997.",
        "A person who has been convicted of more than one murder may not make an application under subsection (1)",
        conditions=("The person was convicted of more than one murder.",
                    "At least one murder of conviction was committed after this subsection came into force within "
                    "the scope of S.C. 1996, c. 34, section 6."),
        definitions=(PERSON,),
    ),
    rule(
        "745.6(2.1)", "permission", APPLICANT,
        "A person convicted of murder or high treason who had served less than 15 years when this "
        "subsection came into force on December 2, 2011 may apply under subsection (1) within 90 days "
        "after reaching 15 years served.",
        "within 90 days after the day on which they have served 15 years of their sentence",
        conditions=("The person was convicted of murder or high treason and had served less than 15 years "
                    "of the sentence on December 2, 2011.",
                    "The filing is within 90 days after the day 15 years of the sentence have been served, "
                    "subject to any applicable extension."),
        definitions=(PERSON,),
        amounts=INITIAL_90 + (("served-years cohort cutoff", 15, 1),),
    ),
    rule(
        "745.6(2.2)", "permission", APPLICANT,
        "A person convicted of murder or high treason who had already served 15 or more years of the "
        "sentence at commencement on December 2, 2011 may apply under subsection (1) in the relevant "
        "90-day window in paragraph (a) or (b). Subsection (2.3) preserves the named earlier decisions.",
        "has served at least 15 years of their sentence on the day on which this subsection comes into force",
        conditions=("The person was convicted of murder or high treason and had served at least 15 years "
                    "of the sentence on December 2, 2011.",
                    "The filing is within the applicable window under paragraph (a) or (b)."),
        definitions=(PERSON,),
        amounts=INITIAL_90 + (("served-years cohort cutoff", 15, 1),),
    ),
    rule(
        "745.6(2.2)(a)", "applicationGate", APPLICANT,
        "For the subsection (2.2) cohort subject to a determination under subsection 745.61(4) or an "
        "outcome to which subsection 745.63(8) applies, the 90-day window follows the end of five years "
        "from the named outcome. The French version specifies that the five-year period begins the day after it.",
        "the end of five years after the day on which the person was the subject of a determination",
        conditions=("The person is in the subsection (2.2) cohort.",
                    "The person was subject to a subsection 745.61(4) determination or a determination "
                    "or conclusion to which subsection 745.63(8) applies."),
        amounts=FIVE_YEARS,
    ),
    rule(
        "745.6(2.2)(b)", "applicationGate", APPLICANT,
        "For the subsection (2.2) cohort with no subsection (1) application, the 90-day window follows "
        "this subsection's commencement on December 2, 2011.",
        "the day on which this subsection comes into force, if the person has not made an application under subsection (1)",
        conditions=("The person is in the subsection (2.2) cohort.",
                    "The person has not applied under subsection (1)."),
    ),
    rule(
        "745.6(2.3)", "saving", "the Act",
        "Subsection (2.2) leaves intact determinations or decisions made under former subsections "
        "745.61(3) or (5) or 745.63(3), (5) or (6), as they read immediately before December 2, 2011.",
        "Subsection (2.2) has no effect on a determination or decision",
        limb="SAVING",
        conditions=("A determination or decision was made under one of the listed provisions as it read immediately "
                    "before December 2, 2011.",),
        overrides=(
            edge("exception", "the specified decisions under the pre-commencement screening and hearing provisions",
                 "Subsection (2.2) has no effect on a determination or decision",
                 "The saved decisions are under former subsections 745.61(3) or (5) or 745.63(3), (5) or (6)."),
        ),
    ),
    rule(
        "745.6(2.3)", "permission", APPLICANT,
        "A person given a time under former paragraph 745.61(3)(a) or 745.63(6)(a), as the provision "
        "read immediately before December 2, 2011, may apply under subsection (1) within 90 days "
        "after the end of that time. French names the former subsections without the paragraph letters "
        "and expressly describes the set-time decision. Preserve the stated set-time route.",
        "may make an application under subsection (1) within 90 days after the end of that time",
        limb="WINDOW", conditions=("A time was set for the person under the applicable former judicial "
                                  "or jury set-time provision.",
                                  "The filing is within 90 days after the end of that time, subject to any "
                                  "applicable extension or separate savings."),
        definitions=(PERSON,),
        amounts=INITIAL_90,
    ),
    rule(
        "745.6(2.4)", "permission", APPLICANT,
        "A person who did not apply according to the applicable subsection (2.1), (2.2) or (2.3) may "
        "apply within 90 days after serving five further years of the sentence following the 90-day "
        "period in that subsection. The five years are part of sentence service. French expressly "
        "starts those years the day after the listed period ends. The rule identifies those particular "
        "missed windows, with no statutory universal renewal cycle stated here.",
        "served a further five years of their sentence following the 90-day period",
        conditions=("The person did not apply in accordance with the applicable subsection (2.1), (2.2) or (2.3).",
                    "The person served five further years following the 90-day period identified there.",
                    "The filing is within 90 days after the end of those five further years, subject to any "
                    "applicable extension."),
        definitions=(PERSON,),
        amounts=INITIAL_90 + FIVE_YEARS,
    ),
    rule(
        "745.6(2.5)", "permission", APPLICANT,
        "A person who applied in accordance with the applicable subsection (2.1), (2.2) or (2.3) "
        "may apply again under subsection (1) in the 90-day window under paragraph (a) or (b), as "
        "applicable. Subsection (2.6) supplies a distinct further-application route using these branches.",
        "A person who makes an application in accordance with subsection (2.1), (2.2) or (2.3)",
        conditions=(INITIAL_FILED, "The filing is within the window under paragraph (a) or (b), as applicable."),
        definitions=(PERSON,),
        amounts=INITIAL_90,
    ),
    rule(
        "745.6(2.5)(a)", "applicationGate", APPLICANT,
        "When a time is set under paragraph 745.61(3)(a) or 745.63(6)(a), the further application must "
        "be within 90 days after the end of that time. French describes a decision fixing a time under "
        "the corresponding subsections, without separate paragraph letters.",
        "the end of the time set under paragraph 745.61(3)(a) or 745.63(6)(a)",
        conditions=(REPEAT_WINDOW, "A time was set under the governing judicial or jury set-time branch."),
    ),
    rule(
        "745.6(2.5)(b)", "applicationGate", APPLICANT,
        "Following a determination under subsection 745.61(4) or a determination or conclusion to "
        "which subsection 745.63(8) applies, the further application's 90-day window follows five years after "
        "that outcome. French specifies that the five-year period begins the day after the outcome.",
        "the end of five years after the day on which the person is the subject of a determination",
        conditions=(REPEAT_WINDOW, "A subsection 745.61(4) determination or a determination or conclusion "
                    "to which subsection 745.63(8) applies occurred."),
        amounts=FIVE_YEARS,
    ),
    rule(
        "745.6(2.6)", "permission", APPLICANT,
        "A person who applied under former subsection (1), whose application was finally disposed "
        "of on or after December 2, 2011, and who then made a subsequent application may apply again "
        "in accordance with subsection (2.5) if paragraph (a) or (b) of that subsection applies. "
        "The separate S.C. 2011, c. 2, section 7 saved historic routes also require examination.",
        "may make a further application in accordance with subsection (2.5)",
        conditions=("The person filed under former subsection (1) before December 2, 2011.",
                    "That application was finally disposed of on or after December 2, 2011.",
                    "The person subsequently applied again.",
                    "Paragraph (2.5)(a) or (b) applies and the relevant filing requirement is met."),
        definitions=(PERSON,),
    ),
    rule(
        "745.6(2.7)", "power", "the appropriate Chief Justice or their designate",
        "The appropriate Chief Justice or designate may extend a 90-day filing window for an "
        "application referred to in subsections (2.1) to (2.5) to a total maximum of 180 days if "
        "circumstances beyond the person's control prevent filing within 90 days. The printed list "
        "ends at (2.5). Any contested extension through the separate (2.6) cross-reference remains reserved.",
        "to a maximum of 180 days if the person, due to circumstances beyond their control",
        conditions=("The application is referred to in subsections (2.1) to (2.5).",
                    "Circumstances beyond the person's control prevent filing within the 90-day time limit."),
        definitions=(CJ, PERSON),
        amounts=INITIAL_90 + (("outer extension limit in days", 180, 1),),
    ),
    rule(
        "745.6(2.8)", "duty", "the Commissioner of Correctional Service Canada or the Commissioner's designate",
        "If a person convicted of murder does not apply under subsection (1) within the maximum "
        "applicable time, the Commissioner or designate must immediately give written notice of that "
        "nonfiling to a parent, child, spouse or common-law partner of the victim. If notifying any member "
        "of that primary group is impossible, notify another relative of the victim. The notice must state the "
        "next date at which the person will be eligible to apply. A result depending on the absence of "
        "a legally established next date needs separate analysis.",
        "shall immediately notify in writing a parent, child, spouse or common-law partner of the victim",
        conditions=("The person was convicted of murder.",
                    "The person did not make a subsection (1) application within the applicable maximum time."),
        definitions=(PERSON, VICTIM, PARTNER),
    ),
    rule(
        "745.6(3)", "definition", "the Act",
        "For sections 745.6 and 745.61 to 745.64, the appropriate Chief Justice is the authority "
        "named in the applicable regional paragraph (a), (b), (d), (e) or (f). Paragraph (c) was "
        "repealed on July 15, 2026 by S.C. 2026, c. 11, section 44; paragraph (e) now includes "
        "Newfoundland and Labrador.",
        "For the purposes of this section and sections 745.61 to 745.64, the appropriate Chief Justice is",
    ),
    rule(
        "745.6(3)(a)", "definition", "the Act",
        "For sections 745.6 and 745.61 to 745.64 in relation to Ontario, the appropriate Chief "
        "Justice is the Chief Justice of the Ontario Court, using the name in the Code.",
        "the Chief Justice of the Ontario Court",
        conditions=("The relevant province is Ontario.",),
    ),
    rule(
        "745.6(3)(b)", "definition", "the Act",
        "For sections 745.6 and 745.61 to 745.64 in relation to Quebec, the appropriate Chief "
        "Justice is the Chief Justice of the Superior Court.",
        "the Chief Justice of the Superior Court",
        conditions=("The relevant province is Quebec.",),
    ),
    rule(
        "745.6(3)(d)", "definition", "the Act",
        "For sections 745.6 and 745.61 to 745.64 in relation to New Brunswick, Manitoba, Saskatchewan "
        "or Alberta, the appropriate Chief Justice is the Chief Justice of the Court of Queen’s Bench, "
        "using the name in the Code. Any question about renamed offices depends on the applicable law.",
        "the Chief Justice of the Court of Queen’s Bench",
        conditions=("The relevant province is New Brunswick, Manitoba, Saskatchewan or Alberta.",),
    ),
    rule(
        "745.6(3)(e)", "definition", "the Act",
        "Since July 15, 2026, for sections 745.6 and 745.61 to 745.64 in relation to Nova Scotia, "
        "British Columbia, Prince Edward Island or Newfoundland and Labrador, the appropriate Chief "
        "Justice is the Chief Justice of the Supreme Court. The prior Newfoundland and Labrador "
        "designation was separately stated in former paragraph (c).",
        "the Provinces of Nova Scotia, British Columbia, Prince Edward Island and Newfoundland and Labrador, the Chief Justice of the Supreme Court",
        conditions=("The relevant province is Nova Scotia, British Columbia, Prince Edward Island or "
                    "Newfoundland and Labrador, under the applicable regional version.",),
    ),
    rule(
        "745.6(3)(f)", "definition", "the Act",
        "For sections 745.6 and 745.61 to 745.64 in relation to Yukon, the Northwest Territories "
        "or Nunavut, the appropriate Chief Justice is the Chief Justice of the Court of Appeal.",
        "the Chief Justice of the Court of Appeal",
        conditions=("The relevant territory is Yukon, the Northwest Territories or Nunavut.",),
        definitions=(COURT_OF_APPEAL,),
    ),
    rule(
        "745.61(1)", "duty", CHIEF,
        "On receipt of a subsection 745.6(1) application governed by the printed screening rule, "
        "the appropriate Chief Justice must determine, or designate a judge of the superior court "
        "of criminal jurisdiction to determine, whether the applicant has shown on a balance of "
        "probabilities a substantial likelihood of success. The decision is based on the written "
        "material identified in paragraphs (a) to (c). Section 745.64(2) supplies an independent "
        "territorial designation power. " + STANDARDS + " " + HISTORICAL,
        "whether the applicant has shown, on a balance of probabilities, that there is a substantial likelihood that the application will succeed",
        conditions=(RECEIVED, "The printed screening procedure governs, subject to any applicable saved law and Charter limits."),
        definitions=(CJ,),
    ),
    rule(
        "745.61(1)(a)", "duty", SCREENER,
        "In screening an application under subsection (1), consider the application as part of "
        "the written material.",
        "the application",
        conditions=(RECEIVED, "The application is before the Chief Justice or designated screening judge."),
        definitions=(CJ,),
    ),
    rule(
        "745.61(1)(b)", "duty", SCREENER,
        "In screening under subsection (1), consider any report that the Correctional Service of "
        "Canada or other correctional authorities supplied.",
        "any report provided by the Correctional Service of Canada or other correctional authorities",
        conditions=(RECEIVED, "The Correctional Service of Canada or another correctional authority provided a report."),
        definitions=(CJ,),
    ),
    rule(
        "745.61(1)(c)", "duty", SCREENER,
        "In screening under subsection (1), consider other written evidence presented by the applicant "
        "or Attorney General to the Chief Justice or judge. The French text calls the material "
        "other documents. Preserve the common written-material route and reserve any disputed "
        "classification that turns on the difference.",
        "any other written evidence presented to the Chief Justice or judge by the applicant or the Attorney General",
        conditions=(RECEIVED, "The applicant or Attorney General presented other written evidence to the screening "
                    "Chief Justice or judge, read with the French document wording."),
        definitions=(CJ, AG),
    ),
    rule(
        "745.61(2)", "duty", SCREENER,
        "In determining whether the applicant met the applicable screening standard, the Chief Justice "
        "or judge must consider the criteria in paragraphs 745.63(1)(a) to (e), with modifications "
        "required by the circumstances. The printed standard is substantial likelihood. The applicable "
        "historical or constitutional standard and any applicable saved criteria must be resolved separately.",
        "shall consider the criteria set out in paragraphs 745.63(1)(a) to (e)",
        conditions=("The Chief Justice or judge is determining whether the applicant met the screening standard.",
                    "The current criteria provision governs, subject to applicable saved law."),
        definitions=(CJ,),
    ),
    rule(
        "745.61(3)(a)", "power", SCREENER,
        "After a negative determination under the printed screening rule, the Chief Justice or judge "
        "may set a time at or after which the applicant may apply again under subsection 745.6(1). "
        "That time must be at least five years after the determination. The earlier regime allowed "
        "a two-year minimum where applicable, as illustrated by Joseph, 2026 ONCA 317. Separate filing "
        "windows and any historically retained order must be applied.",
        "set a time, no earlier than five years after the date of the determination",
        conditions=(PRINTED_NEGATIVE,),
        definitions=(CJ,),
        amounts=FIVE_YEARS,
    ),
    rule(
        "745.61(3)(b)", "power", SCREENER,
        "After a negative determination under the printed screening route, the Chief Justice or judge "
        "may decide that the applicant cannot make another subsection 745.6(1) application.",
        "decide that the applicant may not make another application under that subsection",
        conditions=(PRINTED_NEGATIVE,),
        definitions=(CJ,),
    ),
    rule(
        "745.61(4)", "permission", APPLICANT,
        "If the printed screening determination is negative and no time for reapplication was set and "
        "no order barring reapplication was made, the applicant may reapply no earlier than five years "
        "after the determination, within the applicable section 745.6 window. Earlier Code provisions "
        "use a two-year default where governing; S.C. 2011, c. 2, subsection 7(2) separately supplies "
        "the 180-day route for its specified pending-application class.",
        "the applicant may make another application no earlier than five years after the date of the determination",
        conditions=(PRINTED_NEGATIVE, "The Chief Justice or judge neither set a future application time "
                    "nor decided another application may not be made.",
                    "At least five years have elapsed since the determination under the applicable printed route."),
        definitions=(CJ,),
        amounts=FIVE_YEARS,
    ),
    rule(
        "745.61(5)", "duty", CHIEF,
        "If the applicable screening requirement is met, the Chief Justice must designate a judge "
        "of the superior court of criminal jurisdiction to empanel a jury to hear the application. "
        "The current printed trigger is a finding of substantial likelihood by the Chief Justice or "
        "screening judge. Section 745.64(2) separately governs specified territorial designations. "
        "Designation does not decide the reduction application.",
        "the Chief Justice shall designate a judge of the superior court of criminal jurisdiction to empanel a jury",
        conditions=("The Chief Justice or judge found that the applicant met the applicable screening standard.",),
        definitions=(CJ,),
    ),
]



FRENCH_INLINE = {
    "745.61(3)(a)": "fixer un délai d’au moins cinq ans",
    "745.61(3)(b)": "décider que celui-ci ne pourra pas présenter une telle demande",
}
NUMBERS = {
    "745.6(1)(b)": (("more than fifteen years", "plus de quinze ans"),),
    "745.6(1)(c)": (("at least fifteen years", "au moins quinze ans"),),
    "745.6(2.1)": (("within 90 days", "quatre-vingt-dix jours"), ("served 15 years", "quinze ans")),
    "745.6(2.2)": (("within 90 days", "quatre-vingt-dix jours"), ("at least 15 years", "au moins quinze ans")),
    "745.6(2.2)(a)": (("the end of five years", "l’expiration d’une période de cinq ans"),),
    "745.6(2.3)": (("within 90 days", "quatre-vingt-dix jours"),),
    "745.6(2.4)": (("further five years", "autre période de cinq ans"), ("within 90 days", "quatre-vingt-dix jours")),
    "745.6(2.5)": (("within 90 days", "quatre-vingt-dix jours"),),
    "745.6(2.5)(b)": (("the end of five years", "l’expiration d’une période de cinq ans"),),
    "745.6(2.7)": (("90-day time limits", "quatre-vingt-dix jours"), ("maximum of 180 days", "maximum de cent quatre-vingts jours")),
    "745.61(3)(a)": (("no earlier than five years", "au moins cinq ans"),),
    "745.61(4)": (("no earlier than five years", "au plus tôt cinq ans"),),
}


def lean_str(value):
    return json.dumps(value, ensure_ascii=False)


def lean_id(value):
    return "rule_" + re.sub(r"[^a-zA-Z0-9_]", "_", value)


def lean_strings(values):
    return "[" + ", ".join(map(lean_str, values)) + "]"


def text_of(element):
    return " ".join("".join(element.itertext()).split())


def provision_node(source, provision):
    section = provision.partition("(")[0]
    node = source[section]
    for subdivision in re.findall(r"\(([a-zA-Z0-9.]+)\)", provision[len(section):]):
        child = find_labelled(node, subdivision)
        if child is None:
            raise ValueError(f"Missing official designation {provision}")
        node = child
    return node


def source_node(source, provision, *, french):
    if french and provision in FRENCH_INLINE:
        parent = provision_node(source, "745.61(3)")
        if parent.findall("Paragraph") or FRENCH_INLINE[provision] not in text_of(parent):
            raise ValueError(f"Missing inline French counterpart for {provision}")
        return parent
    return provision_node(source, provision)


def load_body(path, *, french):
    root = ElementTree.parse(path).getroot()
    rows = {label: [section for section in root.findall("Body/Section") if section.findtext("Label") == label]
            for label in SCOPE}
    if any(len(nodes) != 1 for nodes in rows.values()):
        raise ValueError(f"Expected exactly one Body provision per scoped section in {path}")
    if any(section.findtext("Label") in SCOPE for section in root.findall(".//Schedule//Section")):
        raise ValueError(f"Unexpected prospective parallel provision in {path}")
    body = {label: nodes[0] for label, nodes in rows.items()}
    expected = "Abrogé" if french else "Repealed"
    repealed = provision_node(body, "745.6(3)(c)")
    if expected not in text_of(repealed):
        raise ValueError(f"Unexpected paragraph 745.6(3)(c) repeal marker in {path}")
    for designation in ("745.6(3)(c)", "745.6(3)(e)"):
        if provision_node(body, designation).get(LIMS + "inforce-start-date") != "2026-07-15":
            raise ValueError(f"Unexpected amending date for {designation} in {path}")
    if body["745.61"].get(LIMS + "inforce-start-date") != "2011-12-02":
        raise ValueError(f"Unexpected printed screening date in {path}")
    for designation, evidence in NUMBERS.items():
        operative = text_of(source_node(body, designation, french=french))
        if any(phrases[french] not in operative for phrases in evidence):
            raise ValueError(f"Missing numerical anchor at {designation} in {path}")
    return body


def check():
    sources = [load_body(SOURCE / path, french=french)
               for path, french in (("eng/acts/C-46.xml", False), ("fra/lois/C-46.xml", True))]
    if {item["section"] for item in DATA} != set(SCOPE):
        raise ValueError("Incomplete parole-review application scope")
    if len({lean_id(item["id"]) for item in DATA}) != len(DATA):
        raise ValueError("Duplicate rule identifier")
    provisions = {item["provision"] for item in DATA}
    available = {item["id"] for item in DATA if item["kind"] == "definition"}
    for block, links in EXTERNAL.items():
        records = json.loads((ROOT / "results" / f"{block}-rules.json").read_text(encoding="utf-8"))
        if not links.keys() <= {item["id"] for item in records if item["kind"] == "definition"}:
            raise ValueError(f"Missing linked definition in {block}")
        available.update(links)
    for item in DATA:
        english = source_node(sources[0], item["provision"], french=False)
        french = source_node(sources[1], item["provision"], french=True)
        if not text_of(french):
            raise ValueError(f"Missing French text for {item['id']}")
        operative = text_of(english)
        if item["quote"] not in operative:
            raise ValueError(f"Quote missing from its active English provision: {item['id']}")
        for named in item["overrides"]:
            if named["words"] not in operative:
                raise ValueError(f"Override words missing from active English provision: {item['id']}")
            named["targetEncoded"] = named["target"] in provisions
        if set(item["defLinks"]) - available:
            raise ValueError(f"Unresolved definition link for {item['id']}")


def render():
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py. Do not edit by hand.",
        "-- Criminal Code ss. 745.6 and 745.61. Claim #1504, statement hash stmt-eaea42af.",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{provider}" for provider in PROVIDERS),
        "",
        "set_option maxRecDepth 16384",
        "",
        f"namespace CaLaw.Rules.{MODULE}",
        "open CaLaw.Rules",
        "",
    ]
    for item in DATA:
        lines.extend([
            f"def {lean_id(item['id'])} : Rule :=",
            f"  {{ id := {lean_str(item['id'])},",
            f"    provision := {lean_str(item['provision'])},",
            f"    sectionLabel := {lean_str(item['section'])},",
            f"    kind := .{item['kind']},",
            f"    actor := {lean_str(item['actor'])},",
            f"    statement := {lean_str(item['statement'])},",
            f"    conditions := {lean_strings(item['conditions'])},",
        ])
        edges = [
            f"{{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
            f"targetEncoded := {str(edge['targetEncoded']).lower()}, words := {lean_str(edge['words'])}, "
            f"note := {lean_str(edge['note'])} }}"
            for edge in item["overrides"]
        ]
        amounts = ", ".join(f"({lean_str(label)}, ⟨{num}, {den}⟩)" for label, num, den in item["amounts"])
        lines.extend([
            f"    amounts := [{amounts}],",
            f"    overrides := [{', '.join(edges)}],",
            f"    quote := {lean_str(item['quote'])},",
            f"    defLinks := {lean_strings(item['defLinks'])} }}",
            "",
        ])
    local_names = [lean_id(item["id"]) for item in DATA if item["kind"] == "definition"]
    imported_names = [name for refs in EXTERNAL.values() for name in refs.values()]
    names = ", ".join([*(f"{name}.id" for name in local_names), *imported_names])
    lines.extend([
        f"def sectionLabels : List String := {lean_strings(SCOPE)}",
        f"def definitionIds : List String := [{names}]",
        f"def rules : List Rule := [{', '.join(lean_id(item['id']) for item in DATA)}]",
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    lines.extend([
        "theorem eligibility_and_access_windows_distinct :",
        '  rule_CC_745_6_1_b.amounts = [("exclusive parole-ineligibility threshold in years", ⟨15, 1⟩)] ∧',
        '  rule_CC_745_6_1_c.amounts = [("minimum portion served in years", ⟨15, 1⟩)] ∧',
        '  rule_CC_745_6_2_7.amounts.contains ("outer extension limit in days", ⟨180, 1⟩) = true := by decide',
        "",
        "theorem saved_decision_and_time_window_separate :",
        '  rule_CC_745_6_2_3_SAVING.kind = .saving ∧',
        '  rule_CC_745_6_2_3_WINDOW.amounts.contains ("ordinary filing interval in days", ⟨90, 1⟩) = true := by decide',
        "",
        "theorem screening_dispositions_separate :",
        "  rule_CC_745_61_3_a.kind = .power ∧ rule_CC_745_61_3_b.kind = .power ∧",
        "  rule_CC_745_61_4.kind = .permission ∧ rule_CC_745_61_5.kind = .duty := by decide",
        "",
        "theorem application_uses_regional_definition :",
        '  rule_CC_745_6_1.defLinks.contains rule_CC_745_6_3.id = true ∧',
        '  rule_CC_745_61_1.defLinks.contains rule_CC_745_6_3.id = true := by decide',
        "",
        f"end CaLaw.Rules.{MODULE}",
        "",
    ])
    LEAN.write_text("\n".join(lines), encoding="utf-8")


def main():
    check()
    render()
    EXPORT.write_text(json.dumps(DATA, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    edges = [edge for item in DATA for edge in item["overrides"]]
    kinds = dict(sorted(Counter(item["kind"] for item in DATA).items()))
    print(f"C-46 {BLOCK}: {len(DATA)} rules {kinds}; {len(edges)} edges with "
          f"{sum(edge['targetEncoded'] for edge in edges)} internal; "
          f"{sum(len(item['defLinks']) for item in DATA)} definition links; "
          f"{sum(len(item['conditions']) for item in DATA)} prose conditions; "
          "zero typed formulas; four Lean golden checks")
    print("all bilingual designation, threshold, commencement, repeal, quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

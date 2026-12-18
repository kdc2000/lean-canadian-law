#!/usr/bin/env python3
"""Rules layer: Criminal Code (C-46), block cc-assaults: the first
sub-block of cc-assaults-sexual under claim #974, statement hash
stmt-fc509f1b. It adopts the generator from e1dc527ff3c5 (claim #181)
and expands the statutory scope to ss. 264.1 to 270.1. Closure
reuses s. 2 definitions from earlier blocks as well as four local
s. 2 definitions and the local
definitions in ss. 268.1(2), 269.01(2), 269.1(2) and 270.1(2).
Case-law mental elements, the definition in s. 445.01(4), and
general terms defined outside the block remain named gaps.
The new golden cases distinguish threats to persons from threats
to property, check the sterilization cross-reference, and require
the narrow disarming-specific definition of weapon.

Golden cases, written before drafting, worked from the provision
text:
- G1: A intentionally applies force to B without B's consent. That is
  an assault under s. 265(1)(a); s. 266 makes it a hybrid offence
  (indictable, up to five years, or summary conviction). Encoded as
  CC-265-1 (prohibition) and CC-266 (penalty, max_indictable_years 5).
- G2: B submits only because A threatened to apply force to B's
  spouse. Under s. 265(3)(b) no consent is obtained, so the
  "without consent" element of s. 265(1)(a) stands. Encoded as
  CC-265-3 with a deeming edge on consent under s. 265; the kernel
  golden golden_g1/golden_g2 check the block's consent edges.
- G3: In committing an assault on a peace officer engaged in duty,
  A wounds the officer. That is s. 270 (assaulting a peace officer)
  raised by s. 270.02 to an indictable offence with a maximum of
  fourteen years; if the officer is a law enforcement officer under
  s. 445.01(4), s. 270.03 makes the sentence consecutive. Encoded as
  CC-270-1, CC-270.02, CC-270.02-P and CC-270.03; golden_g3 checks
  CC-270.03 is carried as a penalty rule.
The block computes no amounts (penalty tiers are prose, recorded as
marked debt per docs/rule-shape.md), so there are no typed formulas
and no evaluated amount fact patterns; the two fact patterns the
brief asks for in amount-computing blocks do not arise.

Schema note: deeming and legal-effect rules are encoded as
kind = definition with .deeming override edges where the provision
directs a thing be treated as another (docs/rule-shape.md).

Run: python3 tools/rules_cc-assaults.py
Then: lake build CaLaw (the slice is imported by CaLaw.lean)
"""


import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
XML_DIR = os.path.join(ROOT, "src-data", "laws-lois-xml", "eng", "acts")
CHAPTER = "C-46"
BLOCK = "cc-assaults"
EXTERNAL_DEFINITIONS = {
    "cc-foundations-general": ("FoundationsGeneral", ["CC-2-CF", "CC-2-PROP", "CC-2-VICTIM"]),
    "cc-parties-defences": ("PartiesDefences", ["CC-2-WPN"]),
    "cc-sentencing-principles": ("SentencingPrinciples", ["CC-2-ORG"]),
}
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "CcAssaults.lean")
NAMESPACE = "CaLaw.Rules.CcAssaults"
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")

VARS = set()  # no typed formulas in this block

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}


def lit(x):
    return {"lit": str(x)}


def var(x):
    return {"var": x}


def add(a, b):
    return {"add": [a, b]}


def sub(a, b):
    return {"sub": [a, b]}


def mul(a, b):
    return {"mul": [a, b]}


def rate(r, e):
    return {"rate": [r, e]}


def excess(a, b):
    return {"excess": [a, b]}


def lesser(a, b):
    return {"lesser": [a, b]}


def greater(a, b):
    return {"greater": [a, b]}


def edge(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def rule(rid, provision, section, kind, actor, statement, *,
         conditions=(), overrides=(), quote="",
         formula=None, amounts=(), def_links=()):
    return {
        "id": rid,
        "provision": provision,
        "section": section,
        "kind": kind,
        "actor": actor,
        "statement": statement,
        "conditions": list(conditions),
        "overrides": list(overrides),
        "quote": quote,
        "formula": formula,
        "amounts": list(amounts),
        "defLinks": list(def_links),
    }


# DATA for cc-assaults, encoded from C-46.xml (official Justice Canada XML).
DATA = [
    # =====================================================================
    # Part A: s. 2 definition closure used by ss. 265-270.03 (6 rules)
    # =====================================================================
    rule(
        'CC-2-BH', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "bodily harm" means any hurt or injury to a person that interferes with the health or comfort of the person and that is more than merely transient or trifling in nature. The French uses blessure and refers to health or well-being.',
        quote='bodily harm means any hurt or injury to a person that interferes with the health or comfort of the person and that is more than merely transient or trifling in nature;',
    ),
    rule(
        'CC-2-COMP', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "complainant" means the victim of an alleged offence.',
        quote='complainant means the victim of an alleged offence;',
    ),
    rule(
        "CC-2-PO", "2", "2", "definition", "the Act",
        "The Criminal Code defines peace officer by an inclusive list. "
        "It covers the officers and office holders in paragraphs (a) "
        "to (c), designated cross-border officers during operations "
        "or incidental activity, authorized customs, excise and immigration "
        "officers on the terms stated, designated fishery guardians and "
        "officers carrying out their specified duties, pilots in command "
        "of the aircraft described in paragraph (f) while in flight, and "
        "Canadian Forces personnel appointed or assigned duties under "
        "paragraph (g). The appointments, designations and aircraft "
        "qualification requirements refer to the legislation in the quote.",
        quote='peace officer includes (a) a mayor, warden, reeve, sheriff, deputy sheriff, sheriff’s officer and justice of the peace, (b) a member of the Correctional Service of Canada who is designated as a peace officer pursuant to Part I of the Corrections and Conditional Release Act , and a warden, deputy warden, instructor, keeper, jailer, guard and any other officer or permanent employee of a prison other than a penitentiary as defined in Part I of the Corrections and Conditional Release Act , (c) a police officer, police constable, bailiff, constable, or other person employed for the preservation and maintenance of the public peace or for the service or execution of civil process, (c.1) a designated officer as defined in section 2 of the Integrated Cross-border Law Enforcement Operations Act , when (i) participating in an integrated cross-border operation, as defined in section 2 of that Act, or (ii) engaging in an activity incidental to such an operation, including travel for the purpose of participating in the operation and appearances in court arising from the operation, (d) an officer within the meaning of the Customs Act , the Excise Act or the Excise Act, 2001 , or a person having the powers of such an officer, when performing any duty in the administration of any of those Acts, (d.1) an officer authorized under subsection 138(1) of the Immigration and Refugee Protection Act , (e) a person designated as a fishery guardian under the Fisheries Act when performing any duties or functions under that Act and a person designated as a fishery officer under the Fisheries Act when performing any duties or functions under that Act or the Coastal Fisheries Protection Act , (f) the pilot in command of an aircraft (i) registered in Canada under regulations made under the Aeronautics Act , or (ii) leased without crew and operated by a person who is qualified under regulations made under the Aeronautics Act to be registered as owner of an aircraft registered in Canada under those regulations, while the aircraft is in flight, and (g) officers and non-commissioned members of the Canadian Forces who are (i) appointed for the purposes of section 156 of the National Defence Act , or (ii) employed on duties that the Governor in Council, in regulations made under the National Defence Act for the purposes of this paragraph, has prescribed to be of such a kind as to necessitate that the officers and non-commissioned members performing them have the powers of peace officers',
        def_links=["CC-2-CF"],
    ),
    rule(
        'CC-2-PUBO', '2', '2', 'definition', 'the Act',
        'In the Criminal Code, "public officer" includes an officer of customs or excise, an officer of the Canadian Forces, an officer of the Royal Canadian Mounted Police, and any officer while engaged in enforcing the laws of Canada relating to revenue, customs, excise, trade or navigation.',
        quote='public officer includes (a) an officer of customs or excise, (b) an officer of the Canadian Forces, (c) an officer of the Royal Canadian Mounted Police, and (d) any officer while the officer is engaged in enforcing the laws of Canada relating to revenue, customs, excise, trade or navigation;',
        def_links=['CC-2-CF'],
    ),
    # =====================================================================
    # Part B: s. 265, assault defined (4 rules)
    # =====================================================================
    rule(
        "CC-264.1-1", "264.1(1)", "264.1", "prohibition", "every one",
        "A person commits an offence by knowingly uttering, conveying "
        "or causing someone to receive a threat to (a) cause death or "
        "bodily harm to a person, (b) burn, destroy or damage real or "
        "personal property, or (c) kill, poison or injure an animal or "
        "bird that is a person's property. The case-law content "
        "of the mental element is a named gap (prose conditions marked debt).",
        conditions=["The person knowingly utters, conveys or causes someone to receive a threat in one of the three categories in s. 264.1(1)"],
        quote="Every one commits an offence who, in any manner, knowingly utters, conveys or causes any person to receive a threat",
        def_links=["CC-2-BH", "CC-2-PROP"],
    ),
    rule(
        "CC-264.1-2", "264.1(2)", "264.1", "penalty", "everyone who commits the offence",
        "A person who commits the offence in paragraph 264.1(1)(a) is "
        "liable on indictment to imprisonment for at most five years "
        "or is guilty of an offence punishable on summary conviction "
        "(prose conditions marked debt).",
        conditions=["The person commits the offence in s. 264.1(1)(a)"],
        quote="Every one who commits an offence under paragraph (1)(a) is guilty of",
        amounts=[("maximum imprisonment on indictment, years", 5, 1)],
    ),
    rule(
        "CC-264.1-3", "264.1(3)", "264.1", "penalty", "everyone who commits the offence",
        "A person who commits the offence in paragraph 264.1(1)(b) or "
        "(c) is liable on indictment to imprisonment for at most two "
        "years or is guilty of an offence punishable on summary "
        "conviction (prose conditions marked debt).",
        conditions=["The person commits the offence in s. 264.1(1)(b) or (c)"],
        quote="Every one who commits an offence under paragraph (1)(b) or (c)",
        amounts=[("maximum imprisonment on indictment, years", 2, 1)],
    ),
    rule(
        'CC-265-1', '265(1)', '265', 'prohibition', 'a person',
        'A person commits an assault when, without the consent of another person, the person applies force intentionally to that other person, directly or indirectly; or attempts or threatens, by an act or gesture, to apply force to another person, with present ability to effect the purpose (or causing that other person to believe on reasonable grounds that there is present ability); or, while openly wearing or carrying a weapon or an imitation of one, accosts or impedes another person or begs.',
        conditions=[
            'mode (a): force applied intentionally, directly or indirectly, without the consent of the other person',
            'mode (b): an attempt or threat, by act or gesture, to apply force, where the person has present ability to effect the purpose or causes the other person to believe on reasonable grounds that the ability is present',
            'mode (c): while openly wearing or carrying a weapon or an imitation of one, the person accosts or impedes another person or begs',
        ],
        quote='A person commits an assault when (a) without the consent of another person, he applies force intentionally to that other person, directly or indirectly;',
        def_links=['CC-2-WPN'],
    ),
    rule(
        'CC-265-2', '265(2)', '265', 'definition', 'the Act',
        'Section 265 applies to all forms of assault, including sexual assault, sexual assault with a weapon, threats to a third party or causing bodily harm, and aggravated sexual assault. Carried as a definition of the reach of s. 265, per the scope-provision convention in docs/rule-shape.md; the sexual assault offences themselves are in the cc-sexual-offences sub-block, not here.',
        quote='This section applies to all forms of assault, including sexual assault, sexual assault with a weapon, threats to a third party or causing bodily harm and aggravated sexual assault.',
        def_links=["CC-2-WPN", "CC-2-BH"],
    ),
    rule(
        'CC-265-3', '265(3)', '265', 'definition', 'the Act',
        'For the purposes of s. 265, no consent is obtained where the complainant submits or does not resist by reason of the application of force to the complainant or to another person, threats or fear of the application of force to the complainant or to another person, fraud, or the exercise of authority.',
        conditions=[
            'submission or non-resistance by reason of force applied to the complainant or another person',
            'submission or non-resistance by reason of threats or fear of force to the complainant or another person',
            'submission or non-resistance by reason of fraud',
            'submission or non-resistance by reason of the exercise of authority',
        ],
        overrides=[edge('deeming', 'consent under section 265', 'no consent is obtained where the complainant submits or does not resist by reason of', 'The provision directs that consent be treated as absent in the listed cases; the target is the subject matter (consent under s. 265), so the edge is never marked encoded.')],
        quote='For the purposes of this section, no consent is obtained where the complainant submits or does not resist by reason of',
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-265-4', '265(4)', '265', 'duty', 'a judge',
        'Where an accused alleges that he believed the complainant consented to the conduct that is the subject-matter of the charge, a judge who is satisfied that there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence, shall instruct the jury, when reviewing all the evidence relating to the determination of the honesty of the accused\u2019s belief, to consider the presence or absence of reasonable grounds for that belief.',
        conditions=[
            'the accused alleges a belief that the complainant consented to the conduct charged',
            'the judge is satisfied there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence',
        ],
        quote='Where an accused alleges that he believed that the complainant consented to the conduct that is the subject-matter of the charge, a judge, if satisfied that there is sufficient evidence and that, if believed by the jury, the evidence would constitute a defence, shall instruct the jury,',
        def_links=['CC-2-COMP'],
    ),
    # =====================================================================
    # Part C: ss. 266-269, the assault tiers (8 rules)
    # =====================================================================
    rule(
        'CC-266', '266', '266', 'penalty', 'every one who commits an assault',
        'Every one who commits an assault (s. 265) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction. The general summary conviction measure (s. 787) is outside this sub-block and is not encoded.',
        quote='Every one who commits an assault is guilty of (a) an indictable offence and is liable to imprisonment for a term not exceeding five years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 5, 1)],
    ),
    rule(
        "CC-267", "267", "267", "penalty", "every person",
        "A person who, in committing an assault, carries, uses or "
        "threatens to use a weapon or an imitation of one, causes bodily "
        "harm to the complainant, or chokes, suffocates or strangles the "
        "complainant is liable on indictment to imprisonment for at most "
        "ten years or is guilty of an offence punishable on summary "
        "conviction (prose conditions marked debt).",
        conditions=[
            "The person commits an assault",
            "The person carries, uses or threatens to use a weapon or an imitation, causes bodily harm to the complainant, or chokes, suffocates or strangles the complainant",
        ],
        quote="Every person is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years or is guilty of an offence punishable on summary conviction who, in committing an assault,",
        amounts=[("maximum imprisonment on indictment, years", 10, 1)],
        def_links=["CC-2-WPN", "CC-2-BH", "CC-2-COMP"],
    ),
    rule(
        'CC-268-1', '268(1)', '268', 'prohibition', 'every one',
        'Every one commits an aggravated assault who wounds, maims, disfigures or endangers the life of the complainant. "Wounds" and "maims" carry their ordinary meaning outside the s. 268(3) extension (CC-268-3); no statutory definition of those words is encoded, and that is a named gap.',
        quote='Every one commits an aggravated assault who wounds, maims, disfigures or endangers the life of the complainant.',
        def_links=['CC-2-COMP'],
    ),
    rule(
        'CC-268-2', '268(2)', '268', 'penalty', 'every one who commits an aggravated assault',
        'Every one who commits an aggravated assault is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        quote='Every one who commits an aggravated assault is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        amounts=[('max_indictable_years', 14, 1)],
    ),
    rule(
        'CC-268-3', '268(3)', '268', 'definition', 'the Act',
        'For greater certainty, in s. 268, "wounds" or "maims" includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where a surgical procedure is performed, by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of that person having normal reproductive functions or normal sexual appearance or function, or where the person is at least eighteen years of age and there is no resulting bodily harm.',
        conditions=[
            'exception (a): a surgical procedure performed by a person duly qualified by provincial law to practise medicine, for the benefit of the physical health of the person or for the purpose of normal reproductive functions or normal sexual appearance or function',
            'exception (b): the person is at least eighteen years of age and there is no resulting bodily harm',
        ],
        overrides=[edge('forGreaterCertainty', '268(1)', 'For greater certainty, in this section, \u201cwounds\u201d or \u201cmaims\u201d includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where', 'Clarifies the reach of the words "wounds" and "maims" in s. 268(1); the two exceptions are carried in this rule\u2019s conditions.')],
        quote='For greater certainty, in this section, \u201cwounds\u201d or \u201cmaims\u201d includes to excise, infibulate or mutilate, in whole or in part, the labia majora, labia minora or clitoris of a person, except where',
        amounts=[('min_age_years_exception_b', 18, 1)],
        def_links=['CC-2-BH'],
    ),
    rule(
        'CC-268-4', '268(4)', '268', 'definition', 'the Act',
        'For the purposes of s. 268 and s. 265, no consent to the excision, infibulation or mutilation, in whole or in part, of the labia majora, labia minora or clitoris of a person is valid, except in the cases described in s. 268(3)(a) and (b).',
        conditions=[
            'except in the cases described in s. 268(3)(a) (qualified surgical procedure) and s. 268(3)(b) (person at least eighteen, no resulting bodily harm)',
        ],
        overrides=[edge('exception', '268(1)', 'For the purposes of this section and section 265, no consent', 'The consent bar operates for the purposes of s. 268 itself: consent is no answer to an aggravated assault constituted by the listed acts, outside the s. 268(3)(a) and (b) cases.'), edge('exception', '265', 'For the purposes of this section and section 265, no consent', 'Consent that s. 265 would otherwise recognise is taken away for the listed acts; the edge aims at s. 265 as a whole and no single encoded rule carries the provision designation "265", so it is marked unencoded.')],
        quote='For the purposes of this section and section 265, no consent to the excision, infibulation or mutilation, in whole or in part, of the labia majora, labia minora or clitoris of a person is valid, except in the cases described in paragraphs (3)(a) and (b).',
        def_links=['CC-2-BH'],
    ),
    rule(
        "CC-268.1-1", "268.1(1)", "268.1", "definition", "the Act",
        "For purposes of s. 268(1), a sterilization procedure is an act "
        "that wounds or maims a person.",
        quote="For greater certainty, a sterilization procedure is an act that wounds or maims a person for the purposes of subsection 268(1).",
        overrides=[edge("forGreaterCertainty", "268(1)", "For greater certainty")],
        def_links=["CC-268.1-2"],
    ),
    rule(
        "CC-268.1-2", "268.1(2)", "268.1", "definition", "the Act",
        "In s. 268.1, sterilization procedure means severing, clipping, "
        "tying or cauterizing all or part of a person's Fallopian tubes, "
        "ovaries or uterus, or any other procedure on a person resulting "
        "in permanent prevention of reproduction, regardless of whether "
        "the procedure is reversible by later surgery.",
        quote="regardless of whether the procedure is reversible through a subsequent surgical procedure",
    ),
    rule(
        'CC-269', '269', '269', 'prohibition', 'every one',
        'Every one who unlawfully causes bodily harm to any person commits the offence under s. 269. The punishment is carried in CC-269-P. What makes the causing "unlawful" is fixed by the rest of the Code and by case law, not by this section; that is a named gap, and no mental element beyond the text is encoded.',
        quote='Every one who unlawfully causes bodily harm to any person is guilty of',
        def_links=['CC-2-BH'],
    ),
    rule(
        'CC-269-P', '269', '269', 'penalty', 'every one who unlawfully causes bodily harm',
        'Every one who unlawfully causes bodily harm to any person is guilty of an indictable offence and liable to imprisonment for a term not exceeding ten years, or is guilty of an offence punishable on summary conviction.',
        quote='Every one who unlawfully causes bodily harm to any person is guilty of (a) an indictable offence and liable to imprisonment for a term not exceeding ten years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 10, 1)],
        def_links=['CC-2-BH'],
    ),
    # =====================================================================
    # Part D: s. 269.1, torture (6 rules)
    # =====================================================================
    rule(
        "CC-269.01-1", "269.01(1)", "269.01", "duty", "the court",
        "When sentencing for an offence referred to in paragraph "
        "264.1(1)(a) or ss. 266 to 269, the court must treat as an "
        "aggravating circumstance that the victim was a public transit "
        "employee performing their duty at the time of the offence "
        "(prose conditions marked debt).",
        conditions=[
            "The court imposes a sentence for an offence referred to in s. 264.1(1)(a) or ss. 266 to 269",
            "At the time of the offence the victim was a public transit employee performing their duty",
        ],
        quote="it shall consider as an aggravating circumstance the fact that the victim of the offence was, at the time of the commission of the offence, a public transit employee engaged in the performance of his or her duty",
        def_links=["CC-269.01-EMPLOYEE", "CC-2-VICTIM"],
    ),
    rule(
        "CC-269.01-EMPLOYEE", "269.01(2)", "269.01", "definition", "the Act",
        "In s. 269.01, a public transit employee is an individual "
        "working for or contracted to work for an organization that "
        "provides passenger transportation services to the public. "
        "The French includes contractors within a common clause.",
        quote="public transit employee means an individual who works for, or is contracted to work for, an organization that provides passenger transportation services to the public",
        def_links=["CC-2-ORG"],
    ),
    rule(
        "CC-269.01-VEHICLE", "269.01(2)", "269.01", "definition", "the Act",
        "In s. 269.01, vehicle includes a bus, paratransit vehicle, "
        "licensed taxi cab, train, subway, tram and ferry.",
        quote="vehicle includes a bus, paratransit vehicle, licensed taxi cab, train, subway, tram and ferry",
    ),
    rule(
        'CC-269.1-1', '269.1(1)', '269.1', 'prohibition', 'every official, or every person acting at the instigation of or with the consent or acquiescence of an official',
        'Every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture on any other person commits the offence under s. 269.1(1). The punishment is carried in CC-269.1-1P.',
        quote='Every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture on any other person is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        def_links=['CC-269.1-OFFICIAL', 'CC-269.1-TORTURE'],
    ),
    rule(
        'CC-269.1-1P', '269.1(1)', '269.1', 'penalty', 'every official, or every person acting at the instigation of or with the consent or acquiescence of an official, who inflicts torture',
        'The s. 269.1(1) offence is an indictable offence, and the person is liable to imprisonment for a term not exceeding fourteen years.',
        quote='who inflicts torture on any other person is guilty of an indictable offence and liable to imprisonment for a term not exceeding fourteen years.',
        amounts=[('max_indictable_years', 14, 1)],
        def_links=['CC-269.1-TORTURE', 'CC-269.1-OFFICIAL'],
    ),
    rule(
        'CC-269.1-OFFICIAL', '269.1(2)', '269.1', 'definition', 'the Act',
        'For the purposes of s. 269.1, "official" means a peace officer, a public officer, a member of the Canadian Forces, or any person who may exercise powers, under a law in force in a foreign state, that would, in Canada, be exercised by a peace officer, public officer or member of the Canadian Forces, whether the person exercises the powers in Canada or outside Canada.',
        quote='official means (a) a peace officer, (b) a public officer, (c) a member of the Canadian Forces, or (d) any person who may exercise powers, pursuant to a law in force in a foreign state, that would, in Canada, be exercised by a person referred to in paragraph (a), (b), or (c), whether the person exercises powers in Canada or outside Canada;',
        def_links=['CC-2-PO', 'CC-2-PUBO', 'CC-2-CF'],
    ),
    rule(
        'CC-269.1-TORTURE', '269.1(2)', '269.1', 'definition', 'the Act',
        'For the purposes of s. 269.1, "torture" means any act or omission by which severe pain or suffering, whether physical or mental, is intentionally inflicted on a person for a purpose including obtaining information or a statement from the person or a third person, punishing the person for an act the person or a third person committed or is suspected of having committed, or intimidating or coercing the person or a third person, or for any reason based on discrimination of any kind; it does not include any act or omission arising only from, inherent in or incidental to lawful sanctions.',
        conditions=[
            'excludes any act or omission arising only from, inherent in or incidental to lawful sanctions',
        ],
        quote='torture means any act or omission by which severe pain or suffering, whether physical or mental, is intentionally inflicted on a person',
    ),
    rule(
        'CC-269.1-3', '269.1(3)', '269.1', 'prohibition', 'an accused charged under section 269.1 (the defence is not available to the accused)',
        'It is no defence to a charge under s. 269.1 that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge, or that the act or omission is alleged to have been justified by exceptional circumstances, including a state of war, a threat of war, internal political instability or any other public emergency.',
        overrides=[edge('exception', '269.1(1)', 'It is no defence to a charge under this section that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge', 'A defence exclusion aimed at the s. 269.1(1) charge; carried as an exception edge on the excluding provision, per the pilot convention for defence exclusions.')],
        quote='It is no defence to a charge under this section that the accused was ordered by a superior or a public authority to perform the act or omission that forms the subject-matter of the charge or that the act or omission is alleged to have been justified by exceptional circumstances, including a state of war, a threat of war, internal political instability or any other public emergency.',
    ),
    rule(
        'CC-269.1-4', '269.1(4)', '269.1', 'prohibition', 'a court in proceedings over which Parliament has jurisdiction',
        'In any proceedings over which Parliament has jurisdiction, any statement obtained as a result of the commission of an offence under s. 269.1 is inadmissible in evidence, except as evidence that the statement was so obtained.',
        conditions=[
            'exception: the statement is admissible as evidence that it was obtained as a result of the offence',
        ],
        quote='In any proceedings over which Parliament has jurisdiction, any statement obtained as a result of the commission of an offence under this section is inadmissible in evidence, except as evidence that the statement was so obtained.',
    ),
    # =====================================================================
    # Part E: ss. 270-270.03, assaults on officers and others (7 rules)
    # =====================================================================
    rule(
        'CC-270-1', '270(1)', '270', 'prohibition', 'every one',
        'Every one commits an offence who assaults a public officer or peace officer engaged in the execution of his duty, or a person acting in aid of such an officer; or assaults a person with intent to resist or prevent the lawful arrest or detention of himself or another person; or assaults a person who is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or with intent to rescue anything taken under lawful process, distress or seizure. The punishment is carried in CC-270-2.',
        conditions=[
            'mode (a): the victim is a public officer or peace officer engaged in the execution of duty, or a person acting in aid of such an officer',
            'mode (b): the assault is committed with intent to resist or prevent a lawful arrest or detention',
            'mode (c): the victim is engaged in the lawful execution of a process against lands or goods or in making a lawful distress or seizure, or the assault is committed with intent to rescue anything so taken',
        ],
        quote='Every one commits an offence who (a) assaults a public officer or peace officer engaged in the execution of his duty or a person acting in aid of such an officer;',
        def_links=['CC-2-PO', 'CC-2-PUBO'],
    ),
    rule(
        'CC-270-2', '270(2)', '270', 'penalty', 'every one who commits an offence under s. 270(1)',
        'Every one who commits an offence under s. 270(1) is guilty of an indictable offence and liable to imprisonment for a term not exceeding five years, or is guilty of an offence punishable on summary conviction.',
        quote='Every one who commits an offence under subsection (1) is guilty of (a) an indictable offence and is liable to imprisonment for a term not exceeding five years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 5, 1)],
    ),
    rule(
        'CC-270.01-1', '270.01(1)', '270.01', 'prohibition', 'everyone',
        'Everyone commits an offence who, in committing an assault referred to in s. 270, carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant. The punishment is carried in CC-270.01-2.',
        conditions=[
            'the assault is an assault referred to in s. 270',
            'and the person carries, uses or threatens to use a weapon or an imitation of one, or causes bodily harm to the complainant',
        ],
        quote='Everyone commits an offence who, in committing an assault referred to in section 270, (a) carries, uses or threatens to use a weapon or an imitation of one; or (b) causes bodily harm to the complainant.',
        def_links=['CC-2-WPN', 'CC-2-BH', 'CC-2-COMP'],
    ),
    rule(
        'CC-270.01-2', '270.01(2)', '270.01', 'penalty', 'everyone who commits an offence under s. 270.01(1)',
        'Everyone who commits an offence under s. 270.01(1) is guilty of an indictable offence and liable to imprisonment for a term of not more than 10 years, or is guilty of an offence punishable on summary conviction.',
        quote='Everyone who commits an offence under subsection (1) is guilty of (a) an indictable offence and liable to imprisonment for a term of not more than 10 years; or (b) an offence punishable on summary conviction.',
        amounts=[('max_indictable_years', 10, 1)],
    ),
    rule(
        'CC-270.02', '270.02', '270.02', 'prohibition', 'everyone',
        'Everyone who, in committing an assault referred to in s. 270, wounds, maims, disfigures or endangers the life of the complainant commits the aggravated assault of a peace officer under s. 270.02. The punishment is carried in CC-270.02-P. "Wounds", "maims" and "disfigures" carry their ordinary meaning; no statutory definition is encoded, and that is a named gap.',
        quote='Everyone who, in committing an assault referred to in section 270, wounds, maims, disfigures or endangers the life of the complainant is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        def_links=['CC-2-COMP', 'CC-2-PO'],
    ),
    rule(
        'CC-270.02-P', '270.02', '270.02', 'penalty', 'everyone who commits the s. 270.02 offence',
        'Everyone who commits the s. 270.02 offence is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        quote='is guilty of an indictable offence and liable to imprisonment for a term of not more than 14 years.',
        amounts=[('max_indictable_years', 14, 1)],
        def_links=['CC-2-COMP', 'CC-2-PO'],
    ),
    rule(
        'CC-270.03', '270.03', '270.03', 'penalty', 'a court imposing a sentence',
        'A sentence imposed on a person for an offence under s. 270(1) or s. 270.01(1) or s. 270.02, committed against a law enforcement officer as defined in s. 445.01(4), shall be served consecutively to any other punishment imposed on the person for an offence arising out of the same event or series of events. The s. 445.01(4) definition of "law enforcement officer" is outside this sub-block and is a named gap.',
        quote='A sentence imposed on a person for an offence under subsection 270(1) or 270.01(1) or section 270.02 committed against a law enforcement officer, as defined in subsection 445.01(4), shall be served consecutively to any other punishment imposed on the person for an offence arising out of the same event or series of events.',
    ),
    rule(
        "CC-270.1-1", "270.1(1)", "270.1", "prohibition", "every one",
        "A person commits an offence by taking or trying to take a "
        "weapon from the possession of a peace officer who is executing "
        "their duty, without that officer's consent "
        "(prose conditions marked debt).",
        conditions=[
            "The person takes or tries to take a weapon in the possession of a peace officer",
            "The officer is executing their duty and does not consent",
        ],
        quote="without the consent of a peace officer, takes or attempts to take a weapon that is in the possession of the peace officer",
        def_links=["CC-2-PO", "CC-270.1-2"],
    ),
    rule(
        "CC-270.1-2", "270.1(2)", "270.1", "definition", "the Act",
        "For the purpose of s. 270.1(1), weapon means anything designed "
        "to injure, kill or temporarily incapacitate a person.",
        quote="weapon means any thing that is designed to be used to cause injury or death to, or to temporarily incapacitate, a person",
    ),
    rule(
        "CC-270.1-3", "270.1(3)", "270.1", "penalty", "everyone who commits the offence",
        "A person who commits the offence in s. 270.1(1) is liable on "
        "indictment to imprisonment for at most five years or is guilty "
        "of an offence punishable on summary conviction "
        "(prose conditions marked debt).",
        conditions=["The person commits the offence in s. 270.1(1)"],
        quote="an indictable offence and liable to imprisonment for a term of not more than five years",
        amounts=[("maximum imprisonment on indictment, years", 5, 1)],
    ),
]

COMBOS = [
    ("CC-268.1-1", "268(1)", "forGreaterCertainty"),
    ("CC-268-3", "268(1)", "forGreaterCertainty"),
    ("CC-265-3", "consent under section 265", "deeming"),
]

EVALUATOR = ''

# Golden cases, written before drafting from the provision text (see the
# module docstring for the three worked fact patterns). This block carries
# no typed formulas, so the golden cases are kernel-checked facts about
# the encoding's load-bearing edges and tiers, evaluated by decide.
GOLDEN = [
    ("golden_threat_penalty_distinguishes_person_and_property",
     '(rule_CC_264_1_2.amounts.map (·.2) = [⟨5, 1⟩] && '
     'rule_CC_264_1_3.amounts.map (·.2) = [⟨2, 1⟩]) = true'),
    ("golden_sterilization_links_to_aggravated_assault",
     '(edgeExists rules "CC-268.1-1" "268(1)" .forGreaterCertainty && '
     'rule_CC_268_1_1.defLinks == ["CC-268.1-2"]) = true'),
    ("golden_disarming_uses_its_own_weapon_definition",
     '(rule_CC_270_1_1.defLinks == ["CC-2-PO", "CC-270.1-2"] && '
     'rule_CC_270_1_3.amounts.map (·.2) = [⟨5, 1⟩]) = true'),
    ("golden_g1_no_defence_edge",
     "edgeExists rules \"CC-269.1-3\" \"269.1(1)\" .exception = true"),
    ("golden_g2_excision_consent_edge",
     "edgeExists rules \"CC-268-4\" \"265\" .exception = true"),
    ("golden_g3_consecutive_sentence_is_penalty",
     "rule_CC_270_03.kind = .penalty"),
]

INTERACTIONS = [
    ("combo_torture_penalty_tier_14y",
     "rule_CC_269_1_1P.kind = .penalty"),
]


def strip_tags(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = html.unescape(s)
    return re.sub(r"\s+", " ", s).strip()


def section_texts(path):
    xml = open(path, encoding="utf-8").read()
    out = {}
    for m in re.finditer(r"<Section [^>]*>(.*?)</Section>", xml, re.S):
        body = m.group(1)
        lm = re.search(r"<Label>([^<]+)</Label>", body)
        if lm:
            label = lm.group(1).strip()
            if label not in out:
                out[label] = strip_tags(body)
    return out


def lean_str(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_name(rid):
    return "rule_" + rid.replace("-", "_").replace(".", "_")


def parse_rate(s):
    a, b = s.split("/")
    if "." in a:
        ip, fp = a.split(".")
        scale = 10 ** len(fp)
        return (int(ip) * scale + int(fp), int(b) * scale)
    return (int(a), int(b))


def parse_lit(s):
    if "/" in s:
        return parse_rate(s)
    return (int(s), 1)


def render_expr(e):
    (k, v), = e.items()
    if k == "lit":
        n, d = parse_lit(v)
        return f"Expr.lit ⟨{n}, {d}⟩"
    if k == "var":
        return f"Expr.var {lean_str(v)}"
    if k == "rate":
        n, d = parse_rate(v[0])
        return f"Expr.rate ⟨{n}, {d}⟩ ({render_expr(v[1])})"
    a, b = v
    return f"Expr.{k} ({render_expr(a)}) ({render_expr(b)})"


def check_expr(e, rid, failures):
    if not isinstance(e, dict) or len(e) != 1:
        failures.append(f"{rid}: malformed formula node {e!r}")
        return
    (k, v), = e.items()
    if k == "lit":
        try:
            parse_lit(v)
        except Exception:
            failures.append(f"{rid}: bad lit {v!r}")
    elif k == "var":
        if v not in VARS:
            failures.append(f"{rid}: undeclared variable {v!r}")
    elif k == "rate":
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed rate {v!r}")
            return
        try:
            parse_rate(v[0])
        except Exception:
            failures.append(f"{rid}: bad rate {v[0]!r}")
        check_expr(v[1], rid, failures)
    elif k in ("add", "sub", "mul", "excess", "lesser", "greater"):
        if not isinstance(v, list) or len(v) != 2:
            failures.append(f"{rid}: malformed {k} {v!r}")
            return
        check_expr(v[0], rid, failures)
        check_expr(v[1], rid, failures)
    else:
        failures.append(f"{rid}: unknown formula node {k!r}")


# Lift #1578 covers the local s. 265 gates. Other conditions remain prose.
# Drafter: OpenAI Codex (GPT-6), OpenAI family.
# Reader: separate OpenAI Codex (GPT-6), bilingual same-family second reading.
ASSAULT_GATES = {
    "CC-265-1": "assault",
    "CC-265-3": "submissionWithoutConsent",
    "CC-265-4": "juryInstructionForBeliefInConsent",
}

ASSAULT_WITNESSES = """
theorem lift_force_without_consent :
    evalAssaultGate rule_CC_265_1
      { intentionalApplicationOfForce := true, otherPersonConsented := some false } = true := by decide

theorem lift_unknown_consent :
    evalAssaultGate rule_CC_265_1 { intentionalApplicationOfForce := true } = false := by decide

theorem lift_force_with_consent :
    evalAssaultGate rule_CC_265_1
      { intentionalApplicationOfForce := true, otherPersonConsented := some true } = false := by decide

theorem lift_attempt_or_threat_present_ability :
    evalAssaultGate rule_CC_265_1
      { attemptedOrThreatenedForceByActOrGesture := true, presentAbility := true } = true := by decide

theorem lift_attempt_or_threat_reasonable_belief :
    evalAssaultGate rule_CC_265_1
      { attemptedOrThreatenedForceByActOrGesture := true,
        causedReasonableBeliefOfPresentAbility := true } = true := by decide

theorem lift_attempt_or_threat_without_ability_or_belief :
    evalAssaultGate rule_CC_265_1
      { attemptedOrThreatenedForceByActOrGesture := true } = false := by decide

theorem lift_ability_alone :
    evalAssaultGate rule_CC_265_1 { presentAbility := true } = false := by decide

theorem lift_open_carry_and_statutory_conduct :
    evalAssaultGate rule_CC_265_1
      { openlyWoreOrCarriedWeaponOrImitation := true, accostedImpededOrBegged := true } = true := by decide

theorem lift_open_carry_alone :
    evalAssaultGate rule_CC_265_1 { openlyWoreOrCarriedWeaponOrImitation := true } = false := by decide

theorem lift_statutory_conduct_without_open_carry :
    evalAssaultGate rule_CC_265_1 { accostedImpededOrBegged := true } = false := by decide

theorem lift_each_statutory_submission_reason :
    [AssaultSubmissionReason.force, .threatOrFearOfForce, .fraud, .exerciseOfAuthority].all
      (fun reason => evalAssaultGate rule_CC_265_3
        { complainantSubmittedOrDidNotResist := true, submissionReasons := [reason] }) = true := by decide

theorem lift_submission_without_causal_finding :
    evalAssaultGate rule_CC_265_3 { complainantSubmittedOrDidNotResist := true } = false := by decide

theorem lift_submission_reason_without_submission :
    evalAssaultGate rule_CC_265_3 { submissionReasons := [.fraud] } = false := by decide

theorem lift_jury_instruction_all_findings :
    evalAssaultGate rule_CC_265_4
      { accusedAllegesBeliefInConsentToChargedConduct := true, judgeSatisfiedEvidenceSufficient := true,
        judgeSatisfiedEvidenceWouldSupportDefenceIfBelieved := true } = true := by decide

theorem lift_jury_instruction_without_allegation :
    evalAssaultGate rule_CC_265_4
      { judgeSatisfiedEvidenceSufficient := true,
        judgeSatisfiedEvidenceWouldSupportDefenceIfBelieved := true } = false := by decide

theorem lift_jury_instruction_without_sufficiency :
    evalAssaultGate rule_CC_265_4
      { accusedAllegesBeliefInConsentToChargedConduct := true,
        judgeSatisfiedEvidenceWouldSupportDefenceIfBelieved := true } = false := by decide

theorem lift_jury_instruction_without_defence :
    evalAssaultGate rule_CC_265_4
      { accusedAllegesBeliefInConsentToChargedConduct := true,
        judgeSatisfiedEvidenceSufficient := true } = false := by decide
""".strip()


def render(rules, labels, definition_ids, combos, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- Criminal Code (C-46): rules block cc-assaults (first sub-block of cc-offences-person),",
        "-- assault and its tiers, torture, and assaults on peace officers and others (ss. 265-270.03).",
        "import CaLaw.Rules",
        *(f"import CaLaw.Rules.{module}" for module, _ids in EXTERNAL_DEFINITIONS.values()),
        "",
        "set_option maxRecDepth 16384",
        "set_option maxHeartbeats 0",
        "",
        f"namespace {NAMESPACE}",
        "",
        "open CaLaw.Rules",
        "",
        f"def sectionLabels : List String := [{', '.join(lean_str(x) for x in labels)}]",
        "",
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in definition_ids)}] ++",
        "  [" + ", ".join(
            f"CaLaw.Rules.{module}.{lean_name(rid)}.id"
            for module, ids in EXTERNAL_DEFINITIONS.values() for rid in ids
        ) + "]",
        "",
    ]
    names = []
    for r in rules:
        name = lean_name(r["id"])
        names.append(name)
        lines.append(f"def {name} : Rule :=")
        lines.append(f"  {{ id := {lean_str(r['id'])},")
        lines.append(f"    provision := {lean_str(r['provision'])},")
        lines.append(f"    sectionLabel := {lean_str(r['section'])},")
        lines.append(f"    kind := .{r['kind']},")
        lines.append(f"    actor := {lean_str(r['actor'])},")
        lines.append(f"    statement := {lean_str(r['statement'])},")
        conds = ", ".join(lean_str(c) for c in r["conditions"])
        lines.append(f"    conditions := [{conds}],")
        if r["overrides"]:
            lines.append("    overrides := [")
            for o in r["overrides"]:
                lines.append(
                    f"      {{ kind := .{o['kind']}, "
                    f"target := {lean_str(o['target'])}, "
                    f"targetEncoded := {'true' if o['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(o['words'])}, "
                    f"note := {lean_str(o['note'])} }},")
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(r['quote'])},")
        if r["formula"] is not None:
            lines.append(f"    formula := some ({render_expr(r['formula'])}),")
        else:
            lines.append("    formula := none,")
        amts = ", ".join(
            f"({lean_str(a[0])}, ⟨{a[1]}, {a[2]}⟩)" for a in r["amounts"])
        lines.append(f"    amounts := [{amts}],")
        links = ", ".join(lean_str(x) for x in r["defLinks"])
        if gate := r.get("assaultCond"):
            lines.append(f"    defLinks := [{links}],")
            lines.append(f"    assaultCond := some .{gate} }}")
        else:
            lines.append(f"    defLinks := [{links}] }}")
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.append("")
    lines += [
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ]
    for i, (rid, target, kind) in enumerate(combos):
        lines.append(
            f"theorem combo_edge_{i + 1} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide")
    lines.append(EVALUATOR)
    for name, stmt in GOLDEN:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines.append("")
    for name, stmt in INTERACTIONS:
        lines.append(f"theorem {name} : {stmt} := by decide")
    lines += [
        "",
        "/-- Evaluate the local typed condition for a lifted s. 265 rule. -/",
        "def evalAssaultGate (r : Rule) (c : AssaultCase) : Bool :=",
        "  r.assaultCond.any (AssaultCond.eval c)",
        "",
        "theorem lifted_assault_gates :",
        "    (rules.filter (fun r => r.assaultCond.isSome)).map Rule.id =",
        "      [" + ", ".join(map(lean_str, ASSAULT_GATES)) + "] := by decide",
        "",
        ASSAULT_WITNESSES,
    ]
    lines += ["", f"end {NAMESPACE}", ""]
    formula_names = [lean_name(r["id"]) for r in rules if r["formula"] is not None]
    if formula_names:
        lines.append("namespace CaLaw.Rules")
        lines.append(f"export {NAMESPACE} ({' '.join(formula_names)})")
        lines.append("end CaLaw.Rules")
        lines.append("")
    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))


def main():
    cache = json.load(open(CACHE, encoding="utf-8"))
    acts = {inst["chapter"]: inst for inst in cache["en-acts"]}
    inst = acts[CHAPTER]
    labels = [s["label"] for s in inst["sections"] if s["ctx"] == "body"]
    texts = section_texts(os.path.join(XML_DIR, inst["file"]))
    rules = DATA
    conditional_ids = {r["id"] for r in rules if r["conditions"]}
    if not ASSAULT_GATES.keys() <= conditional_ids:
        raise ValueError("Each typed assault gate must identify an existing conditional rule")
    for r in rules:
        if r["id"] in ASSAULT_GATES:
            r["assaultCond"] = ASSAULT_GATES[r["id"]]
    failures = []
    ids = [r["id"] for r in rules]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(r["id"]) for r in rules]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")
    definition_ids = [r["id"] for r in rules if r["kind"] == "definition"]
    provisions = {r["provision"] for r in rules}
    linked_definitions = set(definition_ids)
    for block, (_module, ids) in EXTERNAL_DEFINITIONS.items():
        with open(os.path.join(ROOT, "results", f"{block}-rules.json"), encoding="utf-8") as source:
            definitions = {r["id"] for r in json.load(source) if r["kind"] == "definition"}
        missing = set(ids) - definitions
        if missing:
            failures.append(f"{block}: missing reused definitions {sorted(missing)}")
        linked_definitions.update(set(ids) & definitions)
    for r in rules:
        if r["kind"] not in KINDS:
            failures.append(f"{r['id']}: bad kind {r['kind']}")
        if r["section"] not in labels:
            failures.append(f"{r['id']}: section {r['section']} not in structural layer for {CHAPTER}")
        if not (r["provision"] == r["section"] or r["provision"].startswith(r["section"] + "(")):
            failures.append(f"{r['id']}: provision {r['provision']} does not match section {r['section']}")
        text = texts.get(r["section"])
        if text is None:
            failures.append(f"{r['id']}: no XML text for section {r['section']}")
            continue
        if not r["quote"] or r["quote"] not in text:
            failures.append(f"{r['id']}: quote is not a verbatim substring of s. {r['section']} text")
        for o in r["overrides"]:
            if o["kind"] not in OKINDS:
                failures.append(f"{r['id']}: bad override kind {o['kind']}")
            if o["words"] not in text:
                failures.append(f"{r['id']}: override words for target {o['target']} not a verbatim substring of s. {r['section']} text")
            o["targetEncoded"] = (o["kind"] != "deeming" and o["target"] in provisions)
        for link in r["defLinks"]:
            if link not in linked_definitions:
                failures.append(f"{r['id']}: defLink {link} is not an encoded definition rule")
        if r["formula"] is not None:
            check_expr(r["formula"], r["id"], failures)
        for a in r["amounts"]:
            if len(a) != 3 or not isinstance(a[1], int) or not isinstance(a[2], int) or a[2] <= 0:
                failures.append(f"{r['id']}: bad amounts entry {a!r}")
    for rid, target, kind in COMBOS:
        if not any(r["id"] == rid and any(o["target"] == target and o["kind"] == kind for o in r["overrides"]) for r in rules):
            failures.append(f"combo {rid} -> {target} ({kind}): no such edge")
    if failures:
        print(f"{len(failures)} CHECK FAILURES:")
        for x in failures:
            print(" -", x)
        sys.exit(1)
    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(rules, labels, definition_ids, COMBOS, SLICE)
    with open(EXPORT, "w", encoding="utf-8") as f:
        json.dump(rules, f, indent=1, ensure_ascii=False)
        f.write("\n")
    edges = [o for r in rules for o in r["overrides"]]
    resolved = sum(1 for o in edges if o["targetEncoded"])
    total_links = sum(len(r["defLinks"]) for r in rules)
    print(
        f"{CHAPTER} {BLOCK}: {len(rules)} rules ({len(definition_ids)} definitions), "
        f"{len(edges)} override edges ({resolved} resolved inside the block, "
        f"{len(edges) - resolved} marked unencoded), {total_links} defLinks, {len(COMBOS)} combination theorems"
    )
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

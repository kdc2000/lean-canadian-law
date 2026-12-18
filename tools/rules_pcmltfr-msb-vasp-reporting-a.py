#!/usr/bin/env python3
"""First-pass rules for PCMLTFR money services reporting, block A.

Scope: SOR/2002-184 sections 29.1, 30, 31, 32, 32.1, 33, 34, 35,
and 35.1, plus the 19 directly used definitions in regulation section
1(2) and Act section 2(1). Statement hash: stmt-96231549.

The checker verifies source-specific structural labels, verbatim quotes,
override words, definition links, scope completeness, and exact amounts.
It renders CaLaw/Rules/PcmltfrMsbVaspReportingA.lean and exports JSON.
The rendered Lean file is generated, never edited by hand.

The $10,000 thresholds remain prose conditions. The current Cond type
has no reporting transaction domain, so no typed condition or formula
is invented. Every threshold is also carried as an exact amount.

Run: python3 tools/rules_pcmltfr-msb-vasp-reporting-a.py
Then: lake env lean CaLaw/Rules/PcmltfrMsbVaspReportingA.lean
"""

import html
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CACHE = os.path.join(ROOT, "src-data", "cache.json")
REG_XML = os.path.join(
    ROOT, "src-data", "laws-lois-xml", "eng", "regulations", "SOR-2002-184.xml"
)
ACT_XML = os.path.join(
    ROOT, "src-data", "laws-lois-xml", "eng", "acts", "P-24.501.xml"
)
REG_CHAPTER = "SOR/2002-184"
ACT_CHAPTER = "P-24.501"
BLOCK = "pcmltfr-msb-vasp-reporting-a"
SLICE = os.path.join(ROOT, "CaLaw", "Rules", "PcmltfrMsbVaspReportingA.lean")
EXPORT = os.path.join(ROOT, "results", f"{BLOCK}-rules.json")
NAMESPACE = "CaLaw.Rules.PcmltfrMsbVaspReportingA"

KINDS = {
    "duty", "prohibition", "permission", "power", "definition",
    "penalty", "exemption", "applicationGate", "saving",
}
OKINDS = {
    "subjectTo", "notwithstanding", "forGreaterCertainty",
    "exception", "deeming",
}

D_ACT = "PCMLTFR-D-ACT"
D_CASH = "PCMLTFR-D-CASH"
D_CENTRE = "PCMLTFR-D-CENTRE"
D_CLIENT = "PCMLTFR-D-CLIENT"
D_CPS = "PCMLTFR-D-CPS"
D_EFT = "PCMLTFR-D-EFT"
D_ENTITY = "PCMLTFR-D-ENTITY"
D_FINAL = "PCMLTFR-D-FINAL-RECEIPT"
D_FIN_ENTITY = "PCMLTFR-D-FINANCIAL-ENTITY"
D_FMSB = "PCMLTFR-D-FMSB"
D_INIT = "PCMLTFR-D-INITIATION"
D_IEFT = "PCMLTFR-D-IEFT"
D_LCASH = "PCMLTFR-D-LARGE-CASH-RECORD"
D_LVC = "PCMLTFR-D-LARGE-VC-RECORD"
D_MSB = "PCMLTFR-D-MSB"
D_PERSON = "PCMLTFR-D-PERSON"
D_PRESCRIBED = "PCMLTFR-D-PRESCRIBED"
D_PUBLIC = "PCMLTFR-D-PUBLIC-BODY"
D_VC = "PCMLTFR-D-VIRTUAL-CURRENCY"

PERSON_ENTITY = [D_PERSON, D_ENTITY]
SOURCE_EXCLUSION = [D_FIN_ENTITY, D_PUBLIC, D_CLIENT]
DOMESTIC_CASH = [D_MSB, D_CENTRE, D_CASH] + PERSON_ENTITY
DOMESTIC_VC = [D_MSB, D_CENTRE, D_VC] + PERSON_ENTITY
FOREIGN_CASH = [D_FMSB, D_CENTRE, D_CASH] + PERSON_ENTITY
FOREIGN_VC = [D_FMSB, D_CENTRE, D_VC] + PERSON_ENTITY
THRESHOLD = [("single transaction threshold in dollars", 10000, 1)]
CASH_THRESHOLD = [("large cash threshold in dollars", 10000, 1)]
VC_THRESHOLD = [("large virtual currency threshold in dollars", 10000, 1)]


def E(kind, target, words, note=""):
    return {"kind": kind, "target": target, "words": words, "note": note}


def R(rid, provision, section, kind, actor, statement, *,
      conditions=(), overrides=(), quote="", amounts=(), def_links=(),
      instrument="reg", defined_term=False):
    statement = statement.strip()
    if conditions:
        statement += " Prose conditions are marked debt under Design Plan v2."
    if amounts:
        statement += (
            " The $10,000 threshold remains prose because Cond has no "
            "reporting transaction domain; no formula is encoded."
        )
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
        "formula": None,
        "amounts": list(amounts),
        "defLinks": list(def_links),
        "_instrument": instrument,
        "_definedTerm": defined_term,
    }


def source_exception():
    return E(
        "exception",
        "receipt from a financial entity or public body or from a person acting for such a client",
        "unless the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body",
        "The excluded source category is a fact pattern, not an encoded provision.",
    )


def transport_rule(rid, paragraph, foreign, conditions, quote):
    if foreign:
        actor = "a foreign money services business"
        business = "foreign money services business"
        report_section = "33"
        cash_record = "34"
        vc_record = "35"
        links = [D_FMSB, D_CASH, D_VC] + PERSON_ENTITY
    else:
        actor = "a money services business"
        business = "money services business"
        report_section = "30"
        cash_record = "31"
        vc_record = "32"
        links = [D_MSB, D_CASH, D_VC] + PERSON_ENTITY
    words = (
        f"A {business} is not required to report the transaction or information "
        f"referred to in paragraph {report_section}(1)(a) or (f) or to keep the "
        f"record referred to in section {cash_record} or {vc_record}"
    )
    note = (
        "One transport exemption phrase displaces both receipt reports and both "
        "transaction record duties. Each target is encoded in this block."
    )
    overrides = [
        E("exception", f"{report_section}(1)(a)", words, note),
        E("exception", f"{report_section}(1)(f)", words),
        E("exception", cash_record, words),
        E("exception", vc_record, words),
    ]
    section = "35.1" if foreign else "32.1"
    return R(
        rid,
        f"{section}({paragraph})",
        section,
        "exemption",
        actor,
        f"The {business} need not make the section {report_section} cash or virtual currency receipt reports or keep the section {cash_record} or {vc_record} records when the stated transport conditions hold.",
        conditions=conditions,
        overrides=overrides,
        quote=quote,
        def_links=links + ([D_ACT] if paragraph in ("a", "c") else []),
    )


DATA = [
    R(
        D_ACT, "1(2)", "1", "definition", "the Act",
        "Act means the Proceeds of Crime (Money Laundering) and Terrorist Financing Act.",
        quote="Act means the Proceeds of Crime (Money Laundering) and Terrorist Financing Act",
        defined_term=True,
    ),
    R(
        D_CASH, "1(2)", "1", "definition", "the Act",
        "Cash means coins referred to in section 7 of the Currency Act, notes issued by the Bank of Canada under the Bank of Canada Act that are intended for circulation in Canada, or coins or bank notes of countries other than Canada. The referenced Currency Act and Bank of Canada Act provisions are not encoded.",
        quote="cash means coins referred to in section 7 of the Currency Act , notes issued by the Bank of Canada under the Bank of Canada Act that are intended for circulation in Canada or coins or bank notes of countries other than Canada",
        defined_term=True,
    ),
    R(
        D_CENTRE, "2(1)", "2", "definition", "the Act",
        "In subsection 2(1) of the Act, Centre means the Financial Transactions and Reports Analysis Centre of Canada established by section 41 of the Act. That section is not encoded in this block.",
        quote="Centre means the Financial Transactions and Reports Analysis Centre of Canada established by section 41",
        instrument="act", defined_term=True,
    ),
    R(
        D_CLIENT, "2(1)", "2", "definition", "the Act",
        "Client includes a person or entity that engages in a financial transaction with another person or entity.",
        conditions=["the person or entity engages in a financial transaction with another person or entity"],
        quote="client includes a person or entity that engages in a financial transaction with another person or entity",
        def_links=PERSON_ENTITY, instrument="act", defined_term=True,
    ),
    R(
        D_CPS, "1(2)", "1", "definition", "the Act",
        "Crowdfunding platform services means providing and maintaining a crowdfunding platform for others to raise funds or virtual currency for themselves or specified persons or entities. The nested crowdfunding platform and funds definitions are named gaps.",
        conditions=[
            "the service is provision and maintenance of a crowdfunding platform for use by other persons or entities",
            "the purpose is raising funds or virtual currency for those users or persons or entities they specify",
        ],
        quote="crowdfunding platform services means the provision and maintenance of a crowdfunding platform for use by other persons or entities to raise funds or virtual currency for themselves or for persons or entities specified by them",
        def_links=PERSON_ENTITY + [D_VC], defined_term=True,
    ),
    R(
        D_EFT, "1(2)", "1", "definition", "the Act",
        "Electronic funds transfer means electronic, magnetic, or optical transmission of instructions to transfer funds, including transmission initiated and finally received by the same person or entity, with the stated SWIFT limitation and exclusions. Repealed paragraph (a) carries no rule. The nested funds and SWIFT definitions are named gaps.",
        conditions=[
            "a transmission of instructions that is initiated and finally received by the same person or entity is included",
            "in the case of SWIFT messages, only SWIFT MT-103 messages and their equivalent are included",
            "paragraph (b) excludes a transmission that involves the beneficiary withdrawing cash from their account",
            "paragraph (c) excludes a transmission that is carried out by means of a direct deposit or a pre-authorized debit",
            "paragraph (d) excludes a transmission that is carried out by cheque imaging and presentment",
            "paragraph (e) excludes a transmission that is both initiated and finally received by persons or entities that are acting to clear or settle payment obligations between themselves",
            "paragraph (f) excludes a transmission that is initiated or finally received by a person or entity referred to in paragraphs 5(a) to (h.1) of the Act for the purpose of internal treasury management, including the management of their financial assets and liabilities, if one of the parties to the transaction is a subsidiary of the other or if they are subsidiaries of the same corporation",
        ],
        quote="electronic funds transfer means the transmission",
        def_links=[D_ACT, D_CASH] + PERSON_ENTITY + [D_INIT, D_FINAL], defined_term=True,
    ),
    R(
        D_ENTITY, "2(1)", "2", "definition", "the Act",
        "Entity means a body corporate, trust, partnership, fund, or unincorporated association or organization.",
        conditions=["the thing is a body corporate, trust, partnership, fund, or unincorporated association or organization"],
        quote="entity means a body corporate, a trust, a partnership, a fund or an unincorporated association or organization",
        instrument="act", defined_term=True,
    ),
    R(
        D_FINAL, "1(2)", "1", "definition", "the Act",
        "Final receipt, for an electronic funds transfer, means receipt of the instructions by the person or entity that is to remit to a beneficiary.",
        conditions=["the recipient is the person or entity that is to make the remittance to a beneficiary"],
        quote="final receipt , in respect of an electronic funds transfer, means the receipt of the instructions by the person or entity that is to make the remittance to a beneficiary",
        def_links=[D_EFT] + PERSON_ENTITY, defined_term=True,
    ),
    R(
        D_FIN_ENTITY, "1(2)", "1", "definition", "the Act",
        "Financial entity means an entity referred to in any of paragraphs 5(a), (b) and (d) to (f) of the Act; a financial services cooperative; a life insurance company, or an entity that is a life insurance broker or agent, in respect of loans or prepaid payment products that it offers to the public and accounts that it maintains with respect to those loans or prepaid payment products, other than the loans and advance payments described in subparagraphs (c)(i) to (iii); a credit union central when it offers financial services to a person, or to an entity that is not a member of that credit union central; and a department, or an entity that is an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province, when it carries out an activity referred to in section 76 of the Regulations. Nested financial services cooperative, life insurance company, life insurance broker or agent, credit union central, and prepaid payment product definitions, paragraphs 5(a), (b) and (d) to (f) of the Act, and section 76 of the Regulations are named gaps.",
        conditions=[
            "paragraph (a) includes an entity that is referred to in any of paragraphs 5(a), (b) and (d) to (f) of the Act",
            "paragraph (b) includes a financial services cooperative",
            "paragraph (c) includes a life insurance company, or an entity that is a life insurance broker or agent, in respect of loans or prepaid payment products that it offers to the public and accounts that it maintains with respect to those loans or prepaid payment products",
            "paragraph (c)(i) excludes loans that are made by the insurer to a policy holder if the insured person has a terminal illness that significantly reduces their life expectancy and the loan is secured by the value of an insurance policy",
            "paragraph (c)(ii) excludes loans that are made by the insurer to the policy holder for the sole purpose of funding the life insurance policy",
            "paragraph (c)(iii) excludes advance payments to which the policy holder is entitled that are made to them by the insurer",
            "paragraph (d) includes a credit union central when it offers financial services to a person, or to an entity that is not a member of that credit union central",
            "paragraph (e) includes a department, or an entity that is an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province, when it carries out an activity referred to in section 76",
        ],
        quote="financial entity means (a) an entity that is referred to in any of paragraphs 5(a), (b) and (d) to (f) of the Act;",
        def_links=[D_ACT, D_ENTITY, D_PERSON], defined_term=True,
    ),
    R(
        D_FMSB, "1(2)", "1", "definition", "the Act",
        "Foreign money services business means a person or entity referred to in Act paragraph 5(h.1). That Act paragraph is not encoded in this block.",
        conditions=["the person or entity is referred to in Act paragraph 5(h.1)"],
        quote="foreign money services business means a person or entity referred to in paragraph 5(h.1) of the Act",
        def_links=[D_ACT] + PERSON_ENTITY, defined_term=True,
    ),
    R(
        D_INIT, "1(2)", "1", "definition", "the Act",
        "Initiation, for an electronic funds transfer, means the first transmission of the instructions for the transfer of funds. The nested funds definition is a named gap.",
        conditions=["the transmission is the first transmission of the instructions for the transfer of funds"],
        quote="initiation , in respect of an electronic funds transfer, means the first transmission of the instructions for the transfer of funds",
        def_links=[D_EFT], defined_term=True,
    ),
    R(
        D_IEFT, "1(2)", "1", "definition", "the Act",
        "International electronic funds transfer means an electronic funds transfer other than one for the transfer of funds within Canada. The nested funds definition is a named gap.",
        conditions=["the electronic funds transfer is not for the transfer of funds within Canada"],
        quote="international electronic funds transfer means an electronic funds transfer other than for the transfer of funds within Canada",
        def_links=[D_EFT], defined_term=True,
    ),
    R(
        D_LCASH, "1(2)", "1", "definition", "the Act",
        "Large cash transaction record means a record of receipt of at least $10,000 in cash in a single transaction containing the listed receipt, account, party, currency, method, exchange rate, reference, purpose, remittance, and precious metals information. Nested fiat currency, funds, dealer in precious metals and precious stones, precious metal, precious stones, and jewellery definitions are named gaps.",
        conditions=[
            "the record indicates receipt of at least $10,000 in cash in a single transaction",
            "paragraph (a) requires the date of the receipt",
            "paragraph (b), if the amount is received for deposit into an account, requires the number of the account, the name of each account holder and the time of the deposit or an indication that the deposit is made in a night deposit box outside the recipient’s normal business hours",
            "paragraph (c) requires the name and address of every other person or entity that is involved in the transaction, the nature of their principal business or their occupation and, in the case of a person, their date of birth",
            "paragraph (d) requires the type and amount of each fiat currency involved in the receipt",
            "paragraph (e) requires the method by which the cash is received",
            "paragraph (f), if applicable, requires the exchange rates used and their source",
            "paragraph (g) requires the number of every other account that is affected by the transaction, the type of account and the name of each account holder",
            "paragraph (h) requires every reference number that is connected to the transaction and has a function equivalent to that of an account number",
            "paragraph (i) requires the purpose of the transaction",
            "paragraph (j) requires the following details of the remittance of, or in exchange for, the cash received",
            "paragraph (j)(i) requires the method of remittance",
            "paragraph (j)(ii), if the remittance is in funds, requires the type and amount of each type of funds involved",
            "paragraph (j)(iii), if the remittance is not in funds, requires the type of remittance and its value, if different from the amount of cash received",
            "paragraph (j)(iv) requires the name of every person or entity involved in the remittance and their account number or policy number or, if they have no account number or policy number, their identifying number",
            "paragraph (k) applies if the amount is received by a dealer in precious metals and precious stones for the sale of precious metals, precious stones or jewellery",
            "paragraph (k)(i) requires the type of precious metals, precious stones or jewellery",
            "paragraph (k)(ii) requires the value of the precious metals, precious stones or jewellery, if different from the amount of cash received",
            "paragraph (k)(iii) requires the wholesale value of the precious metals, precious stones or jewellery",
        ],
        quote="large cash transaction record means a record that indicates the receipt of an amount of $10,000 or more in cash in a single transaction and that contains the following information:",
        amounts=CASH_THRESHOLD,
        def_links=[D_CASH] + PERSON_ENTITY, defined_term=True,
    ),
    R(
        D_LVC, "1(2)", "1", "definition", "the Act",
        "Large virtual currency transaction record means a record of receipt of at least $10,000 in virtual currency in a single transaction containing the listed receipt, account, party, currency, exchange rate, reference, transaction identifier, and precious metals information. The French text of paragraph (e) adds “le cas échéant” (if applicable), which the English text of paragraph (e) does not state. Nested dealer in precious metals and precious stones, precious metal, precious stones, and jewellery definitions are named gaps.",
        conditions=[
            "the record indicates receipt of at least $10,000 in virtual currency in a single transaction",
            "paragraph (a) requires the date of the receipt",
            "paragraph (b), if the amount is received for deposit into an account, requires the name of each account holder",
            "paragraph (c) requires the name and address of every other person or entity that is involved in the transaction, the nature of their principal business or their occupation and, in the case of a person, their date of birth",
            "paragraph (d) requires the type and amount of each virtual currency involved in the receipt",
            "paragraph (e) requires the exchange rates used and their source",
            "paragraph (f) requires the number of every other account that is affected by the transaction, the type of account and the name of each account holder",
            "paragraph (g) requires every reference number that is connected to the transaction and has a function equivalent to that of an account number",
            "paragraph (h) requires every transaction identifier, including the sending and receiving addresses",
            "paragraph (i) applies if the amount is received by a dealer in precious metals and precious stones for the sale of precious metals, precious stones or jewellery",
            "paragraph (i)(i) requires the type of precious metals, precious stones or jewellery",
            "paragraph (i)(ii) requires the value of the precious metals, precious stones or jewellery, if different from the amount of virtual currency received",
            "paragraph (i)(iii) requires the wholesale value of the precious metals, precious stones or jewellery",
        ],
        quote="large virtual currency transaction record means a record that indicates the receipt of an amount of $10,000 or more in virtual currency in a single transaction and that contains the following information:",
        amounts=VC_THRESHOLD,
        def_links=[D_VC] + PERSON_ENTITY, defined_term=True,
    ),
    R(
        D_MSB, "1(2)", "1", "definition", "the Act",
        "Money services business means a person or entity referred to in Act paragraph 5(h). That Act paragraph is not encoded in this block.",
        conditions=["the person or entity is referred to in Act paragraph 5(h)"],
        quote="money services business means a person or entity referred to in paragraph 5(h) of the Act",
        def_links=[D_ACT] + PERSON_ENTITY, defined_term=True,
    ),
    R(
        D_PERSON, "2(1)", "2", "definition", "the Act",
        "Person means an individual.",
        conditions=["the person is an individual"],
        quote="person means an individual",
        instrument="act", defined_term=True,
    ),
    R(
        D_PRESCRIBED, "2(1)", "2", "definition", "the Act",
        "Prescribed means prescribed by regulations made by the Governor in Council.",
        conditions=["the prescription is made by regulations made by the Governor in Council"],
        quote="prescribed means prescribed by regulations made by the Governor in Council",
        instrument="act", defined_term=True,
    ),
    R(
        D_PUBLIC, "1(2)", "1", "definition", "the Act",
        "Public body means the listed federal or provincial departments and agents, incorporated municipal bodies and their agents, and designated public hospital organizations and their agents. The Excise Tax Act hospital-authority designation is not encoded.",
        conditions=[
            "paragraph (a) covers a department or an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province",
            "paragraph (b) covers an incorporated city or town, village, metropolitan authority, township, district, county, rural municipality or other incorporated municipal body in Canada or an agent or mandatary in Canada of any of them",
            "paragraph (c) covers an organization that operates a public hospital and that is designated by the Minister of National Revenue as a hospital authority under the Excise Tax Act, or an agent or mandatary of such an organization",
        ],
        quote="public body means (a) a department or an agent of His Majesty in right of Canada or an agent or mandatary of His Majesty in right of a province;",
        defined_term=True,
    ),
    R(
        D_VC, "1(2)", "1", "definition", "the Act",
        "Virtual currency means a qualifying digital representation of value or a private key giving access to one. The representation must be usable for payment or investment, not be fiat currency, and be readily exchangeable for funds or another qualifying virtual currency. Nested fiat currency and funds definitions are named gaps.",
        conditions=[
            "paragraph (a) covers a digital representation of value that can be used for payment or investment purposes",
            "the digital representation is not a fiat currency",
            "the digital representation can be readily exchanged for funds or for another virtual currency that can be readily exchanged for funds",
            "paragraph (b) covers a private key of a cryptographic system that enables a person or entity to have access to a digital representation of value referred to in paragraph (a)",
        ],
        quote="virtual currency means (a) a digital representation of value that can be used for payment or investment purposes, that is not a fiat currency and that can be readily exchanged for funds or for another virtual currency that can be readily exchanged for funds;",
        def_links=PERSON_ENTITY, defined_term=True,
    ),
    R(
        "PCMLTFR-29.1", "29.1", "29.1", "definition", "the Act",
        "For Act subparagraphs 5(h)(v) and (h.1)(v), crowdfunding platform services and cheque-cashing services are prescribed services. This scope provision is carried as a definition of prescribed services. Cheque-cashing services has no definition in regulation section 1 or Act section 2.",
        quote="For the purposes of subparagraphs 5(h)(v) and (h.1)(v) of the Act, crowdfunding platform services and cheque-cashing services are prescribed services.",
        def_links=[D_ACT, D_CPS, D_PRESCRIBED],
    ),
    R(
        "PCMLTFR-30-1A", "30(1)(a)", "30", "duty", "a money services business",
        "Report receipt from a person or entity of at least $10,000 in cash in a single transaction to the Centre with Schedule 1 information. Schedule 1 is not encoded.",
        conditions=[
            "the amount received is $10,000 or more in cash",
            "the receipt is from a person or entity in a single transaction",
            "the report includes the information set out in Schedule 1",
        ],
        quote="the receipt from a person or entity of an amount of $10,000 or more in cash in a single transaction, together with the information set out in Schedule 1;",
        amounts=THRESHOLD, def_links=DOMESTIC_CASH,
    ),
    R(
        "PCMLTFR-30-1B", "30(1)(b)", "30", "duty", "a money services business",
        "Report initiation at the request of a person or entity of an international electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 2 information. Schedule 2 is not encoded.",
        conditions=[
            "the business initiates the transfer at the request of a person or entity",
            "the international electronic funds transfer is $10,000 or more in a single transaction",
            "the report includes the information set out in Schedule 2",
        ],
        quote="the initiation, at the request of a person or entity, of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 2;",
        amounts=THRESHOLD, def_links=DOMESTIC_CASH[:2] + PERSON_ENTITY + [D_INIT, D_IEFT],
    ),
    R(
        "PCMLTFR-30-1C", "30(1)(c)", "30", "duty", "a money services business",
        "Report final receipt of an international electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 3 information. Schedule 3 is not encoded.",
        conditions=[
            "the business finally receives the international electronic funds transfer",
            "the transfer is $10,000 or more in a single transaction",
            "the report includes the information set out in Schedule 3",
        ],
        quote="the final receipt of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 3;",
        amounts=THRESHOLD, def_links=[D_MSB, D_CENTRE, D_FINAL, D_IEFT],
    ),
    R(
        "PCMLTFR-30-1D", "30(1)(d)", "30", "duty", "a money services business",
        "Report to the Centre the initiation of a qualifying international electronic funds transfer with Schedule 2 information when the business also finally receives or is to finally receive it, even though paragraph (b) also states an initiation report duty. Schedule 2 is not encoded.",
        conditions=[
            "the business initiates the transfer at the request of a person or entity",
            "the international electronic funds transfer is $10,000 or more in a single transaction",
            "the business also finally receives or is to finally receive the transfer",
            "the report includes the information set out in Schedule 2",
        ],
        quote="the initiation, at the request of a person or entity, of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 2, if the money services business also finally receives or is to finally receive the electronic funds transfer;",
        amounts=THRESHOLD, def_links=[D_MSB, D_CENTRE] + PERSON_ENTITY + [D_INIT, D_FINAL, D_IEFT, D_EFT],
    ),
    R(
        "PCMLTFR-30-1E", "30(1)(e)", "30", "duty", "a money services business",
        "Report to the Centre the final receipt of a qualifying international electronic funds transfer with Schedule 3 information when the business also initiated it, even though paragraph (c) also states a final receipt report duty. Schedule 3 is not encoded.",
        conditions=[
            "the business finally receives the international electronic funds transfer",
            "the transfer is $10,000 or more in a single transaction",
            "the business also initiated the transfer",
            "the report includes the information set out in Schedule 3",
        ],
        quote="the final receipt of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 3, if the money services business also initiated the electronic funds transfer; and",
        amounts=THRESHOLD, def_links=[D_MSB, D_CENTRE, D_FINAL, D_INIT, D_IEFT, D_EFT],
    ),
    R(
        "PCMLTFR-30-1F", "30(1)(f)", "30", "duty", "a money services business",
        "Report receipt from a person or entity of at least $10,000 in virtual currency in a single transaction to the Centre with Schedule 4 information. Schedule 4 is not encoded.",
        conditions=[
            "the amount received is $10,000 or more in virtual currency",
            "the receipt is from a person or entity in a single transaction",
            "the report includes the information set out in Schedule 4",
        ],
        quote="the receipt from a person or entity of an amount of $10,000 or more in virtual currency in a single transaction, together with the information set out in Schedule 4.",
        amounts=THRESHOLD, def_links=DOMESTIC_VC,
    ),
    R(
        "PCMLTFR-30-2", "30(2)", "30", "exemption", "a money services business",
        "The paragraph 30(1)(a) cash report is not required when the amount comes from a financial entity or public body or from a person acting on behalf of such a client.",
        conditions=[
            "the amount is received from a financial entity or public body, or from a person acting on behalf of a client that is a financial entity or public body",
        ],
        overrides=[E(
            "exception", "30(1)(a)",
            "is not required to report the transaction and information under paragraph (1)(a)",
            "The exemption targets the encoded domestic cash receipt report.",
        )],
        quote="A money services business is not required to report the transaction and information under paragraph (1)(a) if the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        def_links=[D_MSB] + SOURCE_EXCLUSION + [D_PERSON],
    ),
    R(
        "PCMLTFR-31", "31", "31", "duty", "a money services business",
        "Keep a large cash transaction record for each amount of at least $10,000 in cash received from a person or entity in a single transaction, subject to the stated source exclusion and the section 32.1 transport exemptions.",
        conditions=[
            "the amount is $10,000 or more in cash",
            "the business receives it from a person or entity in a single transaction",
            "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client",
        ],
        overrides=[source_exception()],
        quote="A money services business shall keep a large cash transaction record in respect of every amount of $10,000 or more in cash that they receive from a person or entity in a single transaction, unless the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        amounts=CASH_THRESHOLD,
        def_links=[D_MSB, D_LCASH, D_CASH] + PERSON_ENTITY + SOURCE_EXCLUSION,
    ),
    R(
        "PCMLTFR-32", "32", "32", "duty", "a money services business",
        "Keep a large virtual currency transaction record for each amount of at least $10,000 in virtual currency received from a person or entity in a single transaction, subject to the stated source exclusion and the section 32.1 transport exemptions.",
        conditions=[
            "the amount is $10,000 or more in virtual currency",
            "the business receives it from a person or entity in a single transaction",
            "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client",
        ],
        overrides=[source_exception()],
        quote="A money services business shall keep a large virtual currency transaction record in respect of every amount of $10,000 or more in virtual currency that they receive from a person or entity in a single transaction, unless the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        amounts=VC_THRESHOLD,
        def_links=[D_MSB, D_LVC, D_VC] + PERSON_ENTITY + SOURCE_EXCLUSION,
    ),
    transport_rule(
        "PCMLTFR-32.1-A", "a", False,
        [
            "the cash or virtual currency is received only for transport to or from a person or entity referred to in section 5 of the Act",
            "the transport is carried out at the request of such a person or entity",
            "the amount is not declared to the money services business and the business cannot readily determine it",
        ],
        "to or from a person or entity referred to in section 5 of the Act, if the transport is carried out at the request of such a person or entity and the cash or virtual currency is of an amount that is not declared to the money services business and that they cannot readily determine;",
    ),
    transport_rule(
        "PCMLTFR-32.1-B", "b", False,
        ["the cash or virtual currency is received only for transport between the Bank of Canada and a person or entity in Canada"],
        "between the Bank of Canada and a person or entity in Canada; or",
    ),
    transport_rule(
        "PCMLTFR-32.1-C", "c", False,
        [
            "the cash or virtual currency is received only for transport between two places of business of the same person or entity",
            "that person or entity is referred to in section 5 of the Act and requests the transport",
        ],
        "between two places of business of the same person or entity, if that person or entity is referred to in section 5 of the Act and the transport is carried out at their request.",
    ),
    R(
        "PCMLTFR-33-1A", "33(1)(a)", "33", "duty", "a foreign money services business",
        "Report receipt from a person or entity in Canada of at least $10,000 in cash in a single transaction to the Centre with Schedule 1 information. Schedule 1 is not encoded.",
        conditions=[
            "the amount received is $10,000 or more in cash",
            "the receipt is from a person or entity in Canada in a single transaction",
            "the report includes the information set out in Schedule 1",
        ],
        quote="the receipt from a person or entity in Canada of an amount of $10,000 or more in cash in a single transaction, together with the information set out in Schedule 1;",
        amounts=THRESHOLD, def_links=FOREIGN_CASH,
    ),
    R(
        "PCMLTFR-33-1B", "33(1)(b)", "33", "duty", "a foreign money services business",
        "Report initiation at the request of a person or entity in Canada of an electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 2 information if it is sent or to be sent internationally. Schedule 2 is not encoded.",
        conditions=[
            "the business initiates the transfer at the request of a person or entity in Canada",
            "the electronic funds transfer is $10,000 or more in a single transaction",
            "the transfer is sent or is to be sent from one country to another",
            "the report includes the information set out in Schedule 2",
        ],
        quote="the initiation, at the request of a person or entity in Canada, of an electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 2, if the electronic funds transfer is sent or is to be sent from one country to another;",
        amounts=THRESHOLD, def_links=FOREIGN_CASH[:2] + PERSON_ENTITY + [D_INIT, D_EFT],
    ),
    R(
        "PCMLTFR-33-1C", "33(1)(c)", "33", "duty", "a foreign money services business",
        "Report final receipt of an electronic funds transfer of at least $10,000 in a single transaction to the Centre with Schedule 3 information if it was sent internationally and the beneficiary is in Canada. Schedule 3 is not encoded.",
        conditions=[
            "the business finally receives the electronic funds transfer",
            "the transfer is $10,000 or more in a single transaction",
            "the transfer was sent from one country to another and the beneficiary is in Canada",
            "the report includes the information set out in Schedule 3",
        ],
        quote="the final receipt of an electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 3, if the electronic funds transfer was sent from one country to another and the beneficiary is in Canada;",
        amounts=THRESHOLD, def_links=[D_FMSB, D_CENTRE, D_FINAL, D_EFT],
    ),
    R(
        "PCMLTFR-33-1D", "33(1)(d)", "33", "duty", "a foreign money services business",
        "Report to the Centre the initiation of a qualifying international electronic funds transfer with Schedule 2 information when the foreign business also finally receives or is to finally receive it. Schedule 2 is not encoded.",
        conditions=[
            "the business initiates the transfer at the request of a person or entity in Canada",
            "the international electronic funds transfer is $10,000 or more in a single transaction",
            "the business also finally receives or is to finally receive the transfer",
            "the report includes the information set out in Schedule 2",
        ],
        quote="the initiation, at the request of a person or entity in Canada, of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 2, if the foreign money services business also finally receives or is to finally receive the electronic funds transfer;",
        amounts=THRESHOLD, def_links=[D_FMSB, D_CENTRE] + PERSON_ENTITY + [D_INIT, D_FINAL, D_IEFT, D_EFT],
    ),
    R(
        "PCMLTFR-33-1E", "33(1)(e)", "33", "duty", "a foreign money services business",
        "Report to the Centre the final receipt of a qualifying international electronic funds transfer with Schedule 3 information when the foreign business also initiated it and the beneficiary is in Canada. Schedule 3 is not encoded.",
        conditions=[
            "the business finally receives the international electronic funds transfer",
            "the transfer is $10,000 or more in a single transaction",
            "the business also initiated the transfer and the beneficiary is in Canada",
            "the report includes the information set out in Schedule 3",
        ],
        quote="the final receipt of an international electronic funds transfer of $10,000 or more in a single transaction, together with the information set out in Schedule 3, if the foreign money services business also initiated the electronic funds transfer and the beneficiary is in Canada; and",
        amounts=THRESHOLD, def_links=[D_FMSB, D_CENTRE, D_FINAL, D_INIT, D_IEFT, D_EFT],
    ),
    R(
        "PCMLTFR-33-1F", "33(1)(f)", "33", "duty", "a foreign money services business",
        "Report receipt from a person or entity in Canada of at least $10,000 in virtual currency in a single transaction to the Centre with Schedule 4 information. Schedule 4 is not encoded.",
        conditions=[
            "the amount received is $10,000 or more in virtual currency",
            "the receipt is from a person or entity in Canada in a single transaction",
            "the report includes the information set out in Schedule 4",
        ],
        quote="the receipt from a person or entity in Canada of an amount of $10,000 or more in virtual currency in a single transaction, together with the information set out in Schedule 4.",
        amounts=THRESHOLD, def_links=FOREIGN_VC,
    ),
    R(
        "PCMLTFR-33-2", "33(2)", "33", "exemption", "a foreign money services business",
        "The paragraph 33(1)(a) cash report is not required when the amount comes from a financial entity or public body or from a person acting on behalf of such a client.",
        conditions=[
            "the amount is received from a financial entity or public body, or from a person acting on behalf of a client that is a financial entity or public body",
        ],
        overrides=[E(
            "exception", "33(1)(a)",
            "is not required to report the transaction and information under paragraph (1)(a)",
            "The exemption targets the encoded foreign cash receipt report.",
        )],
        quote="A foreign money services business is not required to report the transaction and information under paragraph (1)(a) if the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        def_links=[D_FMSB] + SOURCE_EXCLUSION + [D_PERSON],
    ),
    R(
        "PCMLTFR-34", "34", "34", "duty", "a foreign money services business",
        "Keep a large cash transaction record for each amount of at least $10,000 in cash received from a person or entity in Canada in a single transaction, subject to the stated source exclusion and the section 35.1 transport exemptions.",
        conditions=[
            "the amount is $10,000 or more in cash",
            "the business receives it from a person or entity in Canada in a single transaction",
            "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client",
        ],
        overrides=[source_exception()],
        quote="A foreign money services business shall keep a large cash transaction record in respect of every amount of $10,000 or more in cash that they receive from a person or entity in Canada in a single transaction, unless the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        amounts=CASH_THRESHOLD,
        def_links=[D_FMSB, D_LCASH, D_CASH] + PERSON_ENTITY + SOURCE_EXCLUSION,
    ),
    R(
        "PCMLTFR-35", "35", "35", "duty", "a foreign money services business",
        "Keep a large virtual currency transaction record for each amount of at least $10,000 in virtual currency received from a person or entity in Canada in a single transaction, subject to the stated source exclusion and the section 35.1 transport exemptions.",
        conditions=[
            "the amount is $10,000 or more in virtual currency",
            "the business receives it from a person or entity in Canada in a single transaction",
            "the amount is not received from a financial entity or public body or from a person acting on behalf of such a client",
        ],
        overrides=[source_exception()],
        quote="A foreign money services business shall keep a large virtual currency transaction record in respect of every amount of $10,000 or more in virtual currency that they receive from a person or entity in Canada in a single transaction, unless the amount is received from a financial entity or public body or from a person who is acting on behalf of a client that is a financial entity or public body.",
        amounts=VC_THRESHOLD,
        def_links=[D_FMSB, D_LVC, D_VC] + PERSON_ENTITY + SOURCE_EXCLUSION,
    ),
    transport_rule(
        "PCMLTFR-35.1-A", "a", True,
        [
            "the cash or virtual currency is received only for transport to or from a person or entity referred to in section 5 of the Act",
            "the transport is carried out at the request of such a person or entity",
            "the amount is not declared to the foreign money services business and the business cannot readily determine it",
        ],
        "to or from a person or entity referred to in section 5 of the Act, if the transport is carried out at the request of such a person or entity and the cash or virtual currency is of an amount that is not declared to the foreign money services business and that they cannot readily determine;",
    ),
    transport_rule(
        "PCMLTFR-35.1-B", "b", True,
        ["the cash or virtual currency is received only for transport between the Bank of Canada and a person or entity in Canada"],
        "between the Bank of Canada and a person or entity in Canada; or",
    ),
    transport_rule(
        "PCMLTFR-35.1-C", "c", True,
        [
            "the cash or virtual currency is received only for transport between two places of business of the same person or entity",
            "that person or entity is referred to in section 5 of the Act and requests the transport",
        ],
        "between two places of business of the same person or entity, if that person or entity is referred to in section 5 of the Act and the transport is carried out at their request.",
    ),
]

EXPECTED_OPERATIVE = {
    "29.1",
    "30(1)(a)", "30(1)(b)", "30(1)(c)", "30(1)(d)", "30(1)(e)", "30(1)(f)", "30(2)",
    "31", "32", "32.1(a)", "32.1(b)", "32.1(c)",
    "33(1)(a)", "33(1)(b)", "33(1)(c)", "33(1)(d)", "33(1)(e)", "33(1)(f)", "33(2)",
    "34", "35", "35.1(a)", "35.1(b)", "35.1(c)",
}
EXPECTED_DEFINITIONS = {
    D_ACT, D_CASH, D_CENTRE, D_CLIENT, D_CPS, D_EFT, D_ENTITY,
    D_FINAL, D_FIN_ENTITY, D_FMSB, D_INIT, D_IEFT, D_LCASH, D_LVC,
    D_MSB, D_PERSON, D_PRESCRIBED, D_PUBLIC, D_VC,
}

COMBOS = []
for prefix, foreign in (("PCMLTFR-32.1", False), ("PCMLTFR-35.1", True)):
    report_section = "33" if foreign else "30"
    cash_record = "34" if foreign else "31"
    vc_record = "35" if foreign else "32"
    for paragraph in ("A", "B", "C"):
        for target in (
            f"{report_section}(1)(a)", f"{report_section}(1)(f)",
            cash_record, vc_record,
        ):
            COMBOS.append((f"{prefix}-{paragraph}", target, "exception"))
COMBOS.extend([
    ("PCMLTFR-30-2", "30(1)(a)", "exception"),
    ("PCMLTFR-33-2", "33(1)(a)", "exception"),
    ("PCMLTFR-31", "receipt from a financial entity or public body or from a person acting for such a client", "exception"),
    ("PCMLTFR-32", "receipt from a financial entity or public body or from a person acting for such a client", "exception"),
    ("PCMLTFR-34", "receipt from a financial entity or public body or from a person acting for such a client", "exception"),
    ("PCMLTFR-35", "receipt from a financial entity or public body or from a person acting for such a client", "exception"),
])


def strip_tags(value):
    value = re.sub(r"<[^>]+>", " ", value)
    value = html.unescape(value)
    return re.sub(r"\s+", " ", value).strip()


def section_texts(path):
    """Return first body section text per label, without notes."""
    with open(path, encoding="utf-8") as source:
        xml = source.read()
    out = {}
    for match in re.finditer(r"<Section [^>]*>(.*?)</Section>", xml, re.S):
        body = match.group(1)
        label_match = re.search(r"<Label>([^<]+)</Label>", body)
        if not label_match:
            continue
        body = re.sub(r"<MarginalNote\b.*?</MarginalNote>", " ", body, flags=re.S)
        body = re.sub(r"<HistoricalNote\b.*?</HistoricalNote>", " ", body, flags=re.S)
        label = label_match.group(1).strip()
        if label not in out:
            out[label] = strip_tags(body)
    return out


def lean_str(value):
    return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_name(rid):
    return "rule_" + rid.replace(".", "_d").replace("-", "_")


def render(rules, labels, definition_ids, path):
    lines = [
        f"-- Generated by tools/rules_{BLOCK}.py from its encoded rule data. Do not edit by hand.",
        "-- PCMLTFR SOR/2002-184 sections 29.1 to 35.1 in block A,",
        "-- with directly used regulation and Act definitions.",
        "import CaLaw.Rules",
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
        f"def definitionIds : List String := [{', '.join(lean_str(x) for x in definition_ids)}]",
        "",
    ]
    names = []
    for rule in rules:
        name = lean_name(rule["id"])
        names.append(name)
        lines.extend([
            f"def {name} : Rule :=",
            f"  {{ id := {lean_str(rule['id'])},",
            f"    provision := {lean_str(rule['provision'])},",
            f"    sectionLabel := {lean_str(rule['section'])},",
            f"    kind := .{rule['kind']},",
            f"    actor := {lean_str(rule['actor'])},",
            f"    statement := {lean_str(rule['statement'])},",
            f"    conditions := [{', '.join(lean_str(x) for x in rule['conditions'])}],",
        ])
        if rule["overrides"]:
            lines.append("    overrides := [")
            for edge in rule["overrides"]:
                lines.append(
                    f"      {{ kind := .{edge['kind']}, target := {lean_str(edge['target'])}, "
                    f"targetEncoded := {'true' if edge['targetEncoded'] else 'false'}, "
                    f"words := {lean_str(edge['words'])}, note := {lean_str(edge['note'])} }},"
                )
            lines.append("    ],")
        else:
            lines.append("    overrides := [],")
        lines.append(f"    quote := {lean_str(rule['quote'])},")
        lines.append("    formula := none,")
        amounts = ", ".join(
            f"({lean_str(name)}, ⟨{num}, {den}⟩)"
            for name, num, den in rule["amounts"]
        )
        lines.append(f"    amounts := [{amounts}],")
        lines.append(
            f"    defLinks := [{', '.join(lean_str(x) for x in rule['defLinks'])}] }}"
        )
        lines.append("")
    lines.append(f"def rules : List Rule := [{', '.join(names)}]")
    lines.extend([
        "",
        "theorem ids_unique : idsUnique rules = true := by decide",
        "theorem sections_exist : sectionsExist sectionLabels rules = true := by decide",
        "theorem provisions_match_sections : provisionsMatchSections rules = true := by decide",
        "theorem quotes_present : quotesPresent rules = true := by decide",
        "theorem overrides_resolve : overridesResolve rules = true := by decide",
        "theorem def_links_resolve : defLinksResolve definitionIds rules = true := by decide",
        "",
    ])
    for index, (rid, target, kind) in enumerate(COMBOS, 1):
        lines.append(
            f"theorem combo_{index} : edgeExists rules {lean_str(rid)} "
            f"{lean_str(target)} .{kind} = true := by decide"
        )
    lines.extend([
        "",
        "theorem golden_large_cash_kind : rule_PCMLTFR_31.kind = .duty := by decide",
        "theorem golden_large_cash_threshold : rule_PCMLTFR_31.amounts.contains (\"large cash threshold in dollars\", ⟨10000, 1⟩) = true := by decide",
        "theorem golden_large_virtual_kind : rule_PCMLTFR_32.kind = .duty := by decide",
        "theorem golden_large_virtual_threshold : rule_PCMLTFR_32.amounts.contains (\"large virtual currency threshold in dollars\", ⟨10000, 1⟩) = true := by decide",
        "theorem golden_dual_initiation_final_receipt : (rule_PCMLTFR_30_1D.kind == .duty) && (rule_PCMLTFR_30_1E.kind == .duty) = true := by decide",
        "theorem golden_eft_kind : rule_PCMLTFR_D_EFT.kind = .definition := by decide",
        "theorem golden_eft_treasury_exclusion : rule_PCMLTFR_D_EFT.conditions.contains \"paragraph (f) excludes a transmission that is initiated or finally received by a person or entity referred to in paragraphs 5(a) to (h.1) of the Act for the purpose of internal treasury management, including the management of their financial assets and liabilities, if one of the parties to the transaction is a subsidiary of the other or if they are subsidiaries of the same corporation\" = true := by decide",
        "",
        f"end {NAMESPACE}",
        "",
    ])
    with open(path, "w", encoding="utf-8") as output:
        output.write("\n".join(lines))


def main():
    with open(CACHE, encoding="utf-8") as source:
        cache = json.load(source)
    reg_inst = {inst["chapter"]: inst for inst in cache["en-regs"]}[REG_CHAPTER]
    act_inst = {inst["chapter"]: inst for inst in cache["en-acts"]}[ACT_CHAPTER]
    reg_labels = [s["label"] for s in reg_inst["sections"] if s["ctx"] == "body"]
    act_labels = [s["label"] for s in act_inst["sections"] if s["ctx"] == "body"]
    all_labels = sorted(set(reg_labels) | set(act_labels))
    texts = {"reg": section_texts(REG_XML), "act": section_texts(ACT_XML)}
    labels = {"reg": reg_labels, "act": act_labels}

    failures = []
    ids = [rule["id"] for rule in DATA]
    if len(ids) != len(set(ids)):
        failures.append("duplicate rule ids")
    names = [lean_name(rid) for rid in ids]
    if len(names) != len(set(names)):
        failures.append("duplicate Lean definition names")

    definition_ids = [rule["id"] for rule in DATA if rule["_definedTerm"]]
    if set(definition_ids) != EXPECTED_DEFINITIONS:
        failures.append("definition closure does not match the expected 19 terms")
    operative = {rule["provision"] for rule in DATA if not rule["_definedTerm"]}
    if operative != EXPECTED_OPERATIVE:
        failures.append(
            f"operative scope mismatch: missing {sorted(EXPECTED_OPERATIVE - operative)}, "
            f"unexpected {sorted(operative - EXPECTED_OPERATIVE)}"
        )
    if len(DATA) != 44:
        failures.append(f"expected 44 rules, found {len(DATA)}")

    provisions = {rule["provision"] for rule in DATA}
    output_rules = []
    for original in DATA:
        rule = dict(original)
        instrument = rule.pop("_instrument")
        rule.pop("_definedTerm")
        if rule["kind"] not in KINDS:
            failures.append(f"{rule['id']}: bad kind {rule['kind']}")
        if rule["section"] not in labels[instrument]:
            failures.append(
                f"{rule['id']}: section {rule['section']} not in {instrument} structural labels"
            )
        if not (
            rule["provision"] == rule["section"]
            or rule["provision"].startswith(rule["section"] + "(")
        ):
            failures.append(f"{rule['id']}: provision does not match its section")
        text = texts[instrument].get(rule["section"])
        if text is None:
            failures.append(f"{rule['id']}: no {instrument} XML section text")
            continue
        if not rule["quote"] or rule["quote"] not in text:
            failures.append(f"{rule['id']}: quote is not a verbatim operative substring")
        if rule["formula"] is not None:
            failures.append(f"{rule['id']}: unexpected formula")
        for edge in rule["overrides"]:
            if edge["kind"] not in OKINDS:
                failures.append(f"{rule['id']}: bad override kind {edge['kind']}")
            if not edge["words"] or edge["words"] not in text:
                failures.append(f"{rule['id']}: override words are not verbatim operative text")
            edge["targetEncoded"] = (
                edge["kind"] != "deeming" and edge["target"] in provisions
            )
        for link in rule["defLinks"]:
            if link not in definition_ids:
                failures.append(f"{rule['id']}: dangling defLink {link}")
        for amount in rule["amounts"]:
            if (
                len(amount) != 3 or not isinstance(amount[1], int)
                or not isinstance(amount[2], int) or amount[2] <= 0
            ):
                failures.append(f"{rule['id']}: bad amount {amount!r}")
        output_rules.append(rule)

    for rid, target, kind in COMBOS:
        if not any(
            rule["id"] == rid
            and any(
                edge["target"] == target and edge["kind"] == kind
                for edge in rule["overrides"]
            )
            for rule in output_rules
        ):
            failures.append(f"combo {rid} to {target} ({kind}) is missing")

    os.makedirs(os.path.dirname(SLICE), exist_ok=True)
    render(output_rules, all_labels, definition_ids, SLICE)
    with open(EXPORT, "w", encoding="utf-8") as output:
        json.dump(output_rules, output, indent=1, ensure_ascii=False)
        output.write("\n")

    edges = [edge for rule in output_rules for edge in rule["overrides"]]
    resolved = sum(1 for edge in edges if edge["targetEncoded"])
    print(
        f"{REG_CHAPTER} {BLOCK}: {len(output_rules)} rules, "
        f"{len(definition_ids)} defined terms, {len(edges)} override edges "
        f"({resolved} resolved inside the block, {len(edges) - resolved} marked unencoded), "
        f"{len(COMBOS)} combination theorems"
    )
    if failures:
        print(f"\n{len(failures)} CHECK FAILURES:")
        for failure in failures:
            print(" -", failure)
        sys.exit(1)
    print("all quote, override-words and section checks pass")


if __name__ == "__main__":
    main()

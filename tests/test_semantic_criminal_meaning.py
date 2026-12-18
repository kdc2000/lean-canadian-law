"""Keep the Criminal Code examples, bindings and encoded records in sync."""
import json
from pathlib import Path
import unittest

from tools.semantic_coverage import inventory


# This batch is fixed. Future rule contributions can add new blocks before
# their Meaning proofs are ready, without relaxing coverage of this batch.
BATCH = {
    "cc-custody-sentence-calculation",
    "cc-jury-indictment-preferral",
    "cc-parole-ineligibility-review-hearing",
    "cc-summary-conviction-commencement",
    "cc-conditional-sentence-conditions",
    "cc-appeals-commission-operations",
    "cc-arson-false-alarms",
    "cc-attendance-evidence-a",
    "cc-parole-ineligibility-review-application",
    "cc-alternative-measures-a",
    "cc-alternative-measures-b",
    "cc-animal-offences-orders",
    "cc-appeals-commission-establishment",
    "cc-appeals-indictable-powers",
    "cc-appeals-indictable-procedure",
    "cc-appeals-indictable-rights",
    "cc-appeals-miscarriages",
    "cc-appeals-supreme-court",
    "cc-assaults",
    "cc-attendance-evidence-b",
    "cc-attendance-evidence-c",
    "cc-attendance-process-a",
    "cc-attendance-process-b",
    "cc-authority-peace-officers",
    "cc-bodily-harm-threats",
    "cc-conditional-sentence-eligibility",
    "cc-conditional-sentence-modification-transfer",
    "cc-conditional-sentence-supervision-breach",
    "cc-conjugal-marriage",
    "cc-custody-administration",
    "cc-defamatory-libel",
    "cc-duties-negligence",
    "cc-extraordinary-remedies-entry",
    "cc-extraordinary-remedies-review",
    "cc-extraterritorial-jurisdiction",
    "cc-false-pretences",
    "cc-forgery-documents",
    "cc-foundations-general",
    "cc-hate-conversion-therapy",
    "cc-homicide-causation",
    "cc-kidnapping-trafficking-abduction",
    "cc-maid-suicide-organs",
    "cc-maritime-property-boundaries",
    "cc-mental-disorder-appeals",
    "cc-mental-disorder-assessment-orders",
    "cc-mental-disorder-definitions",
    "cc-mental-disorder-disposition-reviews",
    "cc-mental-disorder-disposition-terms",
    "cc-mental-disorder-enforcement",
    "cc-mental-disorder-fitness",
    "cc-mental-disorder-hearing-records",
    "cc-mental-disorder-high-risk-dual-status",
    "cc-mental-disorder-initial-hearings",
    "cc-mental-disorder-interprovincial-transfers",
    "cc-mental-disorder-publication-orders",
    "cc-mental-disorder-report-privilege",
    "cc-mental-disorder-stays",
    "cc-mental-disorder-treatment-orders",
    "cc-mental-disorder-verdicts-boards",
    "cc-mischief-general",
    "cc-murder-manslaughter",
    "cc-part-xi-protected-premises-recording",
    "cc-parties-defences",
    "cc-recognizances-default-enforcement",
    "cc-records-admissibility",
    "cc-records-production",
    "cc-remediation-agreements-approval",
    "cc-remediation-agreements-b",
    "cc-remote-attendance-a",
    "cc-sentencing-dispositions-discharge",
    "cc-sentencing-dispositions-fines",
    "cc-sentencing-dispositions-probation-administration",
    "cc-sentencing-dispositions-probation-conditions",
    "cc-sentencing-dispositions-restitution",
    "cc-sentencing-dispositions-surcharges",
    "cc-sentencing-principles",
    "cc-sentencing-procedure-commencement",
    "cc-sentencing-procedure-hearing",
    "cc-sentencing-procedure-impact-statements",
    "cc-sentencing-procedure-proof-orders",
    "cc-sexual-activity-evidence",
    "cc-sexual-commodification",
    "cc-sexual-offences",
    "cc-special-theft-rules",
    "cc-theft-devices-misappropriation",
    "cc-theft-robbery",
    "cc-undertakings-continuity",
    "pilot-cc",
}


class CriminalMeaning(unittest.TestCase):
    def test_all_criminal_blocks(self):
        targets = json.loads(Path("semantic/targets.json").read_text())
        blocks = {block: ids for block, (act, ids) in inventory().items()
                  if block in BATCH and act == "Criminal Code (C-46)"}
        self.assertEqual(set(blocks), BATCH)
        for block, ids in blocks.items():
            actual = {t["rule"] for t in targets.values()
                      if t["block"] == block and t["rule"] is not None}
            with self.subTest(block=block):
                self.assertSetEqual(ids, actual)

    def test_complete_blocks_and_boundary_cases(self):
        targets = json.loads(Path("semantic/targets.json").read_text())
        bindings = json.loads(Path("semantic/bindings.json").read_text())
        cases = {}
        for group in Path("tests/CriminalMeaningCases.lean").read_text().split("\n-- ")[1:]:
            key, *checks = group.strip().splitlines()
            self.assertNotIn(key, cases)
            cases[key] = checks
        seen = set()
        for binding in bindings:
            if (not binding["lean_module"].endswith("Meaning")
                    or targets[binding["semantic_id"]]["block"] not in BATCH):
                continue
            key = binding["semantic_id"]
            target = targets[key]
            record = (target["block"], target["rule"])
            self.assertNotIn(record, seen)
            seen.add(record)
            evaluator = binding["reference_representation"]["target"].removesuffix(" x = true")
            calls = cases.pop(key)
            self.assertEqual(len(calls), 2)
            for call, result in zip(calls, ("true", "false")):
                self.assertTrue(call.startswith("#guard " + evaluator + " "))
                self.assertTrue(call.endswith(" == " + result))
        self.assertFalse(cases)
        existing = {"pilot-cc", "cc-parties-defences", "cc-foundations-general",
                    "cc-extraterritorial-jurisdiction", "cc-homicide-causation"}
        expected = {(block, rule) for block, (act, rules) in inventory().items()
                    if block in BATCH and block not in existing
                    and block != "cc-extraordinary-remedies-entry" for rule in rules}
        self.assertSetEqual(seen, expected)

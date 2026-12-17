"""Regression checks for the seven blocks with explicit condition proofs."""
import json
from pathlib import Path
import unittest

from tools.semantic_coverage import inventory


BLOCKS = {
    "cc-homicide-causation",
    "cc-parties-defences",
    "cc-foundations-general",
    "cc-extraterritorial-jurisdiction",
    "pilot-cc",
    "oas-pension-eligibility-amount",
    "ita-cwb",
}


class GateInventory(unittest.TestCase):
    def test_no_omitted_or_reassigned_rule(self):
        rules = inventory()
        targets = json.loads(Path("semantic/targets.json").read_text())
        for block in BLOCKS:
            with self.subTest(block=block):
                expected = rules[block][1]
                actual = {t["rule"] for t in targets.values()
                          if t["block"] == block and t["rule"] is not None}
                self.assertEqual(actual, expected)

    def test_gate_cases_match_the_bound_evaluators(self):
        targets = json.loads(Path("semantic/targets.json").read_text())
        bindings = json.loads(Path("semantic/bindings.json").read_text())
        cases = {}
        for path in ("tests/FederalGateCases.lean", "tests/PilotGateCases.lean"):
            for group in Path(path).read_text().split("\n-- ")[1:]:
                rule, *checks = group.strip().splitlines()
                self.assertNotIn(rule, cases)
                cases[rule] = checks
        for binding in bindings:
            if not binding["lean_module"].endswith("Gates"):
                continue
            key = binding["semantic_id"]
            rule = targets[key]["rule"]
            with self.subTest(rule=rule):
                self.assertEqual(key, "calaw-" + rule.lower() + "-gate")
                reference = binding["reference_representation"]
                evaluator = reference["target"].removesuffix(" x = true")
                calls = cases.pop(rule)
                self.assertEqual(len(calls), 2)
                for call, result in zip(calls, ("true", "false")):
                    self.assertTrue(call.startswith("#guard " + evaluator + " "))
                    self.assertTrue(call.endswith(" == " + result))
        self.assertFalse(cases)

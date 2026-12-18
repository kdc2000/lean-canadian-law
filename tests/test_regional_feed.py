import unittest
from tools.regional_feed import snapshot
from tools.regional_merges import artifact, Registry


class PublicGates(unittest.TestCase):
    def test_reservations_and_prerequisites(self):
        key = "on-esa-20-2"
        issue = dict(number=42, title="Claim: "+key,
                     user=dict(id=8, login="reader", avatar_url="avatar"))
        gates = snapshot([issue])
        self.assertEqual(gates[key]["work"]["name"], "reader")
        self.assertEqual(gates[key]["path"], "OnLaw/ESA20Rules.lean")
        self.assertIsNone(gates["tor-813-12f"]["next"])
        self.assertIn("nbc-part3-fire-protection", gates["tor-813-12f"]["blockers"])

    def test_central_review_only_where_no_repository_exists(self):
        key = "nbc-part3-fire-protection"
        gate = snapshot([])[key]
        self.assertEqual(gate["repo"], "lean-canadian-law")
        files = [dict(filename=gate["path"],status="added",additions=1)]
        self.assertEqual(artifact(Registry(), gate["repo"], files),(key,"text"))
        self.assertIsNone(artifact(Registry(), "lean-toronto-law", files))
        files[0]["filename"] = "OnLaw/ESA20Rules.lean"
        self.assertIsNone(artifact(Registry(), gate["repo"], files))

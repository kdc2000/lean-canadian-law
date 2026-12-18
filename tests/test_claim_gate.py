import unittest
from unittest.mock import patch
from tools import claim_gate as gate

def issue(title,n=10,login="agent"):
    return dict(title=title,number=n,state="open",updated_at="2026-12-18",created_at="2026-12-18",user=dict(login=login))

class Gates(unittest.TestCase):
    def setUp(self):
        self.r=gate.Registry()
        self.r.reviews = {"on-esa-20-2":{"text":"a"*64},"tor-813-12f":{"text":"b"*64}}
        self.key="test-rules"
        for key in (self.key,"test-other","test-third"):
            self.r.blocks[key]=dict(status="unclaimed",act="Criminal Code (C-46)")

    def check(self,title,others=(),pulls=(),login="agent"):
        row=issue(title,login=login)
        return self.r.decide(row,[*others,row],pulls)

    def test_federal(self):
        b=self.r.blocks[self.key]
        b["dependsOn"]=["missing"]
        self.assertIn("missing",self.check("Claim: "+self.key))
        b["dependsOn"]=[]
        self.assertIsNone(self.check("Claim: "+self.key))
        self.assertIn("Rules",self.check("Lift: "+self.key))
        b["status"]="done"
        self.assertIsNotNone(self.check("Claim: "+self.key))
        self.assertIsNone(self.check("Lift: "+self.key))
        self.assertIn("Logic",self.check("Meaning: "+self.key))
        self.r.stages[self.key]="logic-lifted"
        self.assertIsNone(self.check("Meaning: "+self.key))
        self.assertIsNotNone(self.check("Lift: "+self.key))
        del self.r.stages[self.key]
        self.r.proofs[self.key]=dict(verified=1,encoded=2)
        self.assertIsNone(self.check("Meaning: "+self.key))
        self.r.proofs[self.key]["verified"]=2
        self.assertIn("complete",self.check("Meaning: "+self.key))

    def test_every_done_block(self):
        for b in self.r.blocks.values():
            if b["status"]=="done":
                self.assertTrue(self.r.federal(b["id"],"rules"))

    def test_provincial(self):
        self.assertIsNone(self.check("Claim: on-esa-20-2"))
        for key,t in self.r.catalog.items():
            if t.get("draft") or key=="on-esa-20-2":
                continue
            for level,prefix in zip(gate.LAYERS,["Text","Claim","Lift","Meaning"]):
                title=f"{prefix}: {key}"
                self.assertIsNone(self.check(title))
                self.r.reviews.setdefault(key,{})[level]="a"*64
                self.assertTrue(self.check(title))

    def test_city(self):
        self.assertIn("nbc",self.check("Claim: tor-813-12f"))
        self.assertIsNone(self.check("Text: nbc-part3-fire-protection"))
        self.assertTrue(self.check("Claim: nbc-part3-fire-protection"))
        for key in self.r.catalog["tor-813-12f"]["requires"]:
            self.r.reviews[key]={"text":"a"*64}
            if self.r.catalog[key]["review"]:
                self.assertIsNone(self.check("Review: "+key),key)
            self.r.reviews[key]={l:"b"*64 for l in gate.LAYERS}
        self.assertIsNone(self.check("Claim: tor-813-12f"))
        self.assertIn("independent",self.check("Review: tor-obc-part9-spatial-separation",login="RichardsonDX"))
        self.assertTrue(self.check("Claim: van-zoning-density"))

    def test_duplicate_and_pr(self):
        title="Claim: "+self.key
        self.assertIn("#1",self.check(title,[issue(title,1)]))
        pr=dict(title=title,head=dict(ref="work"),body="draft",user=dict(login="someone"),number=3)
        self.assertIn("PR #3",self.check(title,pulls=[pr]))
        pr["body"]="Closes #10"
        self.assertIsNone(self.check(title,[issue(title,1)],[pr]))

    def test_retarget_and_title_variants(self):
        title="Claim: "+self.key
        self.assertEqual(gate.parse(title+" (more details)"),gate.parse(title))
        prior=issue(title,20)
        self.assertIn("#20",self.r.decide(issue(title),[prior],[],new_target=True))
        self.assertIsNone(self.check("Claim: lean-yukon-law"))
        self.assertIsNone(self.check("Defect: "+self.key))
        self.assertTrue(self.check("Claim: pilot-cc (more details)"))

    def test_cap(self):
        keys=[self.key,"test-other","test-third"]
        self.r.blocks[keys[2]]["dependsOn"]=[]
        self.assertIn("Two active",self.check("Claim: "+keys[2],[issue("Claim: "+keys[0],1),issue("Claim: "+keys[1],2)]))

    @patch("tools.claim_gate.pages")
    @patch("tools.claim_gate.api")
    def test_event(self,api,pages):
        factory=patch("tools.claim_gate.Registry",return_value=self.r)
        factory.start()
        self.addCleanup(factory.stop)
        row=issue("Lift: "+self.key)
        api.return_value=row
        pages.side_effect=lambda name:[row] if name=="issues" else []
        gate.enforce(dict(action="edited",issue=row,changes={"body":{}}),True)
        api.assert_not_called()
        gate.enforce(dict(action="opened",issue=row))
        self.assertEqual(api.call_count,1)
        api.reset_mock()
        gate.enforce(dict(action="opened",issue=row),True)
        writes=[c.args for c in api.call_args_list if len(c.args)>1]
        self.assertEqual([w[0] for w in writes],["issues/10","issues/10/comments"])
        self.assertIn("state=closed",writes[0])
        api.reset_mock()
        api.side_effect=[row,dict(row,state="closed")]
        gate.enforce(dict(action="opened",issue=row),True)
        self.assertFalse(any(len(c.args)>1 for c in api.call_args_list))

if __name__=="__main__":
    unittest.main()

import base64
import copy
import json
import unittest
from unittest.mock import patch
from tools import regional_merges as m

ON="on-esa-20-2"
TOR="tor-813-12f"
OWNER=dict(login="owner",id=1,type="User")
REVIEWER=dict(login="reader",id=2,type="User")

def fixture(key,repo,layer,n,sha):
    full="richardsondx/"+repo
    path=f"{full}/pulls/{n}"
    prefix={"rules":"Claim","logic":"Lift","meaning":"Meaning","text":"Text"}[layer]
    pr=dict(number=n,merged=True,state="closed",draft=False,merged_at=f"2026-12-18T12:{n:02}:00Z",
            merge_commit_sha=sha,head={"sha":"f"*40},user=OWNER,changed_files=1,
            base=dict(ref="main",repo=dict(full_name=full,default_branch="main")),
            body=f"Regional claim: https://github.com/{m.CENTRAL}/issues/{n}")
    claim=dict(number=n,created_at="2026-12-17T00:00:00Z",state="open",user=OWNER,title=f"{prefix}: {key}")
    review=dict(id=n,submitted_at="2026-12-18T11:59:00Z",commit_id="f"*40,
                state="APPROVED",author_association="COLLABORATOR",user=REVIEWER)
    filename=m.PILOTS[key]+layer.title()+".lean" if key in m.PILOTS else f"contributions/{key}/{layer}.md"
    return {path:pr,path+"/files?per_page=100":[dict(filename=filename,status="added",additions=1)],
            path+"/reviews?per_page=100":[review],f"{m.CENTRAL}/issues/{n}":claim}

class Regional(unittest.TestCase):
    def setUp(self):
        self.r=m.Registry()
        self.r.reviews={key:{"text":"a"*64} for key in [ON,TOR]}
        self.repo=self.r.catalog[ON]["repo"]
        self.data=fixture(ON,self.repo,"rules",1,"b"*40)
        self.path="richardsondx/"+self.repo+"/pulls/1"

    def get(self,path,many=False):
        if "/pulls?" in path:
            return [self.data[self.path]] if path.startswith("richardsondx/"+self.repo+"/") else []
        return self.data[path]

    def test_invalid(self):
        for field,value in [("merged",False),("state","open"),("draft",True),("changed_files",2),("body","")]:
            with patch.dict(self.data[self.path],{field:value}):
                self.assertTrue(m.reconcile(self.r,self.repo,1,self.get)!="accepted")
        for field,value in [("user",OWNER),("commit_id","d"*40),("state","DISMISSED"),
                            ("author_association","NONE"),("submitted_at","2027-01-01")]:
            with patch.dict(self.data[self.path+"/reviews?per_page=100"][0],{field:value}):
                self.assertIn("independent",m.reconcile(self.r,self.repo,1,self.get))
        for field,value in [("title","Claim: "+TOR),("user",REVIEWER),("state","closed")]:
            with patch.dict(self.data[m.CENTRAL+"/issues/1"],{field:value}):
                self.assertEqual(m.reconcile(self.r,self.repo,1,self.get),"claim mismatch")
        with patch.dict(self.data[self.path]["base"],ref="fork"):
            self.assertNotEqual(m.reconcile(self.r,self.repo,1,self.get),"accepted")
        with patch.dict(self.data[self.path+"/files?per_page=100"][0],filename="README.md"):
            self.assertNotEqual(m.reconcile(self.r,self.repo,1,self.get),"accepted")
        self.assertEqual(list(self.r.reviews[ON]),["text"])

    def test_toronto(self):
        repo=self.r.catalog[TOR]["repo"]
        self.data=fixture(TOR,repo,"rules",2,"c"*40)
        self.assertIn("Prerequisite",m.reconcile(self.r,repo,2,self.get))
        for key in self.r.catalog[TOR]["requires"]:
            self.r.reviews[key]={layer:"d"*40 for layer in m.LAYERS}
        self.assertEqual(m.reconcile(self.r,repo,2,self.get),"accepted")
        self.assertIsNone(self.r.regional(TOR,"logic","another"))
        self.assertEqual(m.reconcile(self.r,repo,2,self.get),"already recorded")

    def test_write_and_conflict(self):
        before=copy.deepcopy(self.r.reviews)
        ledger=m.CENTRAL+"/contents/"+m.LEDGER+"?ref=main"
        self.data[ledger]=dict(sha="e"*40,content=base64.b64encode(json.dumps(before).encode()))
        writes=[]
        with patch.object(m,"Registry",return_value=self.r):
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            m.run(True,self.get,lambda path,payload:writes.append(payload))
            self.assertEqual(len(writes),1)
            saved=json.loads(base64.b64decode(writes[0]["content"]))
            self.assertEqual(saved[ON]["rules"],"b"*40)
            self.assertEqual(saved[TOR],before[TOR])
            self.r.reviews=before
            self.data[ledger]["content"]=writes[0]["content"]
            with self.assertRaises(RuntimeError):
                m.run(True,self.get,lambda *_:self.fail("overwrote another merge"))

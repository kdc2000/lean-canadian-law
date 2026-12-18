"""Use exact same-provision French anchors for the bilingual accounting pass."""
import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

root = ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot()
sections = {node.findtext("Label"): node for node in root.findall("Body/Section")}
rules = json.loads(Path("results/cc-jury-joinder-bench-warrants-rules.json").read_text())
edge_words = {
    ("CC-588", "deeming"): "pour les biens de la personne qui en a l’administration, le contrôle ou la garde",
    ("CC-589", "exception"): "sauf dans les cas suivants",
    ("CC-590-1", "exception"): "Un chef d’accusation n’est pas inadmissible du seul fait que",
    ("CC-593-1", "exception"): "même dans l’un ou l’autre des cas suivants",
    ("CC-598-1", "exception"): "ne sera jugée selon son premier choix que dans les cas suivants",
    ("CC-591-1", "subjectTo"): "Sous réserve de l’article 589",
    ("CC-591-2", "deeming"): "chaque chef peut être traité comme un acte d’accusation distinct",
    ("CC-591-4.2", "exception"): "Sauf si le tribunal est convaincu que cela ne sert pas l’intérêt de la justice",
    ("CC-591-5", "deeming"): "comme s’ils étaient contenus dans un acte d’accusation distinct",
    ("CC-591-6", "deeming"): "comme s’ils étaient contenus dans un acte d’accusation distinct",
    ("CC-597-5", "deeming"): "le mandat est réputé avoir été exécuté",
    ("CC-598-1", "notwithstanding"): "Nonobstant toute autre disposition de la présente loi",
    ("CC-598-2", "deeming"): "est réputé avoir choisi, en vertu des articles 536 ou 536.1",
    ("CC-598-2-REELECTION", "exception"): "les articles 561 ou 561.1 ne s’appliquant pas au prévenu",
}
for rule in rules:
    node = sections[rule["section"]]
    for label in re.findall(r"\(([\w.]+)\)", rule["provision"]):
        node = find_labelled(node, label)
        assert node is not None, rule["id"]
    direct = node.find("Text")
    assert direct is not None, rule["id"]
    rule["quote"] = " ".join("".join(direct.itertext()).split())
    node_text = " ".join("".join(node.itertext()).split())
    assert rule["quote"] in node_text, rule["id"]
    for override in rule["overrides"]:
        anchor = edge_words[(rule["id"], override["kind"])]
        assert anchor in node_text, (rule["id"], anchor)
        override["words"] = anchor
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

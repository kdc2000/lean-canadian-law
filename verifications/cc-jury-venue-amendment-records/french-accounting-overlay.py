"""Use official same-provision French anchors in the accounting copy."""
import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

root = ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot()
sections = {node.findtext("Label"): node for node in root.findall("Body/Section")}
rules = json.loads(Path("results/cc-jury-venue-amendment-records-rules.json").read_text())
edge_words = {
    ("CC-601-1", "exception"): "par la suite, seulement sur permission du tribunal",
    ("CC-601-2", "subjectTo"): "Sous réserve des autres dispositions du présent article",
    ("CC-601-2-b-ii", "deeming"): "tel qu’il l’aurait été, s’il avait été modifié en conformité avec tout détail",
    ("CC-601-3", "subjectTo"): "Sous réserve des autres dispositions du présent article",
    ("CC-601-4.1", "exception"): "Une divergence entre l’acte d’accusation ou l’un de ses chefs et la preuve recueillie importe peu",
    ("CC-601-7-CONTINUATION", "deeming"): "comme si l’acte d’accusation ou le chef d’accusation avait été originairement présenté",
    ("CC-601-8-IMMATERIAL", "exception"): "mais il est indifférent qu’elle le soit ou non",
    ("CC-601-9", "exception"): "ne l’autorise pas à ajouter aux actes manifestes",
    ("CC-603-POSTPONEMENT", "exception"): "à moins que le tribunal ne soit convaincu que le défaut de l’accusé",
    ("CC-605-1", "subjectTo"): "sous réserve des conditions estimées utiles",
}
quotes = {
    "CC-603-POSTPONEMENT": "le procès ne peut être remis pour permettre à l’accusé d’obtenir des copies",
}
for rule in rules:
    node = sections[rule["section"]]
    for label in re.findall(r"\(([\w.]+)\)", rule["provision"]):
        node = find_labelled(node, label)
        assert node is not None, rule["id"]
    direct = node.find("Text")
    assert direct is not None, rule["id"]
    node_text = " ".join("".join(node.itertext()).split())
    rule["quote"] = quotes.get(rule["id"], " ".join("".join(direct.itertext()).split()))
    assert rule["quote"] in node_text, rule["id"]
    for override in rule["overrides"]:
        anchor = edge_words[(rule["id"], override["kind"])]
        assert anchor in node_text, (rule["id"], anchor)
        override["words"] = anchor
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

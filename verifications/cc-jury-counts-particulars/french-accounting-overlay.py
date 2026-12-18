"""Select same-provision official French anchors for the bilingual review."""
import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

root = ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot()
sections = {node.findtext("Label"): node for node in root.findall("Body/Section")}
rules = json.loads(Path("results/cc-jury-counts-particulars-rules.json").read_text())
common_584 = "Aucun chef d’accusation pour la publication d’un libelle séditieux ou diffamatoire"
edge_words = {
    "CC-581-3-OTHER-DETAILS": "mais autrement l’absence ou insuffisance de détails ne vicie pas le chef d’accusation",
    "CC-581-6": "n’ont pas pour effet de restreindre ou limiter l’application du présent article",
    "CC-582": "Seules les personnes inculpées expressément dans l’acte d’accusation",
    "CC-583": "Aucun chef dans un acte d’accusation n’est insuffisant en raison de l’absence de détails",
    "CC-584-1-LIBEL": common_584,
    "CC-584-1-OBSCENE-WRITING": common_584,
    "CC-585": "n’est insuffisant du seul fait qu’il n’énonce pas",
    "CC-586": "n’est insuffisant du seul fait qu’il n’expose pas en détail",
    "CC-587-3-c": "comme si l’acte d’accusation avait été modifié de façon à devenir conforme au détail",
}
for rule in rules:
    node = sections[rule["section"]]
    for label in re.findall(r"\(([\w.]+)\)", rule["provision"]):
        node = find_labelled(node, label)
        assert node is not None, rule["id"]
    if rule["id"] == "CC-585":
        rule["quote"] = edge_words[rule["id"]]
    else:
        direct = node.find("Text")
        assert direct is not None, rule["id"]
        rule["quote"] = " ".join("".join(direct.itertext()).split())
    node_text = " ".join("".join(node.itertext()).split())
    assert rule["quote"] in node_text, rule["id"]
    for override in rule["overrides"]:
        anchor = edge_words[rule["id"]]
        assert anchor in node_text, (rule["id"], anchor)
        override["words"] = anchor
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

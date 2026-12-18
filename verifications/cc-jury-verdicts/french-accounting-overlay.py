"""Generate an accounting copy with French quotes from the same scoped provisions."""

import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

root = ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot()
sections = {node.findtext("Label"): node for node in root.findall("Body/Section")}
rules = json.loads(Path("results/cc-jury-verdicts-rules.json").read_text())
edge_words = {
    ("CC-662-1-a", "notwithstanding"): "bien que ne soit pas prouvée toute l’infraction imputée",
    ("CC-662-2", "forGreaterCertainty"): "Il demeure entendu que, sans préjudice de la portée générale du paragraphe (1)",
    ("CC-662-3-VERDICT", "subjectTo"): "Sous réserve du paragraphe (4)",
    ("CC-662-3-BAR", "subjectTo"): "Sous réserve du paragraphe (4)",
}
for rule in rules:
    node = sections[rule["section"]]
    for label in re.findall(r"\(([\w.]+)\)", rule["provision"]):
        node = find_labelled(node, label)
        assert node is not None, rule["id"]
    direct = node.find("Text")
    assert direct is not None, rule["id"]
    node_text = " ".join("".join(node.itertext()).split())
    rule["quote"] = " ".join("".join(direct.itertext()).split())
    assert rule["quote"] in node_text, rule["id"]
    for override in rule["overrides"]:
        anchor = edge_words[(rule["id"], override["kind"])]
        assert anchor in node_text, (rule["id"], anchor)
        override["words"] = anchor
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

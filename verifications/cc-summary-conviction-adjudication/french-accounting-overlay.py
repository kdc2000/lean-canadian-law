"""Mirror the rule records with their paired French anchors for accounting."""

import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

root = ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot()
sections = {node.findtext("Label"): node for node in root.findall(".//Body//Section")}
rules = json.loads(Path("results/cc-summary-conviction-adjudication-rules.json").read_text())
for rule in rules:
    node = sections[rule["section"]]
    for label in re.findall(r"\(([^()]+)\)", rule["provision"]):
        node = find_labelled(node, label)
        if node is None:
            raise ValueError(f"No paired French provision for {rule['id']}")
    rule["quote"] = " ".join("".join(node.find("Text").itertext()).split())
    for edge in rule["overrides"]:
        edge["words"] = "sont censés faire partie de l’amende ou de la somme d’argent déclarée payable"
        if edge["words"] not in rule["quote"]:
            raise ValueError(f"No paired French override words for {rule['id']}")
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

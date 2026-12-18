"""Select same-provision French source anchors for an independent accounting run."""
import json
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

sys.path.insert(0, "tools")
from accounting import find_labelled

source = {section.findtext("Label"): section for section in
          ElementTree.parse("src-data/laws-lois-xml/fra/lois/C-46.xml").getroot().findall("Body/Section")}
rules = json.loads(Path("results/cc-jury-indictment-preferral-rules.json").read_text())
edge_words = {
    "CC-574-1": "Sous réserve du paragraphe (3)",
    "CC-574-1.1": "sous réserve du paragraphe (3)",
    "CC-574-2": "comme si elle en était une pour laquelle l’accusé avait été renvoyé pour subir son procès",
    "CC-574-2-OTHER-PROVINCE": "Toutefois, s’il s’agit d’une infraction commise entièrement",
    "CC-574-3": "sans une ordonnance écrite de ce tribunal ou d’un juge de ce tribunal",
    "CC-576-1": "Sauf dans les cas prévus par la présente loi",
    "CC-577": "malgré l’article 574",
    "CC-579-1-EFFECT": "est annulée",
    "CC-579-2-LATE-NOTICE": "les procédures sont réputées n’avoir jamais été engagées",
    "CC-579.001-2-EFFECT": "est annulé",
    "CC-579.001-4": "les procédures sont réputées n’avoir jamais été engagées",
}
for item in rules:
    node = source[item["section"]]
    for label in re.findall(r"\(([\w.]+)\)", item["provision"]):
        node = find_labelled(node, label)
        assert node is not None, item["id"]
    text = node.find("Text")
    assert text is not None, item["id"]
    quote = " ".join("".join(text.itertext()).split())
    item["quote"] = quote
    for edge in item["overrides"]:
        phrase = edge_words[item["id"]]
        assert phrase in quote, item["id"]
        edge["words"] = phrase
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False), encoding="utf-8")

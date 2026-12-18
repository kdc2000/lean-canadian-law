"""Create a French-anchored accounting input without editing the published export."""
import importlib.util
import json
from pathlib import Path
import sys

sys.path.insert(0, "tools")
spec = importlib.util.spec_from_file_location("fees", "tools/rules_cc-summary-appeal-law-fees.py")
fees = importlib.util.module_from_spec(spec)
spec.loader.exec_module(fees)
_, french = fees.load_sources()
translated_edges = {
    "Subject to subsection (1.1)": "Sous réserve du paragraphe (1.1)",
    "Notwithstanding subsection (2)": "Nonobstant le paragraphe (2)",
    "Subject to subsection (2)": "Sous réserve du paragraphe (2)",
}
rules = json.loads(fees.RULE_JSON.read_text())
for rule in rules:
    node = fees.provision_node(french, rule["provision"])
    rule["quote"] = " ".join("".join(node.find("Text").itertext()).split())
    for edge in rule["overrides"]:
        edge["words"] = translated_edges[edge["words"]]
Path(sys.argv[1]).write_text(json.dumps(rules, ensure_ascii=False))

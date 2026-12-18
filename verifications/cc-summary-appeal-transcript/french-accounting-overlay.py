"""Select quotations from the pinned French provisions for the accounting scan."""

import argparse
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools"))
from accounting import elem_text, load_sections
from comparators import packet_element_fr


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rules", type=Path, required=True)
    parser.add_argument("--xml", type=Path, required=True)
    parser.add_argument("--out", type=Path, required=True)
    args = parser.parse_args()
    rules = json.loads(args.rules.read_text())
    sections, parents = load_sections(str(args.xml), {rule["section"] for rule in rules})
    for rule in rules:
        node = packet_element_fr(sections[rule["section"]], parents, rule)
        direct_text = node.find("Text")
        if direct_text is None or not elem_text(direct_text):
            raise ValueError(f"Missing French text at {rule['provision']}")
        rule["quote"] = elem_text(direct_text)
    args.out.write_text(json.dumps(rules, ensure_ascii=False, indent=2) + "\n")


if __name__ == "__main__":
    main()

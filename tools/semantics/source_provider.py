#!/usr/bin/env python3
"""Canadian Law SourceProvider (consumer-side, Part II).

Reads the pinned Justice Canada laws-lois-xml snapshot that the
repo's own tools/fetch-source.sh produces. The snapshot revision is
pinned in semantica.toml; this provider refuses any other revision.
Spans are verbatim XML text (whitespace normalised, the repo's own
convention), never paraphrases. Original and normalised text are the
same string here because the XML text layer carries no markup inside
the spans we take; the sha256 is over the normalised span text.
"""
import hashlib, re, sys
from pathlib import Path
from functools import lru_cache
from lxml import etree

PINNED_REVISION = "855cdfc"

def _text(el):
    return re.sub(r"\s+", " ", "".join(el.itertext())).strip()

def snapshot_root(configured: str) -> Path:
    p = Path(configured).expanduser()
    if not (p / "eng").exists():
        raise SystemExit(f"source snapshot not found at {p}; run tools/fetch-source.sh")
    return p

def check_revision(root: Path) -> str:
    import subprocess
    out = subprocess.run(["git", "-C", str(root), "rev-parse", "--short=7", "HEAD"],
                         capture_output=True, text=True)
    rev = out.stdout.strip()
    if rev != PINNED_REVISION:
        raise SystemExit(f"snapshot revision {rev!r} != pinned {PINNED_REVISION!r}")
    return rev

@lru_cache(maxsize=8)
def _sections(path: Path, modified_ns: int):
    """Index each XML revision once per run, preserving the first label match."""
    tree = etree.parse(str(path))
    sections = {}
    for sec in tree.iter("{*}Section"):
        lab = sec.find("./{*}Label")
        if lab is not None:
            sections.setdefault(_text(lab), sec)
    if path.name == "C-46.xml":
        for schedule in tree.iter("{*}Schedule"):
            ref = schedule.findtext("./{*}ScheduleFormHeading/{*}OriginatingRef")
            if ref in {"(Section 762)", "(article 762)"}:
                if "XXV" in sections:
                    raise ValueError("ambiguous Part XXV schedule")
                sections["XXV"] = schedule
    return sections


def _section(root: Path, lang: str, act: str, label: str):
    sub = "eng/acts" if lang == "en" else "fra/lois"
    path = root / sub / f"{act}.xml"
    sec = _sections(path, path.stat().st_mtime_ns).get(label)
    if sec is None:
        raise SystemExit(f"section {label} not found in {act} ({lang})")
    return sec


def section_text(root: Path, lang: str, act: str, label: str) -> str:
    return _text(_section(root, lang, act, label))


def subsection_text(root: Path, lang: str, act: str, section: str, sub_label: str) -> str:
    for s in _section(root, lang, act, section).iter("{*}Subsection"):
        label = s.find("./{*}Label")
        if label is not None and _text(label) == sub_label:
            return _text(s)
    raise SystemExit(f"subsection {section}{sub_label} not found in {act} ({lang})")


def span(source_id: str, lang: str, text: str) -> dict:
    return {"source_id": source_id, "language": lang, "text": text,
            "sha256": hashlib.sha256(text.encode("utf-8")).hexdigest()}

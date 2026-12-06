#!/usr/bin/env python3
"""Regenerate corpus.json from the index table in corpus_latest.md.

Usage: python3 tools/build_corpus_json.py

The Markdown table is the source of truth. This script only parses it; it does
not enrich or infer beyond simple classification of the live-domain cell.
"""
from __future__ import annotations

import json
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "corpus_latest.md"
OUT = ROOT / "corpus.json"

ROW = re.compile(r"^\|\s*(\d{2})\s*\|")
BACKFILLED = {89, 90}
FORKS = {"dwarf", "tiny-rs-livive-net", "arm-js"}


def classify(live: str) -> tuple[str | None, str]:
    """Return (domain, kind) from the live-domain cell."""
    raw = live.strip()
    if raw in {"—", "-", ""} or raw.startswith("(") or raw.startswith("—"):
        return None, "none"
    kind = "cname"
    if "(Pages)" in raw:
        kind = "pages"
    first = raw.split(";")[0].strip()
    first = re.sub(r"\s*\(Pages\)\s*$", "", first).strip()
    if first.startswith("lok.livive.net/"):
        kind = "path"
    if "http" not in first and "/" not in first and "." not in first:
        return None, "none"
    return first, kind


def main() -> int:
    text = SOURCE.read_text(encoding="utf-8")
    repos = []
    for line in text.splitlines():
        if not ROW.match(line):
            continue
        parts = [p.strip() for p in line.strip().strip("|").split("|")]
        if len(parts) < 6:
            continue
        id_s, created, repo, live, stack, role = parts[:6]
        domain, kind = classify(live)
        repos.append(
            {
                "id": int(id_s),
                "created": created,
                "repository": repo,
                "live_raw": live,
                "live_domain": domain,
                "live_kind": kind,
                "stack": stack,
                "role": role.replace("**Updated 2026-12.**", "").strip(),
                "updated_2026_12": "Updated 2026-12" in role,
                "fork": repo in FORKS,
                "backfilled": int(id_s) in BACKFILLED,
            }
        )

    ids = [r["id"] for r in repos]
    missing = [n for n in range(1, 91) if n not in ids]
    if missing or len(repos) != 90:
        print(f"error: expected 90 contiguous rows, got {len(repos)}; missing={missing}", file=sys.stderr)
        return 1

    doc = {
        "schema": 1,
        "generated_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "source": "corpus_latest.md",
        "baseline": "corpus_nov_30.md",
        "delta": "corpus_dec_06.md",
        "counts": {
            "total": len(repos),
            "public_originals": sum(1 for r in repos if not r["fork"]),
            "forks": sum(1 for r in repos if r["fork"]),
            "updated_2026_12": sum(1 for r in repos if r["updated_2026_12"]),
            "with_live_domain": sum(1 for r in repos if r["live_domain"]),
            "backfilled": sum(1 for r in repos if r["backfilled"]),
        },
        "repositories": repos,
    }
    OUT.write_text(json.dumps(doc, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(f"wrote {OUT.relative_to(ROOT)} ({len(repos)} repos, {doc['counts']})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

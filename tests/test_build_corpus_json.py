import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

from build_corpus_json import classify  # noqa: E402


def test_classify_none_values() -> None:
    assert classify("—") == (None, "none")
    assert classify("-") == (None, "none")
    assert classify("") == (None, "none")
    assert classify("(none)") == (None, "none")


def test_classify_cname_and_pages() -> None:
    assert classify("tbb.livive.net") == ("tbb.livive.net", "cname")
    assert classify("example.github.io (Pages)") == ("example.github.io", "pages")
    assert classify("lok.livive.net/demo") == ("lok.livive.net/demo", "path")


def test_corpus_json_valid() -> None:
    corpus_path = ROOT / "corpus.json"
    data = json.loads(corpus_path.read_text(encoding="utf-8"))
    assert data["schema"] == 1
    assert data["counts"]["total"] == 90
    assert len(data["repositories"]) == 90

[![Livive](docs/assets/livive-banner.png)](https://www.livive.net/)

# tbb-livive-net

Research notes, session logs, and corpus indexing tools for the Livive ecosystem.

-----

Preface - https://youtu.be/aETEjjkEr7I?si=ez_KqpBMQgAkbxe8

Episode 3 - https://www.youtube.com/watch?v=2dCIE9GYVJk

-----

## Quickstart

```bash
uv sync
uv run pytest -v
uv run python tools/build_corpus_json.py
```

## Structure

- `corpus_latest.md` / `corpus.json` — Master index of 90 Livive repositories and metadata
- `tools/build_corpus_json.py` — Regenerates `corpus.json` from `corpus_latest.md`
- `config/default.toml` — Default corpus configuration
- `conduit/`, `gemini/`, `journal-1950/`, `journal-oo/`, `research/` — Session logs and research notes
- `docker/` — Containerized corpus builder (`Dockerfile` & `compose.yaml`)

-----

[![Mapped by AI-Atlas](https://getaiatlas.com/api/badge/jpeckenpaugh/tbb-livive-net)](https://getaiatlas.com/projects/jpeckenpaugh/tbb-livive-net)

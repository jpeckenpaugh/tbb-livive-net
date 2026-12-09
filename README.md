<p align="center">
  <a href="https://www.livive.net/">
    <img src="docs/assets/livive-banner.png" alt="Livive — interactive portfolio of games, AI/ML, vision, language, and dev tools" width="100%">
  </a>
</p>

# tbb-livive-net

Research notes, session logs, and corpus indexing tools for the Livive ecosystem.

[![CI](https://github.com/jpeckenpaugh/tbb-livive-net/actions/workflows/ci.yml/badge.svg)](https://github.com/jpeckenpaugh/tbb-livive-net/actions/workflows/ci.yml)

## What it is

- **Master repository index.** Maintains `corpus_latest.md` and `corpus.json` tracking 90 Livive repositories and their metadata.
- **Automated corpus builder.** `tools/build_corpus_json.py` parses the markdown index and regenerates `corpus.json` with classification and deployment metadata.
- **Session & research archive.** Preserves session logs (`conduit/`, `gemini/`, `journal-1950/`, `journal-oo/`, `research/`) and technical notes.
- **Containerized workflow.** Includes `docker/` configuration (`Dockerfile` and `compose.yaml`) for reproducible corpus builds.

## Quick start

```bash
uv sync
uv run pytest -v
uv run python tools/build_corpus_json.py
```

## Project layout

```
├── companion/               # Companion submodule
├── conduit/                 # Conduit session logs
├── config/                  # Default corpus configuration (default.toml)
├── docker/                  # Containerized corpus builder (Dockerfile & compose.yaml)
├── docs/assets/             # Livive banner asset
├── gemini/                  # Gemini session logs
├── grail-livive-net/        # Grail submodule
├── journal-1950/            # 1950 journal notes
├── journal-oo/              # OO journal notes
├── research/                # Research notes
├── tests/                   # Pytest suite for corpus builder
├── tools/                   # build_corpus_json.py
├── corpus_latest.md         # Master markdown index of Livive repositories
└── corpus.json              # Generated JSON corpus index
```

-----

[![Mapped by AI-Atlas](https://getaiatlas.com/api/badge/jpeckenpaugh/tbb-livive-net)](https://getaiatlas.com/projects/jpeckenpaugh/tbb-livive-net)

FROM python:3.12-slim

WORKDIR /app

COPY pyproject.toml uv.lock* .python-version ./
COPY tools/ ./tools/
COPY config/ ./config/
COPY corpus_latest.md corpus.json ./

CMD ["python3", "tools/build_corpus_json.py"]

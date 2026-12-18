# CMK Assistant

Retrieval-augmented Q&A over Turkish criminal procedure (CMK) texts: a Python API backend (`main.py`, `api/`, `core/`)
and a TypeScript mobile client (`mobile-app/`).

## Check

`bash scripts/check.sh` byte-compiles the backend and typechecks the mobile app. There are no tests yet.

## Things the code does not tell you

- `core/config.py` raises at import time unless `OPENROUTER_API_KEY`, `MODEL_NAME` and `OPENAI_API_KEY` are set,
  so even an import smoke test needs placeholder values for all three.
- `requirements.txt` is unpinned, and a fresh install of current releases does not import: `from langchain.prompts`
  fails (`core/rag_service.py`) and, with the langchain packages pinned below 1.0, `from fastapi.middleware.base`
  fails (`core/middleware.py`). Fix both before relying on a fresh install.
- `scripts/ingest.py` rebuilds the vector store from `data/*.pdf` and makes paid embedding calls. Run it only when
  PDFs in `data/` change, and only when asked. The chunking strategy is picked from the file name (statute vs guidebook).
- API keys stay on the backend; the mobile app only knows `EXPO_PUBLIC_API_URL`. On a physical device that URL must be
  the computer's LAN IP, not localhost.
- Prompts and answers are Turkish, and the prompt in `core/rag_service.py` requires a `[Belge Adı, Sayfa X]` citation
  for every claim. Keep that contract when changing retrieval metadata (`source`, `page`).

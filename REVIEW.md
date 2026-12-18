# Review rules

## Important (blocks merge)

- An API key, model key or `.env` value sent to or stored in the mobile app. Keys stay on the backend; the app only
  knows `EXPO_PUBLIC_API_URL`.
- A route that references a name it does not receive (for example `request` without a `Request` parameter); the
  broad `except Exception` turns it into a 500 instead of a crash, so it is easy to miss.
- A change to retrieved document metadata (`source`, `page`) or to the prompt in `core/rag_service.py` that breaks the
  `[Belge Adı, Sayfa X]` citation contract or lets the model answer from outside the given context.
- A change to `scripts/ingest.py` chunking that would split a statute article across chunks or drop page numbers.
- An import or API that only exists in a different major version of the unpinned dependencies in `requirements.txt`.
- New code paths that make paid API calls (embeddings, chat, transcription) without going through the cost tracker.
- Secrets, real client data or real case details in code, fixtures or logs.

Every behavior claim needs a file and line, and a short reason it fails.

## Nit

Style and naming are a Nit. Report five of those at most.

## Skip

Lockfiles, the PDFs in `data/`, `.expo/`, binary assets, and anything CI already checks (Python syntax, TypeScript types).

---
name: verify
description: Prove a change works, not only that it compiles. Use before calling a backend or mobile change done, or when asked to verify, check or demo a change.
---

# Verify a change

Run from the repo root of a fresh clone. No screen is needed.

1. Static gate: `bash scripts/check.sh`. It must end with `check.sh: all checks passed`.
2. Backend install: `uv venv -p 3.12 .venv && uv pip install -p .venv/bin/python -r requirements.txt`.
3. Backend import smoke, with placeholder keys so nothing real is called:
   `OPENROUTER_API_KEY=x MODEL_NAME=x OPENAI_API_KEY=x .venv/bin/python -c "import main"`.
   This currently fails on a fresh install (see CLAUDE.md), so the backend cannot be started yet. If your change
   touches the backend, fix the imports first and extend this skill with the start and request commands you ran,
   or say in your report that the backend could not be started.
4. Show the gate catches a broken change: add a file with a syntax error (for example `echo 'x = (' > api/_probe.py`),
   run `bash scripts/check.sh` and confirm it ends with `check.sh: FAILED: backend compile`, then delete the file.
5. Mobile change: `cd mobile-app && npm ci && npx tsc --noEmit`. Running it on a device needs a person.

Do not run `scripts/ingest.py` or send real questions unless the user asks: both make paid API calls.
Report what you ran and the output. If a step could not run, say which one and why.

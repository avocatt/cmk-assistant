#!/usr/bin/env bash
# Local and CI gate: every fast check this repo has. Runs from a fresh clone.
# Exits non-zero if any check fails and lists the failures at the end.
set -u
cd "$(dirname "$0")/.."

failed=()
run() {
  local name="$1"; shift
  echo "==> $name"
  if ! "$@"; then failed+=("$name"); fi
}

# Backend: syntax check only. A full import needs the unpinned requirements and API keys.
run "backend compile" python3 -m compileall -q main.py api core scripts

# Mobile app: TypeScript typecheck.
if [ ! -d mobile-app/node_modules ]; then
  (cd mobile-app && npm ci --no-audit --no-fund) || failed+=("mobile npm ci")
fi
run "mobile typecheck" bash -c 'cd mobile-app && npx tsc --noEmit'

echo
if [ ${#failed[@]} -eq 0 ]; then
  echo "check.sh: all checks passed"
  exit 0
fi
echo "check.sh: FAILED: ${failed[*]}"
exit 1

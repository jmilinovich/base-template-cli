#!/usr/bin/env bash
# Smoke test — runs the CLI and asserts it works end-to-end.
# Replace this with project-specific checks as the CLI gains commands.

set -euo pipefail

cd "$(dirname "$0")/.."

# 1. The bin entry point exists.
if [ ! -f "bin/__PROJECT_NAME__.ts" ]; then
  echo "FAIL: bin/__PROJECT_NAME__.ts missing"
  exit 1
fi

# 2. The CLI runs and emits valid JSON when invoked with --json.
#    Capture only stdout; node deprecation warnings go to stderr.
output=$(pnpm exec tsx bin/__PROJECT_NAME__.ts --json 2>/dev/null)
if ! printf '%s' "$output" | node -e "JSON.parse(require('fs').readFileSync(0, 'utf-8'))" 2>/dev/null; then
  echo "FAIL: --json output is not valid JSON"
  echo "Got: $output"
  exit 1
fi

echo "OK: smoke test passed"

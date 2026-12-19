#!/bin/bash
# Fast checks before a PR, from a fresh clone.
#
# Runs svelte-check and the package build (svelte-package + publint). There is
# no test suite in this repo: the demo is how you see a change, see
# .claude/skills/verify/SKILL.md.
set -uo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

if [ ! -d node_modules ]; then
  echo "Installing dependencies..."
  if ! pnpm install --frozen-lockfile; then
    echo "FAILED: pnpm install --frozen-lockfile"
    exit 1
  fi
fi

failed=()
run() {
  local name="$1"
  shift
  echo
  echo "== $name"
  if "$@"; then
    echo "ok: $name"
  else
    echo "FAILED: $name"
    failed+=("$name")
  fi
}

run "Types" pnpm check
run "Package (svelte-package + publint)" pnpm package

echo
if [ "${#failed[@]}" -gt 0 ]; then
  echo "Failed checks:"
  printf '  - %s\n' "${failed[@]}"
  exit 1
fi
echo "All checks passed."

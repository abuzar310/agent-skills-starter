#!/usr/bin/env bash
# Driver / smoke test for the ui-ux-design-pro CLI.
# Builds (installs deps) then drives all four commands and checks exit codes.
# Every command here was run in-container and verified working.
#
# Usage (from repo root):
#   bash .claude/skills/run-ui-ux-design-pro/smoke.sh
#   bash .claude/skills/run-ui-ux-design-pro/smoke.sh audit path/to/file.html
set -uo pipefail

# Resolve the skill's CLI dir relative to THIS script, so it works from anywhere.
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLI="$HERE/../ui-ux-design-pro/cli"
OUT="${TMPDIR:-/tmp}/ui-ux-smoke"
mkdir -p "$OUT"

if ! command -v bun >/dev/null 2>&1; then
  echo "FATAL: bun not found. Install from https://bun.sh (v1.3+ tested)."; exit 127
fi

cd "$CLI" || { echo "FATAL: CLI dir missing: $CLI"; exit 1; }

echo "==> [build] bun install"
bun install >/dev/null 2>&1 || { echo "FAIL: bun install"; exit 1; }

fail=0
run() { # label, then command args
  local label="$1"; shift
  echo "==> [$label] bun run index.ts $*"
  if bun run index.ts "$@" >"$OUT/$label.out" 2>&1; then
    echo "    ok  ($(wc -l <"$OUT/$label.out" | tr -d ' ') lines) -> $OUT/$label.out"
  else
    echo "    FAIL (exit $?) — see $OUT/$label.out"; fail=1
  fi
}

# Optional: audit a caller-supplied file, else self-audit the CLI entry.
AUDIT_TARGET="${1:-$CLI/index.ts}"

run search   search "glassmorphism card"
run icons    icons
run generate generate "Warm Premium Identity venue" --stack html --output "$OUT/system.md"
run audit    audit "$AUDIT_TARGET" --format text

echo
if [ "$fail" -eq 0 ]; then
  echo "ALL COMMANDS OK. Outputs in $OUT/"
  echo "Design system -> $OUT/system.md ($(wc -l <"$OUT/system.md" 2>/dev/null | tr -d ' ') lines)"
else
  echo "ONE OR MORE COMMANDS FAILED."; exit 1
fi

#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

MODE="${1:---all}"
ALLOWLIST_FILE="tool/file_budget_allowlist.txt"
FAILED=0

declare -A ALLOWLIST=()
if [[ -f "$ALLOWLIST_FILE" ]]; then
  while IFS= read -r line; do
    line="${line%%#*}"
    line="$(printf '%s' "$line" | xargs)"
    [[ -n "$line" ]] && ALLOWLIST["$line"]=1
  done < "$ALLOWLIST_FILE"
fi

FILES=()
if [[ "$MODE" == "--staged" ]]; then
  mapfile -t FILES < <(git diff --cached --name-only --diff-filter=ACM -- '*.dart')
else
  mapfile -t FILES < <(git ls-files --cached --others --exclude-standard -- '*.dart')
fi

for file in "${FILES[@]}"; do
  [[ -f "$file" ]] || continue

  case "$file" in
    lib/*) budget=500 ;;
    example/lib/*) budget=800 ;;
    test/*|example/test/*) budget=1200 ;;
    storybook/lib/*) budget=800 ;;
    storybook/test/*) budget=1200 ;;
    packages/*/lib/*) budget=500 ;;
    packages/*/test/*|packages/*/tool/*) budget=1200 ;;
    *) continue ;;
  esac

  lines="$(wc -l < "$file" | tr -d ' ')"
  if ((lines > budget)); then
    if [[ -n "${ALLOWLIST[$file]:-}" ]]; then
      echo "⚠ Legacy file over budget (allowlisted): $file ($lines > $budget lines)" >&2
    else
      echo "✗ File too large: $file ($lines lines, budget $budget). Split it into smaller modules." >&2
      FAILED=1
    fi
  fi
done

if ((FAILED)); then
  echo "File budget check failed. See DESIGN.md / AGENTS.md for modularity rules." >&2
  exit 1
fi

echo "✓ File budget check passed."

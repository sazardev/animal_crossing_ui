#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

git config core.hooksPath .githooks
chmod +x .githooks/pre-commit .githooks/pre-push tool/*.sh

echo "✓ Git hooks installed (core.hooksPath=.githooks)."
echo "  pre-commit: security scan, staged format check, analyze, file budgets"
echo "  pre-push:   full quality gate via tool/check.sh"

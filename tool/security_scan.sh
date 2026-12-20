#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

MODE="${1:---all}"
FILES=()
if [[ "$MODE" == "--staged" ]]; then
  mapfile -t FILES < <(git diff --cached --name-only --diff-filter=ACM)
else
  mapfile -t FILES < <(git ls-files --cached --others --exclude-standard)
fi

if ((${#FILES[@]} == 0)); then
  exit 0
fi

FAILED=0

is_allowed_env_file() {
  case "$1" in
    *.env.example|*.env.sample|*.env.template) return 0 ;;
    *) return 1 ;;
  esac
}

get_content() {
  local file="$1"
  if [[ "$MODE" == "--staged" ]]; then
    git show ":$file" 2>/dev/null || true
  else
    if [[ -f "$file" ]]; then cat "$file"; fi
  fi
}

BANNED_NAME_RE='(^|/)(\.env(\..*)?|\.secrets)(/|$)|\.(pem|key|p12|pfx)$|(^|/)(id_rsa|id_ed25519)(\.pub)?$'

PRIVATE_KEY_RE='-----BEGIN [A-Z0-9 ]*PRIVATE KEY-----'
AWS_KEY_RE='AKIA[0-9A-Z]{16}'
GITHUB_TOKEN_RE='(gh[pousr]_[A-Za-z0-9]{36,}|github_pat_[A-Za-z0-9_]{50,})'
SLACK_TOKEN_RE='xox[baprs]-[A-Za-z0-9-]{10,}'
OPENAI_KEY_RE='sk-(proj-)?[A-Za-z0-9_-]{20,}'
GOOGLE_API_KEY_RE='AIza[0-9A-Za-z_-]{35}'
STRIPE_KEY_RE='sk_live_[0-9a-zA-Z]{24,}'
GENERIC_SECRET_RE='(password|passwd|secret|api[_-]?key|access[_-]?token|auth[_-]?token)[[:space:]]*[:=][[:space:]]*["'"'][^"'"']{12,}["'"']'

PATTERNS=(
  "$PRIVATE_KEY_RE"
  "$AWS_KEY_RE"
  "$GITHUB_TOKEN_RE"
  "$SLACK_TOKEN_RE"
  "$OPENAI_KEY_RE"
  "$GOOGLE_API_KEY_RE"
  "$STRIPE_KEY_RE"
  "$GENERIC_SECRET_RE"
)

for file in "${FILES[@]}"; do
  if [[ "$file" =~ $BANNED_NAME_RE ]] && ! is_allowed_env_file "$file"; then
    echo "✗ Forbidden secret/credential file detected: $file" >&2
    FAILED=1
    continue
  fi

  case "$file" in
    *.png|*.jpg|*.jpeg|*.gif|*.webp|*.ico|*.ttf|*.otf|*.woff|*.woff2|*.pdf|*.lock|*.wav|*.mp3|*.ogg|*.flac|*.m4a) continue ;;
  esac

  content="$(get_content "$file")"
  [[ -z "$content" ]] && continue

  for pattern in "${PATTERNS[@]}"; do
    if matches="$(printf '%s\n' "$content" | grep -EnI -e "$pattern" || true)" && [[ -n "$matches" ]]; then
      echo "✗ Potential secret in $file:" >&2
      printf '%s\n' "$matches" | sed 's/^/    /' >&2
      FAILED=1
    fi
  done
done

if ((FAILED)); then
  echo "Security scan failed. Remove secrets or use environment variables / secret files outside git." >&2
  exit 1
fi

echo "✓ Security scan passed (${#FILES[@]} files checked)."

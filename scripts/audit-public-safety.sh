#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

patterns=(
  '/Users/[A-Za-z0-9._-]+'
  'criswork'
  'password'
  'api[_ -]?key'
  'token'
  'secret'
  'private[_ -]?key'
  'BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY'
  'n8n'
  'job-specific'
)

status=0
for pattern in "${patterns[@]}"; do
  echo "== $pattern =="
  if grep -RInE "$pattern" \
    --exclude-dir='.git' \
    --exclude-dir='__pycache__' \
    --exclude='*.pyc' \
    --exclude='audit-public-safety.sh' \
    .; then
    status=1
  else
    echo "no matches"
  fi
  echo
done

if [[ "$status" -eq 0 ]]; then
  echo "No obvious public-safety matches found. Still do a manual review before publishing."
else
  echo "Review matches above. Some may be expected documentation examples/placeholders."
fi

exit 0

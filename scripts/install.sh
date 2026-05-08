#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC_DIR="$ROOT_DIR/skills"
DEST_DIR="${AGENT_SKILLS_DIR:-$HOME/.agents/skills}"
DRY_RUN=0
FORCE=0

usage() {
  cat <<'USAGE'
Usage: scripts/install.sh [options]

Options:
  --dest <path>   Install destination. Default: $AGENT_SKILLS_DIR or ~/.agents/skills
  --dry-run       Print actions without writing
  --force         Overwrite existing skill directories
  -h, --help      Show this help

Template substitutions in installed copies:
  KNOWLEDGE_BASE_PATH -> {{KNOWLEDGE_BASE_PATH}}
  AI_SECRETS_DIR      -> {{AI_SECRETS_DIR}}
  SOPS_AGE_KEY_FILE   -> {{SOPS_AGE_KEY_FILE}}
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dest)
      DEST_DIR="${2:-}"
      [[ -n "$DEST_DIR" ]] || { echo "Missing value for --dest" >&2; exit 2; }
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

[[ -d "$SRC_DIR" ]] || { echo "Missing source directory: $SRC_DIR" >&2; exit 1; }

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] '
    printf '%q ' "$@"
    printf '\n'
  else
    "$@"
  fi
}

copy_skill() {
  local src="$1"
  local name
  name="$(basename "$src")"
  local dest="$DEST_DIR/$name"

  if [[ -e "$dest" && "$FORCE" -ne 1 ]]; then
    echo "skip existing: $name (use --force to overwrite)"
    return
  fi

  if [[ -e "$dest" && "$FORCE" -eq 1 ]]; then
    run rm -rf "$dest"
  fi

  run mkdir -p "$DEST_DIR"
  run cp -R "$src" "$dest"
  echo "installed: $name"
}

for skill_dir in "$SRC_DIR"/*; do
  [[ -d "$skill_dir" ]] || continue
  [[ -f "$skill_dir/SKILL.md" ]] || continue
  copy_skill "$skill_dir"
done

if [[ "$DRY_RUN" -eq 0 ]]; then
  export DEST_DIR
  python3 - <<'PY' 2>/dev/null || true
from pathlib import Path
import os

replacements = {
    "{{KNOWLEDGE_BASE_PATH}}": os.environ.get("KNOWLEDGE_BASE_PATH"),
    "{{AI_SECRETS_DIR}}": os.environ.get("AI_SECRETS_DIR"),
    "{{SOPS_AGE_KEY_FILE}}": os.environ.get("SOPS_AGE_KEY_FILE"),
}
replacements = {k: v for k, v in replacements.items() if v}
if not replacements:
    raise SystemExit

root = Path(os.environ["DEST_DIR"]).expanduser()
for path in root.rglob("*"):
    if not path.is_file() or path.suffix not in {".md", ".txt", ".py", ".sh", ".json", ".yaml", ".yml"}:
        continue
    text = path.read_text(errors="ignore")
    new = text
    for marker, value in replacements.items():
        new = new.replace(marker, value)
    if new != text:
        path.write_text(new)
PY
fi

echo "Done. Destination: $DEST_DIR"
if grep -R "{{[A-Z0-9_]*}}" "$DEST_DIR" >/dev/null 2>&1; then
  echo "Note: some template placeholders remain. Agents should ask for local values before using those sections."
fi

if [[ -f "$ROOT_DIR/external-skills.json" ]]; then
  echo "External skill references are listed in: $ROOT_DIR/external-skills.json"
  echo "They are not installed by this script; install them from upstream when needed."
fi

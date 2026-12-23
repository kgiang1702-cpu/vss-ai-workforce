#!/usr/bin/env bash
# VSS LABEL AI Operating System — 1-Click Installer & Rollback (macOS / Linux)
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_ROOT="$HOME/.vss-ai-workforce-backups"
VERSION="$(tr -d '[:space:]' < "$REPO_ROOT/VERSION")"

TARGETS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.cursor/skills"
)

if [[ "${1:-}" == "--rollback" ]]; then
  LATEST="$(ls -1 "$BACKUP_ROOT" 2>/dev/null | sort -r | head -n 1 || true)"
  if [[ -z "$LATEST" ]]; then
    echo "Khong tim thay ban sao luu nao trong $BACKUP_ROOT"
    exit 1
  fi
  echo "Dang Rollback tu: $BACKUP_ROOT/$LATEST"
  for t in "${TARGETS[@]}"; do
    key="$(basename "$(dirname "$t")")"
    if [[ -d "$BACKUP_ROOT/$LATEST/$key" ]]; then
      cp -R "$BACKUP_ROOT/$LATEST/$key/"* "$t/" 2>/dev/null || true
      echo "  [RESTORED] $t"
    fi
  done
  echo "ROLLBACK_SUCCESS"
  exit 0
fi

TS="$(date +%Y-%m-%d_%H-%M-%S)"
SESSION_BAK="$BACKUP_ROOT/$TS"
mkdir -p "$SESSION_BAK"

echo "=== VSS AI OPERATING SYSTEM INSTALLER (v$VERSION) ==="
for t in "${TARGETS[@]}"; do
  parent="$(dirname "$t")"
  if [[ -d "$parent" ]]; then
    mkdir -p "$t"
    key="$(basename "$parent")"
    mkdir -p "$SESSION_BAK/$key"
    for s in "$REPO_ROOT"/skills/* "$REPO_ROOT"/task-skills/*/*; do
      if [[ -f "$s/SKILL.md" ]]; then
        name="$(basename "$s")"
        if [[ -d "$t/$name" ]]; then
          cp -R "$t/$name" "$SESSION_BAK/$key/$name"
          rm -rf "$t/$name"
        fi
        cp -R "$s" "$t/$name"
        echo "  [INSTALLED] $t/$name"
      fi
    done
  fi
done

echo "Backup truoc khi cai dat: $SESSION_BAK"
echo "INSTALL_SUCCESS (v$VERSION)"

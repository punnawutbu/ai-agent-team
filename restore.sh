#!/usr/bin/env bash
# Install the AI agent team + skills on this machine.
# Usage:
#   ./restore.sh                 # agents + skills
#   ./restore.sh --with-claude   # also copy CLAUDE.example.md -> ~/.claude/CLAUDE.md
#
# Existing target files are backed up to <file>.bak-YYYYMMDD-HHMMSS before overwrite.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"
backup() { [ -e "$1" ] && cp -R "$1" "$1.bak-$TS" && echo "  backed up existing -> $1.bak-$TS" || true; }

echo "==> agents -> ~/.claude/agents/"
mkdir -p "$HOME/.claude/agents"
for f in "$SRC"/agents/*.md; do
  backup "$HOME/.claude/agents/$(basename "$f")"
  cp "$f" "$HOME/.claude/agents/"
done

echo "==> skills -> ~/.config/devshift-ai/skills/"
mkdir -p "$HOME/.config/devshift-ai/skills"
cp -R "$SRC"/skills/. "$HOME/.config/devshift-ai/skills/"

if [ "${1:-}" = "--with-claude" ]; then
  echo "==> CLAUDE.md -> ~/.claude/CLAUDE.md"
  mkdir -p "$HOME/.claude"
  backup "$HOME/.claude/CLAUDE.md"
  cp "$SRC/CLAUDE.example.md" "$HOME/.claude/CLAUDE.md"
else
  echo "==> CLAUDE.md skipped (pass --with-claude to install)"
fi

echo
echo "Done. Verify with:  ls ~/.claude/agents/"

#!/usr/bin/env bash
# Cài các skill trong repo này vào Claude Code.
#   ./install.sh            -> cài cho mọi project (~/.claude/skills)
#   ./install.sh <thư-mục>  -> cài vào <thư-mục>/.claude/skills
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/.claude/skills"
DEST="${1:-$HOME}/.claude/skills"
mkdir -p "$DEST"
for s in "$SRC"/*/; do
  name="$(basename "$s")"
  rm -rf "$DEST/$name"
  cp -R "$s" "$DEST/$name"
  echo "✓ $name"
done
echo "Đã cài vào $DEST"
echo "Understand Anything là plugin: trong Claude Code chạy"
echo "  /plugin marketplace add sethinh/claude-ux-ui-design-skills"
echo "  /plugin install understand-anything@sethinh-skills"

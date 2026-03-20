#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────
# kai-presentation skill installer
# Works on macOS, Linux, and Windows (Git Bash / MSYS2 / WSL)
# ──────────────────────────────────────────────────────────
set -e

SKILL_NAME="kai-presentation"

# Resolve ~/.claude/skills on any OS
if [ -n "$USERPROFILE" ] && [ -d "$USERPROFILE" ]; then
  # Windows (Git Bash / MSYS2) — USERPROFILE is set
  CLAUDE_DIR="$USERPROFILE/.claude"
else
  CLAUDE_DIR="$HOME/.claude"
fi

SKILLS_DIR="$CLAUDE_DIR/skills"
TARGET="$SKILLS_DIR/$SKILL_NAME"

# Find repo root (directory containing this script)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/$SKILL_NAME"

if [ ! -f "$SOURCE/SKILL.md" ]; then
  echo "Error: $SOURCE/SKILL.md not found."
  echo "Run this script from the repo root."
  exit 1
fi

# Create skills directory if needed
mkdir -p "$SKILLS_DIR"

# Remove previous install
if [ -d "$TARGET" ]; then
  echo "Removing previous install at $TARGET"
  rm -rf "$TARGET"
fi

# Copy skill
cp -r "$SOURCE" "$TARGET"

echo ""
echo "Installed $SKILL_NAME to $TARGET"
echo "Restart Claude Code to pick up the new skill."

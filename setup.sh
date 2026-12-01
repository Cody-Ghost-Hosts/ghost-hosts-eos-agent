#!/bin/sh
# Ghost Hosts EOS Agent — optional installer for Claude Code users.
#
# What it does, and nothing else:
#   1. Copies the skills in ./skills/ into ./.claude/skills/ (project install)
#      or, with --global, into ~/.claude/skills/ (all projects).
#   2. That's it. Your company data stays in ./data/ in this folder.
#      Work from this folder so the agent can find the .eos-agent marker.
#
# It makes no network calls, installs nothing, and never overwrites an
# existing skill folder without asking.
#
# Usage:
#   ./setup.sh            project install into ./.claude/skills/
#   ./setup.sh --global   install into ~/.claude/skills/

set -eu

SRC="$(cd "$(dirname "$0")" && pwd)/skills"

case "${1:-}" in
  --global) DEST="$HOME/.claude/skills" ;;
  "")       DEST="$(pwd)/.claude/skills" ;;
  *) echo "Usage: ./setup.sh [--global]" >&2; exit 2 ;;
esac

mkdir -p "$DEST"

for skill in "$SRC"/*/; do
  name="$(basename "$skill")"
  target="$DEST/$name"
  if [ -e "$target" ]; then
    printf "%s already exists in %s — overwrite? [y/N] " "$name" "$DEST"
    read -r answer
    case "$answer" in
      y|Y) rm -rf "$target" ;;
      *) echo "Skipped $name"; continue ;;
    esac
  fi
  cp -R "$skill" "$target"
  echo "Installed $name -> $target"
done

echo ""
echo "Done. Next: open Claude in this folder and say:"
echo "  \"Set up the EOS Agent for my company\""
echo "The agent will ask four short questions and seed your data files."

#!/usr/bin/env bash
# Copies every skill in this repo into a project's .claude/skills folder (or
# your user-level one), so they work as plain /name skills.
#
# From a clone:   ./install.sh [--global] [--force] [--target DIR]
# Without clone:  curl -fsSL https://raw.githubusercontent.com/ramondw2000/claude-skills/main/install.sh | bash -s -- [--global] [--force]
set -euo pipefail

dest="$PWD/.claude/skills"
force=0
while [ $# -gt 0 ]; do
  case "$1" in
    --global) dest="$HOME/.claude/skills" ;;
    --force) force=1 ;;
    --target) shift; dest="$1/.claude/skills" ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
  shift
done

here="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
src="$here/skills"
tmp=""
if [ ! -d "$src" ]; then
  tmp="$(mktemp -d)"
  curl -fsSL https://github.com/ramondw2000/claude-skills/archive/refs/heads/main.tar.gz | tar -xz -C "$tmp"
  src="$tmp/claude-skills-main/skills"
fi

mkdir -p "$dest"
installed=(); skipped=()
for dir in "$src"/*/; do
  name="$(basename "$dir")"
  [ -f "$dir/SKILL.md" ] || continue
  if [ -e "$dest/$name" ]; then
    if [ "$force" = 0 ]; then skipped+=("$name"); continue; fi
    rm -rf "$dest/$name"
  fi
  cp -R "$dir" "$dest/$name"
  installed+=("$name")
done
[ -n "$tmp" ] && rm -rf "$tmp"

echo "Skills folder: $dest"
[ ${#installed[@]} -gt 0 ] && echo "Installed: ${installed[*]}"
[ ${#skipped[@]} -gt 0 ] && echo "Skipped, already there (use --force to overwrite): ${skipped[*]}"
echo "Start a new Claude Code session to pick them up."

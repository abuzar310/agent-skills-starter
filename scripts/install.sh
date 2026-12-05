#!/usr/bin/env bash
# Install Agent Skills Starter into your Claude Code / Cursor skills folder.
# Usage:
#   bash scripts/install.sh                 # install every skill
#   bash scripts/install.sh video seo       # install only these categories
#   DEST=~/.claude/skills bash scripts/install.sh   # custom destination
set -euo pipefail
SRC="$(cd "$(dirname "$0")/../skills" && pwd)"
DEST="${DEST:-.claude/skills}"
mkdir -p "$DEST"
cats=("$@")
if [ ${#cats[@]} -eq 0 ]; then cats=($(ls "$SRC")); fi
count=0
for c in "${cats[@]}"; do
  if [ ! -d "$SRC/$c" ]; then echo "skip: no category '$c'"; continue; fi
  for skill in "$SRC/$c"/*/; do
    cp -R "$skill" "$DEST/" && count=$((count+1))
  done
done
echo "Installed $count skills into $DEST"
echo "Start a new agent session to load them."

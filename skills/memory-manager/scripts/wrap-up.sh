#!/usr/bin/env bash
# =============================================
# SESSION WRAP-UP — Save session, update index, archive log
# Usage: /wrap-up
# =============================================
MEMORY_DIR="$HOME/.claude/projects/C--Users-suhai-Downloads-New-folder-ahmed-palace-next/memory"
SESSIONS_DIR="$MEMORY_DIR/sessions"
RULES_DIR="$MEMORY_DIR/rules"
INDEX_FILE="$MEMORY_DIR/MEMORY.md"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
DATE=$(date '+%Y-%m-%d')
SESSION_FILE="$SESSIONS_DIR/$DATE.md"

echo ""
echo "═══════════════════════════════════════════"
echo "  📝 SESSION WRAP-UP"
echo "═══════════════════════════════════════════"
echo ""

# Check if session log exists
if [ -f "$SESSION_FILE" ]; then
  echo "  📋 Appending to existing session log: $SESSION_FILE"
  echo "" >> "$SESSION_FILE"
  echo "---" >> "$SESSION_FILE"
  echo "**Update:** $TIMESTAMP" >> "$SESSION_FILE"
else
  echo "  📋 Creating new session log for $DATE"
  echo "# Session Log — $DATE" > "$SESSION_FILE"
  echo "" >> "$SESSION_FILE"
  echo "**Start:** $TIMESTAMP" >> "$SESSION_FILE"
  echo "**Project:** $(basename $(pwd))" >> "$SESSION_FILE"
  echo "" >> "$SESSION_FILE"
  echo "## Summary" >> "$SESSION_FILE"
  echo "" >> "$SESSION_FILE"
fi

echo ""
echo "  💬 Describe what you did this session (press Enter to finish):"
echo ""

# Collect session notes
NOTES=""
while IFS= read -r line; do
  [ -z "$line" ] && break
  NOTES="$NOTES
- $line"
done

if [ -n "$NOTES" ]; then
  echo "$NOTES" >> "$SESSION_FILE"
fi

echo "**End:** $(date '+%Y-%m-%d %H:%M:%S')" >> "$SESSION_FILE"

# Update MEMORY.md index
echo ""
echo "  🔄 Updating memory index..."

# Update sessions section in MEMORY.md
if grep -q "<!-- SESSIONS_INDEX_START -->" "$INDEX_FILE"; then
  # Remove old sessions
  sed -i '/<!-- SESSIONS_INDEX_START -->/,/<!-- SESSIONS_INDEX_END -->/{//!d}' "$INDEX_FILE"
  # Insert new entries
  for f in $(ls -t "$SESSIONS_DIR"/*.md 2>/dev/null | head -10); do
    BASENAME=$(basename "$f" .md)
    SUMMARY=$(head -20 "$f" | grep -m1 "## Summary" -A 1 | tail -1)
    sed -i "/<!-- SESSIONS_INDEX_START -->/a| $BASENAME | ${SUMMARY:0:60} |" "$INDEX_FILE"
  done
fi

echo ""
echo "  ✅ Session saved! Next session will load this context."
echo "═══════════════════════════════════════════"
echo ""

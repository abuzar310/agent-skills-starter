---
name: memory-manager
description: >
  Zero-command memory system. Combines rule learning + session archiving automatically.
  Loads MEMORY.md + all rules at session start. Saves learnings inline as we go.
  No user commands needed — survives API crashes.
---

# Auto Memory — Zero Commands

**You don't need to type anything.** Memory management happens automatically:

## How It Works

1. **On session start** — loads `MEMORY.md` index + all `.claude/memory/rules/` files
2. **During session** — important learnings are written to memory files as they come up
3. **Survives crashes** — no wrap-up command needed. If the session dies, what's already written is saved permanently

## Memory Files

| Path | What |
|-----|------|
| `.claude/memory/MEMORY.md` | Master index — links everything |
| `.claude/memory/rules/*.md` | Individual rules (one per file) |
| `.claude/memory/sessions/YYYY-MM-DD.md` | Session logs |
| `.claude/memory/knowledge/concepts/*.md` | Knowledge base |

## What Gets Saved Automatically

- **Rules/conventions** I discover about the project
- **Architecture decisions** made during work
- **Project context** (dependencies, setup, gotchas)
- **Session summaries** at natural breakpoints

To read old sessions: just open `.claude/memory/sessions/<date>.md`

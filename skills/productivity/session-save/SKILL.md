---
name: session-save
description: "Save current session state to global memory. Run this before closing a session, after a milestone, or when API key loss is suspected. Lets you recover from any session later."
user-invocable: true
---

# Session Save

Saves the current session's full state so you can **recover after API key loss, /clear, or context loss**.

## Usage

```
/session-save
```

Or with a specific note:
```
/session-save working on the unfollow scheduler, fixed the rate-limit bug
```

## What I will do

When invoked, I will:

### 1. Capture project state
- Read current directory, git branch, uncommitted changes
- Check what's running (dev server, processes)
- Note the stack and framework

### 2. Capture what was done
- Summarize what was worked on this session
- Note key decisions and why
- List next steps / unfinished work

### 3. Save to global memory
Write a structured summary to `~/.claude/global-memory/sessions/summaries/` including:
- What was worked on
- Key decisions (with rationale)
- Files changed
- Git state
- Next steps / what's incomplete

### 4. Update the index
Update `MEMORY.md` so it's findable later.

## Recovery

When you start a new session after losing API key, just say:

> "recover from insta-follower-review"

Or to see all saved sessions:

> "list my sessions"

I'll read the latest summary and project memory and pick up exactly where you left off.

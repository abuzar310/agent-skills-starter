#!/usr/bin/env python3
"""
zap.py — lightweight token-saving command wrapper (Python port of the idea
behind github.com/bitan-del/zap). Runs a command and trims its output BEFORE it
reaches the AI: dedupes repeated lines, collapses blank runs, keeps only the
useful parts of test/git/ls output, and head/tail-truncates anything huge.

Usage:
    python zap.py <command> [args...]
    python zap.py git status
    python zap.py pytest -q
    python zap.py ls -la

Env:
    ZAP_MAX=80   # max lines to keep before head/tail truncation
"""
import sys, os, subprocess, re

MAX = int(os.environ.get("ZAP_MAX", "80"))

def dedupe(lines):
    """Collapse runs of identical lines into 'line  (xN)'."""
    out, i = [], 0
    while i < len(lines):
        j = i
        while j + 1 < len(lines) and lines[j + 1] == lines[i]:
            j += 1
        out.append(lines[i] + (f"  (x{j-i+1})" if j > i else ""))
        i = j + 1
    return out

def collapse_blanks(lines):
    out, blank = [], False
    for l in lines:
        if l.strip() == "":
            if blank:
                continue
            blank = True
        else:
            blank = False
        out.append(l)
    return out

def main():
    argv = sys.argv[1:]
    if not argv:
        print("usage: python zap.py <command> [args...]")
        return 1

    try:
        p = subprocess.run(argv, capture_output=True, text=True)
    except FileNotFoundError:
        print(f"[zap] command not found: {argv[0]}")
        return 127

    raw = p.stdout + (("\n" + p.stderr) if p.stderr.strip() else "")
    lines = raw.splitlines()
    orig = len(lines)

    lines = collapse_blanks(dedupe(lines))
    joined = " ".join(argv).lower()
    name = os.path.basename(argv[0]).lower()

    # --- command-aware filtering ---
    if "test" in joined or name in ("pytest", "jest", "vitest"):
        # keep only failures, warnings, and summary lines
        keep = [l for l in lines if re.search(
            r"(FAIL|PASS|✗|✓|error|Error|assert|passed|failed|warning|====|\bE\b|Traceback)", l)]
        if keep:
            lines = keep
    elif name in ("ls", "tree") or joined.startswith("find"):
        if len(lines) > 40:
            lines = lines[:40] + [f"... (+{len(lines)-40} more entries)"]
    elif name == "git" and "log" in joined:
        if len(lines) > 30:
            lines = lines[:30] + [f"... (+{len(lines)-30} more log lines)"]

    # --- generic head/tail truncation for anything still huge ---
    if len(lines) > MAX:
        head = lines[:MAX - 12]
        tail = lines[-12:]
        lines = head + [f"... [zap trimmed {orig-len(head)-len(tail)} lines] ..."] + tail

    if lines:
        print("\n".join(lines))
    print(f"[zap: {orig}->{len(lines)} lines | exit {p.returncode}]")
    return p.returncode

if __name__ == "__main__":
    sys.exit(main())

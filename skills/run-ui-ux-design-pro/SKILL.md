---
name: run-ui-ux-design-pro
description: >
  Build, launch, run, smoke-test, and drive the ui-ux-design-pro CLI (a Bun
  design-intelligence tool). Use when asked to run, start, build, or verify the
  ui-ux-design-pro skill, or to drive its commands: search design patterns,
  list/search icon libraries, generate a design system, or audit UI/HTML/CSS
  files for accessibility and craft issues.
---

# Run: ui-ux-design-pro

`ui-ux-design-pro` is a **Bun CLI**, not a web app or server — there is no window
and no port. It is driven from the command line. Entry point:
`.claude/skills/ui-ux-design-pro/cli/index.ts`, with four commands: `search`,
`icons`, `generate`, `audit`.

All paths below are relative to the **repo root**
(`C:\Users\suhai\Downloads\New folder\ahmedpaalce`).

> ⚠️ The unit's own `.claude/skills/ui-ux-design-pro/SKILL.md` tells you to run
> `python3 scripts/design_cli.py ...`. **That is wrong** — there is no `scripts/`
> directory and no Python entrypoint. The real, working entrypoint is the Bun CLI
> documented here. Ignore the Python instructions.

## Prerequisites

- **Bun 1.3+** (tested: 1.3.10). Check with `bun --version`. Install: https://bun.sh
- No `apt-get` packages needed — pure JS/TS, runs headless.

## Build

Install dependencies once (also done automatically by the driver):

```bash
cd ".claude/skills/ui-ux-design-pro/cli" && bun install
```

Expected: `19 packages installed`.

## Run — agent path (driver)

The driver builds then drives all four commands and checks every exit code.
Run it from the repo root:

```bash
bash .claude/skills/run-ui-ux-design-pro/smoke.sh
```

Audit a specific file by passing it as an argument:

```bash
bash .claude/skills/run-ui-ux-design-pro/smoke.sh index.html
```

Verified output ends with `ALL COMMANDS OK.` (exit 0). Command outputs are written
to `$TMPDIR/ui-ux-smoke/` (`search.out`, `icons.out`, `generate.out`, `audit.out`,
`system.md`).

## Run — individual commands

Run directly with Bun from the CLI dir (`cd .claude/skills/ui-ux-design-pro/cli`):

```bash
# 1. Search 1,875+ rows of design data (styles, colors, typography, UX rules)
bun run index.ts search "glassmorphism card"

# 2. List icon libraries (no arg). NOTE: an arg searches library NAMES, not icon
#    names — `icons "arrow"` returns nothing; `icons` lists all libraries.
bun run index.ts icons

# 3. Generate a full design system to a file (827 lines for this query)
bun run index.ts generate "Warm Premium Identity venue" --stack html --output system.md

# 4. Audit a UI file for accessibility/craft issues (text | json | markdown)
bun run index.ts audit ../../../../index.html --format text
bun run index.ts audit ../../../../index.html --format json   # for scripting
```

Global flags: `--version`, `--help`. Stacks for `generate --stack`: html, react,
nextjs, vue, nuxtjs, nuxt-ui, svelte, astro, angular, remix, solidjs, swiftui,
react-native, flutter, jetpack-compose, shadcn.

## Using it on THIS project (Ahmed Palace)

`audit` already runs against the real site and finds genuine issues, e.g.:

```
L288 [A008] Focus outline removed — WCAG 2.4.7 violation
     Fix: Use :focus-visible instead and provide a visible focus indicator
```

To improve the site's UI/UX, the design skill itself (`/ui-ux-design-pro`) is the
authoring guide; this run-skill is how you **build and verify** its CLI tooling.

## Gotchas (found by actually running it)

- **No Python, no `scripts/`.** The unit's SKILL.md references `python3
  scripts/design_cli.py` and a `scripts/` folder — neither exists. Only the Bun
  CLI is real. Do not try the Python path.
- **`icons <query>` matches library names, not icon names.** `icons "arrow"` →
  "No icon libraries found". Use bare `icons` to list, then `icons <library-name>`
  for details.
- **`generate` query wording strongly steers the result.** "banquet wedding venue"
  was classified into the **"Food"** domain and produced a generic grey primary
  (`#222222`). Put the design *direction* first (e.g. "Warm Premium Identity ...")
  and add stack/industry words deliberately to get a relevant palette.
- **`generate` prints only a one-line "saved to" message** when `--output` is set;
  the content goes to the file (~827 lines), not stdout. The driver counts file
  lines to confirm.
- **`audit` reports many INFO items** (e.g. "hardcoded color — use design tokens")
  on hand-written CSS; the counts (`N critical | N warnings | N info`) are the
  headline. `--format json` gives machine-readable findings.
- **Node engine string looks odd** — `bun run index.ts --version` prints
  `design-cli/2.1.0 win32-x64 node-v24.3.0`; that's Bun reporting a Node-compat
  version, harmless.

## Troubleshooting

| Symptom | Fix |
|---|---|
| `bun: command not found` | Install Bun 1.3+ (https://bun.sh); reopen shell. |
| `Cannot find module '@orama/orama'` etc. | `cd .claude/skills/ui-ux-design-pro/cli && bun install`. |
| `audit` prints nothing | Pass a real file path; a missing file yields an empty report, not an error. |
| Driver says a command FAILED | Read the named `.out` file in `$TMPDIR/ui-ux-smoke/` for the full stderr. |

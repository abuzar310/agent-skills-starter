# Contributing

Thanks for helping grow this library! PRs that add a skill, fix a description, or improve a workflow are all welcome.

## Add a skill

1. **Pick the category.** Put your skill in `skills/<category>/<your-skill-name>/`. Current categories:
   `video`, `motion-3d`, `design`, `image`, `writing`, `marketing`, `seo`, `agency`, `dev-tools`, `productivity`, `documents`, `security`.
   If nothing fits, propose a new category in your PR.

2. **Write `SKILL.md`** with YAML front-matter:

   ```markdown
   ---
   name: your-skill-name
   description: One tight sentence on WHAT it does and WHEN to use it. This is what triggers the skill.
   ---

   # Your Skill

   The workflow, the steps, the gotchas. Short and practical.
   ```

   - `name` must match the folder name (lowercase, hyphenated).
   - `description` is the single most important line — the agent reads it to decide when to load the skill. One or two sentences, concrete triggers.

3. **Keep it self-contained.** Put any helpers in `scripts/`, docs in `references/`, and files in `assets/` beside the `SKILL.md`.

4. **Keep it portable.** No machine-specific paths, no secrets, no API keys. Don't commit build junk (`.coverage`, `__pycache__`, `node_modules`).

## House style

- One skill = one job, done well.
- Descriptions trigger skills — make them specific. "When the user wants X, also use when they mention A, B, C."
- Match the format used across the repo; see any existing `SKILL.md` and [`catalogs/skills-by-category.md`](catalogs/skills-by-category.md).

## Before you open the PR

- Confirm your skill folder has a valid `SKILL.md` with `name` + `description`.
- Add your skill to the right category folder — the catalog is generated from the folders.
- One skill (or one tidy set) per PR keeps review easy.

## Security skills

`security/` holds offensive-security **methodology checklists** for authorised testing and research only. Don't add working exploits, malware, or anything built to target a specific live system.

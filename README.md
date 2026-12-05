<div align="center">

# 🧰 Agent Skills Starter

### The all-in-one Agent Skills library for Claude Code, Cursor & every AI coding agent

**647 ready-to-use skills** · 12 categories · one `git clone` away

[![Skills](https://img.shields.io/badge/skills-647-6E56CF?style=for-the-badge)](catalogs/skills-by-category.md)
[![Format](https://img.shields.io/badge/format-SKILL.md-2DA44E?style=for-the-badge)](https://agentskills.io)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-ready-D97757?style=for-the-badge)](https://claude.com/claude-code)
[![License](https://img.shields.io/badge/license-MIT-444?style=for-the-badge)](LICENSE)

[**Browse the catalog →**](catalogs/skills-by-category.md) · [Install](#-install-in-30-seconds) · [Categories](#-whats-inside) · [Contribute](#-contributing)

</div>

---

A skill is a folder with a `SKILL.md` that teaches your agent **how** to do one job well — the workflow, the gotchas, the tools. Drop them in and your agent just *knows* how to build a video, run an SEO audit, write a cold email, or wire up an MCP server.

This repo gathers **647 of them in one place**, sorted into categories, so you don't have to hunt across repos, Discord threads and random zips.

> ⭐ **If this saves you time, star the repo** — it helps others find it.

---

## ⚡ Install in 30 seconds

### Claude Code

```bash
git clone https://github.com/abuzar310/agent-skills-starter.git
mkdir -p .claude/skills
cp -R agent-skills-starter/skills/*/*/ .claude/skills/
```

Or grab **one category** (recommended — skills load lighter):

```bash
cp -R agent-skills-starter/skills/video/*/   .claude/skills/
cp -R agent-skills-starter/skills/seo/*/     .claude/skills/
```

Or **one skill**:

```bash
cp -R agent-skills-starter/skills/video/faceless-explainer .claude/skills/
```

### Cursor

```bash
git clone https://github.com/abuzar310/agent-skills-starter.git
# copy the skills you want into your Cursor/Claude skills folder:
cp -R agent-skills-starter/skills/*/*/ ~/.claude/skills/
```

### One-liner installer

```bash
# macOS / Linux
bash agent-skills-starter/scripts/install.sh            # all skills
bash agent-skills-starter/scripts/install.sh video seo  # only these categories
```
```powershell
# Windows
./agent-skills-starter/scripts/install.ps1 -Categories video,seo
```

Restart your agent (or start a new session) and the skills are live. Each one activates automatically when your request matches its description — or call it by name.

---

## 📦 What's inside

| Category | Count | What you get |
|---|---:|---|
| **🎬 Video & Motion Graphics** | 25 | Faceless explainers, promos, captions, talking-head overlays, and the full HyperFrames pipeline. |
| **✨ Animation & 3D** | 62 | GSAP, Three.js, Remotion, Lottie, and code-only cinematic 3D. |
| **🎨 Design & UI** | 30 | Design systems, taste, UI polish, brand kits. |
| **🖼️ Image Generation** | 5 | Generate and optimise marketing images and OG graphics. |
| **✍️ Writing** | 8 | Write and sharpen copy; strip AI tells out of prose. |
| **📈 Marketing & Growth** | 35 | Social, ads, email, offers, pricing, CRO, launches. |
| **🔍 SEO** | 35 | Technical, content and AI-search optimisation, with tool integrations. |
| **🏢 Agency Specialists** | 280 | On-demand `agency-*` domain experts you summon by name. |
| **🛠️ Dev Tools & Workflow** | 69 | Skill/MCP authoring, code review, git, testing, automation. |
| **🧠 Productivity & Memory** | 15 | Memory, session continuity, planning, digests. |
| **📄 Documents** | 5 | Word, Excel, PowerPoint and PDF. |
| **🔐 Security Research** | 78 | Offensive-security methodology checklists for authorised red-team / research use. |
| | **647** | [**Full catalog with every skill →**](catalogs/skills-by-category.md) |

---

## 🌟 Star skills to try first


**🎬 Video & Motion Graphics**
- [`faceless-explainer`](skills/video/faceless-explainer) — Turn arbitrary text — an article, notes, a topic, a brief — into a faceless explainer video: there is no site or footage to capture, so the visuals are invented
- [`hyperframes`](skills/video/hyperframes) — READ THIS FIRST for any request to make, create, edit, animate, or render a video, animation, or motion graphic — a promo, explainer, captioned clip, title card
- [`embedded-captions`](skills/video/embedded-captions) — Add captions to a talking-head video.
- [`talking-head-recut`](skills/video/talking-head-recut) — Package an existing talking-head / interview / podcast video with timed, designed GRAPHIC OVERLAY cards — kinetic titles, lower-thirds, data callouts, quotes, s

**✨ Animation & 3D**
- [`gsap-scrolltrigger`](skills/motion-3d/gsap-scrolltrigger) — Comprehensive skill for GSAP (GreenSock Animation Platform) and ScrollTrigger plugin.
- [`3d-animator`](skills/motion-3d/3d-animator) — Make cinematic 3D films and reels entirely in code, with no Blender.
- [`reanimate`](skills/motion-3d/reanimate) — Clone a section, widget, page or animation from any reference (a live website URL, a screen recording, an mp4/mov/webm, a gif, a Lottie file, a prototype export
- [`lottie-animations`](skills/motion-3d/lottie-animations) — After Effects animation rendering for web and React applications.

**🎨 Design & UI**
- [`design-system`](skills/design/design-system) — Token architecture, component specifications, and slide generation.
- [`apple-design`](skills/design/apple-design) — Apple's approach to interface design and fluid, physical motion, translated for the web.
- [`impeccable`](skills/design/impeccable) — Use when the user wants to design, redesign, shape, critique, audit, polish, clarify, distill, harden, optimize, adapt, animate, colorize, extract, or otherwise
- [`brandkit`](skills/design/brandkit) — Premium brand-kit image generation skill for creating high-end brand-guidelines boards, logo systems, identity decks, and visual-world presentations.

**✍️ Writing**
- [`copywriting`](skills/writing/copywriting) — When the user wants to write, rewrite, or improve marketing copy for any page — including homepage, landing pages, pricing pages, feature pages, about pages, or
- [`stop-slop`](skills/writing/stop-slop) — Remove AI writing patterns from prose.

**📈 Marketing & Growth**
- [`social`](skills/marketing/social) — When the user wants help creating, scheduling, or optimizing social media content for LinkedIn, Twitter/X, Instagram, TikTok, Facebook, or other platforms, or w
- [`ad-creative`](skills/marketing/ad-creative) — When the user wants to generate, iterate, or scale ad creative — headlines, descriptions, primary text, or full ad variations — for any paid advertising platfor
- [`content-strategy`](skills/marketing/content-strategy) — When the user wants to plan a content strategy, decide what content to create, or figure out what topics to cover.

**🔍 SEO**
- [`seo-audit`](skills/seo/seo-audit) — When the user wants to audit, review, or diagnose SEO issues on their site.
- [`ai-seo`](skills/seo/ai-seo) — When the user wants to optimize content for AI search engines, get cited by LLMs, or appear in AI-generated answers.
- [`programmatic-seo`](skills/seo/programmatic-seo) — When the user wants to create SEO-driven pages at scale using templates and data.

**🛠️ Dev Tools & Workflow**
- [`skill-creator`](skills/dev-tools/skill-creator) — Create new skills, modify and improve existing skills, and measure skill performance.
- [`mcp-builder`](skills/dev-tools/mcp-builder) — Guide for creating high-quality MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools.
- [`systematic-debugging`](skills/dev-tools/systematic-debugging) — Use when encountering any bug, test failure, or unexpected behavior, before proposing fixes


See all 647 in the [**category catalog**](catalogs/skills-by-category.md).

---

## 🧭 How skills work

- **Auto-activation** — each `SKILL.md` has a `description`; your agent reads it and loads the skill when your request matches.
- **Call by name** — "use the `faceless-explainer` skill" works too.
- **Self-contained** — a skill folder may carry `scripts/`, `references/` and `assets/` next to its `SKILL.md`.
- **Portable** — anything that reads the [Agent Skills](https://agentskills.io) format (Claude Code, Cursor, and more) can use these.

Make your own with the [`skill-creator`](skills/dev-tools/skill-creator) skill.

---

## 🔐 Security skills

The `security/` folder holds offensive-security **methodology checklists** (recon, web, wireless, exploit-dev) for **authorised penetration testing, CTFs and research only**. They're reference notes, not weaponised tools. Use them only where you have permission.

---

## 🤝 Contributing

PRs welcome — add a skill, fix a description, improve a workflow.

1. Put your skill in the right `skills/<category>/<your-skill>/` folder with a `SKILL.md` (front-matter `name` + `description`).
2. Keep the description one tight sentence — that's what triggers the skill.
3. Run nothing exotic; keep it portable.
4. Open a PR. See [`catalogs/skills-by-category.md`](catalogs/skills-by-category.md) for the house style.

---

## 📄 License

[MIT](LICENSE) — use freely, no attribution required (a ⭐ is appreciated).

<div align="center">

**Found this useful? [⭐ Star it](https://github.com/abuzar310/agent-skills-starter) so more builders find it.**

</div>


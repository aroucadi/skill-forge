# Viral Open-Source Agent Skills Playbook

This reference encodes the structural patterns separating forgotten 12-star prompt dumps from 5,000+ star developer skill repositories.

---

## 1. The 5 Pillars of 5,000+ Star Skill Repositories

| Pillar | What 12-Star Repos Do | What 5,000+ Star Repos Do | Measurable Pass Gate |
| :--- | :--- | :--- | :--- |
| **1. Deep, Opinionated Workflows** | Generic persona prompts ("Act as a 10x staff engineer and review my code") | Encode concrete failure modes, step-by-step gates, and deterministic checks (test triage, secret scanning, migration safety, design tokens) | Zero generic persona filler; explicit phase transitions and stop conditions |
| **2. The 60-Second Install Rule** | 6-step manual setup across hidden directories and JSON files | Single copy-paste command per harness; zero external runtime dependencies | Fresh user goes from README to running skill in $\le 60$ seconds (1 command) |
| **3. Universal Multi-Harness Compatibility** | Proprietary `.cursorrules` or hardcoded vendor slash commands | Open Agent Skills Standard (`SKILL.md` + `references/` + `scripts/`) working across Antigravity, Claude Code, Gemini CLI, Cursor, Windsurf, and Codex | Valid YAML frontmatter, `< 500` lines, portable relative paths, multi-harness install snippet |
| **4. Visual Proof Architecture** | Wall of text or static logo banner | 15--30 second native terminal GIF/video right below Line 1 showing undeniable **Before vs. After** output | Reproducible `vhs` tape script + compressed GIF/MP4 embedded above the fold |
| **5. Curated Quality Over Quantity** | "500+ AI prompts for everything!" with zero testing | 1 flagship skill or 3--5 cohesive, battle-tested skills with helper scripts and exit codes | Every skill includes a runnable verification script and documented limitations |

---

## 2. Top-Fold README Anatomy (Conversion-Engineered Layout)

Developers decide whether to close a GitHub tab in **8--12 seconds**. Never waste the top fold on ASCII art logos, manifesto essays, or walls of badges.

### Mandatory 4-Line Top-Fold Sequence

1. **Line 1 — Plain-English Value Proposition:** One crisp sentence: *what* it does, *which concrete failure* it fixes, and *which harnesses* it supports.
2. **Line 2 — Visual Proof (15--30s Demo):** Embedded terminal GIF or GitHub-native MP4 showing a real broken input caught and fixed by the skill + script.
3. **Line 3 — 60-Second Quickstart (1 Command):** Copy-paste installation for each major harness.
4. **Line 4 — Trigger-to-Output Matrix:** Compact table mapping user intent -> activated skill -> deterministic script / artifact produced.

### Minimal Badge Discipline
Limit badges to **at most 3--4 factual signals** on a single compact row:
- License (`MIT` or `Apache-2.0`)
- Standard compliance (`Open Agent Skills Standard`)
- Zero-dependency runtime (`Python 3.9+ stdlib` / `POSIX sh`)
- CI / Audit status (`audit_skill_repo.py passing`)

### Reference Top-Fold `README.md` Blueprint

~~~markdown
# <repo-name>

**Deterministic <domain> skills for Google Antigravity, Claude Code, Gemini CLI, Cursor, and Windsurf — catches <specific failure mode> before code ships.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: Agent Skills](https://img.shields.io/badge/Standard-SKILL.md-black.svg)](#compatibility)
[![Dependencies: Zero](https://img.shields.io/badge/Dependencies-Python%20Stdlib-green.svg)](#scripts)

![Before vs After Terminal Demo](assets/demo.gif)

## 60-Second Install

Pick your harness (1 command, zero pip/npm dependencies):

```bash
# Google Antigravity
git clone --depth 1 https://github.com/<owner>/<repo>.git ~/.gemini/config/skills/<skill-name>

# Claude Code
git clone --depth 1 https://github.com/<owner>/<repo>.git ~/.claude/skills/<skill-name>

# Gemini CLI
git clone --depth 1 https://github.com/<owner>/<repo>.git ~/.gemini/skills/<skill-name>

# Cursor (project-level)
git clone --depth 1 https://github.com/<owner>/<repo>.git .cursor/skills/<skill-name>

# Windsurf (project-level)
git clone --depth 1 https://github.com/<owner>/<repo>.git .windsurf/skills/<skill-name>
```

## Trigger-to-Output Matrix

| When You Ask Your Agent... | Skill Activated | Deterministic Script Executed | Concrete Output |
| :--- | :--- | :--- | :--- |
| "Audit this migration before prod" | `db-migration-guard` | `scripts/check_locks.py` | Table/JSON report of blocking DDL locks + safe rewrite |
| "Verify API schema diff" | `contract-shield` | `scripts/diff_openapi.py` | Breaking-change exit code (`0`/`1`) + version bump guide |

## Why This Exists (Trade-Offs & Limitations)

- **What it solves:** Concrete description of the recurring failure mode observed in real repos.
- **Token budget:** `SKILL.md` is `< 250` lines (~1.8k tokens); `references/` load only on demand.
- **Known limitations:** Honest list of what this skill does *not* handle yet.
~~~

*For multi-skill repositories (3--5 skills under `skills/`), provide a single 1-line installer script (`curl -fsSL ... | sh` or `git clone ... && ln -s ...`) so users still install in 1 command.*

---

## 3. Universal Cross-Harness Compatibility Matrix

Follow the Open Agent Skills Standard (`SKILL.md` with YAML `name` + `description` frontmatter) so a single repository serves all major coding agents without forks.

| Harness / Client | Global Skills Path | Workspace / Repo Path | Discovery Mechanism | Notes & Quirks |
| :--- | :--- | :--- | :--- | :--- |
| **Google Antigravity** | `~/.gemini/config/skills/<skill>/` | `.agents/` (context templates) | YAML frontmatter in `SKILL.md` + `AGENTS.md` triggers | Supports Python stdlib audit scripts and `.agents/*.md` workspace contracts |
| **Claude Code** | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` | Progressive disclosure: scans `name` + `description` first, loads full `SKILL.md` on match | Keep `SKILL.md` strictly `< 500` lines; scripts run via Bash tool |
| **Gemini CLI** | `~/.gemini/skills/<skill>/` | `.gemini/skills/<skill>/` | Scans `SKILL.md` frontmatter and loads references on demand | Supports standard POSIX/Python helper scripts |
| **Cursor** | `~/.cursor/skills/<skill>/` | `.cursor/skills/<skill>/` (or `.cursor/rules/`) | Reads `SKILL.md` or `.mdc` rule wrappers pointing to `SKILL.md` | Optional thin `.cursor/rules/<skill>.mdc` shim for legacy setups |
| **Windsurf** | `~/.codeium/windsurf/skills/<skill>/` | `.windsurf/skills/<skill>/` (or `.windsurf/rules/`) | Workspace skills & rules discovery | Keep descriptions concise for automatic rule matching |
| **OpenAI Codex CLI** | `~/.codex/skills/<skill>/` | `.agents/skills/<skill>/` | Open `SKILL.md` + `AGENTS.md` convention | Portable when scripts avoid vendor-specific CLI flags |

### Universal Symlink Pattern (Multi-Harness Developers)
For developers running multiple harnesses simultaneously, clone once into a canonical directory and symlink:
```bash
git clone --depth 1 https://github.com/<owner>/<repo>.git ~/.agent-skills/<skill> && \
  for d in ~/.gemini/config/skills ~/.claude/skills ~/.gemini/skills ~/.codex/skills; do \
    mkdir -p "$d" && ln -sfn ~/.agent-skills/<skill> "$d/<skill>"; \
  done
```

---

## 4. Visual Proof Architecture: `vhs` Terminal Recording Recipes

Never upload blurry 2-minute screen recordings. Record a crisp **15--25 second** terminal demo showing:
1. **0--4s:** Real command or agent invocation on a flawed repo/spec.
2. **4--12s:** Deterministic script catches concrete defects (exit code `1`, crisp table output).
3. **12--22s:** Skill applies structured fix and re-runs audit -> clean `PASS` (exit code `0`).

### Reproducible Charm `vhs` Tape Template (`assets/demo.tape`)

Install once (`brew install vhs` or `go install github.com/charmbracelet/vhs@latest`) and render via `vhs assets/demo.tape`:

```text
# assets/demo.tape — 18-second Before vs. After Proof
Output assets/demo.gif
Output assets/demo.mp4

Set Shell "bash"
Set FontSize 16
Set Width 1200
Set Height 680
Set Padding 24
Set Theme "Catppuccin Mocha"
Set TypingSpeed 45ms
Set Framerate 30

# Beat 1: Show the audit catching real defects (Before)
Type "# 1. Audit an unpolished skills repo before launch"
Enter
Sleep 600ms
Type "python3 scripts/audit_skill_repo.py examples/broken-repo --format table"
Enter
Sleep 3500ms

# Beat 2: Generate ethical launch kit after fixing issues (After)
Type "# 2. Fix findings, re-audit, and generate launch kit"
Enter
Sleep 600ms
Type "python3 scripts/audit_skill_repo.py examples/clean-repo --generate-launch-kit"
Enter
Sleep 3500ms

# Beat 3: Show generated launch artifacts
Type "ls -1 examples/clean-repo/launch-kit/"
Enter
Sleep 2500ms
```

### Alternative Lightweight Pipeline (`asciinema` + `agg`)
```bash
asciinema rec assets/demo.cast --cols 110 --rows 32
agg --theme monokai --font-size 16 --speed 1.2 assets/demo.cast assets/demo.gif
```

### Visual Proof Quality Checklist
- [ ] GIF file size $< 5\text{ MB}$ (or use GitHub drag-and-drop MP4 for crisp 60fps video under 10 MB).
- [ ] Readable font size ($\ge 15\text{px}$) on mobile and laptop displays.
- [ ] Zero sensitive paths, tokens, or personal usernames visible in the shell prompt (`export PS1="$ "`).
- [ ] Clear visual contrast between failure state (`SMELLS_FOUND` / exit `1`) and passing state (`CLEAN` / exit `0`).

---

## 5. GitHub Topics & Developer SEO Strategy

GitHub Search and Trending rely heavily on repository metadata. Configure these fields immediately before launching:

### Repository "About" Formula ($\le 120$ chars)
> `<Concrete verb> <specific dev bottleneck> for Antigravity, Claude Code, Gemini CLI & Cursor (SKILL.md + zero-dep Python audit).`

### Recommended GitHub Topics (Select 8--12 Max)
- **Core Standard:** `agent-skills`, `skill-md`, `agents-md`, `ai-agents`
- **Harnesses:** `claude-code`, `gemini-cli`, `cursor-skills`, `windsurf`, `antigravity`, `codex`
- **Ecosystem / Protocol:** `mcp`, `developer-tools`, `llm-workflows`
- **Domain-Specific (add 2--3):** e.g., `security-audit`, `database-migrations`, `testing`, `code-review`

### Social Preview Card (OpenGraph Image)
- Upload a custom `1280 x 640 px` PNG under **Settings -> General -> Social preview**.
- Content: Repo name, 1-line factual tagline, and a clean cropped terminal snippet (never AI-generated glowing brains or robots).

---

## 6. Verified Community Aggregators & Submission Criteria

Submit PRs **only after** your repository passes `audit_skill_repo.py` with exit code `0`, has a live terminal demo, and has zero open critical bugs.

| Aggregator Repository | Direct URL | Scope & Ideal Fit | Mandatory Pre-PR Checklist |
| :--- | :--- | :--- | :--- |
| **VoltAgent Awesome Agent Skills** | `https://github.com/VoltAgent/awesome-agent-skills` | Cross-harness agent skills (Claude Code, Codex, Gemini CLI, Cursor) | Valid `SKILL.md`, clear category match, concise neutral 1-line description, alphabetical placement |
| **Heilcheng Awesome Agent Skills** | `https://github.com/heilcheng/awesome-agent-skills` | Curated skills, tutorials, and cross-agent workflows | Follow exact bullet formatting; highlight supported harnesses and zero-dep script |
| **SkillCreator Awesome Agent Skills** | `https://github.com/skillcreatorai/Awesome-Agent-Skills` | Universal Agent Skills spec implementations | Fork, follow `CONTRIBUTING.md`, confirm cross-agent testing |
| **ComposioHQ Awesome Claude Skills** | `https://github.com/ComposioHQ/awesome-claude-skills` | Practical Claude Code & compatible agent skills | Match exact category header, keep description factual without hype adjectives |
| **TravisVN Awesome Claude Skills** | `https://github.com/travisvn/awesome-claude-skills` | Vetted Claude skills and skill libraries | Clean `SKILL.md` frontmatter, MIT/Apache license, working examples |
| **KaranB192 Awesome Claude Skills** | `https://github.com/karanb192/awesome-claude-skills` | Verified dev workflows (TDD, debugging, review, architecture) | Demonstrate concrete verification or script-backed proof |
| **Punkpeye Awesome MCP Servers** | `https://github.com/punkpeye/awesome-mcp-servers` | *Only* if your repo also ships a runnable MCP server | Include required platform/transport icons per repo `CONTRIBUTING.md` |

*Always inspect each target repository's `CONTRIBUTING.md` and recent merged PRs before opening yours—formatting mismatches are the #1 cause of ignored aggregator PRs.*

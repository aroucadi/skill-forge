# skill-forge

Universal agent skill for architecting, packaging, auditing, and launching open-standard agent skill repositories across Google Antigravity, Claude Code, Gemini CLI, Cursor, Windsurf, and Codex.

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: Open Agent Skills](https://img.shields.io/badge/Standard-Open%20Agent%20Skills-brightgreen.svg)](SKILL.md)
[![Dependencies: Zero](https://img.shields.io/badge/Dependencies-Python%203%20Stdlib-green.svg)](scripts/audit_skill_repo.py)
[![Harnesses: Universal](https://img.shields.io/badge/Harnesses-Antigravity%20%7C%20Claude%20%7C%20Gemini%20%7C%20Cursor%20%7C%20Windsurf-purple.svg)](#quickstart-60-second-install)

![skill-forge terminal demo](assets/demo.gif)
> *Terminal demo reproducible via Charm `vhs` recipe: `vhs assets/demo.tape`*

---

## Quickstart (60-Second Install)

Install `skill-forge` into your agent's skills directory with a single command (zero pip or npm dependencies):

### Google Antigravity
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git ~/.gemini/config/skills/skill-forge
```

### Claude Code
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git ~/.claude/skills/skill-forge
```

### Gemini CLI
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git ~/.gemini/skills/skill-forge
```

### Cursor (Project Workspace)
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git .cursor/skills/skill-forge
```

### Windsurf (Project Workspace)
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git .windsurf/skills/skill-forge
```

### OpenAI Codex CLI
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git .agents/skills/skill-forge
```

<details>
<summary><strong>Universal Multi-Harness Symlink Setup</strong></summary>

For developers running multiple coding agents simultaneously:
```bash
git clone --depth 1 https://github.com/agent-skills/skill-forge.git ~/.agent-skills/skill-forge && \
  for d in ~/.gemini/config/skills ~/.claude/skills ~/.gemini/skills ~/.codex/skills; do \
    mkdir -p "$d" && ln -sfn ~/.agent-skills/skill-forge "$d/skill-forge"; \
  done
```
</details>

---

## Trigger-to-Output Matrix

| When You Ask Your Agent... | Activated Skill | Deterministic Script / Check | Concrete Output Deliverable |
| :--- | :--- | :--- | :--- |
| *"Audit this skill repository before release"* | `skill-forge` | `scripts/audit_skill_repo.py . --format table` | Clean table report with CRITICAL/HIGH/MEDIUM findings and deterministic exit codes (`0`/`1`) |
| *"Package this skill for open-source launch"* | `skill-forge` | `scripts/audit_skill_repo.py . --generate-launch-kit` | Ready-to-publish Show HN, Reddit, X thread, and Aggregator PR drafts (`launch-kit/`) |
| *"Format skill to Open Agent Skills Standard"* | `skill-forge` | Phase 2 structural validation | `<500`-line `SKILL.md` with YAML frontmatter, `references/`, and zero-dependency scripts |
| *"Create terminal demo for repo"* | `skill-forge` | `assets/demo.tape` recipe | Charm `vhs` automation producing crisp 20-second Before vs. After GIF/MP4 |

---

## CLI Audit & Launch Kit Generator

`audit_skill_repo.py` is a standalone, zero-dependency tool that audits repositories against the **Open Agent Skills Standard** and generates ethical launch drafts.

```bash
# 1. Audit repository for Open Agent Skills compliance and hygiene
python3 scripts/audit_skill_repo.py . --format table
# On Windows:
py scripts/audit_skill_repo.py . --format table

# 2. Output structured JSON for CI/CD pipelines
python3 scripts/audit_skill_repo.py . --format json

# 3. Generate ready-to-publish Show HN, Reddit, X, and aggregator PR drafts
python3 scripts/audit_skill_repo.py . --generate-launch-kit
```

### Audit Rule Taxonomy

| Category | Rule ID | Description | Severity |
| :--- | :--- | :--- | :--- |
| **`SKILL_STANDARD`** | `SS-001` | Missing or invalid YAML frontmatter (`name`, `description`) | `CRITICAL` |
| **`SKILL_STANDARD`** | `SS-005` | `SKILL.md` exceeds 500-line ceiling | `CRITICAL` |
| **`SKILL_STANDARD`** | `SS-006` | Missing deterministic verification script in `scripts/` | `HIGH` |
| **`SKILL_STANDARD`** | `SS-008` | Generic persona prompt detected ("You are an expert...") | `HIGH` |
| **`SKILL_STANDARD`** | `SS-009` | Hardcoded local user paths breaking multi-harness portability | `HIGH` |
| **`REPO_HYGIENE`** | `RH-001` | Missing open-source `LICENSE` file | `HIGH` |
| **`REPO_HYGIENE`** | `RH-002` | Missing `CONTRIBUTING.md` guidelines | `MEDIUM` |
| **`REPO_HYGIENE`** | `RH-004` | Missing single-command 60-second installation instructions | `CRITICAL` |
| **`REPO_HYGIENE`** | `RH-005` | Missing visual proof (GIF/MP4 or `demo.tape`) | `HIGH` |
| **`ZERO_HYPE`** | `ZH-001` | Marketing buzzwords in skill description | `HIGH` |
| **`ZERO_HYPE`** | `ZH-002` | Marketing hype or buzzwords in README prose | `HIGH` |
| **`ZERO_HYPE`** | `ZH-003` | Soliciting stars or engagement-begging copy | `HIGH` |

---

## Repository Architecture

```text
skill-forge/
├── SKILL.md                  # Core skill instructions (<500 lines, YAML frontmatter)
├── scripts/
│   └── audit_skill_repo.py   # Zero-dependency Python 3 stdlib auditor & launch kit generator
├── references/
│   ├── viral-repo-playbook.md # The 5 Pillars, README layout, cross-harness paths
│   └── launch-campaign-kit.md # 7-day ethical launch sequence & community blueprints
├── launch-kit/               # Channel-specific launch drafts (Show HN, Reddit, X, PRs)
│   ├── 01-show-hn.md
│   ├── 02-reddit-value-post.md
│   ├── 03-x-video-thread.md
│   └── 04-aggregator-pr.md
├── assets/
│   └── demo.tape             # Reproducible Charm vhs terminal recording recipe
├── .agents/
│   └── skill-spec.md         # Repository specification contract & launch metadata
├── CONTRIBUTING.md           # Contribution guidelines & Open Agent Skills Standard
├── LICENSE                   # Permissive MIT License
└── README.md                 # Conversion-engineered documentation & quickstart
```

---

## Design Principles & Trade-Offs

1. **Bounded Token Budget:** `SKILL.md` is strictly under 500 lines (~1.2k tokens). Harnesses index only YAML frontmatter during skill discovery; heavy reference guides in `references/` load only when triggered.
2. **Deterministic Verification Over LLM Self-Audit:** Default coding agents degrade when asked to "review their own compliance". Offloading checks to a standalone Python script with explicit exit codes (`0` pass, `1` findings, `2` error) guarantees repeatable enforcement across every harness.
3. **Zero-Dependency Portability:** All verification scripts run exclusively on Python 3 standard library. No `pip install`, no virtual environment activation, and no npm tooling required.
4. **Substance Over Hype:** Visual proof (terminal Before vs. After) and clean 1-line installation earn developer adoption; marketing adjectives and star-begging are strictly banned.

---

## License

This project is licensed under the [MIT License](LICENSE).

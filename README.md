# skill-forge

Universal agent skill for architecting, packaging, auditing, and launching 5,000+ star AI agent skill repositories across Google Antigravity, Claude Code, Gemini CLI, Cursor, and Windsurf.

![skill-forge demo](assets/demo.gif)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: Open Agent Skills](https://img.shields.io/badge/Standard-Open%20Agent%20Skills-brightgreen.svg)](SKILL.md)

---

## Quickstart (60-Second Install)

### Google Antigravity / Gemini CLI
```bash
git clone https://github.com/owner/skill-forge.git ~/.gemini/config/skills/skill-forge
```

### Claude Code
```bash
git clone https://github.com/owner/skill-forge.git ~/.claude/skills/skill-forge
```

---

## Skills Included

| Skill | Trigger Keywords | Output Deliverable |
| :--- | :--- | :--- |
| **`skill-forge`** | `build a skill`, `package repo`, `audit skill`, `launch on HN`, `5k stars` | Complete Open Agent Skills bundle + automated launch kit (`launch-kit/`) |

---

## CLI Audit & Launch Kit Generator

```bash
# Audit a skill repo for standard compliance & hygiene
python3 scripts/audit_skill_repo.py . --format table

# Generate ready-to-publish Show HN, Reddit, X, and aggregator PR launch drafts
python3 scripts/audit_skill_repo.py . --generate-launch-kit
```

# Skill Forge Repository Specification (`.agents/skill-spec.md`)

> Drop this file into the root `.agents/` directory of any open-source agent skill repository. The `skill-forge` skill and `audit_skill_repo.py --generate-launch-kit` read this file to stay aligned on bottleneck framing, harness targets, verification scripts, and launch assets.

---

## 1. Repository Identity & Bottleneck

- **Repository Name:** `skill-forge`
- **GitHub URL:** `https://github.com/agent-skills/skill-forge`
- **License:** `[x] MIT` | `[ ] Apache-2.0`
- **Primary Bottleneck:** unvetted prompt packs with zero verification and broken install paths causing agent hallucination and scope bloat
- **Before vs. After Proof:**
  - *Before:* Unvetted prompt dumps failing silently, missing verification scripts, breaking across harnesses
  - *After:* Universal Open Agent Skills Standard compliance (<500-line SKILL.md, deterministic stdlib audit with exit codes 0/1/2, 60s install)
- **Known Limitations:** Pattern-based static audit catches structural smells and hype copy; dynamic runtime agent behavior requires execution testing in target harness.

---

## 2. Target Harnesses & Installation Contract

*Rule: Every checked harness MUST work via a single copy-paste install command ($\le 60$ seconds).*

- [x] **Google Antigravity** (`~/.gemini/config/skills/skill-forge/`)
- [x] **Claude Code** (`~/.claude/skills/skill-forge/`)
- [x] **Gemini CLI** (`~/.gemini/skills/skill-forge/`)
- [x] **Cursor** (`.cursor/skills/skill-forge/`)
- [x] **Windsurf** (`.windsurf/skills/skill-forge/`)
- [x] **OpenAI Codex CLI** (`.agents/skills/skill-forge/`)

---

## 3. Curated Skill Inventory (Target: 1--5 Skills)

| Skill Name (`kebab-case`) | Trigger Keywords / User Intents | Deterministic Script (`scripts/`) | Expected Output & Exit Codes | Line Budget (`< 500`) |
| :--- | :--- | :--- | :--- | :---: |
| `skill-forge` | `build a skill`, `package repo`, `audit skill`, `launch on HN`, `open agent skills` | `scripts/audit_skill_repo.py` | `table/json` (`0` clean, `1` smells, `2` error) | `< 200` |

---

## 4. Packaging & Visual Proof Checklist

- [x] **Top-Fold `README.md`:** Plain value prop (Line 1) -> 15--30s GIF/MP4 (Line 2) -> 1-line install (Line 3) -> Trigger-to-Output matrix (Line 4)
- [x] **Reproducible Terminal Demo:** `assets/demo.tape` (`vhs`) tested and rendered (`assets/demo.gif` + `assets/demo.mp4`)
- [x] **Zero-Dependency Verification:** All scripts run on Python 3 stdlib or POSIX sh only
- [x] **Hygiene Files:** `LICENSE`, `CONTRIBUTING.md`, and custom `1280x640` GitHub Social Preview uploaded
- [x] **GitHub Topics Configured:** `agent-skills`, `claude-code`, `gemini-cli`, `cursor-skills`, `ai-agents`, `mcp`, `developer-tools`, `open-source`
- [x] **Clean Audit Gate:** `python3 scripts/audit_skill_repo.py . --format table` exits `0`

---

## 5. Launch Campaign Plan (5--7 Day Window)

- **Target Launch Date (Day 1 — Show HN):** `2026-12-05`
- **Primary Subreddits (Days 2--4):** `r/ClaudeAI, r/GeminiAI, r/LocalLLaMA, r/artificial`
- **X / Twitter Demo Clip Duration:** `20` seconds (native MP4 in Post 1, repo link in Reply 1)
- **Target Aggregator PRs (Days 5--7):**
  - [x] `VoltAgent/awesome-agent-skills`
  - [x] `heilcheng/awesome-agent-skills`
  - [x] `ComposioHQ/awesome-claude-skills`
  - [x] `travisvn/awesome-claude-skills`
- **48-Hour Patch Commitment (`v0.1.1`):** `2026-12-09 (Triage Day 1-3 feedback and ship fast fixes)`

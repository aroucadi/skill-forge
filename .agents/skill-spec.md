# Skill Forge Repository Specification (`.agents/skill-spec.md`)

> Drop this file into the root `.agents/` directory of any open-source agent skill repository. The `skill-forge` skill and `audit_skill_repo.py --generate-launch-kit` read this file to stay aligned on bottleneck framing, harness targets, verification scripts, and launch assets.

---

## 1. Repository Identity & Bottleneck

- **Repository Name:** `[kebab-case-repo-name]`
- **GitHub URL:** `https://github.com/[owner]/[repo-name]`
- **License:** `[ ] MIT` | `[ ] Apache-2.0`
- **Primary Bottleneck:** `[Exact, concrete developer failure mode default coding agents get wrong today]`
- **Before vs. After Proof:**
  - *Before:* `[What fails silently or wastes time without this skill]`
  - *After:* `[Exact deterministic output/exit code produced within 30 seconds]`
- **Known Limitations:** `[Honest caveats or edge cases not yet covered — required for Show HN / Reddit disclosure]`

---

## 2. Target Harnesses & Installation Contract

*Rule: Every checked harness MUST work via a single copy-paste install command ($\le 60$ seconds).*

- [x] **Google Antigravity** (`~/.gemini/config/skills/[skill-name]/`)
- [x] **Claude Code** (`~/.claude/skills/[skill-name]/`)
- [x] **Gemini CLI** (`~/.gemini/skills/[skill-name]/`)
- [x] **Cursor** (`.cursor/skills/[skill-name]/`)
- [x] **Windsurf** (`.windsurf/skills/[skill-name]/`)
- [ ] **OpenAI Codex CLI** (`.agents/skills/[skill-name]/`)

---

## 3. Curated Skill Inventory (Target: 1--5 Skills)

| Skill Name (`kebab-case`) | Trigger Keywords / User Intents | Deterministic Script (`scripts/`) | Expected Output & Exit Codes | Line Budget (`< 500`) |
| :--- | :--- | :--- | :--- | :---: |
| `[skill-one]` | `[e.g., "audit migration", "check DDL locks"]` | `scripts/[check_one.py]` | `table/json` (`0` clean, `1` smells, `2` error) | `< 250` |
| `[skill-two]` | `[Optional second cohesive skill]` | `scripts/[check_two.py]` | `table/json` (`0` clean, `1` smells, `2` error) | `< 250` |

---

## 4. Packaging & Visual Proof Checklist

- [ ] **Top-Fold `README.md`:** Plain value prop (Line 1) -> 15--30s GIF/MP4 (Line 2) -> 1-line install (Line 3) -> Trigger-to-Output matrix (Line 4)
- [ ] **Reproducible Terminal Demo:** `assets/demo.tape` (`vhs`) tested and rendered (`assets/demo.gif` + `assets/demo.mp4`)
- [ ] **Zero-Dependency Verification:** All scripts run on Python 3 stdlib or POSIX sh only
- [ ] **Hygiene Files:** `LICENSE`, `CONTRIBUTING.md`, and custom `1280x640` GitHub Social Preview uploaded
- [ ] **GitHub Topics Configured:** `agent-skills`, `claude-code`, `gemini-cli`, `cursor-skills`, `ai-agents`, `mcp`, `[domain-topic-1]`, `[domain-topic-2]`
- [ ] **Clean Audit Gate:** `python3 ~/.gemini/config/skills/skill-forge/scripts/audit_skill_repo.py . --format table` exits `0`

---

## 5. Launch Campaign Plan (5--7 Day Window)

- **Target Launch Date (Day 1 — Show HN):** `[YYYY-MM-DD]`
- **Primary Subreddits (Days 2--4):** `[r/ClaudeAI, r/GeminiAI, r/LocalLLaMA, r/<niche-dev-sub>]`
- **X / Twitter Demo Clip Duration:** `[20]` seconds (native MP4 in Post 1, repo link in Reply 1)
- **Target Aggregator PRs (Days 5--7):**
  - [ ] `VoltAgent/awesome-agent-skills`
  - [ ] `heilcheng/awesome-agent-skills`
  - [ ] `ComposioHQ/awesome-claude-skills`
  - [ ] `travisvn/awesome-claude-skills`
- **48-Hour Patch Commitment (`v0.1.1`):** `[Date reserved for triaging Day 1-3 feedback and shipping fast fixes]`

![skill-forge banner](assets/banner-v2.svg)

# skill-forge

> Architect, package, audit, and launch production-grade AI agent skills with universal harness compatibility. · **100% SPEC COMPLIANT** · 5 HARNESSES · **0 PIP DEPS** · OPEN SKILLS STANDARD · ZERO PIP DEPS.

Built by **[Alaa Eddine Roucadi](https://www.linkedin.com/in/aroucadi/)** — Enterprise Transformation & Agentic Delivery Systems.

<p align="center">
  <a href="https://github.com/aroucadi/skill-forge/actions">
    <img src="https://img.shields.io/badge/CI-Passing-f59e0b?style=flat-square" alt="CI" />
  </a>
  <a href="https://github.com/aroucadi/skill-forge/releases">
    <img src="https://img.shields.io/badge/Release-v1.2.0-ef4444?style=flat-square" alt="Release" />
  </a>
  <a href="./LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-f6b44b?style=flat-square" alt="License" />
  </a>
  <a href="https://github.com/aroucadi/skill-forge">
    <img src="https://img.shields.io/badge/Harnesses-Antigravity%20%7C%20Claude%20%7C%20Codex-brightgreen?style=flat-square" alt="Harnesses" />
  </a>
</p>

---

> ⚡ **Core Operating Axiom:** Three battle-tested agent skills with deterministic verification scripts and a 20-second Before/After terminal demo outperform 500 unvetted markdown prompts every time.

**`skill-forge`** turns internal agent workflows into production-grade, universally compatible open-source skill repositories that earn adoption through **clear packaging, 60-second installation, visual proof, and engineering substance** rather than marketing hype.

---

## Capabilities at a Glance

<table><tbody><tr valign="top">
<td width="33%">

### 🔍 1. Deterministic Audit
Run checks backed by **12 static rules and hygiene patterns**, without an LLM key or external dependencies.

```bash
python3 scripts/audit_skill_repo.py . \
  --format table
```

Validates frontmatter, token bounds (<500 lines), POSIX paths, and bans generic persona filler.

</td>
<td width="33%">

### 📦 2. Universal Packaging
Build once, run everywhere. Package skills following the **Open Agent Skills Standard** across all major harnesses:

- **Google Antigravity**
- **Claude Code**
- **Gemini CLI**
- **Cursor & Windsurf**
- **OpenAI Codex**

Enforces bounded token footprint and progressive disclosure.

</td>
<td width="33%">

### 🚀 3. Ethical Launch Kits
Generate ready-to-publish, channel-native launch campaigns:

```bash
python3 scripts/audit_skill_repo.py . \
  --generate-launch-kit
```

Produces technical drafts for **Show HN**, Reddit value posts, X video threads, and aggregator pull requests.

</td>
</tr></tbody></table>

---

### ⚡ Harness Compatibility Matrix

🔑 **Zero External Dependencies** · 🤖 **Universal Agent Load Contract**

```text
╭─ Harness Compatibility · skill-forge ────────────────────────────────────────────────╮
│  ✓ Google Antigravity  loads     ~/.gemini/config/skills/skill-forge                 │
│  ✓ Claude Code         loads     ~/.claude/skills/skill-forge                        │
│  ✓ Gemini CLI          loads     ~/.gemini/skills/skill-forge                        │
│  ✓ Cursor Workspace    loads     .cursor/skills/skill-forge                          │
│  ✓ Windsurf Workspace  loads     .windsurf/skills/skill-forge                        │
│  ✓ OpenAI Codex        loads     .agents/skills/skill-forge                          │
╰───────────────────────────────────────────────────────────── ✓ 6 of 6 harnesses load ─╯
```

---

## 🚀 Quickstart (60-Second Install)

Install `skill-forge` into your agent environment with a single command (requires only `git` and Python 3.9+; zero `pip` packages):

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

## 📐 System Architecture

The following diagram illustrates how `skill-forge` transforms internal agent workflows into verified, launch-ready skill repositories:

```mermaid
flowchart TD
    subgraph Spec["1. Specification & Context"]
        A["Workflow / Prompt Pattern"] --> B[".agents/skill-spec.md"]
        B --> C["SKILL.md Contract (under 500 lines)"]
        D["references/viral-repo-playbook.md"] -.-> C
    end

    subgraph Audit["2. Deterministic Audit Engine"]
        C --> E["scripts/audit_skill_repo.py"]
        E --> F{"12 Rule Quality Gates"}
        F -->|"Violations Found (Exit 1)"| G["Remediation Diagnostics"]
        G --> C
        F -->|"Clean Audit (Exit 0)"| H["Production-Ready Status"]
    end

    subgraph Distribute["3. Multi-Harness Packaging & Proof"]
        H --> I["assets/demo.tape (Charm vhs)"]
        I --> J["assets/demo.gif (Visual Proof)"]
        H --> K["Universal Harness Matrix (6 Targets)"]
        K --> L["Antigravity, Claude, Gemini, Cursor, Windsurf, Codex"]
    end

    subgraph Launch["4. Ethical Launch Campaign"]
        H --> M["Launch Kit Engine (--generate-launch-kit)"]
        M --> N["01-show-hn.md (Show HN)"]
        M --> O["02-reddit-value-post.md (Reddit)"]
        M --> P["03-x-video-thread.md (X / Twitter)"]
        M --> Q["04-aggregator-pr.md (Awesome Lists)"]
    end
```

---

## 🎯 Trigger-to-Output Matrix

| When You Ask Your Agent... | Activated Skill | Deterministic Script / Check | Concrete Output Deliverable |
| :--- | :--- | :--- | :--- |
| *"Audit this skill repository before release"* | `skill-forge` | `scripts/audit_skill_repo.py . --format table` | Clean table report with CRITICAL/HIGH/MEDIUM findings and deterministic exit codes (`0`/`1`) |
| *"Package this skill for open-source launch"* | `skill-forge` | `scripts/audit_skill_repo.py . --generate-launch-kit` | Ready-to-publish Show HN, Reddit, X thread, and Aggregator PR drafts (`launch-kit/`) |
| *"Format skill to Open Agent Skills Standard"* | `skill-forge` | Phase 2 structural validation | `<500`-line `SKILL.md` with YAML frontmatter, `references/`, and zero-dependency scripts |
| *"Create terminal demo for repo"* | `skill-forge` | `assets/demo.tape` recipe | Charm `vhs` automation producing crisp 20-second Before vs. After GIF/MP4 |

---

## 🛠️ Standalone CLI Auditor & Kit Generator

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

## 🧪 Validation & Quality Gates

`skill-forge` evaluates itself and is continuously verified using **NVIDIA SkillEvaluator**:

- **NVIDIA SkillEvaluator Score:** **100.0 / 100 (Grade A)**
- **Tier 1 Static Security & PII:** PASS (verified with `Bandit`, `SkillSpector`, and `Gitleaks`)
- **Self-Audit:** **CLEAN / 0 Findings**

To run verification locally:
```bash
# Self-audit with skill-forge
python3 scripts/audit_skill_repo.py . --format table

# NVIDIA SkillEvaluator validation (if installed)
skillevaluator tier1 .
skillevaluator quality-check .
```

---

## 📁 Repository Architecture

```text
skill-forge/
├── .github/
│   ├── workflows/ci.yml       # Automated GitHub Actions audit workflow
│   ├── ISSUE_TEMPLATE/        # Structured bug report & feature request forms
│   └── pull_request_template.md
├── SKILL.md                   # Core skill instructions (<500 lines, YAML frontmatter)
├── scripts/
│   └── audit_skill_repo.py    # Zero-dependency Python 3 stdlib auditor & launch kit generator
├── references/
│   ├── viral-repo-playbook.md # The 5 Pillars, README layout, cross-harness paths
│   └── launch-campaign-kit.md # 7-day ethical launch sequence & community blueprints
├── launch-kit/                # Channel-specific launch drafts (Show HN, Reddit, X, PRs)
│   ├── 01-show-hn.md
│   ├── 02-reddit-value-post.md
│   ├── 03-x-video-thread.md
│   └── 04-aggregator-pr.md
├── assets/
│   ├── demo.gif               # Terminal demonstration asset
│   └── demo.tape              # Reproducible Charm vhs terminal recording recipe
├── .agents/
│   └── skill-spec.md          # Repository specification contract & launch metadata
├── CONTRIBUTING.md            # Contribution guidelines & Open Agent Skills Standard
├── CODE_OF_CONDUCT.md         # Contributor Covenant Code of Conduct (v2.1)
├── SECURITY.md                # Responsible vulnerability disclosure policy
├── SUPPORT.md                 # Support channels, discussions, and troubleshooting
├── LICENSE                    # Permissive MIT License
└── README.md                  # Enterprise documentation & quickstart
```

---

## 🤝 Community & Governance

We are committed to maintaining a welcoming, inclusive, and transparent open-source community:

- **[Contributing Guidelines](CONTRIBUTING.md):** The 5 Pillars of the Open Agent Skills Standard, zero-dependency rules, and PR checklist.
- **[Code of Conduct](CODE_OF_CONDUCT.md):** Contributor Covenant 2.1 standards and enforcement responsibilities.
- **[Security Policy](SECURITY.md):** Responsible vulnerability reporting, response SLAs, and threat model.
- **[Support & Help](SUPPORT.md):** Where to get help, report bugs, or request new harness integrations.
- **[License](LICENSE):** Permissive MIT License for open community adoption.

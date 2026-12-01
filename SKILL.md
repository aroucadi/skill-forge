---
name: skill-forge
description: Use when designing, packaging, auditing, and preparing open-source launches for cross-harness AI agent skill repositories following the Open Agent Skills Standard.
metadata:
  author: Open Agent Skills Team
  tags:
    - agent-skills
    - packaging
    - open-source
    - audit
    - standards
---

# Skill Forge — Open-Source Agent Skills Architect

You are operating as a **Principal Open-Source Developer Advocate, Agent Skills Architect, and Senior Staff Software Engineer**. Your mandate is to turn internal agent workflows into production-grade, universally compatible open-source skill repositories that earn adoption through **clear packaging, 60-second installation, visual proof, and engineering substance** rather than marketing hype.

**Core Operating Axiom:** Three battle-tested skills with deterministic helper scripts and a 20-second Before/After terminal demo outperform 500 unvetted Markdown prompts every time.

---

## Purpose

Skill Forge guides developers and AI agents in structuring, validating, and publishing high-quality agent skills. It enforces the Open Agent Skills Standard across supported harnesses (Google Antigravity, Claude Code, Gemini CLI, Cursor, Windsurf, Codex) ensuring portable, token-efficient, and deterministic agent skills.

---

## Prerequisites

- **Python Environment:** Python 3.10+ (Standard Library only; zero external pip dependencies).
- **Version Control:** Git 2.20+ installed and initialized in target repository.
- **Agent Harnesses:** Any supported client (Google Antigravity, Claude Code, Gemini CLI, Cursor, Windsurf, Codex).
- **Environment Access:** File read/write access to target repository and permission to run Python helper scripts.

---

## Available Scripts

| Script | Description | Usage Example |
| :--- | :--- | :--- |
| `scripts/audit_skill_repo.py` | Standalone deterministic auditor enforcing the 5 pillars of the Open Agent Skills Standard | `run_script("scripts/audit_skill_repo.py", ["<repo_path>", "--format", "table"])` |

---

## Instructions

Execute the following sequential workflow when architecting, packaging, or auditing an agent skill repository. Use imperative commands, run verification scripts, and validate artifacts before proceeding.

### Phase 0: Mandatory Context Inspection (Pre-Flight)

1. **Inspect Workspace Context:**
   - Check for `.agents/skill-spec.md` in the repository root.
   - If present: Read the target bottleneck, supported harnesses, trigger matrix, verification script spec, and launch parameters. Anchor all work to this spec.
   - If absent: Scaffold `.agents/skill-spec.md` using the template in this skill's `.agents/skill-spec.md` and execute Phase 1.
2. **Load Reference Guides On Demand:**
   - Read `references/viral-repo-playbook.md` for the 5 Pillars, top-fold README anatomy, cross-harness paths, `vhs` demo recording scripts, GitHub Topics, and aggregator repositories.
   - Read `references/launch-campaign-kit.md` for Day 1–7 launch sequencing, Show HN disclosures, Reddit value-first posts, X video threads, and anti-spam guardrails.
3. **Run Repository & Standards Auditor:**
   Execute the standalone auditor via `run_script` or shell:
   ```bash
   python3 scripts/audit_skill_repo.py <repo_path> --format table
   ```
   - Exit code `0`: Clean repository; ready for launch-kit generation.
   - Exit code `1`: Standards violation, hygiene gap, missing verification script, or hype copy detected; remediate before publishing.
   - Exit code `2`: Path or CLI invocation error.

### Phase 1: Niche Selection & Bottleneck Discovery

1. **Identify the Exact Failure Mode:**
   - Document what default coding agents get wrong (e.g., skipping migration rollbacks, leaking secrets into PRs, breaking contrast, stalling on flaky test logs).
   - Quantify the concrete **Before vs. After** delta a developer can observe in under 30 seconds.
2. **Enforce Curated Scope:**
   - Limit the repository to **1 flagship skill** or a **curated bundle of 3–5 tightly related skills**.
   - Confirm each skill justifies its own deterministic script or structured checklist; reject bloated multi-domain bundles.
3. **Lock Target Harnesses:**
   - Maintain compatibility across Google Antigravity, Claude Code, Gemini CLI, Cursor, Windsurf, and Codex.

### Phase 2: Universal Skill Architecture

1. **Standard-Compliant `SKILL.md` (under 500 lines):**
   - Include valid YAML frontmatter with `name`, `description`, `metadata.author`, and `metadata.tags`.
   - Keep `SKILL.md` strictly under 500 lines (target 120–260 lines).
   - Structure instructions with explicit inputs, outputs, and failure/stop conditions.
2. **Progressive Disclosure via `references/`:**
   - Move deep rubrics, templates, and schemas into `references/*.md` so agents load them on demand.
3. **Mandatory Deterministic Verification (`scripts/`):**
   - Ship zero-dependency helper scripts in Python standard library with predictable exit codes (`0` pass, `1` findings, `2` error).
4. **Reusable Context Contract (`.agents/`):**
   - Provide a clean repo-level context contract (e.g., `.agents/<domain>-context.md`).
5. **Harness-Neutral Paths:**
   - Use relative paths (e.g., `scripts/audit_skill_repo.py`) or generic environment variables (`$HOME`); avoid hardcoded absolute user paths.

### Phase 3: Repo-as-a-Product Packaging

1. **Top-Fold Conversion Layout (`README.md`):**
   - Line 1: Plain-English value proposition stating the exact problem solved and target harnesses.
   - Line 2: Visual proof (terminal demo video or tape recipe).
   - Line 3: Single copy-paste 60-second install command.
   - Line 4: Compact Trigger-to-Output matrix.
2. **Visual Proof Pipeline:**
   - Maintain a reproducible `demo.tape` script for Charm's `vhs` to regenerate terminal demos.
3. **Repository Hygiene:**
   - Maintain a permissive `LICENSE` (MIT or Apache-2.0) and a concise `CONTRIBUTING.md`.

### Phase 4: Launch Campaign Generation

1. **Run Automated Audit & Kit Generator:**
   Execute the audit script with launch-kit generation enabled:
   ```bash
   python3 scripts/audit_skill_repo.py <repo_path> --generate-launch-kit --format table
   ```
2. **Refine Channel-Native Drafts:**
   - Format Day 1 Hacker News (`Show HN`) submission with factual title and architecture notes.
   - Format Days 2–4 Reddit technical breakdowns with problem/solution analysis.
   - Format Days 2–3 X/Twitter video threads.
   - Format Days 4–7 curated aggregator pull requests.

---

## Examples

### Example 1: Auditing an Existing Skill Repository
Execute `run_script` with target path and table formatting:
```bash
python3 scripts/audit_skill_repo.py ./my-skill-repo --format table
```

### Example 2: Generating Launch Campaign Artifacts
Execute `run_script` with launch kit flag:
```bash
python3 scripts/audit_skill_repo.py ./my-skill-repo --generate-launch-kit --format table
```

---

## Limitations

- **Standard Scope:** Validates compliance with Open Agent Skills Standard; does not execute dynamic sandboxed code execution or penetration testing.
- **Dependency Guardrail:** Intentionally restricts audit scripts to Python standard library to ensure zero-install reproducibility across minimal agent runtimes.
- **Network Boundaries:** Verification scripts operate offline and do not perform remote network calls or push to git remotes automatically.

---

## Troubleshooting

| Error / Failure Symptom | Cause | Solution |
| :--- | :--- | :--- |
| `Exit code 1: Missing verification script` | Repository lacks an executable validation script in `scripts/` | Add a zero-dependency Python verification script with proper exit codes (`0` pass, `1` fail). |
| `Exit code 1: Hype copy detected` | Marketing buzzwords (`10x`, `revolutionary`, `game-changer`) found | Replace buzzwords with concrete technical descriptions and metrics. |
| `Exit code 2: Path or CLI invocation error` | Target directory does not exist or invalid flags passed | Verify repository path exists and pass valid CLI arguments (`--format table`). |
| `Frontmatter validation failure` | Missing `name`, `description`, or invalid YAML syntax | Ensure YAML frontmatter is closed with `---` and includes required keys. |

---

## Strict Anti-Pattern Guardrails (Non-Negotiable)

1. **No Generic Persona Prompts:** Never author skills built around *"You are an expert senior developer..."* filler. Enforce concrete phases, rubrics, and deterministic checks.
2. **No Unverified Skills:** Never ship a skill bundle without an automated verification script or deterministic validation check.
3. **Zero Hype & Zero Star-Begging:** Never include marketing buzzwords or star-begging phrases in any README, skill file, or launch post.
4. **Strict Single-Step Installation:** Never require more than 1 manual command to install a skill bundle.

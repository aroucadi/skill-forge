# Ethical, High-Impact Developer Launch Campaign Kit

Developers have finely tuned hype detectors. Posts that read like SaaS landing pages get flagged, downvoted, or ignored. Posts that share **concrete technical trade-offs, reproducible failure modes, and honest limitations** earn bookmarks, stars, and contributors.

---

## 1. Master 7-Day Launch Sequence

| Day | Channel | Objective | Core Asset | Engagement Commitment |
| :--- | :--- | :--- | :--- | :--- |
| **Day 0** | GitHub Pre-Flight | Zero friction & clean audit | `audit_skill_repo.py` exit `0`, `demo.gif`, `v0.1.0` tag, Topics set | Test 1-line install on a clean temp directory |
| **Day 1** | **Hacker News (`Show HN`)** | High-signal technical critique & initial star velocity | Factual title + humble technical first comment | Stay online 4+ hours; answer every critique thoughtfully without defensiveness |
| **Day 2** | **X / Twitter** | Visual reach via native terminal demo | 20s native MP4 + crisp hook; GitHub URL in Reply #1 | Reply to technical questions; quote-post edge cases uncovered on HN |
| **Day 2--3** | **Reddit Wave 1** (`r/ClaudeAI` or `r/GeminiAI`) | Deep workflow education for primary harness users | Standalone failure-mode breakdown + repo link at bottom | Answer every comment with actual diffs/config snippets |
| **Day 3--4** | **Reddit Wave 2** (`r/LocalLLaMA` or niche dev sub) | Cross-harness / open-standard reach | Architecture & token-budget analysis + repo link at bottom | Respect each subreddit's self-promotion rules strictly |
| **Day 4--5** | **48-Hour Issue Patch (`v0.1.1`)** | Convert skeptics into advocates & repeat visitors | Fix top 2--3 HN/Reddit edge cases; ship changelog | Comment back on threads: *"Fixed X from your feedback in v0.1.1"* |
| **Day 5--7** | **Aggregator PRs** | Durable long-tail organic discovery | Clean PRs to verified `awesome-agent-skills` / `awesome-claude-skills` repos | Follow each repo's `CONTRIBUTING.md` verbatim |

---

## 2. Day 1 — Hacker News (`Show HN`) Blueprint

### Title Formulas ($\le 80$ Characters, Zero Hype)
Use plain, concrete phrasing. Never use exclamation marks, emojis, or superlatives.

- `Show HN: <RepoName> – <Concrete skill function> for Claude Code, Gemini CLI, Cursor`
- `Show HN: Deterministic <domain> skills (SKILL.md + stdlib Python checks)`
- `Show HN: I turned our <painful workflow> into portable agent skills (< 300 lines)`

*Bad (Avoid):* `Show HN: Supercharge your AI coding agent 10x with revolutionary skills!`
*Good:* `Show HN: Skill-Forge – Open-standard agent skills with zero-dep Python audit scripts`

### Mandatory First Comment (Post Within 60 Seconds of Submission)

```markdown
Hi HN — I built <RepoName> to solve a recurring failure mode I kept hitting with coding agents: <1-2 sentence concrete description of what the agent kept doing wrong>.

Instead of writing another long persona prompt, I structured this around the Open Agent Skills Standard (`SKILL.md` + on-demand `references/` + zero-dependency Python stdlib scripts).

A few architectural decisions and trade-offs:

1. **Token budget (<500 lines):** Only the YAML frontmatter (~40 tokens) is scanned during skill discovery. `SKILL.md` stays under <N> lines, and heavier rubrics live in `references/` so they only load when triggered.
2. **Deterministic checks over LLM self-policing:** Asking a model to "check its own work for <defect>" fails silently under context pressure. Moving verification into `scripts/<script_name>.py` (exit codes 0/1/2, JSON or table output) made enforcement repeatable across Claude Code, Gemini CLI, Antigravity, and Cursor.
3. **Zero runtime dependencies:** Every helper script uses Python 3 stdlib only so installation is one `git clone` command with no virtualenv or npm setup.

Current limitations (honest caveats):
- <Limitation 1, e.g., Static regex checks can miss complex AST-level patterns>
- <Limitation 2, e.g., Tested primarily on macOS/Linux; Windows symlink instructions still need field testing>

Repo & 20-second terminal demo: https://github.com/<owner>/<repo>

I'd appreciate feedback on the static checks, false-positive edge cases, or harness paths I missed.
```

---

## 3. Days 2--4 — Reddit Value-First Blueprints

Reddit moderators and readers instantly bury drive-by links. **Rule:** Your post must deliver complete standalone value even if the reader never clicks your link. Place the GitHub URL once, calmly, at the very end.

### Template A: `r/ClaudeAI` / `r/GeminiAI` (Failure Mode -> Structural Pattern)

```markdown
**Title:** Why my coding agent kept <specific failure mode> — and the 2-part SKILL.md + stdlib script pattern that fixed it

I kept running into the same annoying pattern when using <Claude Code / Gemini CLI / Antigravity> on <type of task>:

**The failure mode**
Even with explicit rules in `AGENTS.md` / `CLAUDE.md`, after ~10 turns the agent would <describe exact concrete mistake>. Telling the model "double-check your output" didn't stick because prose rules compete with the rest of the context window.

**What actually fixed it (2 structural changes)**
1. **Split instructions from rubrics (progressive disclosure):** Kept the core workflow in a `< 250`-line `SKILL.md` with clear phase gates, and moved detailed checklists into `references/` so the model only reads them when needed.
2. **Offloaded verification to a zero-dependency Python script:** Instead of trusting the model to judge whether <condition> holds, the skill requires running `scripts/<audit_script>.py` and forbids declaring done unless exit code is `0`.

Here is the minimal verification loop that gave the biggest jump in reliability:
- Phase 1: Inspect `.agents/<context>.md` (stop if missing)
- Phase 2: Execute scoped changes
- Phase 3: Run deterministic checker (`--format table`), fix every exit-1 finding, re-run

**Trade-offs I noticed**
- Static checks catch ~80% of structural mistakes cheaply, but you still need human judgment on <subjective edge case>.
- Keeping skills portable across harnesses required avoiding vendor-specific slash commands and relative path assumptions.

If anyone wants to inspect the full `SKILL.md` layout or reuse the stdlib checker script, I open-sourced the bundle (MIT, single-command install) here: https://github.com/<owner>/<repo>

Happy to share how we tuned the false-positive rules if anyone is building similar skills.
```

### Template B: `r/LocalLLaMA` / Niche Dev Subreddits (Token Budget & Determinism Angle)

```markdown
**Title:** Keeping coding-agent skills under 2k tokens with zero-dependency Python verification scripts

Most prompt packs fail on smaller or mid-sized coding models because they dump 4,000+ tokens of vague persona prose into context and expect the model to self-audit.

We tested moving from monolithic prompts to modular Open Agent Skills (`SKILL.md` + stdlib Python validators) and saw much cleaner adherence across both frontier and local coding harnesses:

- **Frontmatter-only discovery:** Models see only `name` + 1-sentence `description` until triggered.
- **Deterministic exit codes (`0`/`1`/`2`):** Small models handle structured CLI feedback (`RULE_ID`, `file:line`, `remediation`) dramatically better than open-ended "review your own output" instructions.
- **Zero pip/npm setup:** Standard library Python scripts run immediately without breaking user environments.

Open questions I'm still exploring:
- What line/token ceiling have you found optimal for `SKILL.md` files on local models?
- Are you organizing shared skills under `.agents/` or per-harness directories?

Full reference implementation + audit script (MIT): https://github.com/<owner>/<repo>
```

---

## 4. Days 2--3 — X / Twitter Native Video Thread Blueprint

Algorithmic reach on X penalizes outbound links in the main post and rewards native video watch time.

### Main Post Rules
- **Attach native MP4 video** (15--25 seconds, generated from `assets/demo.tape` — never a bare GitHub URL preview card).
- **Zero external links** in Post #1.
- **Length:** 3--5 punchy, factual lines stating the problem, mechanism, and compatibility.

### Post #1 (Hook + Native Video)
```text
Coding agents ignore prose rules once context grows past 15 turns.

We fixed <specific failure mode> by pairing a <200-line SKILL.md workflow with a zero-dependency Python audit script (exit codes 0/1/2).

Works out of the box in Antigravity, Claude Code, Gemini CLI, Cursor, and Windsurf — 1-command install.

Watch it catch and fix <defect> in 18 seconds:
[Attach assets/demo.mp4]
```

### Reply #1 (Link + Install Command — Post Immediately)
```text
Repo (MIT, zero pip/npm deps): https://github.com/<owner>/<repo>

Install in 10 seconds:
git clone --depth 1 https://github.com/<owner>/<repo>.git ~/.claude/skills/<skill-name>

(Also includes 1-liners for Antigravity, Gemini CLI, Cursor & Windsurf in the README.)
```

### Reply #2 (Technical Trade-Offs — Optional)
```text
Two design choices that mattered most:
1. Keep SKILL.md under 500 lines and push deep rubrics into references/ so idle context cost stays near zero.
2. Never trust LLM self-review when a 200-line stdlib script can return exact file:line violations.

Known limitation: <honest limitation>. PRs and edge-case reports welcome.
```

---

## 5. Days 4--7 — Post-Launch Momentum & Aggregator PR Protocol

### The 48-Hour Issue Patch Cycle (`v0.1.1`)
Momentum dies when an author disappears after Day 1. Reserve 2--4 hours on Day 4 to:
1. Triage every GitHub issue, HN critique, and Reddit edge case.
2. Ship a fast, focused `v0.1.1` patch addressing the top 2--3 real user reports (e.g., Windows path edge case, false positive regex, Cursor `.mdc` compatibility).
3. Credit reporters in `CHANGELOG.md` and reply directly in the original threads with the commit link.

### Aggregator PR Template (Awesome Lists)

```markdown
**PR Title:** Add `<skill-name>` — <concise 6-10 word factual description>

**PR Body:**
Adds [`<repo-name>`](https://github.com/<owner>/<repo>) under **<Exact Category Name>**.

- **What it does:** <1-sentence factual summary of the developer bottleneck solved>
- **Standard & Portability:** Open Agent Skills Standard (`SKILL.md` < 500 lines, YAML frontmatter, compatible with Antigravity, Claude Code, Gemini CLI, Cursor, and Windsurf)
- **Verification:** Ships a zero-dependency Python 3 stdlib script (`scripts/<script>.py`) with table/JSON output and deterministic exit codes
- **License:** MIT

Checklist:
- [x] Verified alphabetical order and exact Markdown format per `CONTRIBUTING.md`
- [x] Tested clean 1-command installation from README
- [x] Confirmed zero hype copy or dead links
```

---

## 6. Anti-Spam & Ethical Launch Guardrails Checklist

Before posting to any community, verify every item:

- [ ] **Zero Buzzwords:** Verified by `audit_skill_repo.py` — zero occurrences of `revolutionary`, `10x`, `game-changer`, `supercharge`, `mind-blowing`, `ultimate`, `insane`, `unleash`.
- [ ] **Zero Star-Begging:** No "please star if helpful", "help us hit 1,000 stars", or emoji star arrows anywhere in README or posts.
- [ ] **No Cross-Posting Spam:** Never copy-paste identical text across 5 subreddits in one hour. Space Reddit waves across Days 2--4 and tailor each post to the subreddit's technical interest.
- [ ] **Honest Limitations Included:** Every launch post explicitly states at least 1--2 real limitations or trade-offs.
- [ ] **No Astroturfing / Vote Rings:** Never ask friends or bots to upvote Show HN or Reddit submissions (triggers instant penalties/shadowbans).
- [ ] **Clean 60-Second Install Verified:** Tested the exact README install command in a fresh shell within 24 hours of posting.

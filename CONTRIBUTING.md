# Contributing to skill-forge

We welcome community contributions! Please adhere to these standards:

1. **Open Agent Skills Standard Compliance**:
   - Every `SKILL.md` must have valid YAML frontmatter (`name`, `description`).
   - Keep `SKILL.md` strictly under 500 lines; place deep rubrics in `references/`.
2. **Zero-Dependency Tooling**:
   - Helper scripts in `scripts/` must run strictly on Python 3 standard library with zero external pip dependencies.
3. **Audit Gate**:
   - Run `python3 scripts/audit_skill_repo.py . --format table` and ensure it exits with code `0` before opening a pull request.

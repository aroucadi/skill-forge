# Support Guide

Thank you for using **`skill-forge`**! Here is how to get help, report bugs, ask questions, or request features.

---

## Where to Get Help

| Channel | Best For | Link |
| :--- | :--- | :--- |
| **GitHub Issues** | Reproducible bug reports & broken checks | [Open an Issue](https://github.com/agent-skills/skill-forge/issues) |
| **GitHub Discussions** | Questions, skill architecture feedback & ideas | [Join Discussions](https://github.com/agent-skills/skill-forge/discussions) |
| **Security Disclosures** | Vulnerability reports (private) | [Security Policy](SECURITY.md) |
| **Documentation** | Specification & Playbooks | [Playbook Reference](references/viral-repo-playbook.md) |

---

## Reporting Bugs

Before opening a bug report, please check:
1. Ensure you are using Python 3.9 or newer.
2. Run `audit_skill_repo.py` with `--format table` and inspect the output.
3. Search [existing open issues](https://github.com/agent-skills/skill-forge/issues) to avoid duplicates.

When reporting a bug, please include:
- Operating system and Python version (`python --version`).
- The exact command executed and the terminal output or traceback.
- A minimal sample `SKILL.md` or repository layout reproducing the failure.

---

## Feature Requests

We actively welcome ideas for improving cross-harness compatibility, adding new static audit rules, or streamlining launch asset generation. Please open a [Feature Request](https://github.com/agent-skills/skill-forge/issues/new?template=feature_request.yml) detailing:
- The developer friction or agent failure mode being addressed.
- How the proposed feature complies with the **5 Pillars of the Open Agent Skills Standard**.
- Proposed CLI flags or YAML frontmatter schema changes.

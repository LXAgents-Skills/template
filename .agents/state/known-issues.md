---
name: Known Issues
description: Known bugs, limitations, and technical debt currently present in the repository.
tags:
  - agents/state
updated: 2026-12-04
---

# Known Issues

## No Plugin Icon ^no-icon

- **Where:** `.claude-plugin/`
- **Symptom:** `claude plugin validate .` warns `ICON_MISSING`.
- **Workaround:** None needed; the warning does not fail validation.
- **Evidence:** [[2026-12-04-skill-repo-conversion]]

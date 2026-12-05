---
name: Template Version
description: The template's version is 0.0.0 for good - it is copied, never released - so nothing bumps it and its release branch is always release/0.0.0 with release notes only. Template only; scripts/init.sh deletes this file.
tags:
  - agents/domain
  - area/template
related:
  - "[[0001-pin-template-at-0-0-0]]"
  - "[[template-init]]"
source-paths:
  - .claude-plugin/plugin.json
  - wiki/logs/0/0/0/CHANGELOG.md
updated: 2026-12-04
---

# Template Version

The template is never installed as a product; it is copied, and every copy starts its own version history from `0.0.0`. So the template's own version is `0.0.0` permanently. Why: [[0001-pin-template-at-0-0-0]].

## Carriers

| Carrier | Value |
|---------|-------|
| `.claude-plugin/plugin.json` `version` | `0.0.0` |
| Git tags and GitHub releases | None |
| Release notes | `wiki/logs/0/0/0/CHANGELOG.md` only |

## Rules and Invariants

- Never change `version` in `.claude-plugin/plugin.json`, and never propose a bump for the template, whatever the change.
- Every task chain still ends on a release branch, and it is always `release/0.0.0`. It carries release notes only:
  - a new dated section at the top of `wiki/logs/0/0/0/CHANGELOG.md`, headed `## YYYY-MM-DD — {what changed}`, newest first, with `### Added`, `### Modified`, `### Deleted` subsections as needed;
  - closing the chain's task record and updating [[project-status]].
- The release task never touches `.claude-plugin/plugin.json`, never creates a tag, and never creates another `wiki/logs/` directory. `wiki/logs/0/0/0/` is the one log directory and grows a section per chain.
- A repository made from the template versions itself normally, from `0.0.0`; `scripts/init.sh` deletes this file and `wiki/logs/`.

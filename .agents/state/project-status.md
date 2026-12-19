---
name: Project Status
description: Current state of the repository, including implemented capabilities, validation health, and versions, as last verified.
tags:
  - agents/state
updated: 2026-12-14
---

# Project Status

> [!abstract] Snapshot
> The template is the Claude Code plugin `lxagents-template`, version `0.0.0` permanently, holding one example skill. `scripts/init.sh` renames a copy into a new skill repository. It was converted from a Rust Skill MCP server on 2026-12-04.

## Implemented Capabilities

- `skills/example-guide/`: the example skill, complete, see [[skill-format]]
- `skills/auto/` and `hooks/hooks.json`: the skill index printed at session start, complete, see [[plugin-layout]]
- Plugin and marketplace manifests: complete, see [[plugin-layout]]
- `scripts/init.sh`: complete, see [[template-init]]

## Build and Test Health

| Check | Command | Last Result | Verified |
|-------|---------|-------------|----------|
| Manifests, skills and agent docs | `scripts/validate.sh` | pass | 2026-12-04 |
| Plugin validator | `claude plugin validate .` | pass, `ICON_MISSING` warning | 2026-12-04 |
| Rename on a copy | `scripts/init.sh --org Acme-Corp --repo my-skills --force` in `/tmp` | pass | 2026-12-04 |

## Versions and Environment

- Plugin version `0.0.0`, in `.claude-plugin/plugin.json`. Nothing is built; `scripts/*.sh` need bash, and `scripts/validate.sh` uses `python3` or `node` for its JSON check.

## Last Change

- [[2026-12-14-repository-skill-folders|Move Repository Skills to Skill Folders]]

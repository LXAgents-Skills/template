---
name: Agent Entry File
description: Entry point for AI agents working in LXAgents-Skills/template. Summarizes the repository and links to detailed docs, skills, current state, and history.
tags:
  - agents/entry
updated: 2026-12-04
---

# Agent Entry File

> [!info] Audience
> This file and everything under `.agents/` are written for AI agents working in this repository. Human-facing documentation lives in `README.md` and `wiki/`.

This repository is `LXAgents-Skills/template`. Its product is the Agent Skills under `skills/`, shipped as the Claude Code plugin `lxagents-template`, which is also its own one-plugin marketplace. Each skill is installed as `lxagents-template:{skill-name}`. There is no server and no build step.

<!-- template-only -->
This repository is also the template every new LXAgents-Skills skill repository starts from. A copy is renamed with `scripts/init.sh --org <Org> --repo <repo>`, which removes every `template-only` block, this one included. Its version is `0.0.0` permanently: read [Template Version](.agents/template/template-version.md) before touching `.claude-plugin/plugin.json` `version`, a release branch, a tag, or `wiki/logs/`. How `init.sh` works: [Template Init](.agents/template/template-init.md).
<!-- /template-only -->

## Tech Stack

- Markdown skills (`SKILL.md` with YAML frontmatter), Claude Code plugin manifests in JSON.
- Bash scripts in `scripts/`; `scripts/validate.sh` uses `python3` or `node` for its JSON check.

## Repository Map

| Path | Purpose |
|------|---------|
| `skills/{skill-name}/SKILL.md` | The product: one Agent Skill per folder |
| `.claude-plugin/` | `plugin.json` and `marketplace.json` |
| `scripts/validate.sh` | Validates manifests, skills, and agent docs |
| `scripts/init.sh` | Renames a fresh copy of the template; a no-op once run |
| `README.md`, `wiki/` | Human documentation |
| `.claude/CLAUDE.md` | Imports this file for Claude Code |

## Key Boundaries

- A skill's folder name is its `name`; its `description` is its only trigger. See [Skill Format](.agents/plugin/skill-format.md).
- Nothing is built or served. Do not add a server, a build step, or build output. See [Plugin Layout](.agents/plugin/plugin-layout.md).

## Documentation

- [Plugin Layout](.agents/plugin/plugin-layout.md): manifests, folders, scripts, and what must not be introduced
- [Skill Format](.agents/plugin/skill-format.md): the rules every `skills/*/SKILL.md` follows
<!-- template-only -->
- [Template Version](.agents/template/template-version.md): the template stays at `0.0.0`; what its release task contains
- [Template Init](.agents/template/template-init.md): what `scripts/init.sh` changes, and the template-only markers
<!-- /template-only -->

## Skills

- [Add a Skill](.agents/skills/authoring/add-a-skill.md): add, rename, change, or remove a skill in `skills/`
- [Maintain Agent Docs](.agents/skills/agent-docs/maintain-agent-docs.md): how this repository's agent docs are organized and kept current

## State and History

- [Project Status](.agents/state/project-status.md): current state of the repository
- [Open Work](.agents/state/open-work.md): in-progress and planned work
- [Known Issues](.agents/state/known-issues.md): known bugs and limitations
- [History Index](.agents/history/history-index.md): chronological record of changes
- [Decisions Index](.agents/decisions/decisions-index.md): significant technical decisions

## Working Rules

- Before starting a task, read Project Status and Open Work.
- After changing the repository, update the affected `.agents/` files and add a history entry, as described in [Maintain Agent Docs](.agents/skills/agent-docs/maintain-agent-docs.md).
- Never write the content of MCP servers, plugins, or external skills into this repository. This repository's own `skills/` are the only exception, because they are the product.
- Never change `version` in `.claude-plugin/plugin.json` without the owner's approval.
- Never write a link or identifier for an assistant or tool session into a file, commit, branch, tag, or pull request.

---
name: Plugin Layout
description: How this repository is shaped as a Claude Code plugin and one-plugin marketplace - the manifests, the folders, the scripts, and what must not be introduced.
tags:
  - agents/domain
  - area/plugin
related:
  - "[[skill-format]]"
  - "[Add a Skill](../skills/add-a-skill/SKILL.md)"
source-paths:
  - .claude-plugin/
  - skills/
  - scripts/
updated: 2026-12-04
---

# Plugin Layout

The repository is the Claude Code plugin `lxagents-template` and the marketplace that lists it. Its skills are plain `SKILL.md` folders, so other Agent Skills clients can read them too.

## Structure

| Path | Role |
|------|------|
| `.claude-plugin/plugin.json` | Plugin manifest: `name`, `displayName`, `version`, `description`, `author`, `repository`, `license`, `keywords` |
| `.claude-plugin/marketplace.json` | Marketplace manifest: `name`, `owner`, one plugin entry with `"source": "./"` |
| `skills/{skill-name}/SKILL.md` | One skill per folder, with optional files beside it (for example `references/`) |
| `skills/auto/SKILL.md` | Index of every skill: title, id, description, trigger, untrigger; printed at session start |
| `hooks/hooks.json` | SessionStart hook that prints `skills/auto/SKILL.md` |
| `scripts/validate.sh` | Checks both manifests are JSON, every skill's frontmatter, that `auto` lists every skill with its own id and description, that no other skill names a skill, and agent-doc frontmatter and unique file names |
| `scripts/init.sh` | Renames a fresh copy of the template; exits 0 with "already initialized" once the plugin has the target name |
| `.claude/CLAUDE.md` | Imports `AGENTS.md` (`@../AGENTS.md`) and nothing else |
| `wiki/` | Human guides and information pages, plain Markdown without frontmatter |
| `wiki/logs/{Major}/{Minor}/{Patch}/CHANGELOG.md` | Release notes |

## Rules and Invariants

- The plugin name in both manifests and the marketplace name are the same string, `lxagents-template`. Skills are namespaced by it: `lxagents-template:{skill-name}`.
- `version` lives only in `.claude-plugin/plugin.json`. Changing it is a release and needs the owner's approval.
- Install routes documented for people: `/plugin install lxagents-template --marketplace LXAgents-Skills/template`, or `git clone https://github.com/LXAgents-Skills/template` and `claude --plugin-dir <clone>`. Keep the first one verbatim in `README.md`; `claude plugin validate .` looks for it.
- Run before every commit:
  ```bash
  scripts/validate.sh
  claude plugin validate .
  ```
- `claude plugin validate .` warns `ICON_MISSING` because there is no icon; that warning is accepted.

## Must Not Be Introduced

- A server, a build step, build output, or a runtime dependency.
- A list of skills outside `skills/` (each skill's `description` is its own trigger; there is no hub file).
- Plugin, MCP server, or skill content from another repository.

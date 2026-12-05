# Architecture

## Files, not a server

The repository is a Claude Code plugin and a marketplace that lists it.

| Path | What it is |
|---|---|
| `.claude-plugin/plugin.json` | The plugin: name `lxagents-template`, version, description, author, repository, licence |
| `.claude-plugin/marketplace.json` | The marketplace: one plugin, whose source is this repository (`./`) |
| `skills/{skill-name}/SKILL.md` | One skill: frontmatter `name` and `description`, then the body |
| `scripts/validate.sh` | Checks the manifests, every skill, and the agent docs |
| `scripts/init.sh` | Renames a fresh copy of the template |
| `AGENTS.md`, `.agents/` | Context for AI agents working on this repository |

## How a skill is picked

Claude Code reads each skill's `name` and `description` when the plugin loads. When a request
matches a description, the agent loads that skill's body, and any file beside it only if the
body points to it. That is why a description says when to use the skill, not only what it is.

## Why there is no build

A skill is a markdown file. Editing it is releasing it to anyone who pulls the change; there is
no binary to rebuild and no process to restart, only a new session.

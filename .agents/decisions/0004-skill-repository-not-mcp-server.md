---
name: 0004 Skill Repository, Not an MCP Server
description: The template is a Claude Code plugin and one-plugin marketplace of Agent Skills, one skill folder per former tool, with no server and no build step.
tags:
  - agents/decision
date: 2026-12-04
status: accepted
related:
  - "[[0003-rust-server-on-rmcp]]"
  - "[[plugin-layout]]"
  - "[[2026-12-04-skill-repo-conversion]]"
---

# 0004 Skill Repository, Not an MCP Server

Supersedes [[0003-rust-server-on-rmcp]].

## Context

The organization moved its repositories from Skill MCP servers to skill repositories. The template must produce the new shape.

## Decision

- The repository is the plugin `lxagents-template` in `.claude-plugin/plugin.json` and its own marketplace in `.claude-plugin/marketplace.json` (`"source": "./"`).
- Each former `content/` file is one skill, `skills/{skill-name}/SKILL.md`. The skill name is the old tool ID without its prefix, underscores to hyphens.
- Each skill's `description` carries the trigger the automation hub used to give its tool; the hub is gone.
- `AGENTS.md` and `.agents/` follow the memory layout: domain folders, `skills/`, `state/`, `history/`, `decisions/`.

## Consequences

- No build, no transport, no token, no tool IDs. `scripts/validate.sh` and `claude plugin validate .` are the checks.
- Skills are namespaced by the plugin: `lxagents-template:{skill-name}`.
- Server-only rules (tool IDs, HTTP auth, the automation hub) no longer apply and were dropped.

## Evidence

- [[2026-12-04-skill-repo-conversion]]
- `.claude-plugin/plugin.json`, `skills/`

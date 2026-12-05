# Overview

`LXAgents-Skills/template` is the Claude Code plugin `lxagents-template`. Every folder in
`skills/` is one Agent Skill, installed as `lxagents-template:{skill-name}`. Each skill's
description says when to use it, so an agent picks the right one without a list to read first.

<!-- template-only -->
It is also the starting point for every new skill repository in the organization: create a
repository from it on GitHub, run `scripts/init.sh`, and replace `skills/`. See
[Create a new repository](../guides/create-a-new-repository.md).

The template's own version is always `0.0.0`. It is copied, never released, so each new
repository starts its version history from zero.
<!-- /template-only -->

| Surface | How |
|---|---|
| Claude Code | `/plugin install lxagents-template --marketplace LXAgents-Skills/template`, or `claude --plugin-dir <clone>` |
| Other Agent Skills clients | Read `skills/{skill-name}/SKILL.md` directly |

Nothing is built, served or run: the skills are markdown files.

---
name: 2026-11-11 Build the Template Repository
description: Built LXAgents-Skills/template as a JavaScript Skill MCP server that new Skill MCP repositories were copied from and renamed with npm run init.
tags:
  - agents/history
  - area/template
date: 2026-11-11
---

# 2026-11-11 Build the Template Repository

## Summary

The repository started as a licence and a one-line README. It became a read-only Skill MCP server serving every file in `content/` as a tool, plus `npm run init` to rename a copy, so a new Skill MCP repository was never written from scratch. Converted from the task record `.agents/memory/tasks/template-repo.md`.

## Changes

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | Task record, `.gitignore`, `.gitattributes` | `plan/template-repo` | #1 |
| 2 | Server, `content/automation.md` hub, example tool, tests, Docker | `feat/server` | #2 |
| 3 | `npm run init` renames a copy | `feat/init-script` | #3 |
| 4 | `AGENTS.md`, `.agents/` rules and indexes, `wiki/` guides, README | `docs/authoring-guide` | #4 |
| 5 | Version `0.1.0` and changelog | `release/0.1.0` | #5 |

- Server layout followed `LXAgents-Skills/security`; `src/identity.js` was the only file naming the server; tool IDs `{org}_{repo}_{base}`, at most 64 characters, enforced at boot.
- `init` rewrote identity, package and lockfile, swapped prefix, slug and server ID in docs, dropped `<!-- template-only -->` blocks and the create-a-new-repository guide, cleared history, and refused to run on the template without `--force`.
- `.gitignore` kept `.agents/plans/` out of history.

## Verification

- 38 tests passed at task 4.

## Follow-ups

- [ ] The owner ticks **Template repository** in the GitHub settings and deletes merged branches (recorded at the time).

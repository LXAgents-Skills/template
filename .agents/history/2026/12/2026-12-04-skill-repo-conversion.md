---
name: 2026-12-04 Convert the Template to a Skill Repository
description: Task record for turning the template from a Rust Skill MCP server into a Claude Code plugin of Agent Skills, renamed by scripts/init.sh, with agent docs in the memory layout.
tags:
  - agents/history
  - area/plugin
date: 2026-12-04
related:
  - "[[open-work]]"
---

# 2026-12-04 Convert the Template to a Skill Repository

## Summary

The template stops being a Rust Skill MCP server. It becomes a Claude Code plugin, `lxagents-template`, that is also its own one-plugin marketplace and holds Agent Skills under `skills/{skill-name}/SKILL.md`. `cargo xtask init` is replaced by `scripts/init.sh --org <Org> --repo <repo>`. `AGENTS.md` and `.agents/` move to the memory layout (domain folders, `skills/`, `state/`, `history/`, `decisions/`). The version stays `0.0.0`.

## Tasks

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | This record and the minimal memory skeleton | `plan/skill-repo` | #19 |
| 2 | Remove the Rust server; `content/` to `skills/`; plugin manifests, `scripts/validate.sh`, `scripts/init.sh` | `refactor/skill-repo` | #20 |
| 3 | `AGENTS.md` and `.agents/` in the memory layout; `README.md` and `wiki/` for a skill repository | `docs/agents-memory` | #21 |
| 4 | Release notes in `wiki/logs/0/0/0/CHANGELOG.md`; close this record | `release/0.0.0` | #22 |

Each branch stacks on the one before it.

## Constraints

- The version is `0.0.0` permanently. `.claude-plugin/plugin.json` keeps `"version": "0.0.0"`. The release branch is `release/0.0.0` and carries release notes only, appended to `wiki/logs/0/0/0/CHANGELOG.md`. No tag.
- `<!-- template-only -->` ... `<!-- /template-only -->` stays the marker pair for text true only of the template.
- One example skill stays: `skills/example-guide/SKILL.md`, from `content/example/example-guide.md`.

## Progress

### Task 1 — plan/skill-repo

Landed: this record, `.agents/history/history-index.md`, and the in-flight item in `.agents/state/open-work.md`. Nothing else under `.agents/` is converted or deleted yet; the old `.agents/index/`, `.agents/memory/`, `.agents/rules/` and `.agents/wiki/` stay until task 3.

### Task 2 — refactor/skill-repo

Landed. The Rust server is removed: `src/`, `build.rs`, `Cargo.toml`, `Cargo.lock`, `tests/`, `xtask/`, `.cargo/`, `Dockerfile`, `.dockerignore`, and `content/` with its hub `content/automation.md`. `.gitignore` no longer lists `/target/` or `mcps/`.

- `skills/example-guide/SKILL.md`: the one example skill, from `content/example/example-guide.md`; its description now carries the trigger the hub row gave it.
- `.claude-plugin/plugin.json` (`lxagents-template`, version `0.0.0`) and `.claude-plugin/marketplace.json` (one plugin, source `./`).
- `scripts/validate.sh`: checks the manifests, every `skills/*/SKILL.md`, and agent-doc frontmatter and unique file names.
- `scripts/init.sh --org <Org> --repo <repo> [--description <text>] [--force]`: replaces `cargo xtask init`. It rewrites the plugin name, display name, repository URL, description, owner and keywords in both manifests; replaces `LXAgents-Skills/template`, `lxagents-template` and `LXAgents Template` in every markdown file outside `scripts/`; strips `<!-- template-only -->` blocks (markers on their own lines); removes `wiki/guides/create-a-new-repository.md`, `.agents/template/`, `wiki/logs/`, the history entries and the decisions; writes fresh state files, history index, decisions index and one `{date}-initialize-from-template` entry; then runs `scripts/validate.sh`. It refuses when a git remote points at the template unless `--force`, refuses a copy whose plugin is not `lxagents-template`, and exits 0 with "already initialized" when the plugin already has the target name. The manifests are rewritten last, so an interrupted run is simply run again.
- So that `scripts/validate.sh` passes before the docs task: `AGENTS.md` gained its frontmatter, and `.agents/memory/tasks/template-version.md` became `template-version-pin.md` (it shared a file name with `.agents/rules/template-version.md`).

Checks: `scripts/validate.sh` OK (1 skill); `claude plugin validate .` passed with the icon warning and the README install-line advice (fixed in task 3). `scripts/init.sh` on a copy in `/tmp`: refused without `--force` (the copy's remote is the template), renamed to `Acme-Corp/my-skills` with it, and a second run reported "already initialized".

### Task 3 — docs/agents-memory

Landed. `AGENTS.md` and `.agents/` follow the memory layout; `README.md` and `wiki/` describe a skill repository.

- `AGENTS.md`: memory entry-file shape (frontmatter, map, boundaries, links, Working Rules). The "Shared instruction tools" table and every instruction to call `lxagents_skills_*` tools at session start are gone. Template-only text stays between the markers.
- Converted: `.agents/rules/repository.md` and `.agents/wiki/context/repository-map.md` became [[plugin-layout]] and [[skill-format]]; `.agents/rules/tool-authoring.md` became the procedure [Add a Skill](../../../skills/add-a-skill/SKILL.md); `.agents/rules/template-version.md` became the domain doc [[template-version]] plus [[0001-pin-template-at-0-0-0]], both removed by `scripts/init.sh`; [[template-init]] documents the script. [Maintain Agent Docs](../../../skills/maintain-agent-docs/SKILL.md) added.
- Dropped as server-only: `.agents/rules/tool-ids.md` (tool IDs and `OVERRIDE_BASES`), `.agents/rules/http-auth.md` (`MCP_AUTH_TOKEN`, `Host` check), `.agents/rules/automation-hub.md` (the `content/automation.md` hub).
- Deleted: `.agents/index/` (all six routers). Their role is taken by `AGENTS.md`, [[history-index]] and [[decisions-index]].
- `.agents/memory/tasks/*.md` became history entries dated from their own commits: [[2026-11-11-template-repo]], [[2026-11-11-template-version-pin]], [[2026-11-11-typescript-migration]], [[2026-11-15-rust-migration]]. Their decisions became [[0002-typescript-built-to-dist]] and [[0003-rust-server-on-rmcp]] (both superseded), and this conversion is [[0004-skill-repository-not-mcp-server]] and [[0005-rename-copies-with-init-sh]].
- State: [[project-status]], [[known-issues]] (no plugin icon) added; [[open-work]] updated.
- `wiki/guides/add-a-tool.md` became `add-a-skill.md`; `create-a-new-repository.md` describes `scripts/init.sh`; `install-by-git-clone.md` installs the plugin from its marketplace or a clone; `wiki/information/overview.md` and `architecture.md` rewritten; `wiki/environments/` (Docker, environment variables) deleted.
- `README.md` rewritten with the install line `claude plugin validate .` asks for. `.claude/CLAUDE.md` still only imports `AGENTS.md`; its comment no longer names another plugin.
- `scripts/init.sh` writes a known issue for the missing icon into the fresh `known-issues.md`.

### Task 4 — release/0.0.0

Landed. A dated "Convert to a skill repository" section at the top of `wiki/logs/0/0/0/CHANGELOG.md`. `.claude-plugin/plugin.json` stays at `0.0.0`; no tag. PR column filled. The open-work item is removed and [[project-status]] updated. Record done.

## Verification

- `scripts/validate.sh`: `OK: 1 skill(s) valid`.
- `claude plugin validate .`: passed, one warning, `ICON_MISSING` (see [[known-issues]]).
- `scripts/init.sh` on a copy in `/tmp`: refused without `--force` while the remote was the template; renamed to `LXAgents-Skills/my-skills` with `--force`; a second run reported "already initialized"; with a non-template remote it ran without `--force`. In each copy `scripts/validate.sh` and `claude plugin validate .` passed, every wikilink resolved, and no template-only text remained.

## Agent Docs Updated

- `AGENTS.md`, [[plugin-layout]], [[skill-format]], [[template-version]], [[template-init]], [Add a Skill](../../../skills/add-a-skill/SKILL.md), [Maintain Agent Docs](../../../skills/maintain-agent-docs/SKILL.md), [[project-status]], [[open-work]], [[known-issues]], [[history-index]], [[decisions-index]], decisions 0001 to 0005, and four converted history entries.

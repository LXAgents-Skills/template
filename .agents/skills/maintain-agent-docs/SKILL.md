---
name: maintain-agent-docs
description: How AGENTS.md and .agents/ are organized in this repository and how to keep them current. Use it in every task that changes the repository.
metadata:
  tags: agents/skill area/agent-docs
  updated: "2026-12-14"
---

# Maintain Agent Docs

Keeps `AGENTS.md` and `.agents/**` accurate after every change to this repository.

## Scope and Audience

- `AGENTS.md` and `.agents/**` are written for AI agents. Human-facing documentation lives in `README.md` and `wiki/`.
- These docs describe only this repository. Other repositories are named in plain text, at the contract level, never linked.
- Update `AGENTS.md` and `.agents/**` in every task that changes the repository, before reporting the task complete.
- Never write the content of MCP servers, plugins, or external skills into this repository. Describe `skills/` by its structure in agent docs; the skills themselves are the product.

## Folder Map

| Folder | Holds |
|--------|-------|
| `.agents/plugin/` | Domain docs: the plugin layout and the skill format |
| `.agents/skills/` | Procedures for this repository only, one per folder: `{skill-name}/SKILL.md`. Read one only when `AGENTS.md`, an agent doc, or the user names it. |
| `.agents/state/` | `project-status.md`, `open-work.md`, `known-issues.md` |
| `.agents/history/` | `history-index.md` and `{YYYY}/{MM}/{YYYY-MM-DD}-{slug}.md` entries |
| `.agents/decisions/` | `decisions-index.md` and `{NNNN}-{slug}.md` records |
| `.agents/plans/` | Untracked working plans, ignored by `.gitignore` |

<!-- template-only -->
In the template only, `.agents/template/` holds domain docs about the template's version and `scripts/init.sh`; `scripts/init.sh` removes it.
<!-- /template-only -->

## Naming, Links, and Frontmatter

- File names are lowercase kebab-case and unique across `.agents/`, except `SKILL.md`.
- Inside `.agents/`, link with wikilinks by file name: `[[project-status]]`. Link a repository skill by relative path, because every one is `SKILL.md`. `AGENTS.md` uses relative Markdown links.
- Every file starts with frontmatter whose first two keys are `name` (a title) and `description`, and carries exactly one type tag: `agents/entry`, `agents/domain`, `agents/skill`, `agents/state`, `agents/history`, or `agents/decision`.

## Steps

1. Read `AGENTS.md`, [[project-status]], [[open-work]], and [[known-issues]].
2. While working, update the domain doc, skill, or state file that each change makes inaccurate.
3. Record a significant technical choice as a new decision and add it to [[decisions-index]].
4. For work split into stacked tasks, the task record is a history entry created by the first task; each later task appends its own `### Task k — {branch}` section in the same commit as its work, and the item stays in [[open-work]] until the last task closes it.
5. At the end, write a history entry under `.agents/history/{YYYY}/{MM}/`, add it to the top of [[history-index]], and update the Last Change link in [[project-status]].
6. Run `scripts/validate.sh` and `claude plugin validate .`, and fix every failure.

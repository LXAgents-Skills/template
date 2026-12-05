---
name: Template Init
description: What scripts/init.sh changes when it renames a fresh copy of the template, how template-only text is marked, and how to keep the script in step with the files it rewrites. Template only; scripts/init.sh deletes this file.
tags:
  - agents/domain
  - area/template
related:
  - "[[0005-rename-copies-with-init-sh]]"
  - "[[template-version]]"
source-paths:
  - scripts/init.sh
updated: 2026-12-04
---

# Template Init

`scripts/init.sh --org <Org> --repo <repo> [--description <text>] [--force]` turns a fresh copy of the template into a new skill repository. Why a shell script: [[0005-rename-copies-with-init-sh]].

## What It Changes

| Step | Effect |
|------|--------|
| Guards | Refuses when a git remote points at `LXAgents-Skills/template` unless `--force`; refuses when `plugin.json` does not name `lxagents-template`; exits 0 with "already initialized" when it already names the target plugin. |
| Remove | `wiki/guides/create-a-new-repository.md`, `.agents/template/`, `wiki/logs/`, `.agents/history/{YYYY}/`, `.agents/decisions/{NNNN}-*.md`. |
| Rename | In every `*.md` outside `.git/` and `scripts/`: `LXAgents-Skills/template` to `{Org}/{repo}`, `lxagents-template` to the new plugin name, `LXAgents Template` to the new display name. |
| Strip | Every `<!-- template-only -->` ... `<!-- /template-only -->` block, markers included. |
| Fresh skeleton | `.agents/state/*.md`, `.agents/history/history-index.md`, `.agents/decisions/decisions-index.md`, and `.agents/history/{YYYY}/{MM}/{date}-initialize-from-template.md`, dated by `date +%F`. |
| Manifests, last | `.claude-plugin/marketplace.json` and `plugin.json`: name, display name, repository URL, description, owner and author, keywords. |
| Check | Runs `scripts/validate.sh` and writes pass or fail into the new status and history entry. |

The plugin name is the org's first word and the repo, lowercased: `LXAgents-Skills` and `my-skills` give `lxagents-my-skills`.

## Rules and Invariants

- Text true only of the template goes between `<!-- template-only -->` and `<!-- /template-only -->`, each marker on a line of its own. A marker inside a sentence is not recognised; an unclosed block makes `init.sh` fail.
- Never put a marker inside frontmatter.
- A file that survives `init.sh` must not wikilink to a file it removes (history entries, decisions, this folder). Put such links inside a template-only block or in a file that is removed.
- When a manifest key, a template-only file, or the template's name changes, update `TEMPLATE_ONLY` and the constants at the top of `scripts/init.sh` in the same commit.

## Verification

Test on a copy, never on the checkout:

```bash
rm -rf /tmp/init-test && cp -r . /tmp/init-test && cd /tmp/init-test
scripts/init.sh --org Acme-Corp --repo my-skills          # refused: the remote is the template
scripts/init.sh --org Acme-Corp --repo my-skills --force
scripts/init.sh --org Acme-Corp --repo my-skills --force  # already initialized
scripts/validate.sh && claude plugin validate .
```

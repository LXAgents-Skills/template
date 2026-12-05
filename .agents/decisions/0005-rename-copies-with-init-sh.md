---
name: 0005 Rename Copies with scripts/init.sh
description: A copy of the template is renamed by a small bash script, scripts/init.sh, that rewrites the manifests and docs and starts a fresh .agents/ skeleton.
tags:
  - agents/decision
date: 2026-12-04
status: accepted
related:
  - "[[template-init]]"
  - "[[2026-12-04-skill-repo-conversion]]"
---

# 0005 Rename Copies with scripts/init.sh

## Context

`cargo xtask init` needed the Rust toolchain, which the skill repository no longer has.

## Decision

- `scripts/init.sh --org <Org> --repo <repo> [--description <text>] [--force]`, bash with POSIX tools only (`sed`, `awk`, `find`), no `sed -i`.
- The plugin name is the org's first word plus the repo, lowercased, as the server IDs were (`lxagents-{repo}`).
- It refuses when a git remote points at the template unless `--force`, and is safe to run twice: once the plugin has the target name it reports "already initialized" and changes nothing. The manifests are rewritten last, so an interrupted run is simply run again.
- It stays in the new repository, like `xtask` did, rather than deleting itself.
- No `--dry-run`: the change is reviewed with `git diff` on a clean tree.

## Consequences

The script holds the template's name, slug and template-only paths as constants; they change together with the files they name.

## Evidence

- `scripts/init.sh`
- [[2026-12-04-skill-repo-conversion]]

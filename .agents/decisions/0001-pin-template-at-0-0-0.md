---
name: 0001 Pin the Template at 0.0.0
description: The template's version stays 0.0.0 permanently and its release branch is always release/0.0.0, carrying release notes only.
tags:
  - agents/decision
date: 2026-11-11
status: accepted
related:
  - "[[template-version]]"
  - "[[2026-11-11-template-version-pin]]"
---

# 0001 Pin the Template at 0.0.0

## Context

The template was first released as `0.1.0`. It is never installed as a product, only copied, so a version above `0.0.0` would be inherited by nobody and would claim a release nothing consumes.

## Decision

The template's version is `0.0.0` for good. Every task chain ends on `release/0.0.0`, which adds a dated section to the one rolling changelog, `wiki/logs/0/0/0/CHANGELOG.md`. No tag. The `0.1.0` notes were folded into that changelog and `wiki/logs/0/1/0/` was removed.

## Consequences

- Repositories made from the template start their own versioning from `0.0.0`.
- The version carrier is `.claude-plugin/plugin.json` since the skill-repository conversion (earlier `package.json`, then `Cargo.toml`).

## Evidence

- [[2026-11-11-template-version-pin]]
- `wiki/logs/0/0/0/CHANGELOG.md`

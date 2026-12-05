---
name: 2026-11-11 Pin the Template at 0.0.0
description: Moved the template from 0.1.0 to 0.0.0 permanently, folded its release notes into one rolling changelog, and made init remove the version pin from copies.
tags:
  - agents/history
  - area/template
date: 2026-11-11
related:
  - "[[0001-pin-template-at-0-0-0]]"
---

# 2026-11-11 Pin the Template at 0.0.0

## Summary

The owner wanted the template at `0.0.0` for good, since it is copied and never installed. Converted from the task record `.agents/memory/tasks/template-version.md`. Decision: [[0001-pin-template-at-0-0-0]].

## Changes

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | Task record | `plan/template-version` | #6 |
| 2 | Version files and a version test; `init` removes it | `feat/version-pin` | #7 |
| 3 | `.agents/rules/template-version.md`, `AGENTS.md`, indexes, guide | `docs/version-pin` | #8 |
| 4 | Rolling changelog, close the record | `release/0.0.0` | #9 |

- `package.json` and the lockfile at `0.0.0`; `test/template-version.test.js` guarded them.
- `wiki/logs/0/0/0/CHANGELOG.md` became the one rolling changelog; `wiki/logs/0/1/0/` was removed.
- Rules set aside by the owner's instruction: "never delete a version directory", and "`release/{version}` names the version it ships".

## Verification

- 39 tests passed.

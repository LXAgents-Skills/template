---
name: 2026-11-11 Migrate the Template to TypeScript
description: Converted the template's server, tests and init script from JavaScript to strict TypeScript compiled to dist/, version still 0.0.0.
tags:
  - agents/history
  - area/template
date: 2026-11-11
related:
  - "[[0002-typescript-built-to-dist]]"
---

# 2026-11-11 Migrate the Template to TypeScript

## Summary

Every `.js` in `src/`, `test/` and `scripts/` became `.ts`, built by `tsc` to `dist/`. Tool IDs, the surface, SDK calls and HTTP auth were unchanged. Converted from the task record `.agents/memory/tasks/typescript-migration.md`. Decision: [[0002-typescript-built-to-dist]].

## Changes

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | Task record | `plan/typescript-migration` | #10 |
| 2 | Latest dependencies, clean audit | `build/dependencies` | #11 |
| 3 | tsconfig, conversion, scripts, init, Docker | `refactor/typescript` | #12 |
| 4 | Rules, README, wiki, agent wiki | `docs/typescript` | #13 |
| 5 | Changelog, close the record | `release/0.0.0` | #14 |

- Rule set aside by the owner's instruction: "no build step".
- Two gaps from an earlier bootstrap were fixed: the init test asserted any new-prefix ID, and the repository map's version-test row became a template-only note.

## Verification

- `npm run build` and `npm run typecheck` clean; 38 tests passed; `npm audit` 0 vulnerabilities.

---
name: 0002 TypeScript Built to dist
description: The template's server was written in strict TypeScript and compiled by tsc to a git-ignored dist/ built on npm install.
tags:
  - agents/decision
date: 2026-11-11
status: superseded
related:
  - "[[0003-rust-server-on-rmcp]]"
  - "[[2026-11-11-typescript-migration]]"
---

# 0002 TypeScript Built to dist

Superseded by [[0003-rust-server-on-rmcp]].

## Context

The owner asked every Node.js repository in the organization to move from JavaScript to TypeScript.

## Decision

Strict NodeNext TypeScript; `tsc` builds `src/` into `dist/`, which is git-ignored and built by `prepare` on `npm install`. `scripts/` ran through `tsx`. Tests spawned the server from source.

## Consequences

The server gained a build step. A committed `dist/` was ruled out because it would drift from `src/`.

## Evidence

- [[2026-11-11-typescript-migration]]

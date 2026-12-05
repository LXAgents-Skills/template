---
name: 2026-11-15 Migrate the Template to Rust
description: Rewrote the template's server, tests and init in Rust on rmcp and axum, with content compiled in and cargo xtask init, version still 0.0.0.
tags:
  - agents/history
  - area/template
date: 2026-11-15
related:
  - "[[0003-rust-server-on-rmcp]]"
---

# 2026-11-15 Migrate the Template to Rust

## Summary

The TypeScript server was replaced by one Rust binary, `lxagents-template`, on `rmcp` 3.10 and `axum` 0.8, with behaviour preserved: same tool IDs, boot refusals, HTTP routes, `MCP_AUTH_TOKEN` rule and environment variables. Converted from the task record `.agents/memory/tasks/rust-migration.md` (work started 2026-11-14). Decision: [[0003-rust-server-on-rmcp]].

## Changes

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | Task record | `plan/rust-migration` | #15 |
| 2 | Rust server, tests, `cargo xtask init`, Docker; TypeScript removed | `refactor/rust` | #16 |
| 3 | Rules, README, `AGENTS.md`, both wikis | `docs/rust` | #17 |
| 4 | Changelog, close the record | `release/0.0.0` | #18 |

- Rules set aside by the owner's instruction: "`tsc` is the only build", "SDK calls are not changed for style", and asking before opening or merging pull requests.

## Verification

- `cargo test --workspace` 58 passed; clippy and rustfmt clean; stdio and HTTP answered by hand.
- Not verified: the Docker image (no daemon); `cargo audit` not installed.

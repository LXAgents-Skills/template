---
name: 0003 Rust Server on rmcp and axum
description: The template's server was rewritten in Rust on the official MCP SDK rmcp with axum for HTTP, content compiled in by build.rs, renamed by cargo xtask init.
tags:
  - agents/decision
date: 2026-11-15
status: superseded
related:
  - "[[0002-typescript-built-to-dist]]"
  - "[[0004-skill-repository-not-mcp-server]]"
  - "[[2026-11-15-rust-migration]]"
---

# 0003 Rust Server on rmcp and axum

Supersedes [[0002-typescript-built-to-dist]]. Superseded by [[0004-skill-repository-not-mcp-server]].

## Context

The owner asked every repository in the organization to move to Rust on the official MCP Rust SDK with axum.

## Decision

One binary, `lxagents-template`, with `content/` embedded at build time by `build.rs`; a hand-written `rmcp` `ServerHandler`; stateless Streamable HTTP with JSON responses behind a single axum `Host` check and a bearer check; `cargo xtask init` to rename copies; `Cargo.lock` committed; `rust-version = "1.88"`.

## Consequences

A content edit needed a rebuild. All of it was removed by the skill-repository conversion.

## Evidence

- [[2026-11-15-rust-migration]]

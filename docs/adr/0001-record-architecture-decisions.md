# ADR-0001: Record architecture decisions

- **Status:** Accepted
- **Date:** 2026-11-29

## Context

Reviewers (and future me) need to understand *why* the system looks the way it does, not just *what* it is. Decisions buried in commit messages or memory get lost.

## Decision

Every significant technical choice is recorded as a short Architecture Decision Record in `docs/adr/`, numbered sequentially, using [`0000-template.md`](0000-template.md).

A decision is "significant" if a senior reviewer might reasonably ask "why not Y?" — e.g. engine choice, storage format, partitioning strategy, batch vs. streaming, consistency guarantees.

## Consequences

- ✅ Trade-offs are explicit and reviewable; the README links to them.
- ⚠️ Small overhead per decision (~15 minutes).
- 🔁 Superseded ADRs are kept and marked, never deleted.

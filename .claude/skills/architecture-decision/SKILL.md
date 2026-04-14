---
name: architecture-decision
description: "Write an Architecture Decision Record (ADR) documenting a technical decision with context, options, and rationale."
argument-hint: "<decision-topic>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, AskUserQuestion
model: sonnet
agent: technical-director
---

# Architecture Decision Record

## Input
Decision topic as argument (e.g., "hot-update-strategy", "world-partitioning", "combat-netcode")

## ADR Template

Write to `docs/architecture/adr-NNNN-<topic>.md`:

```markdown
# ADR-NNNN: [Title]

**Status**: Proposed | Accepted | Deprecated | Superseded
**Date**: YYYY-MM-DD
**Deciders**: [who participated]

## Context
What is the issue we're facing? Why does this decision matter?

## Decision Drivers
- [driver 1]
- [driver 2]

## Considered Options
1. **Option A** — [description]
2. **Option B** — [description]
3. **Option C** — [description]

## Decision Outcome
Chosen: **Option X** because [rationale]

### Consequences
- Good: [positive outcome]
- Bad: [trade-off or risk]
- Neutral: [side effect]

## Implementation Notes
- Files to create/modify
- Key code patterns to follow
- Migration steps if applicable
```

## Process
1. Read related GDDs and existing ADRs
2. Present options with pros/cons
3. Get user decision
4. Write ADR with full rationale

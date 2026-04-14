---
name: create-epics
description: "Break down a system or feature area into Epics with clear scope, acceptance criteria, and dependencies."
argument-hint: "<system-name>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: sonnet
agent: producer
---

# Create Epics

## Input
System name from `design/gdd/` or system map

## Epic Template

Write to `production/epics/<epic-name>.md`:

```markdown
# Epic: [Name]

**System**: [parent system]
**Priority**: P0/P1/P2
**Dependencies**: [other epics that must complete first]

## Goal
[What this epic delivers to the player]

## Acceptance Criteria
- [ ] Criterion 1
- [ ] Criterion 2

## Stories (to be detailed with /create-stories)
1. [Story title]
2. [Story title]

## Technical Notes
- ET Components needed
- Network messages needed
- Config tables needed
```

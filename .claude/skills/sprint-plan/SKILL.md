---
name: sprint-plan
description: "Plan a development sprint by selecting stories, estimating capacity, and setting sprint goals."
argument-hint: "[sprint-number]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, AskUserQuestion
model: sonnet
agent: producer
---

# Sprint Planning

## Process

1. Read available stories from `production/epics/`
2. Review previous sprint results (if any)
3. Select stories for sprint based on:
   - Priority (P0 first)
   - Dependencies (unblocked stories)
   - Effort balance
4. Set sprint goal (1-2 sentence summary)
5. Write sprint plan to `production/sprints/sprint-NN.md`

## Sprint Plan Template

```markdown
# Sprint [N] — [Goal]

**Dates**: YYYY-MM-DD to YYYY-MM-DD
**Capacity**: [available effort]

## Stories
| # | Story | Epic | Effort | Status |
|---|-------|------|--------|--------|
| 1 | Story title | Epic name | M | Pending |

## Sprint Goal
[What we aim to achieve]

## Risks
- [Known risks or blockers]
```

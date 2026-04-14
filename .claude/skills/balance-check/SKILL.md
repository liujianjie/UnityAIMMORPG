---
name: balance-check
description: "Analyze numerical balance of a game system: damage formulas, stat scaling, economy flow, drop rates."
argument-hint: "<system-name>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion
model: sonnet
agent: systems-designer
---

# Balance Check

## Input
System name to check (e.g., "combat", "economy", "progression")

## Process

1. Read the system's GDD from `design/gdd/`
2. Read balance data from `design/balance/`
3. Read Luban config tables from `Tools/Luban/Datas/`
4. Analyze:
   - Are formulas producing reasonable ranges?
   - Is progression curve smooth or does it spike?
   - Are there degenerate strategies (always-optimal choices)?
   - Is economy in/out balanced?
5. Report findings and recommendations
6. Update balance docs if changes approved

---
name: prototype
description: "Quickly prototype a game mechanic or system to validate design before full implementation."
argument-hint: "<feature-to-prototype>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion
model: sonnet
---

# Quick Prototype

## Process

1. Read related GDD for the feature
2. Define prototype scope (what to test, what to skip)
3. Implement minimal version in `prototypes/` directory
4. Rules relaxed for prototypes:
   - Can use hardcoded values
   - Can skip network sync
   - Can use simplified architecture
5. Test and document findings
6. Decide: proceed to full implementation or redesign

## Output
- Prototype code in `prototypes/<feature-name>/`
- Findings document: what worked, what didn't, what to change for production

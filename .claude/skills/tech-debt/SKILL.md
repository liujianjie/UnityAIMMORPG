---
name: tech-debt
description: "Identify and track technical debt: shortcuts taken, patterns violated, known issues deferred."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: sonnet
agent: lead-programmer
---

# Tech Debt Audit

## Process

1. Scan codebase for:
   - TODO/FIXME/HACK comments
   - ET pattern violations (logic in Components, etc.)
   - Hardcoded values that should be in config
   - Missing error handling
   - Performance anti-patterns
2. Rate each item: severity (High/Medium/Low) × effort (S/M/L)
3. Write/update `docs/tech-debt.md`
4. Recommend items to address in next sprint

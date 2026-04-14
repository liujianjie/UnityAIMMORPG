---
name: design-review
description: "Review a design document for completeness, consistency with game pillars, and technical feasibility."
argument-hint: "<path-to-design-doc>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: sonnet
---

# Design Review

## Process

1. Read the design document
2. Read game pillars and related GDDs
3. Check against review criteria:
   - **Completeness**: All GDD sections filled? Edge cases covered?
   - **Consistency**: Aligns with game pillars? No conflicts with other systems?
   - **Feasibility**: Can ET Framework support this? Network implications considered?
   - **Balance**: Numbers make sense? Progression curve reasonable?
   - **Scope**: Is this achievable within project constraints?
4. Report findings with specific recommendations

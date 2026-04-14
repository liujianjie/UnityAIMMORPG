---
name: brainstorm
description: "Guided brainstorming for game concepts, systems, and features. Helps explore ideas and converge on decisions."
argument-hint: "[topic]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: opus
---

# Brainstorming Session

## Input
Topic provided as argument (e.g., "combat feel", "world structure", "social systems")

## Process

1. **Read existing context**: Check `design/gdd/` for related docs, `CLAUDE.md` for tech constraints
2. **Explore**: Present 3-5 directions with pros/cons
3. **Reference**: Cite real games as examples (Sekiro, Elden Ring, WoW, 天涯明月刀, 逆水寒)
4. **Converge**: Ask user to pick direction or combine
5. **Document**: Write result to `design/gdd/` or update existing doc

## Output
A documented decision or concept ready for `/design-system` to formalize into a GDD.

---
name: team-combat
description: "Orchestrate combat system development: coordinate gameplay-programmer, systems-designer, network-programmer, and technical-artist for combat features."
argument-hint: "<combat-feature>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: sonnet
---

# Combat Team Orchestration

## Team
- **gameplay-programmer**: State machine, HitBox, skill implementation
- **systems-designer**: Damage formulas, balance data
- **network-programmer**: Combat netcode, server validation
- **technical-artist**: VFX, hit feedback, animation

## Process

1. Read combat GDD (`design/gdd/combat-system.md`)
2. Break feature into domain-specific tasks
3. Route each task to the right specialist
4. Coordinate shared interfaces (e.g., damage event format)
5. Integration test: all parts work together
6. Code review via lead-programmer

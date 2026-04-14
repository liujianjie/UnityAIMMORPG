---
name: team-world
description: "Orchestrate open-world development: coordinate world-builder, network-programmer, performance-analyst, and unity-specialist for world systems."
argument-hint: "<world-feature>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: sonnet
---

# Open World Team Orchestration

## Team
- **world-builder**: Terrain, chunk loading, LOD
- **network-programmer**: AOI, movement sync, world state
- **performance-analyst**: Chunk load times, draw calls, memory
- **unity-specialist**: URP terrain rendering, asset pipeline

## Process

1. Read open-world GDD (`design/gdd/open-world.md`)
2. Break feature into domain-specific tasks
3. Route each task to the right specialist
4. Key integration points:
   - Chunk loading ↔ YooAsset ↔ AOI
   - Player position ↔ Server AOI ↔ Client chunk manager
5. Performance validation at each milestone
6. Code review via lead-programmer

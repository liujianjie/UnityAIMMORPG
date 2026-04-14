---
name: map-systems
description: "Decompose game concept into a system map showing all major systems and their dependencies."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: sonnet
---

# System Mapping

## Process

1. Read game concept and existing GDDs from `design/gdd/`
2. Identify all game systems needed
3. Map dependencies between systems
4. Prioritize by: core gameplay impact → technical dependency → effort

## Output

Write to `design/system-map.md`:

```markdown
# System Map

## Core Systems (Must Have)
1. Combat System → depends on: Character, Skill, Network
2. Character System → depends on: Config
3. Skill System → depends on: Combat, Config, Network
4. Open World → depends on: Network, Asset Loading
5. Network Sync → depends on: ET Framework

## Infrastructure Systems
6. Hot-Update Pipeline (HybridCLR + YooAsset)
7. Config Pipeline (Luban)
8. UI Framework (FairyGUI)

## Content Systems (Build After Core)
9. Inventory/Equipment
10. Quest/Task
11. Dungeon/Instance
12. Social (Party, Guild, Chat)
13. Economy (Shop, Trading, Auction)

## Dependency Graph
[ASCII art or description of dependencies]
```

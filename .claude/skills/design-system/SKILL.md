---
name: design-system
description: "Write a structured Game Design Document (GDD) for a single game system. Covers overview, mechanics, data, UI, network, and edge cases."
argument-hint: "<system-name>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, AskUserQuestion
model: sonnet
agent: game-designer
---

# System Design Document

## Input
System name as argument (e.g., "combat", "open-world", "skill", "inventory", "social")

## GDD Template

Write to `design/gdd/<system-name>.md` with these sections:

```markdown
# [System Name] — Game Design Document

## 1. Overview
- Purpose and player experience goal
- How this system supports game pillars

## 2. Core Mechanics
- Rules and behaviors
- Player interactions
- State transitions

## 3. Data Model
- Key entities and their attributes
- Relationships between entities
- Config tables needed (Luban)

## 4. Formulas & Balance
- Mathematical models
- Key parameters (from Luban config)
- Balance considerations

## 5. UI Requirements
- Screens and panels needed
- Key information to display
- Player input flows

## 6. Network Considerations
- What is server-authoritative
- Message flow (C2S, S2C)
- Sync strategy
- Anti-cheat considerations

## 7. ET Implementation Notes
- Which Components to create (Model layer)
- Which Systems to create (Hotfix layer)
- Which ViewComponents needed (ModelView layer)
- Event flow

## 8. Edge Cases & Error Handling
- Disconnection during action
- Concurrent access
- Invalid state recovery

## 9. Dependencies
- Other systems this depends on
- Other systems that depend on this
```

## Process
1. Read game pillars and existing GDDs
2. Walk through each section with user, drafting incrementally
3. Write approved sections to file immediately
4. Update session state after each section

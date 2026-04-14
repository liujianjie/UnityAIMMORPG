---
name: create-stories
description: "Break an Epic into implementable user stories with acceptance criteria and effort estimates."
argument-hint: "<epic-file>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, AskUserQuestion
model: sonnet
agent: producer
---

# Create Stories from Epic

## Process

1. Read the Epic file
2. For each story:
   - Write user story format: "As a [player], I want [action] so that [benefit]"
   - Define acceptance criteria (testable conditions)
   - Estimate effort (S/M/L)
   - List technical tasks (Components, Systems, Messages, Config)
3. Append stories to the Epic file
4. Update session state

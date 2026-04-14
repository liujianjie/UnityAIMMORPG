---
name: dev-story
description: "Pick a user story, read its spec, route to the right programmer specialist, and implement it following ET patterns."
argument-hint: "<story-id or story-file>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: sonnet
agent: lead-programmer
---

# Develop a Story

## Process

1. Read the story file from `production/epics/` or argument
2. Read related GDD and ADR docs
3. Identify which specialist(s) needed
4. For each implementation unit:
   a. Propose code structure (Components, Systems, files)
   b. Get user approval
   c. Implement following ET patterns and coding standards
   d. Update session state
5. Run tests if applicable
6. Mark story as done when all acceptance criteria met

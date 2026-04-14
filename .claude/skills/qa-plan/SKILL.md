---
name: qa-plan
description: "Create test plan for a system or feature, covering unit tests, integration tests, and manual test cases."
argument-hint: "<system-name>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, AskUserQuestion
model: sonnet
agent: qa-lead
---

# QA Test Plan

## Process

1. Read the system's GDD and implementation code
2. Define test categories:
   - **Unit Tests**: Individual Component/System tests
   - **Integration Tests**: System interaction tests
   - **Network Tests**: Client-server message flow
   - **Performance Tests**: Frame budget, memory, bandwidth
   - **Manual Tests**: Gameplay feel, edge cases
3. Write test plan to `tests/<system-name>/test-plan.md`
4. Create test stub files

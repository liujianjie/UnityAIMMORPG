---
name: code-review
description: "Review code changes for ET pattern compliance, coding standards, performance, and correctness."
argument-hint: "[file-path or git diff range]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, Write, AskUserQuestion
model: sonnet
agent: lead-programmer
---

# Code Review

## Checklist

### ET Framework Compliance
- [ ] Components contain only data, no logic methods
- [ ] Systems are stateless static extension methods
- [ ] Correct layer: logic in Hotfix, display in HotfixView
- [ ] No Hotfix → ModelView reference
- [ ] Uses ETTask for async (not Coroutine/Task)
- [ ] Network messages defined in proto files

### Coding Standards
- [ ] Naming conventions followed
- [ ] No magic numbers (values from config)
- [ ] No GC allocation in hot paths

### Network
- [ ] Server-authoritative for game state changes
- [ ] Client sends intent, not result
- [ ] Messages rate-limited

### Performance
- [ ] Object pooling for frequent allocations
- [ ] No Find/GetComponent in loops
- [ ] Assets loaded via YooAsset (not Resources)

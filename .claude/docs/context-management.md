# Context Management

## Core Principle

> **Files are memory, not conversation.** Conversation is ephemeral and will be compressed.
> Disk files persist. Always write important state to files.

## Session State File

Location: `production/session-state/active.md`

This file tracks:
- Current task and progress checklist
- Key decisions made in this session
- Files being modified
- Unresolved issues / blockers
- Current Sprint/Epic/Story context

### Format
```markdown
# Active Session State

## Current Task
[What we're working on]

## Progress
- [x] Step 1 completed
- [ ] Step 2 in progress
- [ ] Step 3 pending

## Key Decisions
- Decided to use X approach because Y

## Modified Files
- path/to/file1.cs — added ComponentX
- path/to/file2.cs — modified SystemY

## Blockers
- [None / description of blocker]

## Context
- Sprint: [current sprint]
- Epic: [current epic]
- Story: [current story]
```

## Incremental File Writing Strategy

1. **Create file skeleton immediately** (all section headers, empty bodies)
2. **Discuss and draft each section** in conversation
3. **Write to file after each section is approved**
4. **Update session state** after each section
5. After writing, that section's discussion can safely be compressed

## Compression Strategy

- Proactive compression at 60-70% token usage
- Context budget: Lightweight (~3k), Medium (~8k), Heavy (~15k)
- Compression MUST preserve:
  - `active.md` reference
  - List of modified files
  - Architecture decisions
  - Sprint tasks
  - Agent call results
  - Test results
  - Unresolved blockers
  - Current task and step

## Session Crash Recovery

1. `session-start.sh` hook auto-detects `active.md`
2. Read full state file
3. Read partially completed files
4. Resume from next incomplete section/task

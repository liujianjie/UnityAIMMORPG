---
name: gate-check
description: "Verify phase completion criteria before proceeding to next development phase."
argument-hint: "<phase-number>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, Write, AskUserQuestion
model: sonnet
agent: qa-lead
---

# Phase Gate Check

## Gate Criteria by Phase

### Phase 1 — Project Skeleton
- [ ] Unity project compiles without errors
- [ ] ET ECS basic test passes (Entity/Component/System)
- [ ] KCP client-server communication works
- [ ] Claude Code workflow operational (/start works)

### Phase 2 — Infrastructure
- [ ] HybridCLR: code change → hot-load works
- [ ] YooAsset: asset loads in editor simulate mode
- [ ] Luban: config generates and loads correctly
- [ ] FairyGUI: basic UI panel displays
- [ ] ADRs 0001-0004 written and approved

### Phase 3 — Open World
- [ ] Test world (2km×2km) terrain loads by chunks
- [ ] Player can move in world, chunks stream around them
- [ ] 2 clients see each other via AOI
- [ ] Performance within budget (60 FPS PC, <200 draw calls)

### Phase 4 — Combat
- [ ] Basic attack combo works
- [ ] Dodge and parry functional
- [ ] Server-authoritative hit detection
- [ ] 2 clients can fight each other
- [ ] Monster AI responds to combat

### Phase 5 — Content
- [ ] Full gameplay loop: login → explore → fight → loot → equip
- [ ] Quest can be accepted, progressed, completed
- [ ] Social features (chat, party) operational

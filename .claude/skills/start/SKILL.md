---
name: start
description: "First-time project onboarding. Detects project state and guides user through initial setup: engine configuration, ET framework, and infrastructure."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: opus
---

# Guided Onboarding for Open-World MMORPG

## Phase 1: Detect Project State

Check these markers to determine where the project is:

1. **Unity project exists?** → Check for `Unity/Assets/` directory
2. **ET Framework integrated?** → Check for `Unity/Assets/Scripts/Core/` with ET files
3. **HybridCLR configured?** → Check for HybridCLR in `Unity/Packages/manifest.json`
4. **YooAsset configured?** → Check for YooAsset in packages
5. **Luban configured?** → Check for `Tools/Luban/` with gen script
6. **FairyGUI integrated?** → Check for FairyGUI in ThirdParty or packages
7. **Design docs exist?** → Check `design/gdd/` for any .md files

## Phase 2: Report State and Recommend Next Step

Based on detected state, recommend:

| State | Next Step |
|-------|-----------|
| No Unity project | Run `/setup-engine` |
| Unity exists, no ET | Run `/setup-et` |
| ET exists, no hot-update | Run `/setup-hotfix` |
| Infrastructure complete | Run `/brainstorm` or `/design-system` |
| Design docs exist | Run `/create-architecture` or `/create-epics` |

## Phase 3: Execute Recommended Flow

Ask user which step to take and guide them through it. Always show:
- What will be created/modified
- Estimated effort
- Prerequisites

## Important

- This is the entry point for new sessions
- Always read `production/session-state/active.md` first if it exists (session recovery)
- If recovering, summarize previous state and ask user if they want to continue or start fresh

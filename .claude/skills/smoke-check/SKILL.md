---
name: smoke-check
description: "Quick smoke test to verify basic functionality works: project compiles, server starts, client connects."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, AskUserQuestion
model: haiku
---

# Smoke Check

## Quick Verification Sequence

1. **Project Compiles**: Check Unity project has no compile errors
2. **ET Server Starts**: Attempt to start server processes
3. **Client Connects**: Verify KCP connection
4. **Basic ECS**: Create entity, add component, run system
5. **Config Loads**: Luban config can be read
6. **UI Shows**: FairyGUI basic panel renders
7. **Hot-Update**: (If configured) Load a hot-updated assembly

Report: PASS/FAIL for each step with error details if failed.

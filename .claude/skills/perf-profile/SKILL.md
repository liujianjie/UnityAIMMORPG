---
name: perf-profile
description: "Analyze performance of a system: client FPS, server tick rate, memory usage, network bandwidth."
argument-hint: "<system-or-area>"
user-invocable: true
allowed-tools: Read, Glob, Grep, Bash, Write, AskUserQuestion
model: sonnet
agent: performance-analyst
---

# Performance Profile

## Process

1. Identify area to profile (rendering, network, memory, loading)
2. Gather metrics (Unity Profiler data, server logs, network captures)
3. Compare against performance budgets in `technical-preferences.md`
4. Identify bottlenecks
5. Recommend optimizations with effort/impact assessment
6. Write report to `docs/performance/<area>-profile.md`

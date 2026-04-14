---
name: setup-et
description: "Integrate ET Framework 9.0 into the Unity project. Configure ECS, networking, Actor model, and server project structure."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: sonnet
agent: et-framework-specialist
---

# ET Framework Integration

## Prerequisites
- Unity project created (run `/setup-engine` first)

## Steps

### Step 1: Choose Integration Method
Ask user:
1. **Git Submodule** — `git submodule add https://github.com/egametang/ET.git` (track upstream)
2. **Direct Copy** — Download release9.0 zip, copy core libraries (customize freely)
3. **Unity Package** — If ET provides UPM package

Recommend: Git Submodule for learning phase, Direct Copy for production customization.

### Step 2: Import ET Core
- Copy/link ET core runtime to `Unity/Assets/Scripts/Core/`
- Copy ET third-party dependencies to `Unity/Assets/Scripts/ThirdParty/`
- Set up Server project: `Server/` with .NET 8 solution

### Step 3: Configure ET
- Set up `Share/` directory with shared Model and Config
- Configure proto generation: `Tools/Proto/`
- Configure ET network settings (KCP port, etc.)
- Set up MongoDB connection string (for server)

### Step 4: Verify Basic ECS
Create a minimal test:
- Define a `TestComponent` in Model
- Define a `TestSystem` in Hotfix
- Create an Entity, add Component, run System
- Verify on both client and server

### Step 5: Verify Networking
- Start ET server (Gate + Map process)
- Client connects via KCP
- Send a test message, receive response
- Verify Actor messaging works

### Step 6: Write Framework Reference
Create `docs/framework-reference/et/FRAMEWORK.md` with:
- ET version and architecture overview
- Four-layer model explanation
- Key API reference
- Common patterns and anti-patterns

### Step 7: Next Step
Recommend: Run `/setup-hotfix` to configure hot-update pipeline

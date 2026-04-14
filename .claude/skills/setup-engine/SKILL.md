---
name: setup-engine
description: "Configure Unity project with URP, Assembly Definitions for ET four-layer model, and basic project settings."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion
model: sonnet
---

# Unity Engine Setup

## Prerequisites
- Unity 2022.3 LTS installed via Unity Hub

## Steps

### Step 1: Confirm Unity Version
Ask user:
- Which Unity 2022.3.x patch version they have installed?
- Confirm URP as the render pipeline (recommended for mobile+PC support)

### Step 2: Create Unity Project
Guide user to create project via Unity Hub:
- Template: 3D (URP)
- Location: `Unity/` subdirectory in project root
- Project name: match the project

### Step 3: Configure Assembly Definitions
Create .asmdef files for ET four-layer model:
- `Unity/Assets/Scripts/Model/Model.asmdef`
- `Unity/Assets/Scripts/ModelView/ModelView.asmdef` (references: Model)
- `Unity/Assets/Scripts/Hotfix/Hotfix.asmdef` (references: Model)
- `Unity/Assets/Scripts/HotfixView/HotfixView.asmdef` (references: Model, ModelView, Hotfix)
- `Unity/Assets/Scripts/ThirdParty/ThirdParty.asmdef`
- `Unity/Assets/Scripts/Core/Core.asmdef`

### Step 4: Configure Project Settings
- Scripting Backend: Mono (for development), IL2CPP note for release
- API Compatibility: .NET Standard 2.1
- Color Space: Linear
- Target Frame Rate: 60 (PC), 30 (Mobile)

### Step 5: Verify
- Unity project opens without errors
- Assembly references compile correctly
- Update `production/session-state/active.md`

### Step 6: Next Step
Recommend: Run `/setup-et` to integrate ET Framework

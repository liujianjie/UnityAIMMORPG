---
name: setup-hotfix
description: "Configure HybridCLR hot-update + YooAsset resource management + Luban config pipeline. Complete infrastructure setup."
argument-hint: "[no arguments]"
user-invocable: true
allowed-tools: Read, Glob, Grep, Write, Edit, Bash, AskUserQuestion, Agent
model: sonnet
---

# Infrastructure Setup: Hot-Update + Assets + Config

## Prerequisites
- Unity project with ET Framework (run `/setup-et` first)

## Part 1: HybridCLR

### Steps
1. Install HybridCLR via Unity Package Manager (git URL)
2. Run HybridCLR Installer from menu
3. Configure hot-update assemblies: `Hotfix.dll`, `HotfixView.dll`
4. Test: modify Hotfix code → generate → build → load at runtime
5. Write ADR: `docs/architecture/adr-0001-hot-update-strategy.md`

## Part 2: YooAsset

### Steps
1. Install YooAsset via UPM
2. Configure Collector rules:
   - `Unity/Assets/Bundles/Config/` → ConfigGroup
   - `Unity/Assets/Bundles/UI/` → UIGroup
   - `Unity/Assets/Bundles/Maps/` → MapGroup (per chunk)
   - `Unity/Assets/Bundles/Characters/` → CharacterGroup
   - `Unity/Assets/Bundles/Effects/` → EffectGroup
3. Create `AssetManager` wrapper that uses ETTask for async loading
4. Test: load a test asset in Editor Simulate mode
5. Write ADR: `docs/architecture/adr-0002-asset-management.md`

## Part 3: Luban

### Steps
1. Download Luban to `Tools/Luban/`
2. Create initial config tables (Excel):
   - `CharacterConfig` — base stats, growth
   - `SkillConfig` — skill definitions
   - `MonsterConfig` — monster stats
3. Write `Tools/Luban/gen.bat` generation script
4. Generate C# code → `Share/Config/`
5. Generate binary data → `Unity/Assets/Bundles/Config/`
6. Test: load config in ET, read a value
7. Write ADR: `docs/architecture/adr-0003-config-pipeline.md`

## Part 4: FairyGUI

### Steps
1. Import FairyGUI Unity SDK to `Unity/Assets/Scripts/ThirdParty/FairyGUI/`
2. Configure FairyGUI Editor project
3. Create basic UIManager in HotfixView
4. Create login UI prototype
5. Test: display login panel
6. Write ADR: `docs/architecture/adr-0004-ui-framework.md`

## Verification
- [ ] HybridCLR: change code → hot-load works
- [ ] YooAsset: asset loads in simulate mode
- [ ] Luban: config generates and loads
- [ ] FairyGUI: login panel displays

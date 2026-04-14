---
paths:
  - "Unity/Assets/Scripts/Hotfix/**"
  - "Unity/Assets/Scripts/HotfixView/**"
---

# Gameplay Code Rules

## Data-Driven Design
- All game values (damage, speed, cooldown, etc.) from Luban config
- No hardcoded magic numbers — use config tables or named constants
- Game state in ET Components, never in static variables

## State Machine Pattern
- Character states as enum in Component
- State transitions via explicit transition table
- Each state has: Enter, Update, Exit logic in System
- Animation state machine in HotfixView (separate from logic state machine)

## Hot-Update Boundary
- All gameplay logic must be in Hotfix/HotfixView assemblies
- Never put gameplay logic in Model/ModelView (cannot hot-update)
- Config changes + Hotfix DLL update = full gameplay update without app store

## Event-Driven Communication
- Use ET Event system for cross-system communication
- Systems do not directly call other Systems
- UI subscribes to game events, never polls game state

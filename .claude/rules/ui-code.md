---
paths:
  - "Unity/Assets/Scripts/**/UI/**"
  - "Unity/Assets/Scripts/HotfixView/**/UI*"
  - "Unity/Assets/Bundles/UI/**"
---

# UI Code Rules (FairyGUI)

## MVVM Pattern
- **View**: FairyGUI components, binds to ViewModel, no game logic
- **ViewModel**: Holds display state, subscribes to game events via ET Event system
- **Model**: Game state in ET Components — UI never writes to Components directly

## UI Does NOT Hold Game State
- UI reads state from Components (through ViewModel)
- UI sends user actions as events/messages, never directly modifies game state
- When a panel closes, no game state is lost

## Performance
- Use FairyGUI list virtualization for long lists (inventory, leaderboard)
- FairyBatching for draw call optimization
- Lazy-load panel assets — only load when first opened
- Release panel assets when closed (via YooAsset handle)

## File Organization
- UI code in `Unity/Assets/Scripts/HotfixView/UI/`
- UI assets (FairyGUI exports) in `Unity/Assets/Bundles/UI/`
- One directory per panel/feature: `UI/Login/`, `UI/HUD/`, `UI/Inventory/`

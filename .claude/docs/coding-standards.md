# Coding Standards

## General

- All code in C# following Microsoft C# Coding Conventions
- Use `PascalCase` for public members, `camelCase` for locals/params, `_camelCase` for private fields
- Max line length: 120 characters
- Use `var` only when the type is obvious from the right side
- No magic numbers — all game values from Luban config or constants

## ET Framework Specific

### Component Rules
- Components are **data containers only** — no methods with logic
- Use `[ComponentOf(typeof(ParentEntity))]` attribute to define parent relationship
- All fields must be serializable (for network/save)
- Use `[ChildOf]` for parent-child entity relationships

### System Rules
- Systems are **stateless** — access data only through Component parameters
- One System per file, named `{ComponentName}System.cs`
- Use static extension methods: `public static void DoSomething(this MyComponent self)`
- Event handlers: `[Event(SceneType.Client)]` or `[Event(SceneType.Server)]`

### Async Rules
- Use `ETTask` instead of Unity Coroutine or C# Task
- Always use `await` — never `.Result` or `.Wait()`
- Use `ETCancellationToken` for cancellation
- Async methods return `ETTask` or `ETTask<T>`

### Message Rules
- Define in `.proto` files under `Tools/Proto/`
- Use `[Message]` attribute for network messages
- Request/Response pattern: `C2M_xxx` (Client→Map), `M2C_xxx` (Map→Client)
- Use Actor message for cross-process communication

## Unity Specific

### Performance
- Zero allocation in hot paths (Update, FixedUpdate, OnTrigger)
- Pool frequently created objects (bullets, effects, damage numbers)
- Use `CompareTag()` instead of `== "tag"`
- Avoid `Find()`, `GetComponent()` in loops

### Asset Rules
- All runtime assets loaded via YooAsset API
- Never use `Resources.Load()` in production code
- Release asset handles when done: `handle.Release()`
- Use async loading: `var handle = YooAssets.LoadAssetAsync<T>(path)`

### UI Rules (FairyGUI)
- UI classes in `HotfixView` assembly (hot-updatable)
- MVVM pattern: View binds to ViewModel, ViewModel holds no View reference
- UI does not hold game state — subscribe to events for state changes
- Use FairyGUI's built-in list virtualization for large lists

## Config Rules (Luban)
- Source data in `Tools/Luban/Datas/` (Excel preferred)
- Generated code in `Share/Config/` (shared between client/server)
- Binary export for client, JSON for debug
- No hardcoded game values — everything from config tables

## Network Rules
- **Server Authoritative**: Server validates all game-changing actions
- Client sends **intent** (e.g., "I want to move to X"), server validates and broadcasts **result**
- Version messages for backward compatibility during hot update
- Rate limit client messages to prevent abuse

## Git Commit Format
```
<type>(<scope>): <subject>

Types: feat, fix, refactor, docs, test, build, chore
Scopes: combat, world, network, ui, config, server, tools
```

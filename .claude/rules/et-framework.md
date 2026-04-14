---
paths:
  - "Unity/Assets/Scripts/Core/**"
  - "Server/**"
  - "Share/**"
  - "Unity/Assets/Scripts/Model/**"
  - "Unity/Assets/Scripts/Hotfix/**"
---

# ET Framework Coding Rules

## Component Rules (Model / Share/Model)
- Components are **DATA ONLY** — no methods containing logic
- Use `[ComponentOf(typeof(ParentEntity))]` attribute
- All fields must be serializable
- Component file naming: `{Name}Component.cs`

## System Rules (Hotfix / Server/Hotfix)
- Systems are **STATELESS** — all state through Component parameters
- Implement as static extension methods: `public static void Method(this XxxComponent self)`
- One System per file: `{ComponentName}System.cs`
- Use `[Event(SceneType.Client)]` or `[Event(SceneType.Server)]` for events

## Async Rules
- Use `ETTask` / `ETTask<T>` for all async operations
- Never use `Unity Coroutine`, `System.Threading.Task`, or `async void`
- Always `await` — never `.Result` or `.Wait()`
- Use `ETCancellationToken` for cancellation

## Assembly Reference Rules
- Model → Share (only)
- ModelView → Model, Share
- Hotfix → Model, Share (NO ModelView!)
- HotfixView → Model, ModelView, Hotfix, Share
- **VIOLATION**: Hotfix referencing ModelView (logic depends on display)
- **VIOLATION**: Model referencing Hotfix (data depends on logic)

## Entity Rules
- Access Entity only from its owning fiber/thread
- Use Actor message for cross-process Entity communication
- Dispose Entities properly — never leave orphans

## Network Message Rules
- Define messages in `.proto` files under `Tools/Proto/`
- Naming: `C2M_Xxx` (Client→Map), `M2C_Xxx` (Map→Client), `C2G_Xxx` (Client→Gate)
- Use `IActorLocationRequest/Response` for Actor messages

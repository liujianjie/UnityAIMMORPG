---
paths:
  - "Unity/Assets/Scripts/Core/**"
---

# Engine Core Code Rules

## Zero GC in Hot Paths
- No allocations in Update, FixedUpdate, LateUpdate, OnTrigger*
- Use object pooling for frequently created objects
- Use `StringBuilder` pool for string operations
- Avoid LINQ in hot paths (causes allocations)
- Avoid boxing (casting value types to object)

## Thread Safety
- ET Core runs on a single fiber per scene — respect this model
- Never access Unity API from non-main thread
- Use ET's threading model, not raw System.Threading

## Do Not Modify Core
- ET Core code in `Unity/Assets/Scripts/Core/` should NOT be modified
- If you need to change ET behavior, use extension points (events, components)
- Document any necessary Core modifications as tech debt

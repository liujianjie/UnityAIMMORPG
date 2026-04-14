---
paths:
  - "tests/**"
---

# Test Standards

## Test Categories

| Type | Location | Runner | Scope |
|------|----------|--------|-------|
| Unit | `tests/unit/` | NUnit / Unity Test Runner | Single Component/System |
| Integration | `tests/integration/` | Unity Test Runner | System interaction |
| Performance | `tests/performance/` | Unity Performance Testing | Frame time, memory |

## Unit Test Rules
- Test Systems in isolation with mock Components
- Test config loading from Luban-generated data
- Test state machine transitions
- Test damage/balance formulas

## Integration Test Rules
- Test client-server message flow
- Test Entity lifecycle (create → use → dispose)
- Test hot-update flow (load new assembly, verify behavior change)

## Naming Convention
- Test class: `{SystemName}Tests.cs`
- Test method: `{MethodName}_{Scenario}_{ExpectedBehavior}`
- Example: `DamageSystem_CriticalHit_DealsBonusDamage`

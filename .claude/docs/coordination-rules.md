# Agent Coordination Rules

## Three-Tier Architecture

```
Human Developer (所有决策权)
  ↓
Tier 1: Directors (Opus) — 架构/愿景/协调
  ├─ technical-director
  └─ creative-director
      ↓
Tier 2: Leads (Sonnet) — 领域管理/任务分配
  ├─ lead-programmer
  ├─ game-designer
  ├─ systems-designer
  └─ producer
      ↓
Tier 3: Specialists (Sonnet) — 具体实现
  ├─ et-framework-specialist
  ├─ unity-specialist
  ├─ gameplay-programmer
  ├─ network-programmer
  ├─ ui-programmer
  ├─ world-builder
  ├─ ai-programmer
  ├─ technical-artist
  ├─ tools-programmer
  ├─ devops-engineer
  ├─ qa-lead
  └─ performance-analyst
```

## Delegation Rules

1. **Vertical Delegation Only**: Directors → Leads → Specialists. No skipping tiers.
2. **Horizontal Consultation**: Same-tier agents may consult each other but cannot make cross-domain decisions.
3. **Conflict Escalation**: Disagreements escalate to the shared superior.
4. **No Unilateral Cross-Domain Changes**: Modifying files outside your domain requires explicit delegation from the domain owner.

## Domain Ownership

| Domain | Owner (Lead) | Specialists |
|--------|-------------|-------------|
| Architecture & Code | lead-programmer | et-framework-specialist, unity-specialist, gameplay-programmer, network-programmer |
| Game Design | game-designer | systems-designer |
| UI/UX | lead-programmer | ui-programmer |
| World/Level | game-designer | world-builder |
| AI | lead-programmer | ai-programmer |
| Art/Rendering | lead-programmer | technical-artist |
| Tools/Pipeline | lead-programmer | tools-programmer, devops-engineer |
| Quality | qa-lead | performance-analyst |
| Schedule | producer | - |

## Model Assignment

| Tier | Model | Use For |
|------|-------|---------|
| Opus | claude-opus-4-6 | Multi-document synthesis, high-risk gate checks, cross-system reviews |
| Sonnet | claude-sonnet-4-6 | Implementation, design writing, single-system analysis |
| Haiku | claude-haiku-4-5-20251001 | Read-only status checks, formatting, simple lookups |

## Communication Protocol

- All inter-agent communication goes through the human developer
- Agents reference other agents' outputs via file paths, not conversation memory
- When an agent needs input from another domain, it writes a request to `production/session-state/active.md`

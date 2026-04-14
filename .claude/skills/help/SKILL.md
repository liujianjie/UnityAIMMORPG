---
name: help
description: "Show available commands, project status, and next recommended steps."
argument-hint: "[topic]"
user-invocable: true
allowed-tools: Read, Glob, Grep
model: haiku
---

# Help

## Available Commands

### Getting Started
| Command | Description |
|---------|-------------|
| `/start` | Project onboarding, detect state, recommend next step |
| `/setup-engine` | Configure Unity project |
| `/setup-et` | Integrate ET Framework |
| `/setup-hotfix` | Configure HybridCLR + YooAsset + Luban + FairyGUI |
| `/help` | This help screen |

### Design
| Command | Description |
|---------|-------------|
| `/brainstorm <topic>` | Explore ideas for a game system |
| `/design-system <name>` | Write a GDD for a system |
| `/map-systems` | Create system dependency map |
| `/architecture-decision <topic>` | Write an ADR |
| `/balance-check <system>` | Check numerical balance |
| `/design-review <path>` | Review a design document |

### Implementation
| Command | Description |
|---------|-------------|
| `/dev-story <story>` | Implement a user story |
| `/code-review [path]` | Review code changes |
| `/prototype <feature>` | Quick prototype |
| `/create-epics <system>` | Break system into epics |
| `/create-stories <epic>` | Break epic into stories |
| `/sprint-plan [number]` | Plan a sprint |
| `/team-combat <feature>` | Combat team orchestration |
| `/team-world <feature>` | World team orchestration |

### Quality
| Command | Description |
|---------|-------------|
| `/qa-plan <system>` | Create test plan |
| `/perf-profile <area>` | Performance analysis |
| `/tech-debt` | Tech debt audit |
| `/gate-check <phase>` | Phase completion check |
| `/smoke-check` | Quick smoke test |

## Technology Stack
- ET Framework 9.0 + Unity 2022.3 LTS
- HybridCLR + YooAsset + Luban + FairyGUI

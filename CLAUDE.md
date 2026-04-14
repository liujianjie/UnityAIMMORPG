# 开放世界MMORPG -- Agent协作架构

Unity + ET Framework 双端MMORPG开发，通过18个协调Agent管理。

## Technology Stack

- **Engine**: Unity 2022.3 LTS (URP)
- **Language**: C# (ET Framework 双端共享)
- **Core Framework**: ET Framework 9.0 (ECS + Actor + ETTask)
- **Hot Update**: HybridCLR (C#原生热更)
- **Asset Management**: YooAsset 2.x
- **UI Framework**: FairyGUI
- **Config Tool**: Luban 4.6 (Excel → C# 配置生成)
- **Network Protocol**: KCP (UDP reliable) / TCP / WebSocket
- **Database**: MongoDB (ET内置支持)
- **Version Control**: Git with trunk-based development

## Project Structure

@.claude/docs/directory-structure.md

## Technical Preferences

@.claude/docs/technical-preferences.md

## Coordination Rules

@.claude/docs/coordination-rules.md

## Collaboration Protocol

**User-driven collaboration, not autonomous execution.**
Every task follows: **Question → Options → Decision → Draft → Approval**

- Agents MUST ask "May I write this to [filepath]?" before using Write/Edit tools
- Agents MUST show drafts or summaries before requesting approval
- Multi-file changes require explicit approval for the full changeset
- No commits without user instruction

> **First session?** Run `/start` to begin the guided onboarding flow.

## Coding Standards

@.claude/docs/coding-standards.md

## Context Management

@.claude/docs/context-management.md

## ET Framework Key Principles

1. **Component只放数据，禁止写逻辑方法**
2. **System无状态，通过Component访问数据**
3. **严格四层分离**：Model → ModelView → Hotfix → HotfixView
4. **热更代码只能在Hotfix/HotfixView程序集**
5. **用ETTask替代Unity协程做异步**
6. **Actor消息单线程处理，禁止跨线程访问Entity**
7. **网络消息通过proto文件定义**

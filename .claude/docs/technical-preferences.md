# Technical Preferences

## Engine Configuration

| Setting | Value |
|---------|-------|
| Engine | Unity 2022.3 LTS |
| Render Pipeline | URP (Universal Render Pipeline) |
| Scripting Backend | IL2CPP (发布) / Mono (开发) |
| API Compatibility | .NET Standard 2.1 |
| Target Platforms | PC (Windows/Mac), Mobile (Android/iOS) |

## Core Framework

| Component | Choice | Version |
|-----------|--------|---------|
| Game Framework | ET Framework | 9.0 (release9.0) |
| Hot Update | HybridCLR | Latest stable |
| Asset Management | YooAsset | 2.x |
| Config Tool | Luban | 4.6+ |
| UI Framework | FairyGUI | 5.2+ |
| Network Protocol | KCP (primary), TCP (fallback) |
| Database | MongoDB | 6.0+ |
| Serialization | MemoryPack (ET内置) |

## Server Configuration

| Setting | Value |
|---------|-------|
| Runtime | .NET 8.0 |
| Process Model | Multi-process (Gate/Map/Location/Realm) |
| Message Model | Actor (类Erlang，每Entity一个邮箱) |
| AOI Algorithm | 九宫格 (Grid-based) |
| Tick Rate | 20 Hz (服务端逻辑帧) |

## Coding Language

| Context | Language |
|---------|----------|
| Client Logic | C# (ET Model/Hotfix) |
| Server Logic | C# (ET Server Model/Hotfix) |
| Shared Code | C# (Share/) |
| Shaders | ShaderLab/HLSL (URP) |
| Config Source | Excel (Luban) |
| Protocol Definition | .proto (ProtoBuf-like, ET format) |
| Build Scripts | Bash / C# Editor Scripts |

## Performance Budgets

| Metric | Target |
|--------|--------|
| Client FPS | 60 FPS (PC), 30 FPS (Mobile) |
| Draw Calls | < 200 per frame |
| Memory | < 1.5 GB (PC), < 800 MB (Mobile) |
| Network RTT | < 100ms (体感延迟) |
| Map Chunk Load | < 500ms per chunk |
| Login Time | < 5s (冷启动到进入场景) |

## Input Methods

- Keyboard + Mouse (PC primary)
- Gamepad (PC secondary)
- Touch (Mobile)

## Version Control

- **Strategy**: Trunk-based development
- **Branch Naming**: `feature/xxx`, `fix/xxx`, `hotfix/xxx`
- **Commit Style**: Conventional Commits (feat/fix/refactor/docs/test)

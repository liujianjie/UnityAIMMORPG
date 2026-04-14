# Project Directory Structure

```
MMORPG/
├── CLAUDE.md                        # 主配置入口
├── .gitignore
│
├── .claude/                         # Claude Code 工作流配置
│   ├── settings.json                # 权限、Hooks、状态行
│   ├── agents/                      # 18个Agent定义
│   ├── skills/                      # 24个Skill定义
│   ├── rules/                       # 7个编码规则
│   ├── hooks/                       # 5个验证/自动化钩子
│   └── docs/                        # 参考文档、模板
│
├── Unity/                           # Unity工程根目录
│   ├── Assets/
│   │   ├── Scripts/
│   │   │   ├── Core/                # ET框架核心（不修改）
│   │   │   ├── Model/               # 客户端数据层（Component定义）
│   │   │   ├── ModelView/           # 客户端表现层（Unity相关Component）
│   │   │   ├── Hotfix/              # 客户端热更逻辑层（System实现）
│   │   │   ├── HotfixView/          # 客户端热更表现层
│   │   │   └── ThirdParty/          # 第三方库（FairyGUI SDK等）
│   │   ├── Bundles/                 # YooAsset管理的资源
│   │   │   ├── Config/              # Luban导出的配置（二进制/JSON）
│   │   │   ├── UI/                  # FairyGUI导出的UI资源
│   │   │   ├── Maps/                # 大世界地图分块
│   │   │   │   ├── Terrain/         # 地形数据（高度图、splat）
│   │   │   │   └── Objects/         # 场景物件prefab
│   │   │   ├── Characters/          # 角色模型、动画
│   │   │   ├── Effects/             # 特效
│   │   │   └── Audio/               # 音频
│   │   ├── Scenes/                  # Unity场景文件
│   │   ├── Editor/                  # 编辑器扩展脚本
│   │   └── Resources/               # 必须Resources的少量资源
│   ├── Packages/                    # UPM包（HybridCLR、YooAsset等）
│   └── ProjectSettings/             # Unity项目设置
│
├── Server/                          # ET服务端
│   ├── Model/                       # 服务端数据层（Component）
│   ├── Hotfix/                      # 服务端逻辑层（System）
│   ├── Apps/                        # 服务端启动入口
│   │   ├── Gate/                    # 网关服务器
│   │   ├── Map/                     # 地图服务器（AOI在此）
│   │   ├── Location/                # 定位服务器
│   │   └── Realm/                   # 认证/分流服务器
│   └── Config/                      # 服务端专用配置
│
├── Share/                           # 前后端共享代码
│   ├── Model/                       # 共享Component定义
│   ├── Config/                      # 共享配置定义（Luban生成的C#类）
│   └── Proto/                       # 共享协议定义（生成的消息类）
│
├── Tools/                           # 工具链
│   ├── Luban/                       # Luban配置工具
│   │   ├── Datas/                   # Excel/JSON源数据
│   │   ├── Templates/               # 代码生成模板
│   │   └── gen.bat                  # 配置生成脚本
│   ├── Proto/                       # .proto 协议源文件
│   │   └── gen_proto.bat            # 协议生成脚本
│   └── Build/                       # 构建脚本（HybridCLR打包等）
│
├── design/                          # 设计文档
│   ├── gdd/                         # 系统设计文档（Game Design Document）
│   │   ├── combat-system.md         # 战斗系统
│   │   ├── open-world.md            # 大世界
│   │   ├── skill-system.md          # 技能系统
│   │   ├── social-system.md         # 社交系统
│   │   └── economy-system.md        # 经济系统
│   ├── balance/                     # 数值设计
│   └── narrative/                   # 剧情世界观
│
├── docs/                            # 技术文档
│   ├── architecture/                # Architecture Decision Records
│   │   ├── adr-0000-et-ecs-layering.md
│   │   └── ...
│   ├── framework-reference/         # 框架参考文档
│   │   └── et/
│   │       └── FRAMEWORK.md         # ET框架架构概览
│   └── api/                         # API文档
│
├── production/                      # 生产管理
│   ├── sprints/                     # Sprint计划
│   ├── milestones/                  # 里程碑定义
│   ├── epics/                       # Epic定义
│   └── session-state/               # Claude Code会话状态
│       └── active.md                # 当前活跃状态
│
├── tests/                           # 测试
│   ├── unit/                        # 单元测试
│   ├── integration/                 # 集成测试
│   └── performance/                 # 性能测试
│
└── prototypes/                      # 原型验证
```

## ET四层架构说明

| 层 | 程序集 | 位置(客户端) | 位置(服务端) | 职责 | 热更 |
|---|--------|-------------|-------------|------|------|
| Model | Model.dll | Unity/Assets/Scripts/Model/ | Server/Model/ | Component定义，纯数据 | 否 |
| ModelView | ModelView.dll | Unity/Assets/Scripts/ModelView/ | - | Unity相关Component（Transform、Animator引用） | 否 |
| Hotfix | Hotfix.dll | Unity/Assets/Scripts/Hotfix/ | Server/Hotfix/ | System实现，纯逻辑 | **是** |
| HotfixView | HotfixView.dll | Unity/Assets/Scripts/HotfixView/ | - | Unity相关System（渲染、动画控制） | **是** |

## 引用规则

- Model可引用：Share
- ModelView可引用：Model、Share
- Hotfix可引用：Model、Share
- HotfixView可引用：Model、ModelView、Hotfix、Share
- **禁止**：Hotfix引用ModelView（逻辑不能依赖表现）
- **禁止**：Model引用Hotfix（数据不能依赖逻辑）

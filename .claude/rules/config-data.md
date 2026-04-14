---
paths:
  - "Tools/Luban/**"
  - "Unity/Assets/Bundles/Config/**"
  - "Share/Config/**"
  - "Server/Config/**"
---

# Config Data Rules (Luban)

## Source Data
- Excel files in `Tools/Luban/Datas/` are the single source of truth
- One Excel file per config table (e.g., `CharacterConfig.xlsx`, `SkillConfig.xlsx`)
- Use Luban type system for complex data (nested objects, enums, references)

## Generation Pipeline
- Run `Tools/Luban/gen.bat` to generate all outputs
- Generated C# classes → `Share/Config/` (shared between client and server)
- Generated binary data → `Unity/Assets/Bundles/Config/` (client, via YooAsset)
- Generated data → `Server/Config/` (server)
- Generated code IS committed to git (for type safety and IDE support)
- Generated data is NOT committed (built as part of asset pipeline)

## No Hardcoded Values
- Every game-tunable value must come from a Luban config table
- If you're writing a number literal for a game value, it belongs in config
- Use config table references for cross-table relationships

## Naming Conventions
- Table names: `PascalCase` (e.g., `SkillConfig`, `MonsterConfig`)
- Field names: `PascalCase` in Excel headers, `camelCase` in generated C#
- Enum names: `PascalCase`

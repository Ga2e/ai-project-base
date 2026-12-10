# docs 文档地图（模板）

本目录是需求、验证与回滚资料的统一归档区。开工前按 `AGENTS.md` 顺序先读规格与业务事实文档，再改代码或执行 SQL。

## 目录结构

```
docs/
├── README.md     本文件：文档地图与命名约定
├── GLOSSARY.md   术语总表 + 别名对照 + 禁止项红线（全项目唯一维护处）
├── INDEX.md      核心文档关键词索引（只索引开工必碰的核心件，不列全量 spec）
├── 已知坑.md      踩坑速查，每条必须带出处+日期
├── spec/         需求与设计（唯一权威来源；frontmatter 入规格图）
├── test/         验证记录（每个功能/每批重构一份）
├── backup/       回滚 SQL、重构前基线与测试原始输出
└── archive/      历史归档（只读追溯，不回流 spec/）
```

多模块仓库：每个模块根目录放一份 `SPEC.md`（模板见 `docs/templates/SPEC-module-template.md`），记职责与现行口径；项目级目标与红线在根目录 `goal-and-requirements.md`。

## 命名与约定

- spec：`YYYY-MM-DD-<标题>.md`，头部 frontmatter 含 `id/type/title/status/parent`，依赖写 `depends-on`；
- spec 生命周期：`draft`（待确认）→ `approved`（用户已拍板）→ `done`（验收全勾）→ 归档；
- 验证记录：`YYYY-MM-DD-<功能>-验证记录.md`；必须含改动清单、验证命令与实际输出、回滚方式、遗留；
- 大改动交付顺序：现状文字流程图 → 用户确认 → 分步实施，每步一份验证记录；
- **图表约定（diagram-as-code，2026-12-10 拍板）**：全仓库只用 Mermaid 一种语法（流程图/时序图/状态图/ER 图），写在文档正文的 ` ```mermaid ` 代码块里，GitHub 原生渲染，人与 AI 均可读源码检查；数据库 ER 图可用 Mermaid erDiagram 或 DBML；不引入图片格式图表与 PlantUML 等需额外渲染的第二语法，项目复杂到需要 C4 视角时再评估。

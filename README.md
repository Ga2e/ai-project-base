# ai-project-base · AI 项目开发基座

> 一条命令，给任何新项目装上「AI 深度干活、你只守业务决策权」的开发纪律。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
![Shell](https://img.shields.io/badge/shell-bash-4EAA25?logo=gnu-bash&logoColor=white)
![AI](https://img.shields.io/badge/AI-PI--Desktop%20%2B%20ThinkRail-8A2BE2)

## 简介

> **一句话结论**：开新项目时从这个仓库导入一套开发纪律，让 AI 深度干活、你只守业务决策权。
>
> **人话摘要**：这套基座沉淀自真实项目实战验证过的模式，分三层：①全局层（PI-Desktop + ThinkRail 插件，装一次到处用，新项目首次对话自动建规格图，无需任何操作）；②项目层（本仓库的 5 份文件，每个新项目导入一份）；③习惯层（spec→实现→验证→记录 的循环 + 每周回顾）。导入用一条命令：`bin/new-project.sh <目标目录> <项目名>`。

## 目录

- [简介](#简介)
- [功能特性](#功能特性)
- [快速开始](#快速开始)
- [手动导入](#手动导入)
- [导入后的第一次会话](#导入后的第一次会话)
- [日常循环](#日常循环)
- [你的验收姿势](#你的验收姿势)
- [仓库结构](#仓库结构)
- [贡献](#贡献)
- [License](#license)

## 功能特性

- **三层纪律架构**：全局层（PI-Desktop + ThinkRail 插件，装一次到处用）、项目层（本仓库的 5 份文件）、习惯层（spec→实现→验证→记录 循环 + 每周回顾）；
- **五层文档底座（pmq 实战验证回流）+ 三层交付层**：goal-and-requirements（目标/范围/红线）+ GLOSSARY（术语与禁止项）+ INDEX（核心件索引）+ 已知坑（出处化踩坑速查）+ 模块 SPEC 模板；
- **一条命令开新项目**：`bin/new-project.sh` 自动建目录、拷入纪律文件与 docs 骨架、`git init` + 首次提交；
- **首次对话自动建规格图**：ThinkRail 插件全局生效，新项目第一次 AI 会话自动建规格图，无需任何操作；
- **护栏开箱即用**：测试库隔离红线（测试只连 `*_test` 库，跑业务库直接拒绝）、`APP_ENV` 环境门控、CI（lint + 测试 + 构建）；
- **需求逼到业务闭环**：AGENT-PLAYBOOK 的 E/D/Q 编号协议，AI 提问、你拍板、规则落档；
- **交付可验收**：design-spec（视觉红线）→ test-strategy（自动化测试目标）→ 验收清单（行为逐项勾选），交付不再靠感觉。

## 快速开始

推荐用脚本导入，前置要求：bash 与 git。

```bash
~/项目/ai-project-base/bin/new-project.sh ~/项目/你的新项目 "项目名"
```

脚本做的事：建目录 → 拷入纪律文件与 docs 骨架 → `git init` + 首次提交。占位符（`<>` 包起来的）在第一次 AI 会话里让它帮你填。

## 手动导入

与脚本等价，按需拷贝：

| 本仓库文件 | 拷到新项目 |
|---|---|
| `AGENTS.md` | 仓库根（AI 会话自动读取的纪律） |
| `AGENT-PLAYBOOK.md` | 仓库根（需求提问纪律） |
| `goal-and-requirements.stub.md` | 仓库根改名 `goal-and-requirements.md`（目标/范围/红线） |
| `design-spec.stub.md` | 仓库根改名 `design-spec.md`（视觉规格：token/组件约定/禁用清单；无 UI 项目可闲置） |
| `test-strategy.stub.md` | 仓库根改名 `test-strategy.md`（测试目标与分层：测什么/不测什么） |
| `entity-model.stub.md` | 仓库根改名 `entity-model.md`（业务事实唯一来源） |
| `design-impl.stub.md` | 仓库根改名 `design-impl.md`（业务→实现的映射层：表映射/任务拆分/实现疑问） |
| `docs/README.md` | `docs/README.md`（文档地图） |
| `docs/GLOSSARY.stub.md` | `docs/GLOSSARY.md`（术语总表 + 别名对照 + 禁止项红线） |
| `docs/INDEX.stub.md` | `docs/INDEX.md`（核心文档关键词索引） |
| `docs/已知坑.stub.md` | `docs/已知坑.md`（踩坑速查，条条带出处+日期） |
| `docs/templates/*` | `docs/templates/`（写规格/验证记录/模块 SPEC/验收清单时套用） |

## 导入后的第一次会话

1. 向 AI 口述业务：做什么、给谁用、关键资源（钱、货、权限）怎么流；
2. AI 按 PLAYBOOK 输出「实体清单 E + 已定规则 D + 未决问题 Q」→ 你逐条拍板 → 落进 `entity-model.md`；
3. 第一件要做的事写成 spec（套 `docs/templates/spec-template.md`），**你确认后 AI 才动手**；
4. 对 AI 说一句「按 AGENTS.md 的环境与数据纪律初始化护栏」，它会建：CI（lint+测试+构建）、测试库隔离红线（测试只连 `*_test` 库，跑业务库直接拒绝）、`APP_ENV` 环境门控。

## 日常循环

按敏捷节奏运转：

- 看板四列：待办 → 本迭代 → 进行中 → 待验证 → 完成；每张卡 ≤ 1 天，迭代 ≤ 1 周；
- 每张卡：spec（含验收标准 + 边界情况）→ 实现 → 自测 → 验证记录 → 勾 DoD；
- 每周收尾：全量回归 + 15 分钟回顾。

## 你的验收姿势

只读文档开头的「一句话结论 + 人话摘要」；只勾「行为验证点」；业务直觉说不通就打回。技术对不对是 AI 和测试兜底的事，业务对不对是你的事——这套基座就是为了让你不用读懂技术也能守住方向盘。

## 仓库结构

```text
ai-project-base/
├── AGENTS.md               # AI 会话纪律（项目级模板）
├── AGENT-PLAYBOOK.md       # 需求提问纪律（E/D/Q 编号协议）
├── entity-model.stub.md    # 业务事实骨架（导入后改名 entity-model.md）
├── design-impl.stub.md    # 设计映射骨架（导入后改名 design-impl.md）
├── bin/
│   └── new-project.sh      # 一键创建新项目
├── docs/
│   ├── README.md           # 文档地图与命名约定
│   └── templates/
│       ├── spec-template.md         # spec 模板
│       └── test-record-template.md  # 验证记录模板
└── LICENSE                 # MIT
```

## 贡献

这是个人开发基座，按自己的习惯 fork 改造即可；通用性改进欢迎提 issue / PR 交流。

## License

[MIT](./LICENSE)。

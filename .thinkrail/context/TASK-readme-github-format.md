---
id: task-2026-12-01-readme-github-format
type: task-spec
status: done
parent: null
title: README 对齐 GitHub 标准格式
date: 2026-12-01
---

# TASK：README 对齐 GitHub 标准格式

## 1. 请求

重写本仓库 `README.md`，使其对齐 GitHub 社区标准 README 结构。

## 2. 现状（可判定事实）

- 仓库 `ai-project-base`：AI 项目开发基座模板，内容 = AGENTS.md / AGENT-PLAYBOOK.md / entity-model.stub.md / docs 骨架 / bin/new-project.sh；
- 现有 README（46 行）：已有「一句话结论 + 人话摘要」开头，内容正确但结构是自由叙事，非 GitHub 社区标准结构；
- GitHub 社区标准 README 常见节：标题+定位语 → 徽章 → 简介（是什么/解决什么）→ 目录 → 功能特性 → 快速开始/安装 → 使用方法 → 仓库结构 → 路线图 → 贡献 → License；
- 仓库现状：无 LICENSE 文件、无徽章、无 CONTRIBUTING/ROADMAP；
- 规格图：仅模板 spec 一条，无 README 相关既有规格。

## 3. 待决问题（已全部拍板）

- Q1 语言 → 仅中文；
- Q2 徽章与 License → 加 shields.io 徽章 + 补 MIT LICENSE 文件；
- Q3 内容处置 → 现有 46 行信息全保留，只按标准结构重排。

## 4. 方案

GitHub 社区标准结构（自上而下），仅中文，现有信息全部保留：

1. 标题 + 一行定位语；
2. 徽章行（shields.io 静态徽章）：shell-bash / AI: PI-Desktop+ThinkRail / License-MIT（链到 LICENSE）；
3. 简介 = 现有「一句话结论 + 人话摘要」保留；
4. 目录（锚点链接）；
5. 功能特性：从三层结构提炼（全局层/项目层/习惯层、一键导入、规格图门禁、测试隔离护栏）；
6. 快速开始 = 现有「新项目导入」脚本命令 + 脚本行为说明；
7. 手动导入 = 现有表格保留；
8. 导入后的第一次会话 = 现有 4 步；
9. 日常循环 + 验收姿势 = 现有内容；
10. 仓库结构 = 新增 tree 图（含 LICENSE）；
11. 贡献 + License = 新增简短节；
12. 参考实现 = 现有内容移为附录。

新增文件：LICENSE（MIT）。版权人暂写 ai-project-base contributors（用户姓名未确认，标注为未定项）。

## 5. 决策记录

- 2026-12-01 用户拍板：仅中文；加徽章 + 补 MIT LICENSE；现有 46 行信息全保留只重排。
- 徽章用 shields.io 静态徽章（仓库无远程地址，不用 GitHub 动态徽章）。
- 节标题不加 emoji：中文标题锚点 GitHub 原生支持、稳定，风格贴合「纪律基座」定位。
- 未定项：MIT 版权人姓名（暂用 ai-project-base contributors，用户可随时改）。

## 6. 验收标准

- [x] 结构含 GitHub 社区标准节：标题+定位语、简介、目录、快速开始、使用、仓库结构、贡献、License；
- [x] 现有 46 行有效信息一条不丢（含会话间隙新增的 design-impl 行，已补回）；
- [x] 一句话结论 + 人话摘要保留在开头；
- [x] README 内相对链接指向真实存在的文件（LICENSE 等）；
- [x] LICENSE 为标准 MIT 文本；
- [x] 标题锚点与目录一致，渲染无破版。

## 7. 收尾

- 2026-12-01 已实施：重写 README、新增 LICENSE（MIT）、.gitignore 加 .thinkrail/；决策沉淀至 docs/spec/2026-12-01-README-GitHub标准结构.md。

---
id: task-2026-12-01-readme-github-format
type: task-spec
status: draft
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

## 3. 待决问题

- Q1 语言：仅中文 / 中英双语（中文为主）/ English only；
- Q2 徽章与 License：是否加 shields.io 徽章；是否补 LICENSE 文件（badge 指向它）；
- Q3 内容处置：现有内容全保留只重排 / 精简（细节移 docs/）/ 用户另有要点。

## 4. 方案（待用户拍板后填写）

## 5. 决策记录

## 6. 验收标准（草案）

- [ ] 结构含 GitHub 社区标准节：标题+定位语、简介、目录、快速开始、使用方法、仓库结构、License/贡献（或明确 N/A）；
- [ ] 现有有效信息不丢失（按 Q3 拍板执行）；
- [ ] 一句话结论 + 人话摘要保留在开头（项目表达纪律）；
- [ ] 相对链接可点击且指向真实存在的文件。

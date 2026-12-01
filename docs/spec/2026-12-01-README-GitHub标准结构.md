---
id: spec-2026-12-01-readme-github-structure
type: module-design
status: active
title: README（仓库门面）约定
tags: [docs, readme, conventions]
---

## 职责

README 是 ai-project-base 的对外门面：新人（和未来的自己）从这里理解基座是什么、怎么导入。仅中文。

自上而下的节顺序固定（GitHub 社区标准）：标题+定位语 → 徽章 → 简介 → 目录 → 功能特性 → 快速开始 → 手动导入 → 导入后的第一次会话 → 日常循环 → 你的验收姿势 → 仓库结构 → 贡献 → License → 参考实现。

约定：

- 开头保留「一句话结论 + 人话摘要」引用块（项目表达纪律）；
- 节标题不加 emoji，保证中文锚点稳定；
- 徽章用 shields.io 静态徽章，License 徽章链到 LICENSE 文件；
- 授权 MIT，见 LICENSE。

## 边界

- README 只做导航与导入说明；纪律细节归 AGENTS.md、AGENT-PLAYBOOK.md、entity-model.md、design-impl.md、docs/README.md，不在 README 展开；
- 快速开始/手动导入两节必须与 `bin/new-project.sh` 的实际拷贝清单一致（5 份纪律文件 + docs 骨架）；改脚本必须同步改 README 的表格与仓库结构树。
- README 不引用任何特定衍生项目；出处类信息放 docs/（如参考资料），不进 README。

## 决策记录

- 2026-12-01 用户拍板：仅中文；加徽章 + 补 MIT LICENSE（版权人暂写 ai-project-base contributors，真名未定）；现有内容全保留只重排；
- 2026-12-01：「4 份文件」更正为「5 份文件」——f78de99 引入 design-impl.stub.md 后的实事更正。
- 2026-12-01 用户拍板「去专门化」：通用基座不绑定特定项目/领域——README 删除特定项目引用与参考实现节；领域措辞通用化（AGENT-PLAYBOOK「价值流转/逆向操作/跨维度」、README「关键资源」、spec-template 示例中性化）。

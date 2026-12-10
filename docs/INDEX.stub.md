# INDEX —— 核心文档关键词索引

> 讲什么：一跳定位到某份文档的索引表。关键词列写「实际会搜的词」，含英文、简称、口头叫法
> 谁看：agent 与人，开工前按 `AGENTS.md` 顺序读完必读件后，用这里跳转
> 相关：`docs/README.md`（目录地图）、`docs/GLOSSARY.md`、`docs/已知坑.md`

> 维护规则：**刻意不列全量 `spec/` 与 `test/`**——长尾检索走内容级搜索，在这里维护全量索引必然腐烂。这里只索引「每次开工都要碰」的核心件。

## 开工必读件

| 文档 | 一句话 | 关键词（含别名） |
|---|---|---|
| [goal-and-requirements.md](../goal-and-requirements.md) | 项目目标、模块边界与红线 | 目标, 范围, 红线, goal |
| [docs/spec/](spec/) 需求与设计 | 任务对应的 spec；没有就先补写并经确认 | 需求, 设计, 方案, PRD, spec |
| [entity-model.md](../entity-model.md) | 业务事实唯一来源：实体/规则/边界（D-x、Q-x） | 实体, 业务规则, 表关系, entity |
| [design-impl.md](../design-impl.md) | 设计与实现层：表映射、任务拆分、变更日志 | DI, 实现日志, 变更记录 |
| [AGENT-PLAYBOOK.md](../AGENT-PLAYBOOK.md) | 流程与提问纪律 | 流程, playbook, 提问 |

## 速查层

| 文档 | 一句话 | 关键词 |
|---|---|---|
| [docs/已知坑.md](已知坑.md) | 踩过的坑速查，每条带出处+日期 | 坑, 避坑, gotcha, 报错排查 |
| [docs/GLOSSARY.md](GLOSSARY.md) | 术语总表 + 别名对照 + 禁止项红线 | 术语, 别名, 叫法, glossary |

## 模块层

> 多模块仓库在此逐模块登记，指向各模块根目录的 `SPEC.md`。

| 文档 | 一句话 | 关键词 |
|---|---|---|
| <backend/SPEC.md> | <模块职责一句话> | <模块名, 相关别名> |

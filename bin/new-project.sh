#!/usr/bin/env bash
# 用基座模板新建一个 AI 项目仓库
# 用法：new-project.sh <目标目录> <项目名>
set -euo pipefail
BASE="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:?用法: new-project.sh <目标目录> <项目名>}"
NAME="${2:-$(basename "$TARGET")}"
if [ -e "$TARGET" ]; then echo "目标已存在: $TARGET"; exit 1; fi

mkdir -p "$TARGET/docs/spec" "$TARGET/docs/test" "$TARGET/docs/backup" "$TARGET/docs/archive" "$TARGET/docs/templates"
cp "$BASE/AGENTS.md"                    "$TARGET/AGENTS.md"
cp "$BASE/AGENT-PLAYBOOK.md"            "$TARGET/AGENT-PLAYBOOK.md"
cp "$BASE/entity-model.stub.md"          "$TARGET/entity-model.md"
cp "$BASE/design-impl.stub.md"           "$TARGET/design-impl.md"
cp "$BASE/goal-and-requirements.stub.md" "$TARGET/goal-and-requirements.md"
cp "$BASE/design-spec.stub.md"           "$TARGET/design-spec.md"
cp "$BASE/test-strategy.stub.md"          "$TARGET/test-strategy.md"
cp "$BASE/docs/README.md"               "$TARGET/docs/README.md"
cp "$BASE/docs/GLOSSARY.stub.md"        "$TARGET/docs/GLOSSARY.md"
cp "$BASE/docs/INDEX.stub.md"           "$TARGET/docs/INDEX.md"
cp "$BASE/docs/已知坑.stub.md"           "$TARGET/docs/已知坑.md"
cp "$BASE/docs/templates/"*.md          "$TARGET/docs/templates/"

# 把纪律文件里的占位替换成项目名
sed -i "s/<项目名>/${NAME}/g" "$TARGET/AGENTS.md" 2>/dev/null || true

cd "$TARGET"
git init -b main >/dev/null
git add -A
git commit -m "chore: init ${NAME} from ai-project-base" >/dev/null
echo "已创建 ${TARGET}"
echo "下一步：进入目录开 AI 会话，口述业务 → 让 AI 填 entity-model.md 与第一份 spec"

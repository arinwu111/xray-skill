#!/usr/bin/env bash
# 从平台无关的 PROMPT.md 生成各平台的适配文件。
# 方法论只有一份来源：PROMPT.md。改它，然后跑这个脚本。
set -euo pipefail
cd "$(dirname "$0")/.."

# Claude Code：frontmatter + 正文
mkdir -p skills/xray
{ cat adapters/claude-code/frontmatter.md; echo; cat PROMPT.md; } > skills/xray/SKILL.md
echo "built  skills/xray/SKILL.md"

# Codex / 其他：正文原样即可，无需生成
echo "codex  直接用 PROMPT.md，无需构建"

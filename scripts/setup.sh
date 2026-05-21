#!/usr/bin/env bash
set -euo pipefail

echo "=== AI 第二大脑 — 一键安装脚本 ==="
echo ""

# Step 1: 检查 Python
echo "[1/5] 检查 Python..."
if ! command -v python3 &>/dev/null && ! command -v python &>/dev/null; then
    echo "  错误: 未找到 Python。请先安装 Python 3.10+"
    echo "  下载: https://www.python.org/downloads/"
    exit 1
fi
PYTHON=$(command -v python3 || command -v python)
PY_VERSION=$($PYTHON --version 2>&1)
echo "  ✓ $PY_VERSION"

# Step 2: 安装 notebooklm-mcp-cli
echo "[2/5] 安装 notebooklm-mcp-cli..."
if command -v nlm &>/dev/null; then
    echo "  ✓ 已安装: $(nlm --version 2>&1 | head -1)"
else
    pip install notebooklm-mcp-cli
    echo "  ✓ 安装完成"
fi

# Step 3: 登录 Google
echo "[3/5] 检查 Google 登录状态..."
if nlm login --check 2>/dev/null; then
    echo "  ✓ 已登录"
else
    echo "  需要登录 Google 账号，即将打开浏览器..."
    nlm login
fi

# Step 4: 注册 MCP Server
echo "[4/5] 注册 MCP Server 到 Claude Code..."
nlm setup add claude-code
echo "  ✓ 注册完成"

# Step 5: 复制配置文件
echo "[5/5] 初始化配置文件..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

if [ ! -f "$REPO_DIR/CONFIG.md" ]; then
    cp "$REPO_DIR/CONFIG.example.md" "$REPO_DIR/CONFIG.md"
    echo "  ✓ 已创建 CONFIG.md，请编辑填入你的 vault_path 和 notebook_id"
else
    echo "  ✓ CONFIG.md 已存在，跳过"
fi

# 创建符号链接
SKILLS_DIR="$HOME/.claude/skills"
SKILL_LINK="$SKILLS_DIR/AI第二大脑"

if [ -d "$SKILLS_DIR" ]; then
    if [ -e "$SKILL_LINK" ]; then
        echo "  ✓ skills 链接已存在: $SKILL_LINK"
    else
        ln -s "$REPO_DIR" "$SKILL_LINK"
        echo "  ✓ 已创建符号链接: $SKILL_LINK → $REPO_DIR"
    fi
else
    echo "  提示: $SKILLS_DIR 不存在，请手动链接:"
    echo "    ln -s $REPO_DIR ~/.claude/skills/AI第二大脑"
fi

echo ""
echo "=== 安装完成 ==="
echo ""
echo "接下来："
echo "  1. 编辑 CONFIG.md 填入你的 vault_path 和 notebook_id"
echo "  2. 在 Obsidian vault 中创建 research/ projects/ inbox/ daily-notes/ templates/ 目录"
echo "  3. 在 vault 根目录创建 context.md"
echo ""
echo "故障排查: nlm doctor"

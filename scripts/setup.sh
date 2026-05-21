#!/usr/bin/env bash
set -euo pipefail

echo "=== AI 第二大脑 — 一键安装脚本 ==="
echo ""

# Step 1: 检查 Python
echo "[1/6] 检查 Python..."
if ! command -v python3 &>/dev/null && ! command -v python &>/dev/null; then
    echo "  错误: 未找到 Python。请先安装 Python 3.10+"
    echo "  下载: https://www.python.org/downloads/"
    exit 1
fi
PYTHON=$(command -v python3 || command -v python)
PY_VERSION=$($PYTHON --version 2>&1)
echo "  ✓ $PY_VERSION"

# Step 2: 安装 notebooklm-mcp-cli
echo "[2/6] 安装 notebooklm-mcp-cli..."
if command -v nlm &>/dev/null; then
    echo "  ✓ 已安装: $(nlm --version 2>&1 | head -1)"
else
    pip install notebooklm-mcp-cli
    echo "  ✓ 安装完成"
fi

# Step 3: 登录 Google
echo "[3/6] 检查 Google 登录状态..."
if nlm login --check 2>/dev/null; then
    echo "  ✓ 已登录"
else
    echo "  需要登录 Google 账号，即将打开浏览器..."
    nlm login
fi

# Step 4: 注册 MCP Server
echo "[4/6] 注册 MCP Server 到 Claude Code..."
nlm setup add claude-code
echo "  ✓ 注册完成"

# Step 5: 复制配置文件 + 创建符号链接
echo "[5/6] 初始化配置文件..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"

if [ ! -f "$REPO_DIR/CONFIG.md" ]; then
    cp "$REPO_DIR/CONFIG.example.md" "$REPO_DIR/CONFIG.md"
    echo "  ✓ 已创建 CONFIG.md，请编辑填入你的 vault_path 和 notebook_id"
else
    echo "  ✓ CONFIG.md 已存在，跳过"
fi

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

# Step 6: 创建 Obsidian vault 目录结构
echo "[6/6] 创建 Obsidian vault 目录..."
if [ -f "$REPO_DIR/CONFIG.md" ]; then
    VAULT_PATH=$(grep "vault_path" "$REPO_DIR/CONFIG.md" | sed 's/.*= *//' | sed 's/[[:space:]]*$//')
    if [ -n "$VAULT_PATH" ] && [ "$VAULT_PATH" != "C:/Users/你的用户名/Documents/你的vault名" ]; then
        for dir in research projects inbox daily-notes templates; do
            mkdir -p "$VAULT_PATH/$dir"
        done
        if [ ! -f "$VAULT_PATH/context.md" ]; then
            echo "# 流水线上下文" > "$VAULT_PATH/context.md"
            echo "" >> "$VAULT_PATH/context.md"
            echo "> 本文件由 AI 第二大脑 skill 自动维护，记录每次学习/输出的进度。" >> "$VAULT_PATH/context.md"
        fi
        echo "  ✓ 已创建 vault 目录结构: $VAULT_PATH"
    else
        echo "  ⚠ 请先编辑 CONFIG.md 填入 vault_path，然后重新运行脚本"
    fi
else
    echo "  ⚠ CONFIG.md 不存在，跳过 vault 目录创建"
fi

echo ""
echo "=== 安装完成 ==="
echo ""
echo "接下来："
echo "  1. 编辑 CONFIG.md 填入你的 vault_path 和 notebook_id"
echo "  2. 如果 vault 目录未自动创建，手动创建 research/ projects/ inbox/ 等目录"
echo ""
echo "遇到任何问题先跑: nlm doctor"

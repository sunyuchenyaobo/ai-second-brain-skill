# AI 第二大脑 — Claude Code Skill

一个完整的「输入→深度分析→知识沉淀→多平台内容输出」工作流 skill，基于 NotebookLM + Obsidian + Claude Code。

## 它能干什么

```
你丢一段内容进来 → NotebookLM 做深度分析和关联 → 自动沉淀到 Obsidian → 可选输出为小红书/抖音/知乎/公众号内容
```

核心能力：
- **知识复利**：每次新内容都会和已有知识库关联，越用越聪明
- **断点续传**：跨会话状态管理，随时接着上次的进度
- **焦虑方法论内容引擎**：把 research 笔记转化为有传播力的自媒体内容
- **去 AI 味**：自动消除 AI 写作痕迹（需安装 Humanizer-zh skill）
- **卡兹克口吻公众号**：活人感长文输出（需安装 khazix-writer skill）

## 前置条件

| 依赖 | 必需？ | 说明 |
|------|--------|------|
| [Claude Code](https://claude.ai/code) | 是 | CLI / 桌面端 / Web 均可 |
| [NotebookLM MCP](https://github.com/notebooklm-mcp/notebooklm-mcp) | 是 | 提供 NotebookLM 读写能力 |
| Obsidian（或任意 Markdown 编辑器） | 是 | 知识沉淀的存储层 |
| Humanizer-zh skill | 否 | 去 AI 味，不装则跳过 |
| khazix-writer skill | 否 | 公众号卡兹克口吻，不装则走默认模板 |

## 安装

### 1. 克隆到本地

```bash
git clone https://github.com/你的用户名/ai-second-brain-skill.git
cd ai-second-brain-skill
```

### 2. 复制配置文件

```bash
cp CONFIG.example.md CONFIG.md
```

编辑 `CONFIG.md`，填入：
- `vault_path`：你的 Obsidian vault 绝对路径
- `notebook_id`：你的 NotebookLM 笔记本 ID（URL 中 `/notebooks/` 后面那串）

### 3. 安装 NotebookLM MCP

```bash
# 按 notebooklm-mcp 的文档安装
npm install -g notebooklm-mcp-cli
nlm login
```

### 4. 链接到 Claude Code skills 目录

```bash
# Windows（符号链接）
mklink /D "%USERPROFILE%\.claude\skills\AI第二大脑" "C:\path\to\ai-second-brain-skill"

# macOS/Linux
ln -s /path/to/ai-second-brain-skill ~/.claude/skills/AI第二大脑
```

或者直接复制：
```bash
# Windows
xcopy /E /I ai-second-brain-skill "%USERPROFILE%\.claude\skills\AI第二大脑"

# macOS/Linux
cp -r ai-second-brain-skill ~/.claude/skills/AI第二大脑
```

### 5.（可选）安装增强技能

```bash
# 去 AI 味
# 将 Humanizer-zh skill 放入 ~/.claude/skills/Humanizer-zh/

# 卡兹克口吻公众号写作
# 将 khazix-writer skill 放入 ~/.claude/skills/khazix-writer/
```

## 使用

在 Claude Code 中直接说：

| 你说 | 触发流程 |
|------|----------|
| "学习一下这篇xxx" | /学习 → 分析+沉淀 |
| "上次做到哪了" | /回顾 → 读取进度 |
| "帮我写个小红书" | /输出 → 焦虑方法论内容引擎 |
| "盘点一下知识库" | /盘点 → 知识地图 |
| "存档一下进度" | /状态 → 更新 context.md |

## Obsidian 目录结构

安装后需要在你的 vault 中创建以下目录：

```
你的vault/
├── daily-notes/     # 每日笔记
├── projects/        # 项目文档
├── research/        # 研究/学习笔记（主要写入位置）
├── inbox/           # 快速捕获 + 内容草稿
├── templates/       # 笔记模板
└── context.md       # 流水线上下文（跨会话状态）
```

## 模板说明

| 模板 | 用途 | 字数 |
|------|------|------|
| `templates/douyin.md` | 抖音短视频脚本 | 150-300字 |
| `templates/xiaohongshu.md` | 小红书图文 | 500-800字 |
| `templates/zhihu.md` | 知乎长文 | 1000-2000字 |
| `templates/gongzhonghao.md` | 公众号长文（卡兹克口吻） | 4000-8000字 |
| `templates/content-engine.md` | 内容引擎总模板 | — |

## 许可

MIT

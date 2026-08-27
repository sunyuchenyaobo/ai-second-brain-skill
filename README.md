# AI 第二大脑 — 知识管理工作流 Skill

一个完整的「输入 → 深度分析 → 知识沉淀 → 多平台内容输出」工作流 skill，基于 NotebookLM + Obsidian + Claude Code。

> 作者：[紫色小人头](https://github.com/sunyuchenyaobo) ｜ [项目主页](https://purple-avatar.vercel.app/projects/ai-second-brain/) ｜ [个人网站](https://purple-avatar.vercel.app/)

## 它能干什么

```
你丢一段内容进来 → NotebookLM 做深度分析和关联 → 自动沉淀到 Obsidian → 可选输出为小红书/抖音/知乎/公众号内容
```

核心能力：
- **知识复利**：每次新内容都会和已有知识库关联，越用越聪明
- **断点续传**：跨会话状态管理，随时接着上次的进度
- **焦虑方法论内容引擎**：把 research 笔记转化为有传播力的自媒体内容
- **去 AI 味**：自动消除 AI 写作痕迹（内置精简版规则，安装 Humanizer-zh skill 可增强）
- **卡兹克口吻公众号**：活人感长文输出（安装 khazix-writer skill 可增强风格）

## 前置条件

| 依赖 | 必需？ | 说明 |
|------|--------|------|
| [Claude Code](https://claude.ai/code) | 是 | CLI / 桌面端 / Web 均可 |
| [notebooklm-mcp-cli](https://pypi.org/project/notebooklm-mcp-cli/) | 是 | NotebookLM MCP server（pyPI 包，不是 npm） |
| Python 3.10+ | 是 | notebooklm-mcp-cli 的运行环境 |
| Obsidian（或任意 Markdown 编辑器） | 是 | 知识沉淀的存储层 |
| Humanizer-zh skill | 否 | 增强去 AI 味效果，不装则用内置精简规则 |
| khazix-writer skill | 否 | 增强公众号风格，不装则用模板默认风格 |

## 安装

### Step 1：克隆仓库

```bash
git clone https://github.com/sunyuchenyaobo/ai-second-brain.git
cd ai-second-brain
```

### Step 2：安装 NotebookLM MCP CLI

```bash
pip install notebooklm-mcp-cli
```

验证安装：
```bash
nlm --version
# 应输出类似 notebooklm-mcp-cli 0.6.6
```

### Step 3：登录 Google 账号

```bash
nlm login
```

会自动打开浏览器，用 Google 账号授权 NotebookLM。授权完成后终端会提示成功。

验证登录状态：
```bash
nlm login --check
```

### Step 4：注册 MCP Server 到 Claude Code

```bash
nlm setup add claude-code
```

这条命令会自动把 NotebookLM MCP server 写入 Claude Code 的配置文件。完成后验证：

```bash
nlm doctor
```

如果有问题，`nlm doctor` 会告诉你具体哪里不对。

### Step 5：配置个人参数

```bash
# Windows
copy CONFIG.example.md CONFIG.md

# macOS/Linux
cp CONFIG.example.md CONFIG.md
```

编辑 `CONFIG.md`，填入：
- `vault_path`：你的 Obsidian vault 绝对路径（用正斜杠 `/`，不要用反斜杠）
- `notebook_id`：你的 NotebookLM 笔记本 ID

**如何获取 notebook_id**：在 NotebookLM 中打开你的笔记本，URL 中 `/notebooks/` 后面的那串就是 ID。
例如 `https://notebooklm.google.com/notebooks/abc123-def456` → ID 是 `abc123-def456`

### Step 6：链接到 Claude Code skills 目录

```bash
# Windows（需要管理员权限的 PowerShell）
New-Item -ItemType SymbolicLink -Path "$env:USERPROFILE\.claude\skills\AI第二大脑" -Target "$(Get-Location)"

# macOS/Linux
ln -s "$(pwd)" ~/.claude/skills/AI第二大脑
```

或者直接复制：
```bash
# Windows PowerShell
Copy-Item -Recurse . "$env:USERPROFILE\.claude\skills\AI第二大脑"

# macOS/Linux
cp -r . ~/.claude/skills/AI第二大脑
```

> Windows 用户注意：创建符号链接需要管理员权限的 PowerShell。如果不想用管理员权限，用复制方式代替。

### Step 7：创建 Obsidian vault 目录结构

在你的 Obsidian vault 根目录下创建：

```bash
mkdir -p research projects inbox daily-notes templates
touch context.md
```

`context.md` 初始内容：
```markdown
# 流水线上下文

> 本文件由 AI 第二大脑 skill 自动维护，记录每次学习/输出的进度。
```

### Step 8（可选）：安装增强技能

可选安装以下增强 skill（不装也能用，skill 内置了精简版 fallback）：

- **Humanizer-zh**：增强去 AI 味效果。暂无公开仓库，社区搜索"Claude Code Humanizer-zh"获取
- **khazix-writer**：增强公众号卡兹克口吻风格。暂无公开仓库，社区搜索"Claude Code khazix-writer"获取

安装方式：将 skill 文件夹放入 `~/.claude/skills/` 目录即可。

### 完整安装脚本（一键执行）

```bash
bash scripts/setup.sh
```

或 Windows：
```powershell
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1
```

## 使用

在 Claude Code 中直接说：

| 你说 | 触发流程 |
|------|----------|
| "学习一下这篇xxx" | /学习 → 分析 + 沉淀 |
| "上次做到哪了" | /回顾 → 读取进度 |
| "帮我写个小红书" | /输出 → 焦虑方法论内容引擎 |
| "盘点一下知识库" | /盘点 → 知识地图 |
| "存档一下进度" | /状态 → 更新 context.md |

## 故障排查

**遇到任何 NotebookLM 相关问题，先跑 `nlm doctor`。** 它会自动诊断安装、登录、MCP 注册等常见问题。

| 问题 | 解决 |
|------|------|
| 任何 NotebookLM 问题 | `nlm doctor`（自动诊断） |
| `nlm login --check` 显示未登录 | `nlm login` 重新授权 |
| Claude Code 找不到 NotebookLM 工具 | `nlm setup add claude-code` 重新注册，然后重启 Claude Code |
| NotebookLM 查询超时 | 检查网络/代理，`nlm doctor` 诊断连接 |
| Obsidian 写入失败 | 检查 `CONFIG.md` 中 `vault_path` 是否正确，路径用正斜杠 |
| context.md 丢失 | 运行 /回顾，skill 会自动从文件推断进度 |
| 中文路径出问题 | 把 vault 移到纯英文路径下 |

## Obsidian 目录结构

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

| 文件名 | 用途 | 字数 |
|--------|------|------|
| `templates/douyin.md` | 抖音短视频脚本 | 150-300字 |
| `templates/xiaohongshu.md` | 小红书图文 | 500-800字 |
| `templates/zhihu.md` | 知乎长文 | 1000-2000字 |
| `templates/gongzhonghao.md` | 公众号长文（卡兹克口吻） | 4000-8000字 |
| `templates/content-engine.md` | 内容引擎总模板 | — |
| `templates/obsidian-vault/daily-note.md` | Obsidian 每日笔记模板 | — |
| `templates/obsidian-vault/project-note.md` | Obsidian 项目笔记模板 | — |
| `templates/obsidian-vault/research-note.md` | Obsidian 研究笔记模板 | — |

> `obsidian-vault/` 下的模板来自早期的 ai-second-brain-architecture 仓库（已整合进本仓库并归档），用于 Obsidian 笔记沉淀层的规范结构。

## 测试矩阵

| 依赖 | 测试版本 | 状态 |
|------|---------|------|
| notebooklm-mcp-cli | 0.6.6 | 可用 |
| Claude Code | latest (CLI + Desktop) | 可用 |
| Python | 3.10 - 3.14 | 可用 |
| Obsidian | 1.5+ | 可用 |
| Windows | 10/11 | 可用 |
| macOS | 13+ | 可用 |
| Linux | Ubuntu 22+ | 可用 |

## 扩展性

当前版本为 Claude Code 优化，但 skill 本身是纯 Markdown 指令，理论上可适配任何支持自定义指令的 AI 编码工具：

- **Cursor**：放入 `.cursorrules` 或 `.cursor/rules/`
- **Windsurf**：放入 `.windsurfrules`
- **Cline**：放入 `.clinerules`

NotebookLM MCP server 的注册命令也支持这些平台：`nlm setup add cursor`、`nlm setup add windsurf`、`nlm setup add cline`

## 许可

MIT

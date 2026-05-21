---
name: "AI第二大脑"
version: "1.0.0"
last_updated: "2026-05-21"
description: "完整AI第二大脑系统：输入→NotebookLM深度分析→Obsidian沉淀→焦虑方法论内容引擎→去AI味→多平台输出（含卡兹克口吻公众号）。触发词：学习、分析、整理、输出、写小红书、写知乎、写抖音、写公众号、回顾、盘点、第二大脑"
---

# AI 第二大脑

## 启动健康检查（每次调用自动执行）

每次调用本 skill 时，按顺序执行以下检查，全部通过后进入子流程：

**Step 1：读取配置**
读取 `CONFIG.md` 获取 `vault_path` 和 `notebook_id`（可选字段 `notebook_name` 仅用于显示）。如果文件不存在，提示用户从 `CONFIG.example.md` 复制并填写。

**Step 2：检查 NotebookLM 登录状态**
执行 `nlm login --check`：
- 成功 → 继续
- 失败 → 执行 `nlm login`（会打开浏览器）
- `nlm` 不存在 → 提示 `pip install notebooklm-mcp-cli`

**Step 3：检查 MCP Server 注册**
尝试调用 `notebook_list` 工具：返回结果 → 正常；报错 → 提示执行 `nlm setup add claude-code` 后重启 Claude Code。

**Step 4：检查 Obsidian vault 路径**
验证 `vault_path` 目录是否存在。不存在则提示用户检查 CONFIG.md。

**降级策略**：Step 2 或 3 失败时，进入「纯 Obsidian 模式」——跳过 NotebookLM 分析，仅做 Obsidian 沉淀，frontmatter 标注 `notebooklm: false`。

## 系统架构

```
用户输入 → NotebookLM深度分析 → Obsidian沉淀 → 内容输出（可选）→ 更新状态
```

- **NotebookLM** — 深度理解和知识关联
- **Obsidian** — 长期记忆和结构化存储
- **Claude Code** — 执行引擎和输出改编

## 何时调用

| 触发词 | 对应流程 | 详细文档 |
|--------|----------|----------|
| 学习、分析、整理知识、复盘、研究 | /学习 | `docs/learning-flow.md` |
| 回顾、上次做到哪了、继续 | /回顾 | 见下方 |
| 输出、写小红书、写知乎、写抖音、写公众号、改编 | /输出 | `docs/output-engine.md` |
| 盘点、找关联、看看有什么 | /盘点 | 见下方 |
| 状态、存档、进度 | /状态 | 见下方 |

## 子流程

### /学习 — 知识复利流水线

详细流程见 `docs/learning-flow.md`。

概要：接收输入 → NotebookLM 查询关联 + 拉取源内容 → Obsidian 沉淀（5 区块格式）→ 更新 context.md → 汇报。

### /回顾 — 断点续传

1. 读取 `context.md`，找到最近一条任务记录
2. 向用户汇报上次进度和待办
3. 询问是否继续

**context.md 丢失时**：扫描 `research/` 和 `inbox/` 目录，按文件修改时间倒序生成「推断进度报告」，提示用户确认后重建 context.md。

### /输出 — 内容引擎

详细流程见 `docs/output-engine.md`。

概要：内容类型判断（商业/学术/个人/观点 → 不同路线）→ 提取锚点 → 选套路组合 → 平台适配 → 去 AI 味 → 存入 inbox/。

**产出优先级**：默认 1-2 个平台，不强制全产。公众号走卡兹克风格，定义见 `templates/gongzhonghao.md`。

### /盘点 — 知识地图

1. 列出 `research/` 和 `projects/` 下所有笔记
2. 按标签/主题分类
3. 计算关联分（标签×0.4 + 关键词×0.3 + 时间×0.3），≥6 为强关联
4. 找出孤立笔记
5. 建议下一步学习方向

笔记 > 50 篇时：优先扫描最近 30 天 + `pinned: true`，其余抽样 20%。

### /状态 — 进度存档

更新 `context.md`，格式：

```markdown
### YYYY-MM-DD HH:MM — 主题名称
- **输入**：来源描述
- **NotebookLM 查询**：关键问题和结论
- **沉淀位置**：`research/文件名.md`
- **下次继续**：待深入的方向
```

## 错误处理

详细规则见 `docs/error-handling.md`。

原则：任何单点失败不阻断整体工作流。能做的先做，失败的记录下来，最后统一汇报。

## Obsidian Vault

路径：从 `CONFIG.md` 读取 `vault_path`

```
{vault_path}/
├── daily-notes/     # 每日笔记
├── projects/        # 项目文档
├── research/        # 研究/学习笔记
├── inbox/           # 快速捕获 + 内容草稿
├── templates/       # 笔记模板
└── context.md       # 流水线上下文
```

## 规则

0. **启动时执行健康检查** — 失败时降级到纯 Obsidian 模式
1. **用户喂料，Claude 不主动搜索**
2. **每次必须查 NotebookLM** — 形成知识复利
3. **每次沉淀必须回写 Obsidian**
4. **每次结束必须更新 context.md**
5. **全自主决策** — 不问确认，执行完汇报
6. **务实结构化** — 不废话
7. **规则自迭代** — 用户提出新要求时自动写入本 skill.md
8. **自动更新索引** — research/ 新增笔记后更新 `research/00-Research索引.md`

## 依赖

**必需**：
- [notebooklm-mcp-cli](https://pypi.org/project/notebooklm-mcp-cli/) — `pip install notebooklm-mcp-cli`
- Obsidian 或任意 Markdown 编辑器

**可选**（不装也有内置 fallback）：
- Humanizer-zh skill — 增强去 AI 味（内置 7 条精简规则替代）
- khazix-writer skill — 增强公众号卡兹克口吻（按 `templates/gongzhonghao.md` 默认风格替代）

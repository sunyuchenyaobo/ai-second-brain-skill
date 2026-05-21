---
name: "AI第二大脑"
description: "完整AI第二大脑系统：输入→NotebookLM深度分析→Obsidian沉淀→焦虑方法论内容引擎→去AI味→多平台输出（含卡兹克口吻公众号）。触发词：学习、分析、整理、输出、写小红书、写知乎、写抖音、写公众号、回顾、盘点、第二大脑"
---

# AI 第二大脑

## 启动健康检查（每次调用自动执行）

每次调用本 skill 时，按顺序执行以下检查，全部通过后进入子流程：

**Step 1：读取配置**
读取 `CONFIG.md` 获取 `vault_path` 和 `notebook_id`。如果文件不存在，提示用户：
```
CONFIG.md 不存在。请执行：cp CONFIG.example.md CONFIG.md，然后编辑填入你的配置。
```

**Step 2：检查 NotebookLM 登录状态**
执行 `nlm login --check`：
- 返回成功 → 继续
- 返回失败 → 执行 `nlm login`（会打开浏览器），提示用户授权后继续
- `nlm` 命令不存在 → 提示：`notebooklm-mcp-cli 未安装。请执行: pip install notebooklm-mcp-cli`

**Step 3：检查 MCP Server 注册**
尝试调用 `notebook_list` 工具：
- 返回结果 → MCP Server 正常，继续
- 返回错误/工具不存在 → 提示用户执行 `nlm setup add claude-code`，然后重启 Claude Code

**Step 4：检查 Obsidian vault 路径**
验证 `vault_path` 目录是否存在：
- 存在 → 继续
- 不存在 → 提示用户检查 CONFIG.md 中的 vault_path，或手动创建目录

**降级策略**：如果 Step 2 或 Step 3 失败且用户无法立即修复，进入「纯 Obsidian 模式」——跳过 NotebookLM 分析，仅做 Obsidian 沉淀，在笔记 frontmatter 中标注 `notebooklm: false`，待修复后补充关联分析。

## 系统架构

```
用户输入 → NotebookLM深度分析 → Obsidian沉淀 → 内容输出（可选）→ 更新状态
```

三个组件各司其职，不让任何一个跨界：
- **NotebookLM** — 深度理解和知识关联
- **Obsidian** — 长期记忆和结构化存储
- **Claude Code** — 执行引擎和输出改编

## 何时调用

当用户提供文本内容或要求执行以下操作时调用：

| 触发词 | 对应流程 |
|--------|----------|
| 学习、分析、整理知识、复盘、研究 | /学习 |
| 回顾、上次做到哪了、继续 | /回顾 |
| 输出、写小红书、写知乎、写抖音、写公众号、改编 | /输出 |
| 盘点、找关联、看看有什么 | /盘点 |
| 状态、存档、进度 | /状态 |

## 子流程

### /学习 — 知识复利流水线

严格按顺序执行：

**Step 1：接收输入**
用户直接提供文本内容（文章、笔记、转录稿等），Claude 接收并整理为结构化文本。

**Step 2：NotebookLM 深度分析**
1. 用 `notebook_query` 查询已有知识，找关联
2. 用 `notebook_query` 对新内容提问，获取分析结论
3. 用 `source_get_content` 逐条拉取关联源的原文内容，截取核心段落（300-500字），写入笔记关联区块

**Step 3：Obsidian 沉淀**

写入位置（从 CONFIG.md 读取 vault 路径）：
- 学习/研究类 → `research/`
- 项目相关 → `projects/`
- 快速捕获 → `inbox/`

文件命名：`类别/主题名称-YYYY-MM-DD.md`

笔记格式（严格遵守，5个区块缺一不可）：

```markdown
---
type: research
date: YYYY-MM-DD
tags: [research, 主题标签]
source: "来源说明"
notebook_id: "从CONFIG.md读取"
---

# 标题

## 核心观点

## 详细内容

## 我的思考

## 关联笔记
- [[相关笔记]]

## 行动项
- [ ] 下一步
```

**Step 4：更新状态**
在 `context.md` 追加记录（见下方状态管理格式）。

**Step 5：汇报**
告知：收到了什么、发现了什么关联、沉淀到了哪里、值得深入的方向。

### /回顾 — 断点续传

1. 读取 `context.md`，找到最近一条任务记录
2. 向用户汇报上次进度和待办
3. 询问是否继续

### /输出 — 焦虑方法论内容引擎

基于「制造焦虑方法论」框架，将 research 笔记转化为有传播力的自媒体内容，再经去 AI 味处理。

**万能公式**：识别原生焦虑 → 给解决方案 → 价格锚点做性价比碾压 → 促成关注/互动

**四步流程**：

**Step 1：提取焦虑锚点**
从 research 笔记中找到：目标人群是谁、他们本来就有什么焦虑、什么词能触发情绪。

**Step 2：选套路组合**（从以下各选 1 个）

焦虑触发组（A）— 选 1 个打头阵：
- A1 同辈对比碾压：「同龄人已经xxx，你还在xxx」
- A2 拖延负罪感：「现在不开始，一年后原地踏步」
- A3 兴趣偷换刚需：「这不是爱好，是生存底线」
- A4 只差一步幻觉：「你底子不差，就差xxx」

价值锚定组（B）— 选 1 个做支撑：
- B1 信息差特权：「圈内玩法，外面没人讲」
- B2 矮化自学抬高跟人学：「自己摸索一年，跟着学三个月」
- B3 权威人设背书：过来人身份 + 踩坑经历
- B4 幸存者偏差：只晒成功路径

转化推动组（C）— 选 1 个收尾：
- C1 限时稀缺 / C2 三档定价锚定 / C3 群体从众 / C4 免费投喂

**Step 3：平台适配**

| 平台 | 模板 | 风格 | 长度 |
|------|------|------|------|
| 抖音 | `templates/douyin.md` | 口语化短句、情绪冲击 | 150-300字 |
| 小红书 | `templates/xiaohongshu.md` | 闺蜜聊天感、干货+情绪 | 500-800字 |
| 知乎 | `templates/zhihu.md` | 理性拆解、逻辑链 | 1000-2000字 |
| 公众号（卡兹克口吻） | `templates/gongzhonghao.md` | 活人感聊天、有见识的普通人聊打动他的事 | 4000-8000字 |

**公众号特殊流程**：公众号不走焦虑方法论套路，走卡兹克风格（有见识的普通人在认真聊一件打动他的事）。参考 `templates/gongzhonghao.md` 获取完整流程。

- 如果 khazix-writer skill 已安装 → 调用它写作，完成后跑四层自检体系
- 如果未安装 → 按 `templates/gongzhonghao.md` 中的规则直接写作，风格要点：口语化、有真实经历、不装逼、每一节落到可执行行动、坦诚说踩坑

参考主模板：`templates/content-engine.md`

**Step 4：去 AI 味**（必须执行）

如果 Humanizer-zh skill 已安装，调用它处理初稿。

如果未安装，执行内置精简版去 AI 味规则：

逐条检查初稿，发现以下模式必须改写：
1. **三段式排比**：连续 3 个结构相同的句子 → 拆成不同句式，或砍到 2 个
2. **教科书过渡**：「正确的做法是什么」「那么问题来了」→ 直接说内容，不要过渡
3. **结尾金句太工整**：像座右铭的句子 → 改成口语化的大白话
4. **破折号过度**：超过 2 个破折号 → 换成逗号或直接断句
5. **AI 典型词**：赋能、助力、构建、格局、关键、打造、深度、全面、系统性 → 换成具体动词或删掉
6. **虚假亲切感**：「你有没有想过」「让我们一起来看看」→ 直接说
7. **模糊归因**：「研究表明」「很多人认为」→ 给具体来源或改成「我自己的经验是」

注入真实感：用用户自己的真实经历（踩坑、买课、迷茫）兜底，让内容读起来像人随手写的，不是 AI 生成的。

**产出**：草稿存入 `inbox/`，命名 `平台-主题-日期.md`，frontmatter 中标注套路选择和 source_research。

### /盘点 — 知识地图

1. 列出 `research/` 和 `projects/` 下所有笔记
2. 按标签/主题分类
3. 找出关联密集的区域（知识复利最强的地方）
4. 找出孤立笔记（需要补充关联的地方）
5. 建议下一步学习方向

### /状态 — 进度存档

更新 `context.md`，格式：

```markdown
### YYYY-MM-DD HH:MM — 主题名称
- **输入**：来源描述
- **NotebookLM 查询**：关键问题和结论
- **沉淀位置**：`research/文件名.md`
- **下次继续**：待深入的方向
```

## Obsidian Vault

路径：从 `CONFIG.md` 读取 `vault_path`

```
{vault_path}/
├── daily-notes/     # 每日笔记
├── projects/        # 项目文档
├── research/        # 研究/学习笔记（主要写入位置）
├── inbox/           # 快速捕获 + 内容草稿
├── templates/       # 笔记模板
├── context.md       # 流水线上下文（跨会话状态）
└── .claude/         # Claude 记忆（不展示在 Obsidian）
```

## NotebookLM 笔记本

- 从 `CONFIG.md` 读取 `notebook_id`

## 规则

0. **技能启动时执行健康检查** — 按「启动健康检查」章节的 4 步走，失败时降级到纯 Obsidian 模式
1. **用户喂料，Claude 不主动搜索** — 等用户提供输入
2. **每次必须查 NotebookLM** — 用已有知识关联新内容，形成知识复利
3. **每次沉淀必须回写 Obsidian** — 不能只分析不记录
4. **每次结束必须更新 context.md** — 保证下次能接上
5. **全自主决策** — 不问确认，执行完汇报
6. **务实结构化** — 输出简洁有条理，不废话
7. **规则自迭代** — 当用户提出新的工作流要求（"以后要..."、"记得..."、"需要加上..."），自动将新规则写入本 skill.md 和 memory，不用用户再提醒
8. **自动更新索引** — 每次在 research/ 下新增笔记后，自动将新条目插入 `research/00-Research索引.md` 对应日期区块（最新日期在最上方），按时间倒序维护

## 依赖

**必需**：
- [notebooklm-mcp-cli](https://pypi.org/project/notebooklm-mcp-cli/) — NotebookLM MCP server（`pip install notebooklm-mcp-cli`）
- Obsidian 或任意 Markdown 编辑器

**可选**（增强功能，不装也有内置 fallback）：
- [Humanizer-zh skill](https://github.com/sunyuchenyaobo/ai-second-brain-skill) — 增强去 AI 味（不装则用内置 7 条精简规则）
- [khazix-writer skill](https://github.com/sunyuchenyaobo/ai-second-brain-skill) — 增强公众号卡兹克口吻（不装则按模板默认风格写）

# /学习 — 知识复利流水线（详细流程）

严格按顺序执行：

## Step 1：接收输入
用户直接提供文本内容（文章、笔记、转录稿等），Claude 接收并整理为结构化文本。

## Step 2：NotebookLM 深度分析
1. 用 `notebook_query` 查询已有知识，找关联
2. 用 `notebook_query` 对新内容提问，获取分析结论
3. 用 `source_get_content` 逐条拉取关联源的原文内容，截取核心段落（300-500字），写入笔记关联区块

## Step 3：Obsidian 沉淀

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

## Step 4：更新状态
在 `context.md` 追加记录（见状态管理格式）。

## Step 5：汇报
告知：收到了什么、发现了什么关联、沉淀到了哪里、值得深入的方向。

# 错误处理

每个子流程遇到错误时，按以下规则处理，不中断整体工作流。

## 处理规则

| 场景 | 处理方式 |
|------|----------|
| NotebookLM 查询失败（超时/报错） | 记录错误到笔记末尾，跳过关联分析，仅做 Obsidian 沉淀。frontmatter 标注 `notebooklm_error: true` |
| NotebookLM source_get_content 失败 | 跳过该源的原文截取，在关联区块标注「源内容拉取失败」 |
| Obsidian 写入路径不存在 | 自动创建缺失的目录（`mkdir -p`），然后重写 |
| Obsidian 写入权限失败 | 将笔记内容输出到终端，提示用户手动保存，并告知检查 vault 路径权限 |
| context.md 写入被锁/失败 | 重试 1 次（等 2 秒），仍失败则跳过状态更新，在终端输出本次进度摘要，提示用户手动更新 |
| CONFIG.md 字段缺失 | 提示用户补充缺失字段，列出必填项清单 |
| nlm login 超时 | 提示用户检查网络或代理设置，降级到纯 Obsidian 模式 |

## 原则

任何单点失败都不应阻止其他步骤执行。能做的先做，失败的记录下来，最后统一汇报。

## 降级模式

当 NotebookLM 不可用时，进入「纯 Obsidian 模式」：
- 跳过 Step 2（NotebookLM 深度分析）
- 仅做 Obsidian 沉淀
- 在笔记 frontmatter 中标注 `notebooklm: false`
- 待修复后可补充关联分析（用 /学习 重新处理该笔记）

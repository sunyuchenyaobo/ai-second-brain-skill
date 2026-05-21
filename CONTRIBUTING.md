# Contributing

感谢你对 AI 第二大脑 skill 的关注。

## 报 Bug

用 GitHub Issue 模板提交，包含：
- 你使用的 OS 和 Claude Code 版本
- `nlm doctor` 的输出
- 复现步骤

## 提功能建议

用 GitHub Issue 的 Feature Request 模板，说明：
- 你想解决什么问题
- 你期望的行为是什么

## 提交代码

1. Fork 本仓库
2. 创建分支：`git checkout -b feature/你的功能名`
3. 改动后确保 SKILL.md frontmatter 格式合法
4. 提交 PR，说明改了什么、为什么改

## Skill 设计原则

- **自包含**：不依赖外部 skill 即可运行，外部 skill 只是增强
- **降级优先**：任何依赖失败都有 fallback，不阻断工作流
- **配置外置**：个人配置在 CONFIG.md，不写死在 SKILL.md
- **中文优先**：目标用户是中文社区，文档和模板以中文为主

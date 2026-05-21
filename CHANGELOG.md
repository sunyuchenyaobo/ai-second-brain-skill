# Changelog

## [1.0.0] - 2026-05-21

### Added
- 完整安装链：pip install → nlm login → nlm setup add claude-code → 配置 → 链接
- 启动健康检查：4 步检查（CONFIG → 登录 → MCP 注册 → vault 路径）
- 降级策略：NotebookLM 不可用时自动切换纯 Obsidian 模式
- 内置 fallback：Humanizer-zh 不在时用 7 条精简规则，khazix-writer 不在时用模板默认风格
- 内容类型判断：4 种类型（商业/学术/个人/观点）走不同输出路线
- context.md 重建机制：丢失时自动从文件推断进度
- /盘点关联评分规则 + 大笔记量抽样策略
- 错误处理表：7 种场景的降级方案
- 一键安装脚本：setup.sh（macOS/Linux）+ setup.ps1（Windows）
- 5 个平台模板：抖音、小红书、知乎、公众号（卡兹克口吻）、内容引擎
- 扩展性：支持 Cursor / Windsurf / Cline

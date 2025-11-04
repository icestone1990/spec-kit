# 变更日志

所有重要的更改都将记录在此文件中。

格式基于 [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
并且本项目遵循 [语义化版本控制](https://semver.org/spec/v2.0.0.html)。

## [Unreleased]

## [1.0.0] - 2024-01-15

### 新增
- 初始 Spec Kit 版本
- 规范驱动开发方法论
- 支持多个 AI 代理（Claude Code、GitHub Copilot、Gemini CLI、Cursor、Qwen Code、opencode、Windsurf、Kilo Code、Auggie CLI、CodeBuddy CLI、Roo Code、Codex CLI）
- Bash 和 PowerShell 脚本支持
- 项目初始化和配置工具
- 模板系统和文档生成
- 交互式规范创建流程
- 技术实施计划生成
- 任务分解和执行系统
- 项目上下文管理
- 宪法和原则管理
- 本地开发工具
- 完整的文档和示例

### 功能
- `/speckit.specify` - 创建功能规范
- `/speckit.plan` - 生成技术实施计划
- `/speckit.tasks` - 分解为可执行任务
- `/speckit.implement` - 执行实施
- `/speckit.context` - 管理项目上下文
- `/speckit.constitution` - 创建项目原则
- `specify init` - 初始化新项目
- `specify check` - 验证工具安装

### 技术栈
- Python 3.11+ 支持
- uv 包管理器集成
- Git 仓库初始化
- 跨平台兼容性（Linux、macOS、Windows）
- 模块化架构设计
- 可扩展的代理系统

### 文档
- 全面的快速入门指南
- 详细的安装说明
- 本地开发指南
- 项目上下文文档
- 支持矩阵和故障排除
- 方法论和最佳实践

### 安全
- 安全代码实践
- 依赖项漏洞扫描
- 安全报告流程
- 负责任的披露政策

---

## 早期开发

在 1.0.0 版本发布之前，Spec Kit 经历了广泛的开发和测试阶段，包括：

- 概念验证实现
- 代理集成测试
- 用户反馈收集
- 方法论完善
- 工具优化
- 文档改进

## 未来路线图

### 计划中的功能
- 额外的 AI 代理支持
- 高级模板系统
- 协作功能
- 版本控制集成
- 高级报告和分析
- 企业级功能

### 改进
- 性能优化
- 用户体验增强
- 扩展的文档
- 社区贡献工具
- 自动化测试
- CI/CD 集成

---

## 贡献

我们欢迎社区贡献！请参见 [CONTRIBUTING.md](CONTRIBUTING.md) 了解如何：

- 报告问题
- 建议功能
- 提交拉取请求
- 参与讨论

## 支持

如需支持和帮助：

- 查看 [SUPPORT.md](SUPPORT.md) 获取资源
- 查看文档和常见问题
- 在 GitHub 上创建 issue
- 参与社区讨论

---

**版本历史记录格式说明：**

- **新增**: 新功能
- **更改**: 现有功能的更改
- **弃用**: 即将删除的功能
- **删除**: 现在删除的功能
- **修复**: 错误修复
- **安全**: 安全修复和改进

每个版本都包含完整的更改列表，按类别和影响组织。我们建议在升级到新版本之前查看变更日志，以了解任何重大更改或新功能。
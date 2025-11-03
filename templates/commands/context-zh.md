---
description: 创建或更新项目上下文文件，该文件存储现有项目信息以便在所有 Spec Kit 操作中提供一致的上下文。
scripts:
  sh: scripts/bash/init-project-context.sh --json
  ps: scripts/powershell/init-project-context.ps1 -Json
---

## 用户输入

```text
$ARGUMENTS
```

您**必须**在继续之前考虑用户输入 (如果不为空)。

## 大纲

`/speckit.context` 命令帮助您在 `/memory/project-context.md` 创建或更新项目上下文文件。此文件存储现有项目信息，其他命令 (特别是 `/speckit.plan`) 将自动使用这些信息来提供一致的技术上下文。

### 目的

项目上下文文件用作以下方面的单一事实来源：
- 当前技术栈 (语言、框架、数据库)
- 开发环境设置
- 常见构建和测试命令
- 代码风格和测试指南
- 仓库规范和约定
- 已知问题和解决方案
- 架构决策

### 执行流程

1. **检查现有上下文**：
   - 查找 `/memory/project-context.md`
   - 如果存在，加载它并准备更新
   - 如果用户提供了参数，解析它们以获取字段更新

2. **收集项目信息**：

   **选项 A - 用户提供的结构化输入** (例如，"Python 3.11, FastAPI, PostgreSQL 15")：
   - 解析用户输入以获取键值信息
   - 提取语言/版本、框架、数据库等
   - 使用这些值填充模板

   **选项 B - 交互式/推断模式** (无结构化输入)：
   - 分析仓库以获取线索：
     - 检查 `pyproject.toml`、`package.json`、`Cargo.toml` 等以获取语言和依赖关系
     - 查看主要应用程序文件以进行框架识别
     - 检查数据库配置文件或环境变量
   - 从结构推断项目类型 (API、CLI、库等)
   - 仅当无法推断关键信息时才询问澄清问题

   **选项 C - 更新现有上下文**：
   - 如果用户提供了更新说明 (例如，"添加 Redis 作为缓存")，与现有内容合并
   - 保留所有现有信息，除非明确更新

3. **生成上下文文件**：
   - 使用 `/templates/project-context-template.md` 处的模板作为结构
   - 填写所有发现/提供的信息
   - 对于无法填写的部分，留下有用的 TODO 注释
   - 将当前日期添加到"上次更新"字段
   - 写入 `/memory/project-context.md`

4. **验证并报告**：
   - 确认文件已成功创建/更新
   - 显示捕获内容的摘要：
     - 技术栈
     - 需要手动完成的任何 TODO
     - 审查和自定义可选部分的建议
   - 提醒用户此上下文将在 `/speckit.plan` 和其他命令中自动使用

### 智能检测示例

**Python 项目**：
```bash
# 从 pyproject.toml 检测
requires-python = ">=3.11"
dependencies = ["fastapi", "sqlalchemy", "psycopg2"]
# → 语言: Python 3.11, 框架: FastAPI, 数据库: PostgreSQL
```

**Node.js 项目**：
```json
// 从 package.json 检测
{
  "engines": { "node": ">=18.0.0" },
  "dependencies": { "next": "^14.0.0", "prisma": "^5.0.0" }
}
// → 语言: Node.js 18+, 框架: Next.js, 数据库: Prisma
```

**Rust 项目**：
```toml
# 从 Cargo.toml 检测
[package]
name = "my-api"
version = "0.1.0"
edition = "2021"

[dependencies]
actix-web = "4.0"
diesel = { version = "2.0", features = ["postgres"] }
# → 语言: Rust 2021, 框架: Actix-web, 数据库: PostgreSQL via Diesel
```

### 上下文使用

项目上下文将自动被以下人员使用：
- `/speckit.plan` - 用于技术栈默认值和架构决策
- `/speckit.specify` - 用于项目特定的约束和要求
- 其他需要项目背景信息的命令

### 最佳实践

1. **早期创建**: 在项目初始化期间设置上下文
2. **保持更新**: 随着技术栈的发展更新上下文
3. **具体**: 包含版本号和具体工具名称
4. **完整**: 填写所有相关部分以获得最大收益
5. **审查**: 定期审查和更新过时的信息

### 故障排除

如果自动检测失败：
- 提供明确的技术信息作为用户输入
- 手动填写 TODO 部分
- 检查配置文件是否存在且格式正确
- 验证项目结构遵循标准约定

## 上下文

{ARGS}
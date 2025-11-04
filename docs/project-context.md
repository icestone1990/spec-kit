# 项目上下文功能

## 概述

`/speckit.context` 命令创建和管理项目上下文文件，该文件存储现有项目信息。这为所有 Spec Kit 操作提供一致的技术上下文，无需为每个功能重复指定技术栈。

## 目的

项目上下文文件 (`/memory/project-context.md`) 用作以下方面的单一事实来源：

- **当前技术栈**：语言、框架、数据库和主要依赖项
- **开发环境**：构建命令、环境设置和常用命令
- **代码风格指南**：格式化规则、命名约定和最佳实践
- **测试指南**：测试要求、覆盖目标和测试结构
- **仓库规范**：分支命名、提交约定和合并策略
- **已知问题和解决方案**：项目特定的陷阱和解决方案
- **架构决策**：模式、原则和结构指南

## 工作流集成

### 推荐的工作流顺序

```bash
# 第 0 步：创建项目上下文（一次性设置）
/speckit.context

# 第 1 步：创建宪法（项目原则）
/speckit.constitution

# 第 2 步：创建功能规范
/speckit.specify 添加电子邮件通知系统

# 第 3 步：生成实施计划（自动使用上下文）
/speckit.plan

# 第 4 步：创建任务并实施
/speckit.tasks
/speckit.implement
```

## 用法

### 创建项目上下文

运行命令以创建项目上下文：

```bash
/speckit.context
```

AI 代理将：
1. 检查上下文文件是否已存在
2. 尝试从项目文件推断技术栈：
   - `pyproject.toml`、`package.json`、`Cargo.toml` 等
   - 用于框架识别的主应用程序文件
   - 数据库配置文件
3. 创建 `/memory/project-context.md` 并包含检测到的信息
4. 为无法推断的信息留下 TODO 注释

### 手动交互式创建

如果您更喜欢以交互模式手动运行脚本：

```bash
# Bash/Zsh
bash scripts/bash/init-project-context.sh

# PowerShell
pwsh scripts/powershell/init-project-context.ps1
```

### 更新项目上下文

要在技术栈更改后更新上下文：

```bash
/speckit.context 更新：添加了 Redis 用于缓存，升级到 Python 3.12
```

AI 代理会将您的更新与现有上下文合并。

## 与 `/speckit.plan` 集成

当您运行 `/speckit.plan` 时，它会自动：

1. 检查 `project-context.md` 是否存在
2. 读取技术栈和约定
3. 在填写技术上下文部分时将其用作默认值
4. 允许您在计划输入中用特定要求覆盖默认值

### 示例

**使用 project-context.md：**
```markdown
# 项目上下文
语言/版本：Python 3.11
主要框架：FastAPI
数据库：PostgreSQL 15
```

**运行 `/speckit.plan`：**
```bash
/speckit.plan 添加基于 JWT 的身份验证
```

**结果**：AI 代理自动知道使用 Python 3.11、FastAPI 和 PostgreSQL，并在此现有技术栈中添加 Celery。

**不使用 project-context.md**，您需要指定所有内容：
```bash
/speckit.plan 使用 Python 3.11、FastAPI、PostgreSQL 15，并添加用于异步电子邮件任务的 Celery
```

## 好处

### 1. **一次性配置**
设置技术栈一次，用于所有功能。

### 2. **一致性保证**
所有功能自动使用相同的技术栈，避免漂移。

### 3. **减少重复**
停止为每个功能重新输入相同信息。

### 4. **更好的 AI 上下文**
代理了解项目约定、架构模式和已知问题。

### 5. **灵活覆盖**
在需要时仍可以覆盖特定功能的默认值。

## 文件结构

```
.specify/
├── memory/
│   ├── constitution.md          # 项目原则
│   └── project-context.md       # 技术栈和约定（新增）
├── templates/
│   └── project-context-template.md
└── specs/
    └── 001-feature-name/
        ├── spec.md
        └── plan.md              # 自动使用 project-context.md
```

## 智能检测示例

### Python 项目

AI 代理从 `pyproject.toml` 检测：

```toml
[project]
requires-python = ">=3.11"
dependencies = ["fastapi", "sqlalchemy", "psycopg2"]
```

**推断的上下文：**
- 语言：Python 3.11
- 框架：FastAPI
- 数据库：PostgreSQL

### Node.js 项目

AI 代理从 `package.json` 检测：

```json
{
  "engines": { "node": ">=18" },
  "dependencies": {
    "express": "^4.18",
    "mongoose": "^7.0"
  }
}
```

**推断的上下文：**
- 语言：Node.js 18
- 框架：Express
- 数据库：MongoDB

### Rust 项目

AI 代理从 `Cargo.toml` 检测：

```toml
[package]
rust-version = "1.75"

[dependencies]
actix-web = "4.4"
sqlx = { version = "0.7", features = ["postgres"] }
```

**推断的上下文：**
- 语言：Rust 1.75
- 框架：Actix-web
- 数据库：PostgreSQL

## 最佳实践

### 1. 尽早创建
在创建第一个功能规范之前运行 `/speckit.context`。

### 2. 具体说明版本
包含确切的版本号以帮助兼容性决策。

### 3. 记录约定
填写可选部分（代码风格、测试、仓库规范）。

### 4. 保持更新
采用新技术或更改约定时更新文件。

### 5. 包含解决方案
记录已知问题以防止 AI 代理建议有问题的方法。

## 模板部分

### 必需部分
- **当前技术栈**：核心技术和版本
- **主要依赖项**：关键库和框架

### 可选部分（强烈推荐）
- **开发环境**：设置说明和常用命令
- **项目结构**：目录布局和结构
- **代码风格指南**：格式化和命名约定
- **测试指南**：测试要求和结构
- **仓库规范**：Git 工作流和约定
- **已知问题和解决方案**：项目特定的陷阱
- **架构决策**：模式和原则

## 技术实现

### 脚本

- **Bash**：`scripts/bash/init-project-context.sh`
- **PowerShell**：`scripts/powershell/init-project-context.ps1`

两个脚本都支持：
- `--json` / `-Json`：为 AI 代理输出 JSON 格式
- `--help` / `-Help`：显示使用信息
- 手动设置的交互模式
- AI 代理的自动检测模式

### 命令模板

- **位置**：`templates/commands/context.md`
- **描述**：指导 AI 代理完成上下文创建
- **功能**：智能检测、推断和更新功能

### 集成点

1. **setup-plan.sh/ps1**：将 `PROJECT_CONTEXT` 和 `HAS_PROJECT_CONTEXT` 添加到 JSON 输出
2. **plan.md**：在可用时读取和使用项目上下文
3. **所有命令**：可以引用项目上下文以保持一致性

## 示例会话

```bash
# 初始化项目
specify init my-web-app

# 创建项目上下文
/speckit.context

# AI 检测并创建：
# ✓ 语言：Python 3.11
# ✓ 框架：FastAPI
# ✓ 数据库：PostgreSQL 15
# ✓ 已创建：/memory/project-context.md

# 审查和自定义
# （编辑 /memory/project-context.md 以添加约定）

# 创建功能（不需要技术栈！）
/speckit.specify 添加用户身份验证系统

# 生成计划（自动使用上下文）
/speckit.plan 添加基于 JWT 的身份验证
# AI 自动知道使用 Python 3.11、FastAPI、PostgreSQL

# 实施
/speckit.tasks
/speckit.implement
```

## 故障排除

### 上下文文件已存在

如果您运行 `/speckit.context` 且文件已存在：
- **交互模式**：提示覆盖
- **AI 代理模式**：返回现有文件路径而不更改

### 模板未找到

错误：`Template not found at: .specify/templates/project-context-template.md`

**解决方案**：确保您已首先使用 `specify init` 初始化项目。

### 推断失败

如果 AI 无法检测您的技术栈：
- 提供显式输入：`/speckit.context Python 3.11, FastAPI, PostgreSQL`
- 或在创建后手动编辑文件

## 常见问题

**问：我需要为每个功能创建项目上下文吗？**
答：不！为您的项目创建一次，所有功能都将使用它。

**问：我可以为特定功能覆盖项目上下文吗？**
答：可以！在 `/speckit.plan` 输入中提供显式技术栈要求。

**问：如果我的项目使用多种语言怎么办？**
答：在上下文文件中记录所有语言，并在单独的计划中指定使用哪种语言。

**问：我应该将 project-context.md 提交到 git 吗？**
答：应该！它是项目规范的一部分，应该进行版本控制。

**问：这与 constitution.md 有何不同？**
答：宪法定义**原则和规则**。项目上下文定义**技术实施细节**。

## 另请参阅

- [快速入门指南](./quickstart.md)
- [宪法命令](../templates/commands/constitution.md)
- [计划命令](../templates/commands/plan.md)
- [项目上下文模板](../templates/project-context-template.md)
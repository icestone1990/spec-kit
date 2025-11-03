# 项目上下文

> **目的**: 此文件存储现有项目信息，为所有 Spec Kit 操作提供一致的上下文。在项目初始化期间创建此文件一次，并在技术栈发展时更新它。

---

## 当前技术栈

**语言/版本**: <!-- 例如: Python 3.11, TypeScript 5.x, Rust 1.75 -->

**主要框架**: <!-- 例如: FastAPI, Next.js, Actix-web -->

**数据库**: <!-- 例如: PostgreSQL 15, MongoDB 6.0, SQLite, N/A -->

**项目类型**: <!-- 例如: Web API, CLI 工具, 微服务, 桌面应用 -->

**主要依赖项**: <!-- 例如: SQLAlchemy, Prisma, Diesel -->

---

## 开发环境

### 构建命令

<!-- 示例:
- 构建: `cargo build --release`
- 测试: `cargo test`
- 检查: `cargo clippy`
-->

### 环境设置

<!-- 示例:
- 使用 `pyenv` 管理 Python 版本
- 运行 `uv sync` 安装依赖项
- 在运行测试前设置 `DATABASE_URL` 环境变量
-->

### 常用命令

<!-- 示例:
- 启动开发服务器: `uvicorn app.main:app --reload`
- 运行迁移: `alembic upgrade head`
- 格式化代码: `ruff format .`
-->

---

## 项目结构

<!-- 示例:
```
src/
  app/
    api/
    models/
    services/
tests/
docs/
```
-->

---

## 代码风格指南

<!-- 示例:
- Python 代码遵循 PEP 8
- 所有函数签名使用类型提示
- 最大行长: 100 个字符
- 使用描述性变量名 (循环计数器除外，不要使用单字母变量)
-->

---

## 测试指南

<!-- 示例:
- 所有新功能必须有单元测试
- API 端点的集成测试
- 最低覆盖率: 80%
- 测试文件应镜像源结构
-->

---

## 仓库规范

<!-- 示例:
- 分支命名: `feature/description`, `fix/description`, `chore/description`
- 提交消息: 使用常规提交格式
- 合并前始终变基
- 为更清洁的历史记录压缩提交
-->

---

## 已知问题与解决方案

<!-- 示例:
- SQLite 不支持 ALTER COLUMN - 小心使用迁移
- asyncpg 需要 Linux 上的 uvloop 以获得最佳性能
- 在测试中使用 localstack 模拟 AWS 服务
-->

---

## 架构决策

<!-- 示例:
- 数据访问使用仓库模式
- 将业务逻辑保留在服务层
- 控制器应仅处理 HTTP 关注点
- 通过 FastAPI 的 Depends() 进行依赖注入
-->

---

## 重要说明

<!-- AI 代理应了解的有关此项目的任何其他上下文 -->
# Clarify vs Explore 命令对比分析

## 📊 快速结论

**没有冲突！** 这两个命令是**互补的**，设计用于工作流的不同阶段：

```
specify → clarify (可选) → explore (可选) → plan → tasks → implement
          ↑                  ↑
     澄清业务需求        探索技术选型
```

---

## 🎯 核心区别

| 维度 | `/speckit.clarify` | `/speckit.explore` |
|------|-------------------|-------------------|
| **目的** | 澄清**业务需求**的模糊之处 | 探索**技术架构**的选型决策 |
| **关注点** | What（做什么）& Why（为什么） | How（怎么做）- 技术层面 |
| **输入** | 功能规范 (spec.md) | 功能规范 + 可选的澄清结果 |
| **输出** | 更新 spec.md（内嵌澄清） | 新建 exploration.md |
| **时机** | specify 之后 | clarify 之后，plan 之前 |
| **问题数量** | 最多 5 个问题 | 最多 5 个决策点 |
| **交互模式** | 一次一个问题，立即整合 | 一次一个决策，最后汇总 |
| **必需性** | 可选（但推荐） | 可选（复杂项目推荐） |

---

## 🔍 详细对比

### 1. 目标与定位

#### Clarify（澄清）
- **业务层面**：解决功能规范中的不明确之处
- **减少模糊性**：确保所有利益相关者对需求有共同理解
- **风险缓解**：避免因需求理解偏差导致的返工

**典型问题**：
- "用户角色"是指哪些具体类型？（管理员、普通用户、访客）
- 数据保留期限是多久？（30天、90天、永久）
- "实时"是指什么响应时间？（<100ms、<1s、<5s）

#### Explore（探索）
- **技术层面**：在多种可行技术方案中做出选择
- **架构决策**：记录技术选型的理由和权衡
- **知识固化**：为后续实现计划提供约束和指导

**典型决策**：
- 后端框架选择：Flask vs FastAPI vs Django
- 数据库类型：PostgreSQL vs MongoDB vs Redis
- 部署策略：Docker + Kubernetes vs Serverless
- 前端框架：React vs Vue vs Vanilla JS

---

### 2. 处理的问题类型

#### Clarify 处理的分类（10大类）

```
✅ 功能范围与行为
   - 核心用户目标、成功标准
   - 明确的范围外声明
   - 用户角色/人物角色区分

✅ 领域与数据模型
   - 实体、属性、关系
   - 身份与唯一性规则
   - 生命周期/状态转换
   - 数据规模假设

✅ 交互与UX流程
   - 关键用户旅程/序列
   - 错误/空/加载状态
   - 可访问性或本地化说明

✅ 非功能质量属性
   - 性能（延迟、吞吐量目标）
   - 可扩展性（水平/垂直、限制）
   - 可靠性和可用性（正常运行时间、恢复期望）
   - 可观察性（日志、指标、跟踪信号）
   - 安全与隐私（认证/授权、数据保护、威胁假设）
   - 合规/监管约束

✅ 集成与外部依赖
   - 外部服务/API 和失败模式
   - 数据导入/导出格式
   - 协议/版本假设

✅ 边缘情况与失败处理
   - 负面场景
   - 速率限制/节流
   - 冲突解决（例如并发编辑）

✅ 约束与权衡
   - 技术约束（语言、存储、托管）
   - 明确的权衡或被拒绝的替代方案

✅ 术语与一致性
   - 规范术语表
   - 避免的同义词/已弃用术语

✅ 完成信号
   - 验收标准可测试性
   - 可测量的"完成定义"指标

✅ 其他/占位符
   - TODO 标记/未解决决策
   - 模糊形容词（"健壮"、"直观"）缺少量化
```

#### Explore 处理的决策类别（8大类）

```
🔧 后端框架/语言
   - 运行时、Web框架、API设计模式

🎨 前端技术
   - 框架/库、状态管理、UI组件方法

💾 数据库选择
   - 类型（SQL/NoSQL）、具体技术、模式方法

🏗️ 架构模式
   - 微服务 vs 单体、事件驱动、分层

🚀 部署策略
   - 云提供商、容器化、CI/CD方法

🔌 第三方集成
   - 外部服务、SDK、API

🔒 安全方法
   - 认证、授权、数据保护

🧪 测试策略
   - 单元/集成/端到端框架和方法
```

---

### 3. 工作流程对比

#### Clarify 的流程

```
1. 加载 spec.md
2. 扫描 10 大分类的覆盖度
   ├─ Clear（清晰）
   ├─ Partial（部分明确）
   └─ Missing（缺失）
3. 生成优先级问题队列（最多5个）
4. 逐个询问（交互式）
   ├─ 提供推荐答案
   ├─ 用户选择/自定义
   └─ 立即整合到 spec.md
5. 每次回答后更新文件（增量）
6. 完成报告：覆盖度总结
```

**输出文件变化**：
```
specs/001-feature/
  └── spec.md  (更新 - 添加 ## Clarifications 部分)
```

#### Explore 的流程

```
1. 加载 spec.md（和可选的澄清结果）
2. 分析提取关键技术决策点
   - 基于影响、风险、依赖优先级
   - 最多选择 5 个最关键决策
3. 逐个探索（交互式）
   ├─ 呈现决策上下文
   ├─ 分析2-3个可行选项
   ├─ 提供推荐选项（带理由）
   ├─ 对比表格展示所有选项
   └─ 用户选择并可选提供理由
4. 记录所有决策在工作内存
5. 生成完整 exploration.md
6. 完成报告：决策总结
```

**输出文件变化**：
```
specs/001-feature/
  ├── spec.md  (不变)
  └── exploration.md  (新建)
```

---

### 4. 输出格式对比

#### Clarify 输出 (spec.md 中添加)

```markdown
## Clarifications

### Session 2025-10-30

- Q: What is the maximum response time for "real-time" updates? → A: <1 second
- Q: Which user roles need access? → A: Admin, Editor, Viewer
- Q: Data retention period? → A: 90 days
- Q: Authentication method? → A: OAuth2 + JWT
- Q: Concurrency handling approach? → A: Optimistic locking

[同时更新相关章节]

### Functional Requirements
- FR-001: System MUST respond to user actions within 1 second ← 新增/更新
- FR-002: System MUST support Admin, Editor, and Viewer roles ← 新增/更新

### Non-Functional Requirements
- **Performance**: Response time < 1 second for 95th percentile ← 新增/更新
- **Data Retention**: User data retained for 90 days, then archived ← 新增/更新
```

#### Explore 输出 (exploration.md)

```markdown
# Technical Exploration: Real-Time Chat System

**Created**: 2025-10-30 14:30
**Feature Specification**: [../spec.md](./spec.md)

## Executive Summary

5 technical decisions documented across backend, frontend, database, 
architecture, and deployment categories.

## Decision Summary

| # | Decision Point | Selected Option | Impact | Status |
|---|----------------|-----------------|--------|--------|
| 1 | Backend Framework | FastAPI | High | Decided |
| 2 | Frontend Technology | React + WebSocket | High | Decided |
| 3 | Database Selection | PostgreSQL + Redis | High | Decided |
| 4 | Architecture Pattern | Microservices | Medium | Decided |
| 5 | Deployment Strategy | Docker + Kubernetes | Medium | Decided |

---

## Detailed Decisions

### Decision 1: Backend Framework

**Category**: Backend
**Priority**: High
**Date Decided**: 2025-10-30

#### Context
Need async WebSocket support for real-time messaging with good performance.

#### Options Considered

**Option A: Flask + Flask-SocketIO**
- Pros: Simple, familiar, large ecosystem
- Cons: Not async-native, performance limitations
- Effort: Low

**Option B: FastAPI**
- Pros: Async-native, WebSocket support, auto API docs, high performance
- Cons: Newer ecosystem, learning curve
- Effort: Medium

**Option C: Django Channels**
- Pros: Full-featured, admin panel, ORM
- Cons: Heavier, overkill for WebSocket-focused app
- Effort: High

#### Selected Option

**Choice**: Option B - FastAPI

**Rationale**: Async-native architecture matches real-time requirements perfectly. 
Built-in WebSocket support and high performance for concurrent connections.

**Trade-offs Accepted**: Smaller ecosystem vs Django, but sufficient for needs.

**Alternatives Rejected**: 
- Flask: Not async-native
- Django: Too heavyweight for this use case

#### Implementation Implications

- Async/await patterns throughout codebase
- uvicorn ASGI server required
- FastAPI dependency injection for services
- Pydantic models for validation

---

[...其他4个决策的详细文档...]

---

## Risk Assessment

### Technical Risks
- WebSocket scaling: Mitigate with Redis pub/sub
- Database connection pooling: Use SQLAlchemy async pool

### Dependencies
- Redis availability: Critical for real-time features
- PostgreSQL: Required for message persistence

### Assumptions
- <1000 concurrent users initially
- Message history limited to 90 days

## Next Steps

1. Review with team if needed
2. Run `/speckit.plan` (will use these decisions as constraints)
3. Validate during implementation Phase 0
```

---

### 5. 推荐答案机制对比

两个命令都采用了**AI推荐 + 用户确认**的模式，但实现略有不同：

#### Clarify 的推荐机制

```markdown
问题：系统响应时间要求是什么？

**Recommended:** Option B (< 1 second) - Best practice for "real-time" 
user perception; aligns with industry standards for interactive applications.

| Option | Description |
|--------|-------------|
| A | < 100ms (Ultra-fast, difficult to achieve) |
| B | < 1 second (Real-time perception) |
| C | < 5 seconds (Acceptable for non-critical) |
| Short | Provide different answer (<=5 words) |

You can reply with:
- Option letter (e.g., "B")
- "yes" or "recommended" to accept
- Your own short answer
```

#### Explore 的推荐机制

```markdown
决策：选择后端框架

**Recommended:** Option B (FastAPI) - Async-native architecture perfectly 
matches real-time WebSocket requirements with excellent performance.

| Option | Description | Pros | Cons | Effort |
|--------|-------------|------|------|--------|
| A | Flask + SocketIO | Simple, familiar | Not async | Low |
| B | FastAPI | Async, WebSocket native | Newer | Medium |
| C | Django Channels | Full-featured | Heavyweight | High |
| Custom | Your alternative | - | - | - |

You can reply with:
- Option letter (e.g., "B")  
- "yes" or "recommended" to accept
- Your own custom choice
```

**共同点**：
- ✅ AI 基于最佳实践给出推荐
- ✅ 用户可以说 "yes" 快速接受
- ✅ 用户可以选择其他选项或自定义

**区别**：
- Clarify: 更简洁的表格，强调快速回答
- Explore: 更详细的对比（Pros/Cons/Effort），支持深度评估

---

### 6. 与其他命令的集成

#### Clarify 在工作流中的位置

```
/speckit.specify (创建规范)
    ↓
/speckit.clarify ← 你在这里（可选）
    ↓ (澄清完成后)
/speckit.explore (可选) 或直接 /speckit.plan
    ↓
/speckit.plan (读取更新后的 spec.md)
    ↓
/speckit.tasks
    ↓
/speckit.implement
```

**输出给下游**：
- ✅ 更清晰、更精确的 spec.md
- ✅ 减少 plan 阶段的猜测
- ✅ 为 explore 提供明确的业务约束

#### Explore 在工作流中的位置

```
/speckit.specify (创建规范)
    ↓
/speckit.clarify (可选 - 澄清业务需求)
    ↓
/speckit.explore ← 你在这里（可选）
    ↓ (探索完成后)
/speckit.plan (自动读取 exploration.md)
    ↓
/speckit.tasks
    ↓
/speckit.implement
```

**输出给下游**：
- ✅ exploration.md 作为 plan 的技术约束
- ✅ plan 命令自动加载并遵循这些决策
- ✅ 减少 plan 中的技术选型讨论

---

## 🤝 协同工作的场景

### 场景 1：简单特性（跳过两者）
```bash
/speckit.specify "添加用户导出CSV功能"
# 规范清晰，技术栈已知
/speckit.plan "使用现有 Flask 框架和 pandas 库"
```

### 场景 2：需求模糊（仅 clarify）
```bash
/speckit.specify "实时数据同步"
# 规范有多处不明确
/speckit.clarify
# Q: "实时"是指什么延迟？ → A: <1秒
# Q: 同步方向？ → A: 双向
# Q: 冲突处理？ → A: 最后写入胜出
/speckit.plan "WebSocket + Redis"
```

### 场景 3：技术选型复杂（仅 explore）
```bash
/speckit.specify "构建视频处理服务"
# 规范清晰，但技术选择多样
/speckit.explore
# 决策1: 视频编码库 → FFmpeg
# 决策2: 存储方案 → S3 + CloudFront
# 决策3: 处理模式 → 异步队列
/speckit.plan  # 自动使用 exploration.md 中的决策
```

### 场景 4：复杂项目（两者都用） ⭐ 推荐
```bash
/speckit.specify "企业级多租户SaaS平台"

# 第一步：澄清业务需求
/speckit.clarify
# Q: 租户隔离级别？ → A: 数据库级别
# Q: 定价模型？ → A: 按用户数/月
# Q: SLA保证？ → A: 99.9%可用性
# Q: 数据主权要求？ → A: 支持区域选择
# Q: 审计日志保留？ → A: 7年

# 第二步：探索技术架构
/speckit.explore
# 决策1: 多租户架构 → 共享数据库，行级隔离
# 决策2: 后端框架 → Django（内置多租户支持）
# 决策3: 数据库 → PostgreSQL（RLS 功能）
# 决策4: 缓存策略 → Redis + 租户键前缀
# 决策5: 部署 → Kubernetes + 命名空间隔离

/speckit.plan  # 基于明确的需求和技术决策创建计划
```

---

## 🎯 何时使用哪个命令？

### 使用 Clarify 的信号
- ❓ 规范中有 `[NEEDS CLARIFICATION]` 标记
- ❓ 需求描述用了模糊词汇（"快速"、"可扩展"、"用户友好"）
- ❓ 缺少量化指标（没有性能目标、没有规模假设）
- ❓ 用户角色或权限不明确
- ❓ 边缘情况未定义
- ❓ 多个利益相关者需要对齐理解

### 使用 Explore 的信号
- 🔧 有多种技术方案可选（框架、数据库、架构模式）
- 🔧 团队对技术栈选择有不同意见
- 🔧 需要记录技术选型的理由（便于未来审查）
- 🔧 项目涉及新技术领域（需要系统评估）
- 🔧 性能/成本/维护性有不同优化目标
- 🔧 希望在 plan 阶段减少技术讨论

### 两者都用的场景
- 🎯 大型/复杂项目
- 🎯 需求和技术都有不确定性
- 🎯 高风险项目（需要早期降低模糊性）
- 🎯 新团队/新领域（需要建立共识）
- 🎯 企业级应用（文档要求高）

### 两者都不用的场景
- ✨ 小型实验/原型
- ✨ 技术栈已固定的维护项目
- ✨ 极其简单的功能（如修改文本标签）
- ✨ 规范已经非常详细清晰
- ✨ 快速迭代的探索性开发

---

## 📊 实际影响对比

### Clarify 的价值

**时间投入**: 10-15分钟  
**节省时间**: 避免1-3天的返工

**示例收益**：
- ✅ 防止因"实时"理解不一致导致架构重构
- ✅ 避免因权限模型不清导致安全漏洞
- ✅ 减少因数据模型假设错误导致数据库迁移
- ✅ 确保测试用例与实际需求对齐

**ROI**: 非常高（投入小，避免大返工）

### Explore 的价值

**时间投入**: 20-30分钟  
**节省时间**: 避免plan阶段的反复讨论（2-4小时）

**示例收益**：
- ✅ 记录技术选型理由（6个月后有人问"为什么用X"）
- ✅ 早期识别技术风险和依赖
- ✅ 为新团队成员提供技术上下文
- ✅ 使 plan 命令生成更聚焦的实现计划
- ✅ 支持多方案评估和文档化

**ROI**: 高（特别是复杂项目）

---

## 🔄 文件流转示意图

```
初始状态:
specs/001-feature/
  └── spec.md (由 specify 创建)

运行 clarify 后:
specs/001-feature/
  └── spec.md (更新 - 添加澄清部分，修改相关章节)

运行 explore 后:
specs/001-feature/
  ├── spec.md (不变)
  └── exploration.md (新建)

运行 plan 后:
specs/001-feature/
  ├── spec.md
  ├── exploration.md
  ├── plan.md (读取上述两个文件)
  ├── data-model.md
  ├── research.md
  └── contracts/
      └── api-endpoints.md

plan 命令读取顺序:
1. spec.md (功能需求和澄清结果)
2. exploration.md (如存在 - 技术约束)
3. memory/constitution.md (项目原则)
→ 生成符合所有约束的实现计划
```

---

## 🎓 最佳实践建议

### 1. 按顺序执行
```
✅ 正确: specify → clarify → explore → plan
❌ 错误: specify → explore → clarify
```
**原因**: Explore 需要明确的业务需求作为约束

### 2. 根据项目规模调整
```
小项目（<1周）:     specify → plan
中项目（1-4周）:    specify → clarify → plan
大项目（>1月）:     specify → clarify → explore → plan
```

### 3. 保存决策历史
- Clarify 的答案直接集成到 spec.md（版本控制）
- Explore 的决策在 exploration.md 中（独立文档）
- 两者都成为项目知识库的一部分

### 4. 团队协作
- **Clarify**: 可以由产品经理或需求分析师驱动
- **Explore**: 应该由技术负责人或架构师驱动
- 结果都应该团队审查和批准

### 5. 迭代使用
```
第一轮: 快速 clarify（解决最关键的3个问题）
       → explore（做核心架构决策）
       → plan

如果发现新问题:
第二轮: 再次 clarify（新发现的模糊点）
       → 更新 plan
```

---

## ✅ 总结

### 没有冲突，而是互补！

| 命令 | 关注点 | 层次 | 输出 |
|-----|-------|------|------|
| **Clarify** | 业务需求澄清 | What & Why | 更新 spec.md |
| **Explore** | 技术选型决策 | How (技术) | 新建 exploration.md |

### 协同价值

```
Clarify 产出的明确需求 
    ↓
作为 Explore 的业务约束
    ↓  
Explore 产出的技术决策
    ↓
作为 Plan 的技术约束
    ↓
Plan 产出详细实现计划
```

### 推荐工作流

对于你创建的 **explore 工作节点**，建议：

1. **保持两个命令都可用** - 它们服务不同目的
2. **在文档中说明使用场景** - 帮助用户选择
3. **确保命令之间的数据流** - plan 读取两者的输出
4. **提供完整流程示例** - 展示如何组合使用

### 完整工作流示例

```bash
# 1. 创建规范
/speckit.specify "构建实时协作文档编辑器"

# 2. 澄清业务需求（可选但推荐）
/speckit.clarify
# → 明确"实时"定义、并发编辑策略、权限模型等

# 3. 探索技术方案（可选，复杂项目推荐）
/speckit.explore
# → 选择WebSocket vs WebRTC、CRDT vs OT算法、数据库等

# 4. 创建实现计划（自动使用上述两步的输出）
/speckit.plan

# 5. 生成任务列表
/speckit.tasks

# 6. 执行实现
/speckit.implement
```

**结论**: 你的 explore 节点和 clarify 命令完美互补，共同构成了从需求到实现的完整桥梁！🎉
# 提交历史: [FEATURE_BRANCH]

跟踪与规范 **[FEATURE_BRANCH]** 相关的提交。

此文件由 `/speckit.commit` 命令自动维护，并提供将代码提交连接到其相应规范的审计跟踪。

## 概述

- **功能编号**: [NNN]
- **规范目录**: `specs/[NNN-feature-name]/`
- **开始日期**: [DATE]

## 目的

本文档用作：
- **审计跟踪**: 将每个 git 提交映射到其规范
- **可追溯性**: 快速参考哪些更改属于哪个功能
- **文档**: 使用提交消息记录实施进度
- **问责制**: 清楚地记录谁更改了什么以及何时更改

## 提交

---

### 示例提交记录

```
## 提交: a1b2c3d

**完整哈希**: `a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1`
**日期**: 2025-11-03T14:30:45+0000
**消息**: 添加用户认证端点
**更改文件**: 5

**更改的文件**:
- src/api/auth.py
- src/models/user.py
- tests/test_auth.py
- docs/auth.md
- requirements.txt
```

---

## 重新生成

**不要**手动编辑此文件。它由以下命令自动生成和更新：

```bash
/speckit.commit "您的提交消息"
```

每次运行都会在现有条目下方附加新的提交记录。

## 相关文档

- **规范**: `specs/[NNN-feature-name]/spec.md`
- **实施计划**: `specs/[NNN-feature-name]/plan.md`
- **任务列表**: `specs/[NNN-feature-name]/tasks.md`
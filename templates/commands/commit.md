---
description: 提交代码更改并自动跟踪此提交属于哪个规范，为实施创建审计跟踪。
scripts:
  sh: scripts/bash/commit-with-spec.sh --json "{ARGS}"
  ps: scripts/powershell/commit-with-spec.ps1 -Json "{ARGS}"
---

## 用户输入

```text
$ARGUMENTS
```

您**必须**在继续之前考虑用户输入 (如果不为空)。

## 大纲

用户在触发消息中输入 `/speckit.commit` 后的文本**就是**提交消息。此提交消息应简要描述正在提交的更改。

鉴于该提交消息，请执行以下操作：

1. **获取当前功能上下文**: 从仓库根目录运行 `{SCRIPT}` 以获取 FEATURE_DIR、CURRENT_BRANCH 和功能编号。所有文件路径必须是绝对的。

2. **验证先决条件**：
   - 验证您在功能分支上 (NNN-feature-name 格式)
   - 检查是否有已暂存或未暂存的更改要提交
   - 确保功能规范存在 (specs/NNN-feature/spec.md)

3. **生成提交**：
   - 如果用户在 $ARGUMENTS 中提供了提交消息，请使用它 (清理和格式化)
   - 否则，基于更改的文件生成描述性消息
   - 自动用 `[SPEC-NNN]` 前缀消息，其中 NNN 是功能编号
   - 示例：
     - 用户输入: "Add email validation" → 提交消息: "[SPEC-001] Add email validation"
     - 用户输入: "Fix token expiration bug" → "[SPEC-003] Fix token expiration bug"
   - 如果没有提供消息且没有明显的描述存在，请使用: "[SPEC-NNN] Implementation update"

4. **执行 Git 提交**：
   - 暂存所有更改: `git add .`
   - 使用格式化的消息创建提交
   - 捕获提交元数据 (哈希、日期、更改的文件)

5. **更新规范跟踪**：
   - 创建或附加到 `specs/NNN-feature/commits.md` 文件
   - 以结构化格式记录提交详情：
     - 提交哈希 (短和完整)
     - 时间戳
     - 提交消息
     - 更改的文件列表
     - 更改内容的简要摘要

6. **报告完成**：
   - 显示提交哈希 (短格式)
   - 显示规范编号
   - 显示更新的 commits.md 路径
   - 提供参考的 Git 链接格式 (例如，如果在 GitHub 中)

## 关键规则

- **需要规范分支**: 如果不在功能分支上，命令必须失败并显示清晰错误
- **无空提交**: 如果没有更改，以消息优雅退出
- **自动前缀**: 无论用户输入如何，始终添加 [SPEC-NNN] 前缀
- **原子跟踪**: 每个提交立即记录在 commits.md 中
- **文件保留**: 从不删除或覆盖 commits.md，仅附加
- **格式一致性**: 在所有提交中保持 commits.md 中的格式一致

## 输出格式

对于 JSON 输出 (由 AI 代理使用)：
```json
{
  "COMMIT_HASH": "a1b2c3d4e5f6",
  "COMMIT_FULL_HASH": "a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6q7r8s9t0u1",
  "FEATURE_NUM": "001",
  "FEATURE_BRANCH": "001-feature-name",
  "SPEC_ID": "001",
  "COMMITS_FILE": "/path/to/specs/001-feature-name/commits.md",
  "COMMIT_MESSAGE": "[SPEC-001] User input message",
  "FILES_CHANGED_COUNT": 5,
  "TIMESTAMP": "2025-11-03T14:30:45+0000"
}
```

对于人类输出：
```
✓ 已提交: a1b2c3d
✓ 规范: 001 (001-feature-name)
✓ 更改的文件: 5
✓ 已更新: specs/001-feature-name/commits.md
```

## 上下文

{ARGS}
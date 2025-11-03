---
description: 使用计划模板执行实现规划工作流以生成设计工件。
scripts:
  sh: scripts/bash/setup-plan.sh --json
  ps: scripts/powershell/setup-plan.ps1 -Json
agent_scripts:
  sh: scripts/bash/update-agent-context.sh __AGENT__
  ps: scripts/powershell/update-agent-context.ps1 -AgentType __AGENT__
---

## 用户输入

```text
$ARGUMENTS
```

您**必须**在继续之前考虑用户输入 (如果不为空)。

## 大纲

1. **设置**: 从仓库根目录运行 `{SCRIPT}` 并解析 JSON 以获取 FEATURE_SPEC、IMPL_PLAN、SPECS_DIR、BRANCH、PROJECT_CONTEXT、HAS_PROJECT_CONTEXT。对于参数中的单引号，如 "I'm Groot"，使用转义语法: 例如 'I'\''m Groot' (或尽可能使用双引号: "I'm Groot")。

2. **加载上下文**：
   - 读取 FEATURE_SPEC (必需)
   - 读取 `/memory/constitution.md` (必需)
   - **如果 HAS_PROJECT_CONTEXT 为真**: 读取 PROJECT_CONTEXT 以获取现有技术栈、约定和架构决策。这提供了默认的技术上下文。
   - 读取 `{SPECS_DIR}/exploration.md` (可选 - 如果存在，使用记录的决策作为约束和架构指导)
   - 加载 IMPL_PLAN 模板 (已复制)

3. **执行计划工作流**: 遵循 IMPL_PLAN 模板中的结构：
   - 填写技术背景：
     - **如果 project-context.md 存在**: 使用其技术栈 (语言、框架、数据库等) 作为默认值
     - $ARGUMENTS 中的用户输入可以覆盖 project-context.md 默认值
     - 将未知项标记为 "需要澄清"
     - 除非明确覆盖，否则确保与 project-context.md 约定一致
   - 从宪法填写宪法检查部分
   - 评估门槛 (违规时出错)
   - 阶段 0: 生成 research.md (解决所有需要澄清)
   - 阶段 1: 生成 data-model.md、contracts/、quickstart.md
   - 阶段 1: 通过运行代理脚本更新代理上下文
   - 设计后重新评估宪法检查

4. **停止并报告**: 命令在阶段 2 规划后结束。报告分支、IMPL_PLAN 路径和生成的工件。

## 阶段

### 阶段 0: 大纲与研究

1. **从上面的技术背景中提取未知项**：
   - 对于每个需要澄清 → 研究任务
   - 对于每个依赖项 → 最佳实践任务
   - 对于每个集成 → 模式任务

2. **生成并分派研究代理**：

   ```text
   对于技术背景中的每个未知项：
     任务: "为 {功能上下文} 研究 {未知项}"
   对于每个技术选择：
     任务: "为 {领域} 中的 {技术} 找到最佳实践"
   ```

3. **在 `research.md` 中整合发现**，使用格式：
   - 决策: [选择了什么]
   - 理由: [为什么选择]
   - 考虑的替代方案: [评估了什么]

**输出**: 所有需要澄清都已解决的 research.md

### 阶段 1: 设计与合同

**先决条件:** `research.md` 完成

1. **从功能规范中提取实体** → `data-model.md`：
   - 实体名称、字段、关系
   - 来自需求的验证规则
   - 如果适用的状态转换

2. **从功能需求生成 API 合同**：
   - 对于每个用户操作 → 端点
   - 使用标准 REST/GraphQL 模式
   - 输出 OpenAPI/GraphQL 模式到 `/contracts/`

3. **代理上下文更新**：
   - 运行 `{AGENT_SCRIPT}`
   - 这些脚本检测正在使用哪个 AI 代理
   - 更新适当的代理特定上下文文件
   - 仅从当前计划添加新技术
   - 保留标记之间的手动添加

**输出**: data-model.md、/contracts/*、quickstart.md、代理特定文件

## 关键规则

- 使用绝对路径
- 门槛失败或未解决的澄清时出错

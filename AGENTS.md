# 支持的 AI 代理

## 概述

Spec Kit 支持多种 AI 编码代理。每个代理都有其独特的功能和集成方式。

## 支持的代理

### ✅ 完全支持

| 代理 | 命令行工具 | 说明 |
|------|------------|------|
| [Claude Code](https://www.anthropic.com/claude-code) | `claude` | Anthropic 的官方 CLI 工具 |
| [GitHub Copilot](https://code.visualstudio.com/) | `code` 或 `code-insiders` | VS Code 集成 |
| [Gemini CLI](https://github.com/google-gemini/gemini-cli) | `gemini` | Google 的 Gemini 模型 |
| [Cursor](https://cursor.sh/) | `cursor-agent` | AI 优先的代码编辑器 |
| [Qwen Code](https://github.com/QwenLM/qwen-code) | `qwen` | 阿里巴巴的 Qwen 模型 |
| [opencode](https://opencode.ai/) | `opencode` | OpenCode AI 平台 |
| [Windsurf](https://windsurf.com/) | `windsurf` | Windsurf AI 编码助手 |
| [Kilo Code](https://github.com/Kilo-Org/kilocode) | `kilocode` | Kilo Code AI 助手 |
| [Auggie CLI](https://docs.augmentcode.com/cli/overview) | `auggie` | Augment Code CLI |
| [CodeBuddy CLI](https://www.codebuddy.ai/cli) | `codebuddy` | CodeBuddy AI 助手 |
| [Roo Code](https://roocode.com/) | `roo` | Roo Code AI 助手 |
| [Codex CLI](https://github.com/openai/codex) | `codex` | OpenAI 的 Codex 模型 |
| [Amp](https://ampcode.com/) | `amp` | Amp AI 编码助手 |

### ⚠️ 有限支持

| 代理 | 命令行工具 | 问题 |
|------|------------|------|
| [Amazon Q Developer CLI](https://aws.amazon.com/developer/learning/q-developer-cli/) | `q` | Amazon Q Developer CLI [不支持](https://github.com/aws/amazon-q-developer-cli/issues/3064) 斜杠命令的自定义参数 |

## 使用方法

### 在初始化期间指定代理

```bash
specify init my-project --ai claude
specify init my-project --ai gemini
specify init my-project --ai copilot
```

### 检查代理可用性

```bash
specify check
```

这将验证已安装的工具并显示哪些代理可用。

## 代理特定说明

### Claude Code
- 需要有效的 Claude Code 安装
- 支持所有 Spec Kit 命令
- 最佳整体体验

### GitHub Copilot
- 需要 VS Code 或 VS Code Insiders
- 通过 `code` 或 `code-insiders` 命令访问
- 集成到 VS Code 环境中

### Gemini CLI
- 需要 Google Gemini API 访问
- 通过 `gemini` 命令使用
- 支持多模态输入

### Cursor
- 需要 Cursor 编辑器安装
- 通过 `cursor-agent` 命令访问
- AI 优先的代码编辑体验

## 故障排除

### 代理未检测到

如果 `specify check` 未检测到您已安装的代理：

1. 验证代理是否正确安装
2. 检查代理命令是否在 PATH 中可用
3. 尝试重新启动终端
4. 检查代理特定要求

### 命令未找到

如果收到 "command not found" 错误：

1. 验证代理安装
2. 检查 PATH 配置
3. 重新安装代理工具
4. 检查系统权限

## 添加新代理

要请求支持新代理：

1. 在 GitHub 上创建 issue
2. 提供代理信息和文档
3. 说明用例和好处
4. 等待维护者审核

## 兼容性

Spec Kit 会定期更新以支持新的 AI 代理版本。检查发布说明以了解兼容性信息。
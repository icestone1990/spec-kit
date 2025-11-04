# 为 Spec Kit 做贡献

嗨！我们很高兴您想为 Spec Kit 做贡献。对本项目的贡献将根据[项目的开源许可证](LICENSE)发布给公众。

请注意，本项目随附[贡献者行为准则](CODE_OF_CONDUCT.md)。参与本项目即表示您同意遵守其条款。

## 运行和测试代码的先决条件

这些是一次性安装，需要能够在本地测试您的更改，作为拉取请求 (PR) 提交过程的一部分。

1. 安装 [Python 3.11+](https://www.python.org/downloads/)
1. 安装 [uv](https://docs.astral.sh/uv/) 用于包管理
1. 安装 [Git](https://git-scm.com/downloads)
1. 拥有[可用的 AI 编码代理](README.md#-支持的-ai-代理)

<details>
<summary><b>💡 如果您使用 <code>VSCode</code> 或 <code>GitHub Codespaces</code> 作为 IDE 的提示</b></summary>

<br>

只要您的机器上安装了 [Docker](https://docker.com)，您就可以通过此 [VSCode 扩展](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) 利用 [开发容器](https://containers.dev)，由于 `.devcontainer/devcontainer.json` 文件（位于项目的根目录），可以轻松设置开发环境，并已安装和配置上述工具。

为此，只需：

- 检出仓库
- 用 VSCode 打开它
- 打开[命令面板](https://code.visualstudio.com/docs/getstarted/userinterface#_command-palette)并选择"开发容器：在容器中打开文件夹..."

在 [GitHub Codespaces](https://github.com/features/codespaces) 上更简单，因为它在打开代码空间时会自动利用 `.devcontainer/devcontainer.json`。

</details>

## 提交拉取请求

>[!注意]
>如果您的拉取请求引入了重大更改，对 CLI 或仓库其余部分的工作产生实质性影响（例如，您引入了新的模板、参数或其他重大更改），请确保它**已被项目维护者讨论并同意**。未经事先对话和同意的重大更改拉取请求将被关闭。

1. Fork 并克隆仓库
1. 配置并安装依赖项：`uv sync`
1. 确保 CLI 在您的机器上工作：`uv run specify --help`
1. 创建新分支：`git checkout -b my-branch-name`
1. 进行更改，添加测试，并确保一切仍然有效
1. 如果相关，用示例项目测试 CLI 功能
1. 推送到您的 fork 并提交拉取请求
1. 等待您的拉取请求被审查和合并。

您可以做一些事情来增加拉取请求被接受的可能性：

- 遵循项目的编码约定。
- 为新功能编写测试。
- 如果您的更改影响用户面向的功能，请更新文档（`README.md`、`spec-driven.md`）。
- 让您的更改尽可能集中。如果您希望进行多个不依赖于彼此的更改，请考虑将它们作为单独的拉取请求提交。
- 编写[好的提交消息](http://tbaggery.com/2008/04/19/a-note-about-git-commit-messages.html)。
- 使用规范驱动开发工作流程测试您的更改以确保兼容性。

## 开发工作流程

在处理 spec-kit 时：

1. 使用 `specify` CLI 命令（`/speckit.specify`、`/speckit.plan`、`/speckit.tasks`）在您选择的编码代理中测试更改
2. 验证 `templates/` 目录中的模板是否正常工作
3. 测试 `scripts/` 目录中的脚本功能
4. 如果进行了重大流程更改，请确保更新内存文件（`memory/constitution.md`）

### 在本地测试模板和命令更改

运行 `uv run specify init` 会拉取已发布的包，这不包括您的本地更改。
要在本地测试您的模板、命令和其他更改，请按照以下步骤操作：

1. **创建发布包**

   运行以下命令生成本地包：
   ```
   ./.github/workflows/scripts/create-release-packages.sh v1.0.0
   ```

2. **将相关包复制到您的测试项目**

   ```
   cp -r .genreleases/sdd-copilot-package-sh/. <path-to-test-project>/
   ```

3. **打开并测试代理**

   导航到您的测试项目文件夹并打开代理以验证您的实现。

## Spec Kit 中的 AI 贡献

> [!重要]
>
> 如果您使用**任何类型的 AI 辅助**为 Spec Kit 做贡献，
> 必须在拉取请求或问题中披露。

我们欢迎并鼓励使用 AI 工具来帮助改进 Spec Kit！许多有价值的贡献都通过 AI 辅助在代码生成、问题检测和功能定义方面得到了增强。

话虽如此，如果您在贡献 Spec Kit 时使用任何类型的 AI 辅助（例如，代理、ChatGPT），
**这必须在拉取请求或问题中披露**，以及使用 AI 辅助的程度（例如，文档注释与代码生成）。

如果您的 PR 响应或评论是由 AI 生成的，也请披露这一点。

作为例外，琐碎的间距或拼写修复不需要披露，只要更改仅限于代码的小部分或短语的。

示例披露：

> 这个 PR 主要由 GitHub Copilot 编写。

或更详细的披露：

> 我咨询了 ChatGPT 以了解代码库，但解决方案
> 完全由我自己手动编写。

未能披露这一点首先是对拉取请求另一端的人类操作员的粗鲁，但它也使确定
对贡献应用多少审查变得困难。

在一个完美的世界中，AI 辅助会产生等于或高于任何人类的工作质量。这不是我们今天生活的世界，在大多数情况下，
如果没有人类监督或专业知识参与，它会生成无法合理维护或演化的代码。

### 我们在寻找什么

在提交 AI 辅助贡献时，请确保它们包括：

- **明确披露 AI 使用** - 您对 AI 使用透明，并说明您使用它的程度
- **人类理解和测试** - 您亲自测试了更改并了解它们的作用
- **明确理由** - 您可以解释为什么需要更改以及它如何符合 Spec Kit 的目标
- **具体证据** - 包括测试用例、场景或示例，证明改进
- **您自己的分析** - 分享您对端到端开发者体验的想法

### 我们将关闭什么

我们保留关闭看起来是以下情况的贡献的权利：

- 未经验证提交的未经测试的更改
- 不解决特定 Spec Kit 需求的通用建议
- 没有人类审查或理解的批量提交

### 成功指南

关键是证明您理解并验证了您提议的更改。如果维护者可以轻松判断贡献完全由 AI 生成，没有人类输入或测试，它可能需要在提交前进行更多工作。

持续提交低质量 AI 生成更改的贡献者可能会被维护者酌情限制进一步贡献。

请尊重维护者并披露 AI 协助。

## 资源

- [规范驱动开发方法论](./spec-driven.md)
- [如何为开源做贡献](https://opensource.guide/how-to-contribute/)
- [使用拉取请求](https://help.github.com/articles/about-pull-requests/)
- [GitHub 帮助](https://help.github.com)
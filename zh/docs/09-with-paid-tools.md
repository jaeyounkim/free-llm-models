[🏠 首页](../README.md) · [◀ 通过路由平台使用免费模型](08-routers.md) · [在自己的电脑上运行模型 ▶](10-run-locally.md)

# 💳 在 Claude Code、Codex 和 Copilot 中使用免费模型

已经在付费用 Claude、ChatGPT 或 Copilot？你可以把付费模型留给高难度推理，把常规或机密工作交给免费模型。一个常见的分工：

- **付费模型：** 规划、审查、难度较高的 bug。
- **免费云端模型：** 批量或常规编辑、摘要、初稿。
- **本地[开放权重（open weights）](02-glossary.md#开放权重open-weights)模型（🔒）：** 任何机密内容。

```mermaid
flowchart LR
  W(["你的工作"]) --> H["高难度推理、审查<br/>💳 付费模型"]
  W --> R["常规编辑、初稿<br/>🆓 免费云端模型"]
  W --> C["机密内容<br/>🔒 本地模型"]
```

## 🔧 为你已经付费的工具添加免费模型

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + 本地模型**（🔒，免费）
  - Ollama 0.14+ 支持 Anthropic API（[Ollama 指南](https://ollama.com/blog/claude)）：
    - `export ANTHROPIC_AUTH_TOKEN=ollama`
    - `export ANTHROPIC_BASE_URL=http://localhost:11434`
    - `claude --model gpt-oss:20b`
  - 取消这两个环境变量即可恢复你的 Claude 订阅计划。
  - 只支持 Anthropic API 的一部分（[清单](https://docs.ollama.com/api/anthropic-compatibility)）。

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code，按任务区分**
  - 每个子智能体（subagent）可以在其文件的 front matter 中指定自己的模型，例如 `model: haiku`（[子智能体](https://code.claude.com/docs/en/sub-agents)）。
  - 如果通过 `ANTHROPIC_BASE_URL`（[环境变量](https://code.claude.com/docs/en/env-vars)）设置了网关，子智能体就可以指定该网关提供的模型。
    - 整个会话（包括主模型）都会走这个网关。

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    ```
  - （[OpenRouter 指南](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration)）
  - OpenRouter 提示：Claude Code 是为 Anthropic 模型优化的，用在其他模型上可能无法正常工作。

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 本地模型**（🔒，免费）
  - `codex --oss --local-provider ollama`（或 `lmstudio`）运行一个你已拉取到本地的模型（[Codex 配置](https://learn.chatgpt.com/docs/config-file/config-advanced)）。

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 免费 API**
  - 在 `~/.codex/config.toml` 中添加一个提供商（[Codex 配置](https://learn.chatgpt.com/docs/config-file/config-advanced)）：
    - `[model_providers.groq]`
    - `name = "Groq"`
    - `base_url = "https://api.groq.com/openai/v1"`
    - `env_key = "GROQ_API_KEY"`
  - 然后在 `~/.codex/groq.config.toml` 中写入 `model_provider = "groq"` 和 `model = "openai/gpt-oss-120b"`，运行 `codex --profile groq`。

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot**（VS Code）
  - 自带密钥（bring your own key）：命令面板 > **Chat: Manage Language Models**（管理语言模型）> **Add Models**（添加模型），然后选一个提供商或 **Custom Endpoint**（自定义端点，例如 OpenRouter 的）。
  - 要用本地模型，安装 Ollama 扩展（**Install Model Providers**，安装模型提供商）。
    - 内置的 Ollama 提供商已弃用（[VS Code 文档](https://code.visualstudio.com/docs/agent-customization/model-providers)）。
  - **GitHub Copilot CLI** 会自动发现你电脑上 Ollama 正在提供的任何模型，并列在模型选择器里，无需配置文件（[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）。自带密钥（BYOK）不需要 Copilot 订阅即可使用（[BYOK 文档](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)），但需要身份验证的提供商仍然需要自己的 API 密钥。
  - 要接入免费 API 提供商（而不只是本地 Ollama），把它加到 `~/.copilot/providers.json`（[Copilot CLI 文档](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)）：
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}`（Groq 示例：[基础 URL](https://console.groq.com/docs/openai)、[模型 ID](https://console.groq.com/docs/models)）
    - 然后运行 `copilot --model my-provider/openai/gpt-oss-120b`，或用 `/model` 切换。

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **OpenCode 搭配你的订阅**
  - 接入 GitHub Copilot 或其他你已付费的提供商，同时在同一个 `/models` 列表里保留 OpenCode 的免费模型（标记为 Free；Big Pickle 也是免费的）。
  - 在 `opencode.json` 的 `agents` 下（或在该智能体的 Markdown front matter 中）为每个智能体设置一个模型，让付费模型负责审查、免费模型负责常规工作。
  - （[智能体](https://opencode.ai/docs/agents/)、[Copilot](https://opencode.ai/docs/providers/)、[免费模型](https://opencode.ai/docs/console/models/)）

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - 付费模型、自带密钥模型和免费模型共用同一个选择器。
  - 在模型选择器中选 **Auto Free**（`kilo-auto/free`），即可零配置路由到当前可用的最佳免费模型（[免费使用 Kilo](https://kilo.ai/docs/getting-started/using-kilo-for-free)）。
    - ❌ Auto Free 可能会把请求路由到会记录提示词和输出内容并用于改进自身服务的提供商（包括 NVIDIA 的免费端点）：不要提交机密数据。
  - 在 `~/.config/kilo/config.json` 中用 `"small_model"` 为后台工作设置一个免费模型（[免费使用 Kilo](https://kilo.ai/docs/getting-started/using-kilo-for-free)）。

添加免费模型前，检查它的隐私标记：把工作路由给一个 ❌ 模型，意味着把这些内容发给了一个可能会用它训练的提供商。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://ollama.com/blog/claude>
2. <https://docs.ollama.com/api/anthropic-compatibility>
3. <https://code.claude.com/docs/en/sub-agents>
4. <https://code.claude.com/docs/en/env-vars>
5. <https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration>
6. <https://learn.chatgpt.com/docs/config-file/config-advanced>
7. <https://code.visualstudio.com/docs/agent-customization/model-providers>
8. <https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models>
9. <https://docs.github.com/en/copilot/concepts/models/bring-your-own-key>
10. <https://console.groq.com/docs/openai>
11. <https://console.groq.com/docs/models>
12. <https://opencode.ai/docs/agents/>
13. <https://opencode.ai/docs/providers/>
14. <https://opencode.ai/docs/console/models/>
15. <https://kilo.ai/>
16. <https://kilo.ai/docs/getting-started/using-kilo-for-free>

---

[🏠 首页](../README.md) · [◀ 通过路由平台使用免费模型](08-routers.md) · [在自己的电脑上运行模型 ▶](10-run-locally.md)

<sub>最后更新 12/18/26。仅限公开来源。</sub>

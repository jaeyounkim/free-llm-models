[🏠 Home](../README.md) · [◀ Free models through routers](08-routers.md) · [Run a model on your own machine ▶](10-run-locally.md)

# 💳 Use free models with Claude Code, Codex and Copilot

Already paying for Claude, ChatGPT or Copilot? You can keep the paid model for hard reasoning and send routine or confidential work to a free one. A common split:

- **Paid model:** planning, review, hard bugs.
- **Free cloud model:** bulk or routine edits, summaries, first drafts.
- **Local [open-weight](02-glossary.md#open-weights) model (🔒):** anything confidential.

```mermaid
flowchart LR
  W(["Your work"]) --> H["Hard reasoning, review<br/>💳 paid model"]
  W --> R["Routine edits, drafts<br/>🆓 free cloud model"]
  W --> C["Confidential<br/>🔒 local model"]
```

## 🔧 Add a free model to the tool you already pay for

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + local model** (🔒, free)
  - Ollama 0.14+ speaks the Anthropic API ([Ollama guide](https://ollama.com/blog/claude)):
    - `export ANTHROPIC_AUTH_TOKEN=ollama`
    - `export ANTHROPIC_BASE_URL=http://localhost:11434`
    - `claude --model gpt-oss:20b`
  - Unset the two variables to return to your Claude plan.
  - Only part of the Anthropic API is supported ([list](https://docs.ollama.com/api/anthropic-compatibility)).

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code, per task**
  - Each subagent can pin its own model in its file's front matter, for example `model: haiku` ([subagents](https://code.claude.com/docs/en/sub-agents)).
  - With a gateway set through `ANTHROPIC_BASE_URL` ([env vars](https://code.claude.com/docs/en/env-vars)), a subagent can name a model that gateway serves.
    - The whole session, main model included, then goes through that gateway.

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    ```
  - ([OpenRouter guide](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration))
  - OpenRouter warns that Claude Code is optimized for Anthropic models and may not work correctly with others.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + local model** (🔒, free)
  - `codex --oss --local-provider ollama` (or `lmstudio`) runs a model you pulled locally ([Codex config](https://learn.chatgpt.com/docs/config-file/config-advanced)).

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + a free API**
  - Add a provider in `~/.codex/config.toml` ([Codex config](https://learn.chatgpt.com/docs/config-file/config-advanced)):
    - `[model_providers.groq]`
    - `name = "Groq"`
    - `base_url = "https://api.groq.com/openai/v1"`
    - `env_key = "GROQ_API_KEY"`
  - Then put `model_provider = "groq"` and `model = "openai/gpt-oss-120b"` in `~/.codex/groq.config.toml` and run `codex --profile groq`.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot** (VS Code)
  - Bring your own key: Command Palette > **Chat: Manage Language Models** > **Add Models**, then a provider or **Custom Endpoint** (for example OpenRouter's).
  - For local models, install the Ollama extension (**Install Model Providers**).
    - The built-in Ollama provider is deprecated ([VS Code docs](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - **GitHub Copilot CLI** auto-discovers any model Ollama is serving on your machine and lists it in the model picker, no config file needed ([Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)). BYOK works without a Copilot subscription ([BYOK docs](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)), but a provider that requires authentication still needs its own API key.
  - For a free API provider (not just local Ollama), add it to `~/.copilot/providers.json` ([Copilot CLI docs](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)):
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}` (Groq example: [base URL](https://console.groq.com/docs/openai), [model ID](https://console.groq.com/docs/models))
    - Then `copilot --model my-provider/openai/gpt-oss-120b`, or switch with `/model`.

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **OpenCode with your subscriptions**
  - Connect GitHub Copilot or other providers you pay for, and keep OpenCode's free models (marked Free; Big Pickle is free too) in the same `/models` list.
  - Set a model per agent under `agents` in `opencode.json` (or in the agent's Markdown front matter), so a paid model reviews and a free one does routine work.
  - ([agents](https://opencode.ai/docs/agents/), [Copilot](https://opencode.ai/docs/providers/), [free models](https://opencode.ai/docs/console/models/))

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - Paid or bring-your-own-key models and free models share one picker.
  - Pick **Auto Free** (`kilo-auto/free`) in the model picker for zero-config routing to the best available free model ([using Kilo for free](https://kilo.ai/docs/getting-started/using-kilo-for-free)).
    - ❌ Auto Free may route to providers (including NVIDIA's free endpoints) that log prompts and outputs and use them to improve their services: don't submit confidential data.
  - Set a free model for background work with `"small_model"` in `~/.config/kilo/config.json` ([using Kilo for free](https://kilo.ai/docs/getting-started/using-kilo-for-free)).

Check the privacy mark of the free model you add: routing work through a ❌ model sends that work to a provider that may train on it.

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Free models through routers](08-routers.md) · [Run a model on your own machine ▶](10-run-locally.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

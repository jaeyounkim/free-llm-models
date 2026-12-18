[🏠 首页](../README.md) · [◀ 在 Mac（Apple 芯片）上运行模型](13-local-mac.md) · [在 AMD 和 NVIDIA 迷你工作站上运行 Qwen4-35B-A3B ▶](15-qwen4-on-pcs.md)

# 🧰 在你的工具里使用本地模型

用 Ollama、LM Studio、llama.cpp 或 vLLM 在本地运行模型，然后把你的编程工具（OpenCode、Continue、Aider、Claude Code）或聊天应用（Open WebUI）指向它。每个引擎都在自己的本地端口上监听，并提供 OpenAI 风格的 API，所以大多数工具只需要一个基础 URL（base URL）和一个占位用的 API 密钥（如果你开启了身份验证，就用真实密钥）。

> 🧭 属于[在自己的电脑上运行模型](10-run-locally.md)系列。同一系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度：AMD 对比 NVIDIA 迷你机](15-qwen4-on-pcs.md)

支持 Windows、Linux 和 Mac。内容核对至 12/18/26。

> 📑 **本页内容：** [1. 各引擎暴露的本地服务器](#1-各引擎暴露的本地服务器) · [2. 把工具指向你的本地服务器](#2-把工具指向你的本地服务器) · [3. 工具调用（tool calling）的要求](#3-工具调用tool-calling的要求) · [4. 安全性：服务器只监听本地](#4-安全性服务器只监听本地)

## 1. 各引擎暴露的本地服务器

| 引擎 | 默认地址 |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000`（监听所有网络接口，见第 4 节） |

### Ollama
- 原生 API：`POST /api/generate`、`POST /api/chat`。
  [Ollama API 文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI 兼容：`/v1/chat/completions`、`/v1/responses`，服务地址为
  `http://localhost:11434/v1/`。客户端需要填一个 API 密钥的值，但
  Ollama 会忽略它。
  [Ollama OpenAI 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic 兼容：`POST /v1/messages`，在服务器根路径下（基础 URL 里不需要加
  `/v1` 前缀），这是 Ollama 专门为把 Claude Code 指向本地模型而写的文档。
  [Ollama Anthropic 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start` 启动本地服务器，默认地址为
  `http://localhost:1234`。
  [LM Studio REST API 快速入门](https://lmstudio.ai/docs/developer/rest/quickstart)
- 不加 `--port` 时，`lms server start` 会复用上次使用的端口。
  [LM Studio `lms server start` 文档](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI 兼容端点位于 `http://localhost:1234/v1`。
  [LM Studio OpenAI 兼容性文档](https://lmstudio.ai/docs/developer/openai-compat)
- 还有一个较新的原生 REST API，位于 `/api/v1/chat`（`lms server
  start --port 1234`）。
  [LM Studio 开发者快速入门](https://lmstudio.ai/docs/developer)

### llama.cpp `llama-server`
- OpenAI 兼容：`/v1/chat/completions`、`/v1/completions`、
  `/v1/embeddings`。
- Anthropic 兼容：`POST /v1/messages` 和
  `/v1/messages/count_tokens`。README 并没有"对 Anthropic API 规范做出强力的兼容性声明（no strong claims of
  compatibility with the Anthropic API spec）"，但表示它"足以支持很多应用（suffices to
  support many apps）"。在这个端点上使用工具调用（tool use）需要 `--jinja`。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- 默认端口是 `9931`（`--port`，环境变量 `LLAMA_ARG_PORT`）。
  - 于 10/9/26 在
    [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159)
    中从 8080 改过来；更早的构建版本仍然监听 8080。
  - 官方 Docker 镜像设置了 `LLAMA_ARG_PORT=8080`，所以容器除非你覆盖它，否则
    会监听 8080。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)，
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h)，
  [llama.cpp 服务器 Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)

### vLLM
- `vllm serve <model>` 启动一个 OpenAI 兼容服务器；文档自己的示例客户端
  使用 `base_url="http://localhost:8000/v1"`。
  [vLLM OpenAI 兼容服务器文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- 用 `vllm serve <model> --port <port>` 更改端口。
  [vLLM CLI 参考](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

## 2. 把工具指向你的本地服务器

```mermaid
flowchart LR
    OC["OpenCode"] --> OAI["OpenAI 风格 API<br/>(base URL + placeholder key)"]
    CN["Continue"] --> OAI
    AI["Aider"] --> OAI
    ZD["Zed 编辑器"] -->|"own block per engine"| OAI
    OW["Open WebUI"] --> OAI
    CC["Claude Code"] --> ANT["Anthropic 兼容<br/>/v1/messages"]
    OAI --> OL["Ollama<br/>port 11434"]
    OAI --> LM["LM Studio<br/>port 1234"]
    OAI --> LC["llama.cpp llama-server<br/>port 9931"]
    OAI --> VL["vLLM<br/>port 8000"]
    ANT --> OL
    ANT --> LC
```

### 通用 OpenAI SDK 代码片段
对 Ollama、LM Studio、llama.cpp 和 vLLM 都适用：只需换个端口。

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI 兼容性文档](https://lmstudio.ai/docs/developer/openai-compat)，
[Ollama OpenAI 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`：
- Ollama：OpenCode 会探测 `http://127.0.0.1:11434`，并自动加入其补全
  模型，无需任何配置。对于远程或经过代理的 Ollama，需设置
  `settings.baseURL`，并带上 `/v1`。
- LM Studio 和 vLLM 也内置了本地发现机制，地址分别是
  `http://127.0.0.1:1234/v1` 和 `http://127.0.0.1:8000/v1`。

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
对于 llama.cpp 或其他任何 OpenAI 兼容的运行时，OpenCode 的文档指向其通用
自定义提供商（custom-provider）方案，需要显式列出模型。
[OpenCode 提供商文档](https://opencode.ai/docs/providers/)

### Continue（VS Code / JetBrains）
`config.yaml`：

```yaml
name: My Config
version: 0.0.1
schema: v1
models:
  - name: <MODEL_NAME>
    provider: ollama
    model: <MODEL_ID>
    apiBase: http://<my endpoint>:11434 # if running a remote instance of Ollama
```

如果本地模型报错 "Model requires more system memory"（模型需要更多系统内存），
在 `defaultCompletionOptions` 下调低 `contextLength`：

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama 提供商文档](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
```shell
export OLLAMA_API_BASE=http://127.0.0.1:11434   # Mac/Linux
setx OLLAMA_API_BASE http://127.0.0.1:11434      # Windows, restart shell after
```
- 先拉取并启动模型服务，再调高 Ollama 的默认上下文，然后对其运行 Aider：
```shell
ollama pull qwen3:8b                      # example; use any Ollama model
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
aider --model ollama_chat/qwen3:8b        # in a second terminal
```
推荐使用 `ollama_chat/` 而非 `ollama/`。
- Aider 的文档称 Ollama 的默认上下文窗口（context window）"非常小（very small）"
  （文档仍写着 2k；而 Ollama 自己的 FAQ 现在写的是 4096 token）。默认情况下
  Aider 会按每次请求加上回复所需的 8k token 来调整窗口大小，你也可以在
  `.aider.model.settings.yml` 中为单个模型固定一个大小：
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- 如果本地服务器需要密钥：`export OLLAMA_API_KEY="<api-key>"`。
[Aider Ollama 文档](https://aider.chat/docs/llms/ollama.html)

### Zed 编辑器
Zed 为它的 Agent（智能体）、Inline Assistant（内联助手）等依赖模型的功能，
给每个引擎都提供了独立、原生的配置块：llama.cpp、LM Studio、Ollama，
以及一个通用的"本地 OpenAI 兼容服务器"选项。
- Ollama：Zed 会自动发现正在运行的 `ollama serve` 中已拉取的模型。
  如果想自己手动列出模型，就在 `settings.json` 中把 `auto_discover`
  设为 `false`，然后在 `available_models` 下添加它们：
```jsonc
{
  "language_models": {
    "ollama": {
      "api_url": "http://localhost:11434",
      "auto_discover": false
    }
  }
}
```
  Zed 默认给 Ollama 发送 4096 个 token 的上下文。可以用 `context_window`
  为所有模型统一调高，或在 `available_models` 下用 `max_tokens`
  为单个模型设置。通过提供商界面或 `OLLAMA_API_KEY` 设置 API 密钥。
- LM Studio：启动 `lms server start`，然后在 Zed 的下拉菜单中选择模型；
  如果服务器需要密钥，设置 `LMSTUDIO_API_KEY`。
- llama.cpp：Zed 使用服务器上报的上下文长度；可以用 `context_window`
  为所有模型统一覆盖：
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  通过提供商界面或 `LLAMACPP_API_KEY` 设置密钥。
[Zed "Use a Local Model" 文档](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI（聊天应用）
默认的 Docker 命令把 UI 映射到主机的 3000 端口（容器内部监听 8080，
或你设置的 `PORT`）：
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway` 让容器能够访问运行在主机上的
Ollama（或其他）服务器。
[Open WebUI 快速入门文档](https://docs.openwebui.com/getting-started/quick-start/)

### 通过 `ANTHROPIC_BASE_URL` 使用 Claude Code
Ollama 直接记录了这种搭配方式：设置以下环境变量，然后照常运行 Claude Code。
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_BASE_URL=http://localhost:11434
```
[Ollama Anthropic 兼容性文档](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

在 Claude Code 这边，`ANTHROPIC_BASE_URL` 是官方记录的变量，用来把 CLI
指向任意网关（gateway）或自定义端点，而不是 Anthropic 自己的服务器；可以
在你的 shell 中或在 `.claude/settings.json` 的 `env` 块中设置。也要设置一个
凭证（比如上面的 `ANTHROPIC_AUTH_TOKEN`）：如果只设置了 `ANTHROPIC_BASE_URL`，
已保存的 claude.ai 登录信息仍会被用作生效凭证。
[Claude Code LLM 网关文档](https://code.claude.com/docs/en/llm-gateway)

llama.cpp 的 README 对其 `/v1/messages` 端点"没有做出强力的兼容性声明
（no strong claims of compatibility）"，所以在把它用于 Claude Code 之前，
先测试你的具体工作流程。
[llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. 工具调用（tool calling）的要求

- **聊天模板（chat templates）。** llama.cpp 的 jinja 模板引擎默认开启
  （用 `--jinja`/`--no-jinja` 切换）；Anthropic 风格的
  `/v1/messages` 端点的 `tools` 字段明确"需要 `--jinja`（requires `--jinja`）"。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **上下文长度。**
  - llama.cpp 的 `-c, --ctx-size` 默认是 0，意味着它会加载模型文件自带的
    上下文大小；在智能体（agentic）/编程场景下要显式调高这个值。
    [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama 的默认上下文窗口是 4096 个 token。启动 `ollama serve` 时用
    `OLLAMA_CONTEXT_LENGTH=8192`（或更高）来调高它；Aider 也会自己
    按每次请求调整窗口大小。
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)，
    [Aider Ollama 文档](https://aider.chat/docs/llms/ollama.html)
  - 如果本地模型因默认窗口大小而内存不足，Continue 允许你在
    `defaultCompletionOptions` 下为每个模型单独设置 `contextLength`。
    [Continue Ollama 提供商文档](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **OpenCode 中的 vLLM。** OpenCode 无法从 vLLM 的模型列表中推断出
  工具支持情况，所以被发现的 vLLM 模型默认会禁用工具调用。
  [OpenCode 提供商文档](https://opencode.ai/docs/providers/)

## 4. 安全性：服务器只监听本地

- **Ollama。** 默认绑定 `127.0.0.1` 的 11434 端口。可以用
  `OLLAMA_HOST` 更改（FAQ 中对外开放的示例是
  `OLLAMA_HOST=0.0.0.0:11434`）。
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio。** 服务器默认绑定 `127.0.0.1`，除非你开启了 "Serve on
  Local Network"（在本地网络中提供服务）。任何其他绑定方式都会
  "把服务器暴露到本地之外（exposes the server beyond localhost）"，LM Studio
  的文档建议先开启身份验证。CLI 方式：
  `lms server start --bind 0.0.0.0`。在 Server Settings（服务器设置）下
  切换身份验证和端口（`Require Authentication`、`Server Port`）。
  [LM Studio 本地网络提供服务文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)，
  [LM Studio 服务器设置文档](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp。** `--host` 默认是 `127.0.0.1`；只有打算在网络上暴露它时
  才设置 `--host 0.0.0.0`。
  - 官方 Docker 镜像设置了 `LLAMA_ARG_HOST=0.0.0.0`。
  - 用 `--api-key KEY`（环境变量 `LLAMA_API_KEY`）或
    `--api-key-file FNAME`（环境变量 `LLAMA_ARG_API_KEY_FILE`）添加 API 密钥。
  - 服务器会从 `Authorization: Bearer` 中读取密钥，读取不到时回退到
    `X-Api-Key`。
  [llama.cpp 服务器 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)，
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM。** `--host` 没有默认值，所以 `vllm serve` 会监听所有网络接口
  （`0.0.0.0`）；传入 `--host 127.0.0.1` 可以让它只监听本地。
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py)，
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM 的 API 密钥。** `--api-key`（或 `VLLM_API_KEY`）只保护
  `/v1`、`/v2`、`/inference` 和 `/cohere` 下的端点；同一服务器上的
  其他端点，尤其是 `/invocations`，并没有身份验证。vLLM 的文档建议
  不要只依赖 `--api-key`，而应部署在反向代理（reverse
  proxy）之后，或放在带防火墙规则的隔离网络中。
  [vLLM OpenAI 兼容服务器文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)，
  [vLLM 安全文档](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

## 📚 来源

本节引用的每个公开页面，均已打开核对：

1. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md>
2. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx>
3. <https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx>
4. <https://lmstudio.ai/docs/developer/rest/quickstart>
5. <https://lmstudio.ai/docs/cli/serve/server-start>
6. <https://lmstudio.ai/docs/developer/openai-compat>
7. <https://lmstudio.ai/docs/developer>
8. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md>
9. <https://github.com/ggml-org/llama.cpp/pull/30159>
10. <https://github.com/ggml-org/llama.cpp/blob/master/common/common.h>
11. <https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile>
12. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md>
13. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md>
14. <https://opencode.ai/docs/providers/>
15. <https://docs.continue.dev/customize/model-providers/top-level/ollama>
16. <https://aider.chat/docs/llms/ollama.html>
17. <https://zed.dev/docs/ai/use-a-local-model>
18. <https://docs.openwebui.com/getting-started/quick-start/>
19. <https://code.claude.com/docs/en/llm-gateway>
20. <https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx>
21. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
22. <https://lmstudio.ai/docs/developer/core/server/settings>
23. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp>
24. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py>
25. <https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py>
26. <https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md>

---

[🏠 首页](../README.md) · [◀ 在 Mac（Apple 芯片）上运行模型](13-local-mac.md) · [在 AMD 和 NVIDIA 迷你工作站上运行 Qwen4-35B-A3B ▶](15-qwen4-on-pcs.md)

<sub>最后更新 12/18/26。仅使用公开来源。</sub>

[🏠 Home](../README.md) · [◀ Run models on a Mac (Apple silicon)](13-local-mac.md) · [Qwen4-35B-A3B on AMD and NVIDIA mini workstations ▶](15-qwen4-on-pcs.md)

# 🧰 Use your local model from your tools

Run a model locally with Ollama, LM Studio, llama.cpp, or vLLM, then point your coding tools (OpenCode, Continue, Aider, Claude Code) or a chat UI (Open WebUI) at it. Each engine listens on its own local port and speaks an OpenAI-style API, so most tools only need a base URL and a placeholder API key (or the real key, if you turned authentication on).

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Works on Windows, Linux, and Mac. Current as of 12/18/26.

> 📑 **On this page:** [1. The local server each engine exposes](#1-the-local-server-each-engine-exposes) · [2. Pointing tools at your local server](#2-pointing-tools-at-your-local-server) · [3. Tool calling needs](#3-tool-calling-needs) · [4. Safety: keep servers on localhost](#4-safety-keep-servers-on-localhost)

## 1. The local server each engine exposes

| Engine | Default address |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000` (listens on all interfaces, see section 4) |

### Ollama
- Native API: `POST /api/generate`, `POST /api/chat`.
  [Ollama API docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI-compatible: `/v1/chat/completions`, `/v1/responses`, served at
  `http://localhost:11434/v1/`. The client needs an API key value, but
  Ollama ignores it.
  [Ollama OpenAI compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic-compatible: `POST /v1/messages` at the server root (no `/v1`
  prefix needed in the base URL), documented by Ollama specifically for
  pointing Claude Code at a local model.
  [Ollama Anthropic compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start` starts the local server. By default it is available
  at `http://localhost:1234`.
  [LM Studio REST API quickstart](https://lmstudio.ai/docs/developer/rest/quickstart)
- Without `--port`, `lms server start` reuses the last used port.
  [LM Studio `lms server start` docs](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI-compatible endpoints at `http://localhost:1234/v1`.
  [LM Studio OpenAI compatibility docs](https://lmstudio.ai/docs/developer/openai-compat)
- There is also a newer native REST API under `/api/v1/chat` (`lms server
  start --port 1234`).
  [LM Studio developer quick start](https://lmstudio.ai/docs/developer)

### llama.cpp `llama-server`
- OpenAI-compatible: `/v1/chat/completions`, `/v1/completions`,
  `/v1/embeddings`.
- Anthropic-compatible: `POST /v1/messages` and
  `/v1/messages/count_tokens`. The README makes "no strong claims of
  compatibility with the Anthropic API spec," but says it "suffices to
  support many apps." Tool use on this endpoint requires `--jinja`.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- Default port is `9931` (`--port`, env `LLAMA_ARG_PORT`).
  - Changed from 8080 on 10/9/26 in
    [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159);
    builds older than that still listen on 8080.
  - The official Docker image sets `LLAMA_ARG_PORT=8080`, so containers
    listen on 8080 unless you override it.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h),
  [llama.cpp server Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)

### vLLM
- `vllm serve <model>` starts an OpenAI-compatible server; the docs' own
  example client uses `base_url="http://localhost:8000/v1"`.
  [vLLM OpenAI-compatible server docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- Change the port with `vllm serve <model> --port <port>`.
  [vLLM CLI reference](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

## 2. Pointing tools at your local server

```mermaid
flowchart LR
    OC["OpenCode"] --> OAI["OpenAI-style API<br/>(base URL + placeholder key)"]
    CN["Continue"] --> OAI
    AI["Aider"] --> OAI
    ZD["Zed editor"] -->|"own block per engine"| OAI
    OW["Open WebUI"] --> OAI
    CC["Claude Code"] --> ANT["Anthropic-compatible<br/>/v1/messages"]
    OAI --> OL["Ollama<br/>port 11434"]
    OAI --> LM["LM Studio<br/>port 1234"]
    OAI --> LC["llama.cpp llama-server<br/>port 9931"]
    OAI --> VL["vLLM<br/>port 8000"]
    ANT --> OL
    ANT --> LC
```

### Generic OpenAI SDK snippet
Works against Ollama, LM Studio, llama.cpp, and vLLM: swap the port.

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI compatibility docs](https://lmstudio.ai/docs/developer/openai-compat),
[Ollama OpenAI compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`:
- Ollama: OpenCode probes `http://127.0.0.1:11434` and adds its completion
  models without any config. For a remote or proxied Ollama, set
  `settings.baseURL` and include `/v1`.
- LM Studio and vLLM also have built-in local discovery, at
  `http://127.0.0.1:1234/v1` and `http://127.0.0.1:8000/v1`.

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
For llama.cpp or any other OpenAI-compatible runtime, OpenCode's docs point
to its generic custom-provider recipe with models listed explicitly.
[OpenCode providers docs](https://opencode.ai/docs/providers/)

### Continue (VS Code / JetBrains)
`config.yaml`:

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

If a local model errors with "Model requires more system memory," reduce
`contextLength` under `defaultCompletionOptions`:

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama provider docs](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
```shell
export OLLAMA_API_BASE=http://127.0.0.1:11434   # Mac/Linux
setx OLLAMA_API_BASE http://127.0.0.1:11434      # Windows, restart shell after
```
- Pull and serve the model, then run Aider against it, raising Ollama's
  default context first:
```shell
ollama pull qwen3:8b                      # example; use any Ollama model
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
aider --model ollama_chat/qwen3:8b        # in a second terminal
```
`ollama_chat/` is recommended over `ollama/`.
- Aider's docs call Ollama's default context window "very small" (they
  still say 2k; Ollama's own FAQ now says 4096 tokens). By default Aider
  sizes the window to fit each request plus 8k tokens for the reply, or you can pin a fixed size per model in
  `.aider.model.settings.yml`:
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- If the local server needs a key: `export OLLAMA_API_KEY="<api-key>"`.
[Aider Ollama docs](https://aider.chat/docs/llms/ollama.html)

### Zed editor
Zed has native, separate config blocks per engine for its Agent, Inline
Assistant, and other model-backed features: llama.cpp, LM Studio, Ollama,
and a generic "local OpenAI-compatible server" option.
- Ollama: Zed auto-discovers pulled models from a running `ollama serve`.
  To list models yourself instead, set `auto_discover` to `false` in
  `settings.json` and add them under `available_models`:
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
  Zed sends a 4096-token context to Ollama by default. Raise it for all
  models with `context_window`, or per model with `max_tokens` under
  `available_models`. Set an API key via the provider UI or `OLLAMA_API_KEY`.
- LM Studio: start `lms server start`, then select the model in Zed's
  dropdown; set `LMSTUDIO_API_KEY` if the server requires one.
- llama.cpp: Zed uses the context length the server reports; override
  it for all models with `context_window`:
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  Set a key via the provider UI or `LLAMACPP_API_KEY`.
[Zed "Use a Local Model" docs](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI (chat UI)
Default Docker command maps the UI to port 3000 on the host (container
listens on 8080 internally, or `PORT` if you set it):
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway` lets the container reach an
Ollama (or any other) server running on the host machine.
[Open WebUI quick start docs](https://docs.openwebui.com/getting-started/quick-start/)

### Claude Code via `ANTHROPIC_BASE_URL`
Ollama documents this pairing directly: set these environment variables,
then run Claude Code as usual.
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_BASE_URL=http://localhost:11434
```
[Ollama Anthropic compatibility docs](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

On Claude Code's side, `ANTHROPIC_BASE_URL` is the documented variable for
pointing the CLI at any gateway or custom endpoint instead of Anthropic's
own servers; it can be set in your shell or in a `.claude/settings.json`
`env` block. Set a credential too (such as `ANTHROPIC_AUTH_TOKEN` above):
with only `ANTHROPIC_BASE_URL` set, a saved claude.ai login stays the
active credential.
[Claude Code LLM gateway docs](https://code.claude.com/docs/en/llm-gateway)

llama.cpp's README makes "no strong claims of compatibility" for its
`/v1/messages` endpoint, so test your specific workflow before relying on
it for Claude Code.
[llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. Tool calling needs

- **Chat templates.** llama.cpp's jinja template engine is enabled by
  default (`--jinja`/`--no-jinja` to toggle); the Anthropic-style
  `/v1/messages` endpoint's `tools` field explicitly "requires `--jinja`."
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **Context length.**
  - llama.cpp's `-c, --ctx-size` defaults to 0, meaning it loads whatever
    context size the model file specifies; raise it explicitly for
    agentic/coding use.
    [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama's default context window is 4096 tokens. Raise it with
    `OLLAMA_CONTEXT_LENGTH=8192` (or higher) when starting `ollama serve`;
    Aider also sizes the window per request on its own.
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx),
    [Aider Ollama docs](https://aider.chat/docs/llms/ollama.html)
  - Continue lets you set `contextLength` per model under
    `defaultCompletionOptions` if a local model runs out of memory with
    its default window.
    [Continue Ollama provider docs](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **vLLM in OpenCode.** OpenCode cannot infer tool support from vLLM's
  model list, so discovered vLLM models start with tools disabled.
  [OpenCode providers docs](https://opencode.ai/docs/providers/)

## 4. Safety: keep servers on localhost

- **Ollama.** Binds `127.0.0.1` port 11434 by default. Change it with
  `OLLAMA_HOST` (the FAQ's example for opening it up is
  `OLLAMA_HOST=0.0.0.0:11434`).
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** Server binds to `127.0.0.1` unless you enable "Serve on
  Local Network." Any other bind "exposes the server beyond localhost,"
  and LM Studio's docs recommend turning on authentication first. CLI:
  `lms server start --bind 0.0.0.0`. Toggle authentication and the port
  under Server Settings (`Require Authentication`, `Server Port`).
  [LM Studio serve-on-network docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network),
  [LM Studio server settings docs](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp.** `--host` defaults to `127.0.0.1`; set `--host 0.0.0.0`
  only if you intend to expose it on the network.
  - The official Docker image sets `LLAMA_ARG_HOST=0.0.0.0`.
  - Add an API key with `--api-key KEY` (env `LLAMA_API_KEY`) or
    `--api-key-file FNAME` (env `LLAMA_ARG_API_KEY_FILE`).
  - The server reads the key from `Authorization: Bearer`, falling back
    to `X-Api-Key`.
  [llama.cpp server README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM.** `--host` has no default, so `vllm serve` listens on all
  interfaces (`0.0.0.0`); pass `--host 127.0.0.1` to keep it local.
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py),
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM API key.** `--api-key` (or `VLLM_API_KEY`) only protects endpoints under
  `/v1`, `/v2`, `/inference`, and `/cohere`; other endpoints on the same
  server, notably `/invocations`, are not authenticated. vLLM's docs say
  not to rely on `--api-key` alone and instead deploy behind a reverse
  proxy or on an isolated network with firewall rules.
  [vLLM OpenAI-compatible server docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md),
  [vLLM security docs](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Run models on a Mac (Apple silicon)](13-local-mac.md) · [Qwen4-35B-A3B on AMD and NVIDIA mini workstations ▶](15-qwen4-on-pcs.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

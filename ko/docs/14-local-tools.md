[🏠 홈](../README.md) · [◀ Mac(Apple silicon)에서 모델 실행하기](13-local-mac.md) · [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기 ▶](15-qwen4-on-pcs.md)

# 🧰 내 도구에서 로컬 모델(local model) 사용하기

Ollama, LM Studio, llama.cpp, vLLM 중 하나로 모델을 내 컴퓨터에서 실행(run locally)한 다음, 코딩 도구(OpenCode, Continue, Aider, Claude Code)나 채팅 앱(Open WebUI)이 그 모델을 바라보게(point) 설정하세요. 각 엔진은 자체 로컬 포트에서 대기하며 OpenAI 스타일 API를 사용하므로, 대부분의 도구는 기본 URL(base URL)과 자리표시용 API 키(API key)만 있으면 됩니다(인증을 켰다면 실제 키가 필요합니다).

> 🧭 [내 컴퓨터에서 모델 실행하기](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구 연결하기](14-local-tools.md) · [Qwen4 속도: AMD 대 NVIDIA 미니](15-qwen4-on-pcs.md)

Windows, Linux, Mac에서 모두 동작합니다. 12/18/26 기준입니다.

> 📑 **이 페이지에서:** [1. 각 엔진이 제공하는 로컬 서버](#1-각-엔진이-제공하는-로컬-서버) · [2. 도구를 로컬 서버에 연결하기](#2-도구를-로컬-서버에-연결하기) · [3. 도구 호출(tool calling)에 필요한 것](#3-도구-호출tool-calling에-필요한-것) · [4. 안전: 서버를 localhost에 유지하기](#4-안전-서버를-localhost에-유지하기)

## 1. 각 엔진이 제공하는 로컬 서버

| 엔진 | 기본 주소 |
|---|---|
| Ollama | `http://127.0.0.1:11434` |
| LM Studio | `http://127.0.0.1:1234` |
| llama.cpp `llama-server` | `http://127.0.0.1:9931` |
| vLLM | `http://localhost:8000` (모든 인터페이스에서 대기, 4절 참고) |

### Ollama
- 네이티브 API: `POST /api/generate`, `POST /api/chat`.
  [Ollama API 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api.md)
- OpenAI 호환: `/v1/chat/completions`, `/v1/responses`를
  `http://localhost:11434/v1/`에서 제공합니다. 클라이언트에는 API 키 값이
  필요하지만, Ollama는 이를 무시합니다.
  [Ollama OpenAI 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)
- Anthropic 호환: 서버 루트에서 `POST /v1/messages`를 제공합니다(기본
  URL에 `/v1` 접두사 불필요). Ollama가 Claude Code를 로컬 모델에 연결하는
  용도로 공식 문서화한 방식입니다.
  [Ollama Anthropic 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

### LM Studio
- `lms server start`로 로컬 서버를 시작합니다. 기본적으로
  `http://localhost:1234`에서 사용할 수 있습니다.
  [LM Studio REST API 빠른 시작](https://lmstudio.ai/docs/developer/rest/quickstart)
- `--port` 없이 실행하면 `lms server start`는 마지막에 사용한 포트를 재사용합니다.
  [LM Studio `lms server start` 문서](https://lmstudio.ai/docs/cli/serve/server-start)
- OpenAI 호환 엔드포인트는 `http://localhost:1234/v1`입니다.
  [LM Studio OpenAI 호환 문서](https://lmstudio.ai/docs/developer/openai-compat)
- `/api/v1/chat` 아래에 더 새로운 네이티브 REST API도 있습니다(`lms server
  start --port 1234`).
  [LM Studio 개발자 빠른 시작](https://lmstudio.ai/docs/developer)

### llama.cpp `llama-server`
- OpenAI 호환: `/v1/chat/completions`, `/v1/completions`,
  `/v1/embeddings`.
- Anthropic 호환: `POST /v1/messages`와
  `/v1/messages/count_tokens`. README는 "Anthropic API 스펙과의 호환성을
  강하게 주장하지는 않는다("no strong claims of compatibility with the
  Anthropic API spec")"면서도 "많은 앱을 지원하기에는 충분하다("suffices to
  support many apps")"고 설명합니다. 이 엔드포인트의 도구 사용(tool use)에는
  `--jinja`가 필요합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- 기본 포트는 `9931`입니다(`--port`, 환경 변수 `LLAMA_ARG_PORT`).
  - [ggml-org/llama.cpp#30159](https://github.com/ggml-org/llama.cpp/pull/30159)에서
    10/9/26에 8080에서 변경되었습니다. 그보다 오래된 빌드는 여전히 8080에서
    대기합니다.
  - 공식 Docker 이미지는 `LLAMA_ARG_PORT=8080`으로 설정되어 있어, 재정의하지
    않으면 컨테이너가 8080에서 대기합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `common/common.h`](https://github.com/ggml-org/llama.cpp/blob/master/common/common.h),
  [llama.cpp 서버 Dockerfile](https://github.com/ggml-org/llama.cpp/blob/master/.devops/cpu.Dockerfile)

### vLLM
- `vllm serve <model>`로 OpenAI 호환 서버를 시작합니다. 문서 예제 클라이언트도
  `base_url="http://localhost:8000/v1"`을 사용합니다.
  [vLLM OpenAI 호환 서버 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md)
- `vllm serve <model> --port <port>`로 포트를 변경합니다.
  [vLLM CLI 레퍼런스](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/cli/README.md)

## 2. 도구를 로컬 서버에 연결하기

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

### 범용 OpenAI SDK 스니펫
Ollama, LM Studio, llama.cpp, vLLM 모두에서 동작합니다. 포트만 바꾸면 됩니다.

```python
from openai import OpenAI

client = OpenAI(
    base_url="http://localhost:11434/v1",  # or :1234, :9931, :8000
    api_key="not-needed",  # placeholder; use the real key if you enabled one
)
```
[LM Studio OpenAI 호환 문서](https://lmstudio.ai/docs/developer/openai-compat),
[Ollama OpenAI 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/openai-compatibility.mdx)

### OpenCode
`opencode.jsonc` / `opencode.json`:
- Ollama: OpenCode가 `http://127.0.0.1:11434`를 자동으로 탐지해 별도 설정 없이
  완성(completion) 모델을 추가합니다. 원격이나 프록시를 거치는 Ollama라면
  `settings.baseURL`을 설정하고 `/v1`을 포함하세요.
- LM Studio와 vLLM도 `http://127.0.0.1:1234/v1`과
  `http://127.0.0.1:8000/v1`에서 내장 로컬 탐지를 지원합니다.

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "providers": {
    "lmstudio": { "settings": { "baseURL": "http://gpu-host:1234/v1" } },
    "vllm": { "settings": { "baseURL": "http://gpu-host:8000/v1" } }
  }
}
```
llama.cpp나 그 외 OpenAI 호환 런타임의 경우, OpenCode 문서는 모델을 명시적으로
나열하는 범용 커스텀 제공업체(custom provider) 레시피를 안내합니다.
[OpenCode providers 문서](https://opencode.ai/docs/providers/)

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

로컬 모델에서 "Model requires more system memory" 오류가 나면
`defaultCompletionOptions` 아래 `contextLength`를 줄이세요.

```yaml
models:
  - name: Deepseek R1
    provider: ollama
    model: deepseek-r1:latest
    defaultCompletionOptions:
      contextLength: 2048
```
[Continue Ollama 제공업체 문서](https://docs.continue.dev/customize/model-providers/top-level/ollama)

### Aider
```shell
export OLLAMA_API_BASE=http://127.0.0.1:11434   # Mac/Linux
setx OLLAMA_API_BASE http://127.0.0.1:11434      # Windows, restart shell after
```
- 모델을 내려받아(pull) 서빙한 다음, Ollama의 기본 컨텍스트 창(context window)을
  먼저 올리고 Aider를 실행하세요.
```shell
ollama pull qwen3:8b                      # example; use any Ollama model
OLLAMA_CONTEXT_LENGTH=8192 ollama serve   # leave running
aider --model ollama_chat/qwen3:8b        # in a second terminal
```
`ollama/`보다 `ollama_chat/`이 권장됩니다.
- Aider 문서는 Ollama의 기본 컨텍스트 창을 "매우 작다("very small")"고 표현합니다
  (여전히 2k라고 적혀 있지만, Ollama 자체 FAQ는 이제 4096 토큰이라고 합니다). Aider는
  기본적으로 각 요청에 맞춰 창 크기를 조정하고 답변용으로 8k 토큰을 더 잡아 두지만,
  `.aider.model.settings.yml`에서 모델별 고정 크기를 지정할 수도 있습니다.
```yaml
- name: ollama/qwen2.5-coder:32b-instruct-fp16
  extra_params:
    num_ctx: 65536
```
- 로컬 서버에 키가 필요하면 `export OLLAMA_API_KEY="<api-key>"`.
[Aider Ollama 문서](https://aider.chat/docs/llms/ollama.html)

### Zed 에디터
Zed는 Agent, Inline Assistant(인라인 어시스턴트) 등 모델 기반 기능마다
엔진별로 네이티브로 분리된 설정 블록을 둡니다: llama.cpp, LM Studio, Ollama,
그리고 범용 "로컬 OpenAI 호환 서버(local OpenAI-compatible server)" 옵션.
- Ollama: Zed는 실행 중인 `ollama serve`에서 내려받은(pull) 모델을
  자동으로 탐지합니다. 직접 모델을 나열하고 싶다면 `settings.json`에서
  `auto_discover`를 `false`로 설정하고 `available_models` 아래에 추가하세요.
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
  Zed는 기본적으로 Ollama에 4096 토큰 컨텍스트를 보냅니다. 모든 모델에
  대해서는 `context_window`로, 모델별로는 `available_models` 아래
  `max_tokens`로 늘릴 수 있습니다. API 키는 제공업체 UI나
  `OLLAMA_API_KEY`로 설정하세요.
- LM Studio: `lms server start`로 시작한 다음 Zed의 드롭다운에서 모델을
  선택하세요. 서버에 키가 필요하면 `LMSTUDIO_API_KEY`를 설정합니다.
- llama.cpp: Zed는 서버가 보고하는 컨텍스트 길이를 사용합니다. 모든
  모델에 대해 재정의하려면:
```jsonc
{
  "language_models": {
    "llama.cpp": { "context_window": 8192 }
  }
}
```
  키는 제공업체 UI나 `LLAMACPP_API_KEY`로 설정하세요.
[Zed "Use a Local Model" 문서](https://zed.dev/docs/ai/use-a-local-model)

### Open WebUI (채팅 앱)
기본 Docker 명령은 UI를 호스트의 3000번 포트로 매핑합니다(컨테이너 내부는
8080번에서 대기하며, `PORT`를 설정하면 그 값을 사용합니다).
```shell
docker run -d -p 3000:8080 \
  --add-host=host.docker.internal:host-gateway \
  -v open-webui:/app/backend/data \
  -e WEBUI_SECRET_KEY=your-secret-key \
  --name open-webui --restart always \
  ghcr.io/open-webui/open-webui:main
```
`--add-host=host.docker.internal:host-gateway`는 컨테이너가 호스트 머신에서
실행 중인 Ollama(또는 다른) 서버에 접근하게 해 줍니다.
[Open WebUI 빠른 시작 문서](https://docs.openwebui.com/getting-started/quick-start/)

### Claude Code를 `ANTHROPIC_BASE_URL`로 연결하기
Ollama는 이 조합을 공식 문서화하고 있습니다. 아래 환경 변수를 설정한 뒤
평소처럼 Claude Code를 실행하세요.
```shell
export ANTHROPIC_AUTH_TOKEN=ollama   # required but ignored
export ANTHROPIC_BASE_URL=http://localhost:11434
```
[Ollama Anthropic 호환 문서](https://raw.githubusercontent.com/ollama/ollama/main/docs/api/anthropic-compatibility.mdx)

Claude Code 쪽에서 `ANTHROPIC_BASE_URL`은 CLI를 Anthropic 자체 서버 대신 어떤
게이트웨이(router)나 커스텀 엔드포인트로 연결할 때 사용하도록 공식 문서화된
변수입니다. 셸에서 설정하거나 `.claude/settings.json`의 `env` 블록에 넣을 수
있습니다. 위의 `ANTHROPIC_AUTH_TOKEN` 같은 자격 증명도 함께 설정하세요.
`ANTHROPIC_BASE_URL`만 설정한 경우 저장된 claude.ai 로그인이 계속 활성
자격 증명으로 남습니다.
[Claude Code LLM 게이트웨이 문서](https://code.claude.com/docs/en/llm-gateway)

llama.cpp README는 자체 `/v1/messages` 엔드포인트에 대해 "강한 호환성 주장은
하지 않는다"고 밝히고 있으니, Claude Code에 의존하기 전에 자신의 사용 흐름으로
직접 테스트해 보세요.
[llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)

## 3. 도구 호출(tool calling)에 필요한 것

- **채팅 템플릿(chat templates).** llama.cpp의 jinja 템플릿 엔진은 기본으로
  켜져 있습니다(`--jinja`/`--no-jinja`로 전환). Anthropic 스타일
  `/v1/messages` 엔드포인트의 `tools` 필드는 명시적으로 "`--jinja`가
  필요하다"고 되어 있습니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
- **컨텍스트 길이(context length).**
  - llama.cpp의 `-c, --ctx-size`는 기본값이 0이며, 이는 모델 파일이 지정한
    컨텍스트 크기를 그대로 불러온다는 뜻입니다. 에이전트/코딩 용도라면
    명시적으로 늘려야 합니다.
    [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md)
  - Ollama의 기본 컨텍스트 창은 4096 토큰입니다. `ollama serve`를 시작할 때
    `OLLAMA_CONTEXT_LENGTH=8192`(또는 그 이상)로 올리세요. Aider는 요청마다
    창 크기를 자체적으로 조정하기도 합니다.
    [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx),
    [Aider Ollama 문서](https://aider.chat/docs/llms/ollama.html)
  - 로컬 모델이 기본 창 크기에서 메모리 부족을 겪으면, Continue에서는
    `defaultCompletionOptions` 아래 모델별 `contextLength`를 설정할 수
    있습니다.
    [Continue Ollama 제공업체 문서](https://docs.continue.dev/customize/model-providers/top-level/ollama)
- **OpenCode에서의 vLLM.** OpenCode는 vLLM의 모델 목록만으로 도구 지원 여부를
  추론할 수 없어서, 자동 탐지된 vLLM 모델은 도구 기능이 꺼진 채로 시작됩니다.
  [OpenCode providers 문서](https://opencode.ai/docs/providers/)

## 4. 안전: 서버를 localhost에 유지하기

- **Ollama.** 기본적으로 `127.0.0.1`의 11434 포트에 바인딩됩니다. `OLLAMA_HOST`로
  변경할 수 있습니다(FAQ의 개방 예시는 `OLLAMA_HOST=0.0.0.0:11434`).
  [Ollama FAQ](https://raw.githubusercontent.com/ollama/ollama/main/docs/faq.mdx)
- **LM Studio.** "Serve on Local Network"(로컬 네트워크에서 제공)를 켜지 않으면
  서버는 `127.0.0.1`에 바인딩됩니다. 그 외 바인딩은 "서버를 localhost 바깥으로
  노출한다("exposes the server beyond localhost")"고 되어 있으며, LM Studio
  문서는 먼저 인증을 켜라고 권장합니다. CLI:
  `lms server start --bind 0.0.0.0`. 인증과 포트는 Server Settings(서버 설정)의
  `Require Authentication`(인증 요구), `Server Port`(서버 포트)에서 전환합니다.
  [LM Studio serve-on-network 문서](https://lmstudio.ai/docs/developer/core/server/serve-on-network),
  [LM Studio 서버 설정 문서](https://lmstudio.ai/docs/developer/core/server/settings)
- **llama.cpp.** `--host`는 기본값이 `127.0.0.1`입니다. 네트워크에 노출할 의도가
  있을 때만 `--host 0.0.0.0`을 설정하세요.
  - 공식 Docker 이미지는 `LLAMA_ARG_HOST=0.0.0.0`으로 설정되어 있습니다.
  - API 키는 `--api-key KEY`(환경 변수 `LLAMA_API_KEY`) 또는
    `--api-key-file FNAME`(환경 변수 `LLAMA_ARG_API_KEY_FILE`)으로 추가합니다.
  - 서버는 `Authorization: Bearer`에서 키를 읽고, 없으면 `X-Api-Key`로
    대체합니다.
  [llama.cpp 서버 README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/server/README.md),
  [llama.cpp `tools/server/server-http.cpp`](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/server-http.cpp)
- **vLLM.** `--host`에 기본값이 없어서 `vllm serve`는 모든 인터페이스
  (`0.0.0.0`)에서 대기합니다. 로컬에만 유지하려면 `--host 127.0.0.1`을
  전달하세요.
  [vLLM `entrypoints/common/cli_args.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/common/cli_args.py),
  [vLLM `entrypoints/launchers/launcher.py`](https://github.com/vllm-project/vllm/blob/main/vllm/entrypoints/launchers/launcher.py)
- **vLLM API 키.** `--api-key`(또는 `VLLM_API_KEY`)는 `/v1`, `/v2`,
  `/inference`, `/cohere` 아래 엔드포인트만 보호합니다. 같은 서버의 다른
  엔드포인트, 특히 `/invocations`는 인증되지 않습니다. vLLM 문서는
  `--api-key`만 믿지 말고 리버스 프록시(reverse proxy) 뒤에 배치하거나
  방화벽 규칙이 있는 격리된 네트워크에 배포하라고 권장합니다.
  [vLLM OpenAI 호환 서버 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/serving/online_serving/openai_compatible_server.md),
  [vLLM 보안 문서](https://raw.githubusercontent.com/vllm-project/vllm/main/docs/usage/security.md)

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지를 직접 열어 확인했습니다.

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

[🏠 홈](../README.md) · [◀ Mac(Apple silicon)에서 모델 실행하기](13-local-mac.md) · [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기 ▶](15-qwen4-on-pcs.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용했습니다.</sub>

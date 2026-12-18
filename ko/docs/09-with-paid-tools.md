[🏠 홈](../README.md) · [◀ 라우터로 쓰는 무료 모델](08-routers.md) · [내 컴퓨터에서 모델 실행하기 ▶](10-run-locally.md)

# 💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기

이미 Claude, ChatGPT, Copilot 유료 요금제를 쓰고 계신가요? 어려운 추론 작업은 유료 모델에 맡기고, 일상적인 작업이나 기밀 작업은 무료 모델로 보낼 수 있습니다. 흔한 조합은 이렇습니다.

- **유료 모델:** 계획 수립, 리뷰, 어려운 버그.
- **무료 클라우드 모델:** 대량 작업이나 일상적인 수정, 요약, 초안.
- **로컬 [오픈 웨이트](02-glossary.md#오픈-웨이트open-weights) 모델 (🔒):** 기밀 사항 전부.

```mermaid
flowchart LR
  W(["Your work"]) --> H["Hard reasoning, review<br/>💳 paid model"]
  W --> R["Routine edits, drafts<br/>🆓 free cloud model"]
  W --> C["Confidential<br/>🔒 local model"]
```

## 🔧 이미 쓰고 있는 유료 도구에 무료 모델 추가하기

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + 로컬 모델** (🔒, 무료)
  - Ollama 0.14 이상은 Anthropic API를 지원합니다 ([Ollama 가이드](https://ollama.com/blog/claude)):
    - `export ANTHROPIC_AUTH_TOKEN=ollama`
    - `export ANTHROPIC_BASE_URL=http://localhost:11434`
    - `claude --model gpt-oss:20b`
  - 두 변수를 해제하면 원래 Claude 플랜으로 돌아갑니다.
  - Anthropic API의 일부만 지원됩니다 ([목록](https://docs.ollama.com/api/anthropic-compatibility)).

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code, 작업별로**
  - 각 서브에이전트는 파일의 프런트매터에서 자기 모델을 지정할 수 있습니다. 예: `model: haiku` ([서브에이전트](https://code.claude.com/docs/en/sub-agents)).
  - `ANTHROPIC_BASE_URL`로 게이트웨이를 설정하면 ([환경 변수](https://code.claude.com/docs/en/env-vars)), 서브에이전트가 그 게이트웨이가 제공하는 모델을 지정할 수 있습니다.
    - 그러면 메인 모델을 포함한 세션 전체가 그 게이트웨이를 거칩니다.

- <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **Claude Code + OpenRouter**
  - ```
    export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
    export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
    export ANTHROPIC_API_KEY=""
    ```
  - ([OpenRouter 가이드](https://openrouter.ai/docs/cookbook/coding-agents/claude-code-integration))
  - OpenRouter는 Claude Code가 Anthropic 모델에 맞춰 최적화되어 있어 다른 모델에서는 제대로 작동하지 않을 수 있다고 안내합니다.

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 로컬 모델** (🔒, 무료)
  - `codex --oss --local-provider ollama` (또는 `lmstudio`)로 내가 내려받은 로컬 모델을 실행합니다 ([Codex 설정](https://learn.chatgpt.com/docs/config-file/config-advanced)).

- <img src="../images/logos/openai.png" width="20" height="20" alt=""> **Codex CLI + 무료 API**
  - `~/.codex/config.toml`에 제공업체를 추가합니다 ([Codex 설정](https://learn.chatgpt.com/docs/config-file/config-advanced)):
    - `[model_providers.groq]`
    - `name = "Groq"`
    - `base_url = "https://api.groq.com/openai/v1"`
    - `env_key = "GROQ_API_KEY"`
  - 그다음 `~/.codex/groq.config.toml`에 `model_provider = "groq"`와 `model = "openai/gpt-oss-120b"`를 넣고 `codex --profile groq`를 실행합니다.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **GitHub Copilot** (VS Code)
  - 내 키 가져오기: 명령 팔레트 > **Chat: Manage Language Models** > **Add Models**를 선택한 뒤 제공업체나 **Custom Endpoint**(예: OpenRouter의 엔드포인트)를 고릅니다.
  - 로컬 모델을 쓰려면 Ollama 확장을 설치하세요 (**Install Model Providers**).
    - 내장 Ollama 제공업체는 지원 종료(deprecated) 상태입니다 ([VS Code 문서](https://code.visualstudio.com/docs/agent-customization/model-providers)).
  - **GitHub Copilot CLI**는 내 컴퓨터에서 Ollama가 제공하는 모델을 자동으로 찾아 모델 선택기에 표시합니다. 별도 설정 파일이 필요 없습니다 ([Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)). BYOK(직접 키 가져오기)는 Copilot 구독 없이도 작동하지만 ([BYOK 문서](https://docs.github.com/en/copilot/concepts/models/bring-your-own-key)), 인증이 필요한 제공업체는 여전히 자체 API 키가 있어야 합니다.
  - (로컬 Ollama뿐 아니라) 무료 API 제공업체를 쓰려면 `~/.copilot/providers.json`에 추가하세요 ([Copilot CLI 문서](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-llm-models)):
    - `{"providers":[{"name":"my-provider","type":"openai","baseUrl":"https://api.groq.com/openai/v1","apiKey":"YOUR-API-KEY"}],"models":[{"id":"openai/gpt-oss-120b","provider":"my-provider"}]}` (Groq 예시: [기본 URL](https://console.groq.com/docs/openai), [모델 ID](https://console.groq.com/docs/models))
    - 그다음 `copilot --model my-provider/openai/gpt-oss-120b`를 실행하거나 `/model`로 전환하세요.

- <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **내가 구독 중인 서비스와 함께 쓰는 OpenCode**
  - GitHub Copilot이나 내가 비용을 내는 다른 제공업체를 연결하고, OpenCode의 무료 모델(Free로 표시, Big Pickle도 무료)도 같은 `/models` 목록에 남겨 두세요.
  - `opencode.json`의 `agents` 아래(또는 에이전트의 마크다운 프런트매터)에서 에이전트별로 모델을 지정해, 유료 모델은 리뷰를 하고 무료 모델은 일상 작업을 하게 할 수 있습니다.
  - ([에이전트](https://opencode.ai/docs/agents/), [Copilot](https://opencode.ai/docs/providers/), [무료 모델](https://opencode.ai/docs/console/models/))

- <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)**
  - 유료 또는 직접 키를 가져온 모델과 무료 모델이 하나의 선택 목록을 공유합니다.
  - 모델 선택기에서 **Auto Free**(`kilo-auto/free`)를 고르면 설정 없이 사용 가능한 최적의 무료 모델로 자동 라우팅됩니다 ([Kilo 무료로 쓰기](https://kilo.ai/docs/getting-started/using-kilo-for-free)).
    - ❌ Auto Free는 프롬프트와 출력을 기록해 서비스 개선에 사용하는 제공업체(NVIDIA의 무료 엔드포인트 포함)로 라우팅될 수 있습니다. 기밀 데이터는 보내지 마세요.
  - `~/.config/kilo/config.json`에서 `"small_model"`을 설정해 백그라운드 작업용 무료 모델을 지정하세요 ([Kilo 무료로 쓰기](https://kilo.ai/docs/getting-started/using-kilo-for-free)).

추가하는 무료 모델의 개인정보 보호 표시를 확인하세요. ❌ 모델로 작업을 보내면 그 작업이 학습에 사용할 수도 있는 제공업체로 전달됩니다.

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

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

[🏠 홈](../README.md) · [◀ 라우터로 쓰는 무료 모델](08-routers.md) · [내 컴퓨터에서 모델 실행하기 ▶](10-run-locally.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

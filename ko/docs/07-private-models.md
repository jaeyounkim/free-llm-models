[🏠 홈](../README.md) · [◀ 무료 모델 API](06-free-apis.md) · [라우터로 쓰는 무료 모델 ▶](08-routers.md)

# 🔐 비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음

제공업체 정책에서 프롬프트와 출력이 **학습에 사용되지 않는다**고 밝힌 모든 무료 클라우드 모델(✅)을, 제공업체별로 묶고 정확히 얼마나 무료인지와 함께 정리했습니다.

![제공업체별 학습 안 함(✅) 무료 모델 수](../images/private_models.png)

> 📑 **이 페이지에서:** [🧭 카드 읽는 법](#-카드-읽는-법) · [⚠️ ✅를 믿기 전에](#%EF%B8%8F-를-믿기-전에) · [📋 학습 안 하는 모든 모델](#-학습-안-하는-모든-모델)

## 🧭 카드 읽는 법

- 🎁 **무료 사용량:** 제공업체가 밝힌 대로의 분당 또는 일일 요청·토큰 수
  - "공개 안 됨"은 제공업체가 숫자를 제시하지 않았다는 뜻입니다
- 🔄 **초기화:** 무료 사용량이 다시 채워지는 시점
- 📏 **컨텍스트:** 요청 하나가 담을 수 있는 텍스트 양
- 📎 **출처:** 숫자의 출처가 된 제공업체 페이지

## ⚠️ ✅를 믿기 전에

- **✅는 "비공개"가 아닙니다.** 제공업체는 여전히 내 프롬프트를 받으며, 대부분 남용 점검을 위해 얼마간 보관합니다.
- **기밀 업무:** 대신 [로컬 모델](10-run-locally.md)을 사용하세요.
- **각 표시의 의미:** [🛡️ 개인정보 보호](16-privacy.md).

## 📋 학습 안 하는 모든 모델

- **순서:** ✅ 모델이 가장 많은 제공업체부터, 일회성 크레딧은 마지막.

**이 목록 (제공업체 12곳):**

- ✅ [OpenRouter](#-openrouter): 모델 9개
- ✅ [DuckDuckGo](#-duckduckgo): 모델 6개
- ✅ [OpenCode](#-opencode): 모델 6개
- ✅ [Groq](#-groq): 모델 3개
- ✅ [Z.ai](#-zai): 모델 3개
- ✅ [Cloudflare](#-cloudflare): 모델 2개
- ✅ [JetBrains](#-jetbrains--jetbrains-ai-ai-assistant-ai-free-tier): 모델 1개
- ✅ [JetBrains](#-jetbrains--junie-coding-agent-in-jetbrains-ides-via-air-junie-cli-githubgitlab): 모델 1개
- ✅ [Microsoft](#-microsoft): 모델 1개
- ✅ [Cerebras](#-cerebras): 모델 3개 (일회성 크레딧)
- ✅ [Scaleway](#-scaleway): 모델 2개 (일회성 크레딧)
- ✅ [Alibaba Cloud](#-alibaba-cloud): 모델 1개 (일회성 크레딧)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/)

<sub>[OpenRouter 무료 모델 (:free 접미사)](https://openrouter.ai/models?max_price=0) · 학습 안 하는 모델 9개</sub>

- **[ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 90,000 토큰.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: ScaleDown은 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 100,000 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free)**
  - 🎁 무료 아님: 무료(:free) 버전이 OpenRouter 카탈로그에서 사라졌습니다. 유료 id인 meta/muse-ember-1.1만 남아 있습니다.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: 두 서빙 제공업체인 Google Vertex와 Meta 모두 학습 안 함)
  - 🔄 초기화: 해당 없음
  - 📏 컨텍스트: 해당 없음 (무료 버전 없음)
  - 📎 [출처](https://openrouter.ai/api/v1/models)
- **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 235,929 토큰.
  - 🛡️ 학습 안 함 (Recursive Flint의 별칭; OpenRouter 제공업체 표: Recursive는 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 262,144 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 235,929 토큰.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: Recursive는 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 262,144 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 900,000 토큰.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: ScaleDown은 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 1,000,000 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 943,718 토큰.
  - 🛡️ 학습 안 함 (별칭; 현재 GLM 5.3 무료 엔드포인트는 Decart가 서빙하며, OpenRouter는 이를 학습 안 함으로 표시)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 1,048,576 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 943,718 토큰.
  - 🛡️ 학습 안 함 (제공업체는 Decart뿐; OpenRouter 제공업체 표: 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 1,048,576 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 32,768 토큰.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: Google AI Studio는 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 262,144 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)
- **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**
  - 🎁 계정당 공유 한도 하나, 모든 무료 모델이 공유: 분당 20회, 일일 50회 요청 (크레딧 10개 이상 구매 시 일일 1,000회). 최대 출력 32,768 토큰.
  - 🛡️ 학습 안 함 (OpenRouter 제공업체 표: Google AI Studio는 학습 안 함)
  - 🔄 초기화: 일일 카운트는 UTC 00:00에 초기화; 분당 한도도 별도 적용
  - 📏 컨텍스트: 262,144 토큰
  - 📎 [출처 1](https://openrouter.ai/api/v1/models) · [출처 2](https://openrouter.ai/docs/api_reference/limits)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/)

<sub>[Duck.ai (duck.ai)](https://duck.ai/) · 학습 안 하는 모델 6개</sub>

- 🎁 **공유 무료 한도:** Duck.ai 전체에 적용되는 일일 사용 한도 하나로 무료 (모델별 한도는 없음); 메시지 수는 공개되지 않음. Plus 구독자는 더 높은 한도를 받고, Pro는 Plus 한도의 2배를 받음.
  - 🔄 초기화: 매일; 페이지에는 구독자 일일 한도 기준으로 UTC 자정이라고 명시 (구독자 주간 한도는 일요일 UTC 자정에 초기화)
  - 📎 [출처](https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits)
- **[GPT-6 Luna](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[GPT-5.4 mini](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Claude Haiku 5.5](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Mistral Small 4](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[gpt-oss-120b](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
- **[Gemma 4 31B](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/)

<sub>[OpenCode Console](https://opencode.ai/console) · 학습 안 하는 모델 6개</sub>

- **[DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 OpenCode에서 한시적으로 무료. 공개된 요청·토큰 한도 없음.
  - 📎 [출처](https://opencode.ai/docs/console/models/)
- **[MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 팀이 피드백을 수집하는 동안 OpenCode에서 한시적으로 무료. 공개된 요청·토큰 한도 없음.
  - 🛡️ 학습 안 함 (데이터 미보관(zero retention), 학습 안 함 기본값의 예외 목록에 없음)
  - 📎 [출처](https://opencode.ai/docs/console/models/)
- **[Hy4 flash Free](https://opencode.ai/docs/console/models/)**
  - 🎁 OpenCode에서 한시적으로 무료. 공개된 요청·토큰 한도 없음.
  - 📎 [출처](https://opencode.ai/docs/console/models/)
- **[SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 OpenCode에서 한시적으로 무료이며, 자체 일일 요청 한도가 있음. 일일 요청 수는 공개되지 않음.
  - 🔄 초기화: 매일 (초기화 시각은 공개되지 않음)
  - 📎 [출처](https://opencode.ai/docs/console/models/)
- **[Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 특정 지역에서만 OpenCode에서 한시적으로 무료. 공개된 요청·토큰 한도 없음.
  - 🛡️ 학습 안 함 (학습에 사용되지 않는다고 명시됨)
  - 📎 [출처](https://opencode.ai/docs/console/models/)
- **[Jev 1.13 Free](https://opencode.ai/docs/console/models/)**
  - 🎁 OpenCode에서 한시적으로 무료. Jev는 의사결정 모델로, 채팅 텍스트가 아니라 입력한 질문에 값과 확률로 답합니다. 공개된 요청·토큰 한도 없음.
  - 🛡️ 학습 안 함 (예외로 명시되어 있지 않아 학습 안 함 기본값이 적용됨)
  - 📎 [출처](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/)

<sub>[GroqCloud API](https://console.groq.com/docs/overview) · 학습 안 하는 모델 3개</sub>

- 🎁 **무료 사용량 (모델별):** 분당 10회, 일일 100회 요청, 분당 8,000 토큰, 일일 200,000 토큰. 한도는 조직 단위이며, 캐시된 토큰은 포함되지 않음.
- **[openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits)**
  - 🔄 초기화: 분당 및 일일 (초기화 방식은 공개되지 않음)
  - 📏 컨텍스트: 131,072 토큰 (최대 출력 65,536)
  - 📎 [출처 1](https://console.groq.com/docs/rate-limits) · [출처 2](https://console.groq.com/docs/models)
- **[openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits)**
  - 🔄 초기화: 분당 및 일일 (초기화 방식은 공개되지 않음)
  - 📏 컨텍스트: 131,072 토큰 (최대 출력 65,536)
  - 📎 [출처 1](https://console.groq.com/docs/rate-limits) · [출처 2](https://console.groq.com/docs/models)
- **[qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)**
  - 🔄 초기화: 분당 및 일일 (초기화 방식은 공개되지 않음)
  - 📏 컨텍스트: 131,072 토큰 (최대 출력 16,384)
  - 📎 [출처 1](https://console.groq.com/docs/rate-limits) · [출처 2](https://console.groq.com/docs/models)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api)

<sub>[Z.ai API platform](https://z.ai/model-api) · 학습 안 하는 모델 3개</sub>

- 🛡️ **개인정보 보호:** ✅ 학습 안 함 (남용 방지, 안전, 직접 제출한 피드백 목적 외에는 API 콘텐츠를 학습에 사용하지 않음)
- 🎁 **무료 사용량 (모델별):** 무료: 입력·출력 토큰 모두 $0 (크레딧이 아니라 상시 가격). 요청 한도는 로그인한 콘솔에서만 표시되며 공개되지 않음.
- **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**
  - 🔄 초기화: 해당 없음 (상시 무료 가격)
  - 📏 컨텍스트: 200K 토큰 (최대 출력 128K)
  - 📎 [출처 1](https://docs.z.ai/guides/overview/pricing) · [출처 2](https://docs.z.ai/guides/llm/glm-4.7)
- **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**
  - 🔄 초기화: 해당 없음 (상시 무료 가격)
  - 📏 컨텍스트: 128K 토큰 (Z.ai의 GLM-4.5 페이지에 GLM-4.5 시리즈 기준으로 명시)
  - 📎 [출처 1](https://docs.z.ai/guides/overview/pricing) · [출처 2](https://docs.z.ai/guides/llm/glm-4.5)
- **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**
  - 🔄 초기화: 해당 없음 (상시 무료 가격)
  - 📏 컨텍스트: 128K 토큰
  - 📎 [출처 1](https://docs.z.ai/guides/overview/pricing) · [출처 2](https://docs.z.ai/guides/vlm/glm-4.6v)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/)

<sub>[Workers AI (카탈로그 전체 공유, 하루 무료 Neurons 10,000개)](https://developers.cloudflare.com/workers-ai/platform/pricing/) · 학습 안 하는 모델 2개</sub>

- 🎁 **공유 무료 한도:** 하루 무료 Neurons 10,000개를 모든 Workers AI 모델이 공유
  - 🔄 초기화: 매일 UTC 00:00
- **[GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 M 토큰당 31,818/68,182 Neurons 기준으로 환산하면 하루 약 입력 314,288 또는 출력 146,666 토큰. 분당 300회 요청.
  - 📏 컨텍스트: 128,000 토큰
  - 📎 [출처 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [출처 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [출처 3](https://developers.cloudflare.com/workers-ai/models/gpt-oss-120b/)
- **[Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)**
  - 🎁 M 토큰당 4,119/34,868 Neurons 기준으로 환산하면 하루 약 입력 2,427,774 또는 출력 286,796 토큰. 분당 300회 요청.
  - 📏 컨텍스트: -fast 버전은 공개 안 됨 (형제 페이지인 llama-3.1-8b-instruct-fp8에는 32,000 토큰이라고 되어 있음)
  - 📎 [출처 1](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [출처 2](https://developers.cloudflare.com/workers-ai/platform/limits/) · [출처 3](https://developers.cloudflare.com/workers-ai/models/llama-3.1-8b-instruct-fp8/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

<sub>[JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · 학습 안 하는 모델 1개</sub>

- 🛡️ **개인정보 보호:** ✅ 학습 안 함 (허용했을 때만 해당하며, 비상업용 IDE 라이선스는 기본으로 상세 데이터 공유가 켜져 있고 옵트아웃이 가능함)
- **[JetBrains AI 클라우드 모델 (AI Free용으로 별도 이름 없음)](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)**
  - 🎁 30일마다 AI 크레딧 3개 (크레딧 1개 = $1). 크레딧 하나로 요청이나 토큰을 얼마나 쓸 수 있는지는 공개되지 않음.
  - 🔄 초기화: 30일마다
  - 📎 [출처](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/) · [Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/)

<sub>[Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/) · 학습 안 하는 모델 1개</sub>

- 🛡️ **개인정보 보호:** ✅ 학습 안 함 (허용했을 때만 해당하며, 비상업용 IDE 라이선스는 기본으로 상세 데이터 공유가 켜져 있고 옵트아웃이 가능함)
- **[Junie Lite](https://junie.jetbrains.com/)**
  - 🎁 모든 JetBrains 계정에서 카드 없이 무료. 공개된 토큰·요청·크레딧 한도 없음. 혜택은 12/31/26까지 유효하며, 약관과 모델은 바뀔 수 있음.
  - 📎 [출처](https://junie.jetbrains.com/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/)

<sub>[Microsoft Copilot (무료, 독립 앱)](https://copilot.com/) · 학습 안 하는 모델 1개</sub>

- 🛡️ **개인정보 보호:** ✅ 학습 안 함 (8/18/26부터 업데이트된 Copilot 앱: 프롬프트, 응답, 파일이 파운데이션 모델 학습에 사용되지 않음)
- **[Microsoft가 선정한 모델 (이름 비공개)](https://www.microsoft.com/en-us/copilot/pricing/individuals)**
  - 🎁 가용 용량과 한도에 따라 제공되는 제한된 무료 버전. 한도에 도달하면 업그레이드하거나 나중에 다시 오세요. 공개된 메시지·토큰 수치 없음.
  - 📎 [출처](https://www.microsoft.com/en-us/copilot/pricing/individuals)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai)

<sub>[Cerebras Inference (Free Trial 티어)](https://www.cerebras.ai/inference) (일회성 크레딧) · 학습 안 하는 모델 3개</sub>

- **[GPT OSS 120B](https://www.cerebras.ai/pricing)**
  - 🎁 일회성 $5 크레딧 (카드 필요, 지급 후 30일 만료). 분당 5회 요청, 하루 1,000,000 토큰. M 토큰당 $0.35/$0.75 기준으로 환산하면 $5로 약 입력 14,285,714 또는 출력 6,666,667 토큰.
  - 🔄 초기화: 크레딧은 지급 후 30일 만료; 요청 한도는 계속 채워짐
  - 📏 컨텍스트: 무료 체험은 65K 토큰 (유료는 131K)
  - 📎 [출처 1](https://inference-docs.cerebras.ai/support/rate-limits) · [출처 2](https://www.cerebras.ai/pricing) · [출처 3](https://inference-docs.cerebras.ai/models/overview)
- **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**
  - 🎁 일회성 $5 크레딧 (카드 필요, 지급 후 30일 만료). 분당 300회 요청, 시간·일일 토큰 상한 없음. M 토큰당 $0.99/$1.49 기준으로 환산하면 $5로 약 입력 5,050,505 또는 출력 3,355,705 토큰.
  - 🔄 초기화: 크레딧은 지급 후 30일 만료; 요청 한도는 계속 채워짐
  - 📏 컨텍스트: 무료 체험은 64K 토큰 (유료는 128K)
  - 📎 [출처 1](https://inference-docs.cerebras.ai/support/rate-limits) · [출처 2](https://www.cerebras.ai/pricing) · [출처 3](https://inference-docs.cerebras.ai/models/overview)
- **[Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)**
  - 🎁 일회성 $5 크레딧 (카드 필요, 지급 후 30일 만료). 분당 15회 요청, 하루 1,000,000 토큰. M 토큰당 $0.19/$1.50 기준으로 환산하면 $5로 약 입력 26,315,789 또는 출력 3,333,333 토큰.
  - 🔄 초기화: 크레딧은 지급 후 30일 만료; 요청 한도는 계속 채워짐. Cerebras 프리뷰는 1/13/27까지
  - 📏 컨텍스트: 무료 체험은 64K 토큰 (유료는 262K)
  - 📎 [출처 1](https://inference-docs.cerebras.ai/support/rate-limits) · [출처 2](https://www.cerebras.ai/pricing) · [출처 3](https://inference-docs.cerebras.ai/models/overview)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/)

<sub>Scaleway Generative APIs (serverless) (일회성 크레딧) · 학습 안 하는 모델 2개</sub>

- 🎁 **공유 무료 한도:** 처음 1,000,000 토큰은 일회성 무료이며, 모든 모델이 공유. 결제 수단 등록 필요.
  - 🔄 초기화: 일회성; 공개된 만료일 없음
  - 📎 [출처 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [출처 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [출처 3](https://www.scaleway.com/en/docs/generative-apis/reference-content/supported-models/) · [출처 4](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/)
- **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**
  - 🎁 이 모델의 분당 한도는 공개되지 않음.
  - 📏 컨텍스트: 프리뷰 기간 256K 토큰 (최대 출력 24K)
- **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**
  - 🎁 이 모델의 분당 한도는 공개되지 않음.
  - 📏 컨텍스트: 프리뷰 기간 256K 토큰 (최대 출력 32K)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/)

<sub>[Alibaba Cloud Model Studio (싱가포르 리전)](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio) (일회성 크레딧) · 학습 안 하는 모델 1개</sub>

- **다양함 (새로 출시된 Qwen, GLM 모델)**
  - 🎁 신규 싱가포르 리전 계정은 모델별로 90일간 무료 토큰 1,000,000개를 받으며, 모델 간 공유되지 않음. qwen4-max, qwen3.8-max, qwen3.8-flash, qwen3.6-flash, qwen3.5-flash, qwen-flash, qwen-mt-plus/flash/lite, glm-5.3 포함.
  - 🔄 초기화: 모델별 일회성; 계정 활성화, 모델 출시, 쿼터 승인 중 가장 늦은 시점부터 90일간 유효; 미사용 쿼터는 만료됨
  - 📏 컨텍스트: 모델마다 다름 (단일 수치 없음)
  - 📎 [출처 1](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [출처 2](https://www.alibabacloud.com/help/en/model-studio/model-pricing) · [출처 3](https://www.alibabacloud.com/help/en/model-studio/rate-limit)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://openrouter.ai/>
2. <https://openrouter.ai/models?max_price=0>
3. <https://openrouter.ai/scaledown/toolcall-fast:free>
4. <https://openrouter.ai/api/v1/models>
5. <https://openrouter.ai/docs/api_reference/limits>
6. <https://openrouter.ai/meta/muse-ember-1.1:free>
7. <https://openrouter.ai/~recursive/flint-latest:free>
8. <https://openrouter.ai/recursive/flint-v1.1:free>
9. <https://openrouter.ai/scaledown/toolcall:free>
10. <https://openrouter.ai/~z-ai/glm-latest:free>
11. <https://openrouter.ai/z-ai/glm-5.3:free>
12. <https://openrouter.ai/google/gemma-4-26b-a4b-it:free>
13. <https://openrouter.ai/google/gemma-4-31b-it:free>
14. <https://duckduckgo.com/>
15. <https://duck.ai/>
16. <https://duckduckgo.com/duckduckgo-help-pages/duckai/usage-limits>
17. <https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models>
18. <https://opencode.ai/>
19. <https://opencode.ai/console>
20. <https://opencode.ai/docs/console/models/>
21. <https://groq.com/>
22. <https://console.groq.com/docs/overview>
23. <https://console.groq.com/docs/rate-limits>
24. <https://console.groq.com/docs/models>
25. <https://z.ai/model-api>
26. <https://huggingface.co/zai-org/GLM-4.7-Flash>
27. <https://docs.z.ai/guides/overview/pricing>
28. <https://docs.z.ai/guides/llm/glm-4.7>
29. <https://docs.z.ai/guides/llm/glm-4.5>
30. <https://huggingface.co/zai-org/GLM-4.6V-Flash>
31. <https://docs.z.ai/guides/vlm/glm-4.6v>
32. <https://www.cloudflare.com/>
33. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
34. <https://developers.cloudflare.com/workers-ai/platform/limits/>
35. <https://developers.cloudflare.com/workers-ai/models/gpt-oss-120b/>
36. <https://developers.cloudflare.com/workers-ai/models/llama-3.1-8b-instruct-fp8/>
37. <https://www.jetbrains.com/>
38. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
39. <https://junie.jetbrains.com/>
40. <https://www.microsoft.com/>
41. <https://copilot.com/>
42. <https://www.microsoft.com/en-us/copilot/pricing/individuals>
43. <https://www.cerebras.ai>
44. <https://www.cerebras.ai/inference>
45. <https://www.cerebras.ai/pricing>
46. <https://inference-docs.cerebras.ai/support/rate-limits>
47. <https://inference-docs.cerebras.ai/models/overview>
48. <https://www.scaleway.com/>
49. <https://www.scaleway.com/en/docs/generative-apis/faq/>
50. <https://www.scaleway.com/en/pricing/model-as-a-service/>
51. <https://www.scaleway.com/en/docs/generative-apis/reference-content/supported-models/>
52. <https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/>
53. <https://huggingface.co/zai-org/GLM-5.3>
54. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017>
55. <https://www.alibabacloud.com/>
56. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
57. <https://www.alibabacloud.com/help/en/model-studio/new-free-quota>
58. <https://www.alibabacloud.com/help/en/model-studio/model-pricing>
59. <https://www.alibabacloud.com/help/en/model-studio/rate-limit>

---

[🏠 홈](../README.md) · [◀ 무료 모델 API](06-free-apis.md) · [라우터로 쓰는 무료 모델 ▶](08-routers.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

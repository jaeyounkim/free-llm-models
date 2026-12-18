[🏠 홈](../README.md) · [◀ AMD, NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](15-qwen4-on-pcs.md) · [개인정보 보호 설정: 학습 끄기 ▶](17-privacy-settings.md)

# 🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?

이 목록의 모든 서비스는 **무료** 티어에 대한 제공업체 자체의 공개 정책을 기준으로 표시 하나를 받습니다. 무료 티어와 유료 티어는 종종 다릅니다.

![개인정보 보호 표시와 각 표시를 가진 서비스 수](../images/privacy_marks.png)

> 📑 **이 페이지에서:** [🏷️ 표시 설명](#%EF%B8%8F-표시-설명) · [🧭 내 프롬프트가 가는 곳](#-내-프롬프트가-가는-곳) · [⚠️ 표시가 보장하지 않는 것](#%EF%B8%8F-표시가-보장하지-않는-것) · [📜 제공업체별 무료 티어 정책](#-제공업체별-무료-티어-정책) · [👉 다음](#-다음)

## 🏷️ 표시 설명

- 🔒 **내 컴퓨터에서 실행**
  - 어디로도 전송되지 않습니다
- ✅ **학습 안 함**
  - 정책상 무료 티어의 프롬프트와 출력은 학습에 사용되지 않습니다
- 🟡 **옵트아웃(끌 수 있음)**
  - 끄지 않으면 학습에 사용됩니다: [끄는 방법](17-privacy-settings.md)
- ❌ **학습에 사용**
  - 무료 티어 데이터가 학습에 사용될 수 있고, 일반적인 옵트아웃이 없습니다
- ❔ **명시 안 됨**
  - 정책에 명시되어 있지 않으므로 "사용될 수 있다"고 간주하세요
- ➖ **해당 없음**
  - 도구 자체는 아무것도 전송하지 않으며, 선택한 제공업체가 결정합니다

![무료 티어가 내 데이터로 학습하나요? 서비스 유형별 집계](../images/privacy_by_type.png)

## 🧭 내 프롬프트가 가는 곳

![내 프롬프트가 가는 곳: 로컬, 학습 안 하는 클라우드, 학습하는 클라우드](../images/where_prompt_goes.png)

```mermaid
flowchart LR
  Y(["내 프롬프트"]) --> L{"내 컴퓨터에서<br/>실행되나요?"}
  L -->|예| S["🔒 내 컴퓨터에만 남음"]
  L -->|아니오| C["제공업체 서버로 전송됨"]
  C --> T{"무료 티어 정책"}
  T --> A["✅ 학습에 사용 안 함<br/>(남용 점검을 위해 보관될 수는 있음)"]
  T --> B["🟡 옵트아웃하지 않으면 사용됨"]
  T --> X["❌ 학습에 사용될 수 있음"]
```

## ⚠️ 표시가 보장하지 않는 것

- **설계상 비공개인 것은 로컬 모델뿐입니다.**
  - ✅ 표시를 받은 클라우드 서비스도 내 프롬프트를 전송받습니다.
- **정책은 계약이 아닙니다.**
  - 무료 티어에는 데이터 처리 계약(DPA)이 거의 따라오지 않고, 정책은 바뀔 수 있습니다.
  - 대부분 남용 점검을 위해 데이터를 얼마간 보관합니다.
- **라우터는 정책 두 개가 겹칩니다.**
  - 라우터 자체의 정책과
  - 모델을 실제로 실행하는 업스트림 제공업체의 정책입니다.
- **업무 데이터:** 먼저 회사 규정을 따르세요.
  - 기밀 자료는 [로컬 모델](10-run-locally.md)이나 데이터 미보관(zero-retention) 계약을 맺은 유료 플랜을 사용하세요.

## 📜 제공업체별 무료 티어 정책

- **순서:** 개인정보 보호 수준이 높은 순. 모델별로 표시가 다른 제공업체는 표시마다 한 번씩 나옵니다.

- ✅ <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> **[Alibaba Cloud](https://www.alibabacloud.com/)** [Alibaba Cloud Model Studio (싱가포르 리전)](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://www.alibabacloud.com/help/en/model-studio/privacy-notice))
- ✅ <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> **[Cerebras](https://www.cerebras.ai)** [Cerebras Inference (Free Trial 티어)](https://www.cerebras.ai/inference): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://www.cerebras.ai/privacy-policy))
- ✅ <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare](https://www.cloudflare.com/)** [Workers AI (카탈로그 전체 공유, 하루 무료 Neurons 10,000개)](https://developers.cloudflare.com/workers-ai/platform/pricing/): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://developers.cloudflare.com/workers-ai/platform/data-usage/))
- ✅ <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[DuckDuckGo](https://duckduckgo.com/)** [Duck.ai (duck.ai)](https://duck.ai/): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy))
- ✅ <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://groq.com/)** [GroqCloud API](https://console.groq.com/docs/overview): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://console.groq.com/docs/legal/services-agreement))
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [JetBrains AI (AI Assistant), AI Free 티어](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - 허용했을 때만 해당하며, 비상업용 IDE 라이선스는 기본으로 상세 데이터 공유가 켜져 있고 옵트아웃이 가능합니다
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [Junie (Air, Junie CLI, GitHub/GitLab을 통한 JetBrains IDE 내 코딩 에이전트)](https://junie.jetbrains.com/): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - 허용했을 때만 해당하며, 비상업용 IDE 라이선스는 기본으로 상세 데이터 공유가 켜져 있고 옵트아웃이 가능합니다
- ✅ <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> **[Microsoft](https://www.microsoft.com/)** [Microsoft Copilot (무료, 독립 앱)](https://copilot.com/): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history))
  - 8/18/26부터 업데이트된 Copilot 앱: 프롬프트, 응답, 파일이 파운데이션 모델 학습에 사용되지 않음
- ✅ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://opencode.ai/docs/console/models/))
  - 모델: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4 flash Free, SubQ Savant 1.4 Free, Muse Ember 1.1 Free, Jev 1.13 Free
- ✅ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 무료 모델 (:free 접미사)](https://openrouter.ai/models?max_price=0): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://openrouter.ai/docs/features/privacy-and-logging))
  - 모델: ScaleDown: Toolcall Fast (free), Meta: Muse Ember 1.1 (free), Recursive: Flint Latest (free), Recursive: Flint 1.1 (free), ScaleDown: Toolcall (free), Z.ai: GLM Latest (free) 외 3개
- ✅ <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> **[Scaleway](https://www.scaleway.com/)** Scaleway Generative APIs (서버리스): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/))
- ✅ <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai API platform](https://z.ai/model-api): 정책상 무료 티어 데이터는 학습에 쓰이지 않음 ([정책](https://docs.z.ai/legal-agreement/privacy-policy))
  - 남용 방지, 안전, 직접 제출한 피드백 목적 외에는 API 콘텐츠를 학습에 사용하지 않음
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[Amazon Kiro](https://kiro.dev/)** [Kiro](https://kiro.dev/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://kiro.dev/docs/privacy-and-security/data-protection/))
- 🟡 <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **[Anthropic](https://www.anthropic.com/)** [Claude Free](https://claude.com/pricing): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data))
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[AWS](https://aws.amazon.com/)** [Amazon Q Developer](https://aws.amazon.com/q/developer/pricing/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/service-improvement.html))
- 🟡 <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> **[DeepSeek](https://www.deepseek.com/)** DeepSeek Chat (chat.deepseek.com): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html))
  - 거주 지역에 따라 privacy@deepseek.com으로 이메일을 보내 학습을 거부할 권리가 명시되어 있으나, 셀프서비스 토글은 명시되어 있지 않음
- 🟡 <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub](https://github.com/)** [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/))
  - 옵트아웃 가능
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Gemini 앱 Free](https://gemini.google.com/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://support.google.com/gemini/answer/13594961))
  - Gemini 기록(History) 설정이 채팅 내용의 학습 사용 여부를 제어하며, 임시 채팅은 학습에 사용되지 않고, 사람이 검토한 채팅은 최대 3년간 보관됨
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Google Antigravity (IDE/CLI)](https://antigravity.google/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://antigravity.google/terms))
  - 설정을 바꾸지 않으면 상호작용이 Google 제품과 ML 개선에 사용됨
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe (Free 플랜, chat.mistral.ai에서 채팅)](https://mistral.ai/pricing/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://mistral.ai/pricing))
- 🟡 <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> **[Moonshot AI](https://www.moonshot.ai/)** [Kimi (kimi.com 채팅)](https://www.kimi.com/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://www.kimi.com/en/help/others/data-usage))
  - 셀프서비스 토글이 아니라 지원 요청을 통해 처리됨
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [ChatGPT Free](https://openai.com/chatgpt/pricing): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://help.openai.com/en/articles/7730893-data-controls-faq))
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [Codex](https://openai.com/codex): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/))
- 🟡 <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 무료 모델 (:free 접미사)](https://openrouter.ai/models?max_price=0): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://openrouter.ai/docs/guides/privacy/provider-logging))
  - 모델: Free Models Router
  - NVIDIA, Liquid 등 일부 후보 무료 엔드포인트는 프롬프트를 기록하거나 학습에 사용하며, OpenRouter의 무료 모델 학습 옵트아웃은 학습하는 제공업체를 제외함
- 🟡 <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> **Perplexity** Perplexity Free (Standard): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity))
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Build (과거 Cursor)](https://cursor.com): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://spacexsi.com/legal/faq))
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Free](https://grok.com/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://spacexsi.com/legal/faq))
  - EU/UK 외 지역에서는 비로그인 사용 불가
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway 무료 티어 (월 $5 크레딧, 가격이 0인 모델)](https://vercel.com/docs/ai-gateway/pricing): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - 모델: Arrow 2.5, Flint v1.1, Toolcall, Glyph Cluster, SubQ Savant 1.4, SubQ Snap 1.3
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway 무료 티어 (유료 카탈로그 모델, 월 $5 크레딧)](https://vercel.com/docs/ai-gateway/pricing): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
- 🟡 <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai Chat (chat.z.ai)](https://chat.z.ai/): 옵트아웃하지 않으면 학습에 쓰임 ([정책](https://docs.z.ai/legal-agreement/privacy-policy))
- ➖ <img src="../images/logos/aider.png" width="20" height="20" alt=""> **[Aider](https://aider.chat)** [Aider CLI](https://aider.chat): 해당 없음 ([정책](https://aider.chat/docs/llms.html))
  - Aider는 사용자가 설정한 제공업체에만 프롬프트를 보내며, 그 제공업체의 정책이 적용됨
- ❔ <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> **[SiliconFlow](https://www.siliconflow.com/)** [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction): 공개 정책에 명시 안 됨 ([정책](https://docs.siliconflow.com/en/legals/privacy-policy))
  - 공개된 국제 개인정보 처리방침에는 SiliconFlow가 상호작용 데이터를 보관할 의무가 없다고 되어 있지만, 학습 관련 언급은 없음
- ❌ <img src="../images/logos/qwen.png" width="20" height="20" alt=""> **[Alibaba Qwen](https://qwen.ai/)** [Qwen Chat (chat.qwen.ai)](https://chat.qwen.ai/): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://qwen.ai/privacypolicy))
  - 비식별화된 콘텐츠와 피드백에 한하며, 동의 철회 외에 정책에 명시된 별도의 옵트아웃 수단은 없음
- ❌ <img src="../images/logos/cohere.png" width="20" height="20" alt=""> **[Cohere](https://cohere.com/)** [Cohere API (Trial 키)](https://docs.cohere.com/docs/rate-limits): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://cohere.com/privacy))
- ❌ <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** [Gemini Developer API](https://ai.google.dev/gemini-api/docs): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://ai.google.dev/gemini-api/terms))
- ❌ <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)** [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유, 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [정책 2](https://kilo.ai/docs/gateway/models-and-providers))
  - Auto Free는 프롬프트와 출력을 기록하고 서비스 개선에 사용하는 제공업체로 라우팅될 수 있음
- ❌ <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** [Meta AI (meta.ai / Messenger / Instagram / WhatsApp)](https://ai.meta.com/meta-ai/): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://www.meta.com/help/artificial-intelligence/943942350800511/))
  - Meta는 AI와의 상호작용을 Meta의 AI 개선에 사용함
- ❌ <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA](https://www.nvidia.com/)** [NVIDIA API Catalog / NIM 추론 엔드포인트](https://build.nvidia.com/): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/))
  - 체험판 입력과 출력이 NVIDIA 제품(AI 모델 포함) 개선을 위해 기록됨
- ❌ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://opencode.ai/docs/console/models/))
  - 모델: Big Pickle, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free
  - Tidepool Alpha, Iceman, Flint 1.1과 NVIDIA Nemotron 무료 엔드포인트
- ❌ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter 무료 모델 (:free 접미사)](https://openrouter.ai/models?max_price=0): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://openrouter.ai/docs/features/privacy-and-logging))
  - 모델: LiquidAI: LFM3-1.7B (free), NVIDIA: Nemotron 3.5 Super VL (free), NVIDIA: Nemotron 3.5 Lightning (free), NVIDIA: Nemotron 3 Ultra (free), NVIDIA: Nemotron 3 Nano Omni (free)
  - 모델 페이지: 프롬프트와 출력이 Liquid 모델 학습을 위해 보관되고 사용될 수 있음
  - 모델 페이지에 따르면 무료 엔드포인트 사용 내역이 NVIDIA 제품과 서비스 개선을 위해 기록됨
- ❌ <img src="../images/logos/poe.png" width="20" height="20" alt=""> **[Poe](https://poe.com/explore)** [Poe.com (무료 티어)](https://poe.com/explore): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://poe.com/pages/privacy-center))
  - 반쯤 음영 처리된 방패가 붙은 서드파티 개발자 봇은 학습에 사용될 수 있고, 완전히 음영 처리된 방패가 붙은 공식 봇은 사용되지 않음
- ❌ **[Requesty](https://www.requesty.ai/)** [Requesty 무료 플랜](https://www.requesty.ai/pricing): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://www.requesty.ai/privacy))
- ❌ <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway 무료 티어 (월 $5 크레딧, 가격이 0인 모델)](https://vercel.com/docs/ai-gateway/pricing): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - 모델: Nemotron 3.5 Lightning Free, Beam 1.0 Contributor
  - 카탈로그: 제공업체가 모델 개선을 위해 프롬프트와 응답을 보관할 수 있으며, No Training 표시를 받은 제공업체는 없음
  - 컨트리뷰터 약관: Reflection은 프롬프트와 출력을 모델 개선에 사용할 수 있음
- ❌ <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> **[Windsurf (Cognition)](https://cognition.ai)** [Windsurf / Devin](https://devin.ai/desktop): 무료 티어 데이터가 학습에 쓰일 수 있음 ([정책](https://docs.devin.ai/admin/security))
  - 유료 플랜에서만 옵트아웃 가능

## 👉 다음

- 🔧 가능하면 학습을 끄세요: [개인정보 보호 설정](17-privacy-settings.md)
- 🔐 학습하지 않는 모델을 고르세요: [비공개 무료 모델](07-private-models.md)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://www.alibabacloud.com/>
2. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
3. <https://www.alibabacloud.com/help/en/model-studio/privacy-notice>
4. <https://www.cerebras.ai>
5. <https://www.cerebras.ai/inference>
6. <https://www.cerebras.ai/privacy-policy>
7. <https://www.cloudflare.com/>
8. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
9. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
10. <https://duckduckgo.com/>
11. <https://duck.ai/>
12. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
13. <https://groq.com/>
14. <https://console.groq.com/docs/overview>
15. <https://console.groq.com/docs/legal/services-agreement>
16. <https://www.jetbrains.com/>
17. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
18. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
19. <https://junie.jetbrains.com/>
20. <https://www.microsoft.com/>
21. <https://copilot.com/>
22. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history>
23. <https://opencode.ai/>
24. <https://opencode.ai/console>
25. <https://opencode.ai/docs/console/models/>
26. <https://openrouter.ai/>
27. <https://openrouter.ai/models?max_price=0>
28. <https://openrouter.ai/docs/features/privacy-and-logging>
29. <https://www.scaleway.com/>
30. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
31. <https://z.ai/model-api>
32. <https://docs.z.ai/legal-agreement/privacy-policy>
33. <https://kiro.dev/>
34. <https://kiro.dev/docs/privacy-and-security/data-protection/>
35. <https://www.anthropic.com/>
36. <https://claude.com/pricing>
37. <https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data>
38. <https://aws.amazon.com/>
39. <https://aws.amazon.com/q/developer/pricing/>
40. <https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/service-improvement.html>
41. <https://www.deepseek.com/>
42. <https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html>
43. <https://github.com/>
44. <https://docs.github.com/en/copilot/get-started/plans>
45. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
46. <https://www.google.com/>
47. <https://gemini.google.com/>
48. <https://support.google.com/gemini/answer/13594961>
49. <https://antigravity.google/>
50. <https://antigravity.google/terms>
51. <https://mistral.ai/>
52. <https://mistral.ai/pricing/>
53. <https://mistral.ai/pricing>
54. <https://www.moonshot.ai/>
55. <https://www.kimi.com/>
56. <https://www.kimi.com/en/help/others/data-usage>
57. <https://openai.com>
58. <https://openai.com/chatgpt/pricing>
59. <https://help.openai.com/en/articles/7730893-data-controls-faq>
60. <https://openai.com/codex>
61. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
62. <https://openrouter.ai/docs/guides/privacy/provider-logging>
63. <https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity>
64. <https://spacexsi.com>
65. <https://cursor.com>
66. <https://spacexsi.com/legal/faq>
67. <https://grok.com/>
68. <https://vercel.com/>
69. <https://vercel.com/docs/ai-gateway/pricing>
70. <https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training>
71. <https://chat.z.ai/>
72. <https://aider.chat>
73. <https://aider.chat/docs/llms.html>
74. <https://www.siliconflow.com/>
75. <https://docs.siliconflow.com/en/userguide/introduction>
76. <https://docs.siliconflow.com/en/legals/privacy-policy>
77. <https://qwen.ai/>
78. <https://chat.qwen.ai/>
79. <https://qwen.ai/privacypolicy>
80. <https://cohere.com/>
81. <https://docs.cohere.com/docs/rate-limits>
82. <https://cohere.com/privacy>
83. <https://aistudio.google.com/>
84. <https://ai.google.dev/gemini-api/docs>
85. <https://ai.google.dev/gemini-api/terms>
86. <https://kilo.ai/>
87. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
88. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
89. <https://kilo.ai/docs/gateway/models-and-providers>
90. <https://ai.meta.com/>
91. <https://ai.meta.com/meta-ai/>
92. <https://www.meta.com/help/artificial-intelligence/943942350800511/>
93. <https://www.nvidia.com/>
94. <https://build.nvidia.com/>
95. <https://www.nvidia.com/en-us/about-nvidia/privacy-policy/>
96. <https://poe.com/explore>
97. <https://poe.com/pages/privacy-center>
98. <https://www.requesty.ai/>
99. <https://www.requesty.ai/pricing>
100. <https://www.requesty.ai/privacy>
101. <https://cognition.ai>
102. <https://devin.ai/desktop>
103. <https://docs.devin.ai/admin/security>

---

[🏠 홈](../README.md) · [◀ AMD, NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](15-qwen4-on-pcs.md) · [개인정보 보호 설정: 학습 끄기 ▶](17-privacy-settings.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

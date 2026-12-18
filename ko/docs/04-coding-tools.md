[🏠 홈](../README.md) · [◀ 무료 채팅 앱](03-chat-apps.md) · [OpenCode 무료 모델 ▶](05-opencode.md)

# 🧑‍💻 무료 코딩 에이전트(coding agent)와 IDE

오늘 무료로 쓸 수 있는 코딩 어시스턴트: 터미널 에이전트, IDE 확장, 완전한 AI 에디터입니다. 각 항목은 얼마나 무료인지, 개인정보 보호 표시, 출처인 공식 페이지를 보여줍니다.

![한눈에 보는 무료 코딩 도구: 도구별 개인정보 보호와 무료 사용량](../images/coding_tools.png)

> 📑 **이 페이지에서:** [🏁 빠른 선택](#-빠른-선택) · [⚙️ 주요 도구 설치하기](#%EF%B8%8F-주요-도구-설치하기) · [📋 모든 무료 코딩 도구](#-모든-무료-코딩-도구)

## 🏁 빠른 선택

- 🖥️ **가입 없는 터미널 에이전트**
  - **[OpenCode](05-opencode.md)**: 한정된 기간 동안 무료 모델
- 🧩 **VS Code 안에서 무료 도움**
  - **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡: 월 2,000회 완성(completion)
- 🧠 **JetBrains IDE 안에서 무료 도움**
  - **[Junie Lite](https://junie.jetbrains.com/)** ✅: 12/31/26까지 무료
- 🚀 **에이전트 IDE에서 쓰는 가장 강력한 무료 모델**
  - **[Google Antigravity](https://antigravity.google/pricing)** 🟡: 개인(Individual) 플랜 $0, 에이전트 할당량 매주 초기화

## ⚙️ 주요 도구 설치하기

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google Antigravity](https://antigravity.google/docs)**
  1. [antigravity.google](https://antigravity.google/download)에서 macOS, Windows, Linux용을 내려받으세요.
     - CLI만: `curl -fsSL https://antigravity.google/cli/install.sh | bash`
  2. 개인 Google 계정으로 로그인하세요.
- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[VS Code의 GitHub Copilot Free](https://code.visualstudio.com/docs/setup/copilot)**
  1. VS Code에서 제목 표시줄의 **Sign In**을 선택하거나, 상태 표시줄의 Copilot 아이콘을 누르세요.
  2. GitHub로 로그인하세요.
     - 유료 플랜이 없으면 자동으로 Copilot Free가 적용됩니다.
- **[Amazon Kiro](https://kiro.dev/docs/getting-started/installation/)**
  1. [kiro.dev](https://kiro.dev/)에서 Kiro를 내려받아 설치하세요.
  2. Google, GitHub, AWS Builder ID 중 하나로 로그인하세요.
     - Free 플랜은 월 50 크레딧(credits)을 줍니다.
- **[Kilo Code](https://kilo.ai/docs/getting-started/using-kilo-for-free)**
  1. VS Code 확장에서 "Kilo Code"를 검색해 **Install Pre-Release Version**을 선택하세요.
     - CLI: `npm install -g @kilocode/cli`
  2. **Auto Free**를 고르거나, 모델 목록에서 "free"를 검색하세요.
     - ❌ Auto Free는 프롬프트를 기록하는 제공업체로 연결될 수 있습니다.

## 📋 모든 무료 코딩 도구

- **순서:** 개인정보 보호 수준이 높은 순.
- **표시:** ✅ 학습 안 함, 🟡 옵트아웃(opt-out, 끌 수 있음), ❌ 학습에 사용, ❔ 명시 안 됨
  - ➖ 도구 자체는 아무것도 보내지 않음: 내가 선택한 제공업체가 결정함([자세히](16-privacy.md))

**이 목록 (12개):**

- ✅ [OpenCode Console](#-opencode-console-): OpenCode 제공
- ✅ [Junie](#-junie-): JetBrains 제공
- ✅ [JetBrains AI (AI Assistant), AI Free 티어](#-jetbrains-ai-ai-assistant-ai-free-티어-): JetBrains 제공
- 🟡 [GitHub Copilot Free](#-github-copilot-free-): GitHub 제공
- 🟡 [Google Antigravity](#-google-antigravity-): Google 제공
- 🟡 [Amazon Q Developer](#-amazon-q-developer-): AWS 제공
- 🟡 [Kiro](#-kiro-): Amazon Kiro 제공
- 🟡 [Grok Build](#-grok-build-): SpaceX SI(xAI) 제공
- 🟡 [Codex](#-codex-): OpenAI 제공
- ➖ [Aider CLI](#-aider-cli-): Aider 제공
- ❌ [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](#-kilo-code-vs-codejetbrainscli-kilo-gateway-경유-auto-free-): Kilo Code 제공
- ❌ [Windsurf / Devin](#-windsurf--devin-): Windsurf(Cognition) 제공

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode Console](https://opencode.ai/console) ✅❌

<sub>제공: [OpenCode](https://opencode.ai/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다(공개된 요청 한도 없음)
  - 모델마다 한도가 다름: [무료 조건](https://opencode.ai/docs/console/models/) 참고
- 🛡️ **개인정보 보호:** 모델마다 다름
  - ✅ 정책상 무료 티어(free tier) 데이터는 학습에 쓰이지 않음: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4 flash Free, SubQ Savant 1.4 Free, Muse Ember 1.1 Free 외 1개
  - ❌ 무료 티어 데이터가 학습에 쓰일 수 있음: Big Pickle, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free 외 1개
- 🤖 **모델 (12개):** [Big Pickle](https://opencode.ai/docs/console/models/), [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/), [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/), [Hy4 flash Free](https://opencode.ai/docs/console/models/), [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/), [Tidepool Alpha Free](https://opencode.ai/docs/console/models/), [Iceman Free](https://opencode.ai/docs/console/models/), [Flint 1.1 Free](https://opencode.ai/docs/console/models/) 외 4개
- 🧾 **필요한 것:** 없음(OpenCode 전용, 무료 티어 채팅 모델은 다른 클라이언트에서 쓸 수 없음)
- 📎 **출처:** [무료 조건](https://opencode.ai/docs/console/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [Junie](https://junie.jetbrains.com/) ✅

<sub>제공: [JetBrains](https://www.jetbrains.com/) · Air, Junie CLI, GitHub/GitLab을 통해 JetBrains IDE에서 쓰는 코딩 에이전트</sub>

- 🎁 **무료:** Junie Lite는 모든 JetBrains 계정에서 무료 모델이며, 카드가 필요 없습니다
  - JetBrains는 이 혜택이 12/31/26까지 유효하며 조건과 모델이 바뀔 수 있다고 밝힙니다.
  - 다른 모델은 내 키나 유료 AI 크레딧이 필요합니다.
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
- 🤖 **모델 (1개):** [Junie Lite](https://junie.jetbrains.com/)
- 🧾 **필요한 것:** 계정(JetBrains 계정), 카드 불필요
- 📎 **출처:** [무료 조건](https://junie.jetbrains.com/) · [개인정보 처리방침](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains AI (AI Assistant), AI Free 티어](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) ✅

<sub>제공: [JetBrains](https://www.jetbrains.com/)</sub>

- 🎁 **무료:** AI Free 라이선스 티어: 무료, 클라우드 모델을 쓰는 AI 기능에 30일마다 AI 크레딧 3개(AI 크레딧 1개 = $1 USD).
  - IDE 2025.1 이상 필요. Android Studio, IntelliJ IDEA/PyCharm Community, License Server 경유, 또는 서비스 불가 지역에서는 제공되지 않음.
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
- 🤖 **모델 (1개):** [JetBrains AI 클라우드 모델(AI Free용 모델명은 밝히지 않음)](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html)
- 🧾 **필요한 것:** 계정(JetBrains 계정)과 지원되는 JetBrains IDE 2025.1 이상
- 📎 **출처:** [무료 조건](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html) · [개인정보 처리방침](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans) 🟡

<sub>제공: [GitHub](https://github.com/)</sub>

- 🎁 **무료:** 월 2,000회 인라인 코드 완성에, Chat과 에이전트용 GitHub AI 크레딧 일정량이 더해집니다. 자동 모델 선택만 가능하며, Free에서는 수동 모델 선택기가 없습니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 보관 기간 명시 안 됨. 데이터는 GitHub/Microsoft 계열사와 공유될 수 있으나 제3자 AI 제공업체와는 공유되지 않음
- 🤖 **모델 (1개):** [자동 모델 선택 풀(GitHub은 Free 사용자가 모델을 고르게 하지 않음)](https://docs.github.com/en/copilot/get-started/plans)
- 🧾 **필요한 것:** 계정(GitHub 계정, 조직이나 엔터프라이즈를 통한 Copilot 접근이 없는 개인만 해당)
- 📎 **출처:** [무료 조건](https://docs.github.com/en/copilot/get-started/plans) · [개인정보 처리방침](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google Antigravity](https://antigravity.google/) 🟡

<sub>제공: [Google](https://www.google.com/) · IDE/CLI</sub>

- 🎁 **무료:** 무료(개인 Google 계정, Google AI Pro나 Ultra 아님): 매주 초기화되는 상당한 할당량, 주간 요청 한도(rate limit), Gemini 4 Hydrogen 이용, 무제한 Tab 완성, 예약 작업과 CLI 등 모든 제품 기능.
  - 한도는 주로 가용 용량에 따라 달라짐.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 삭제를 요청할 때까지 보관됨. 일부 제3자 모델(예: Anthropic Fable 5, 5.1)은 제공업체의 30일 안전 보관 정책이 별도로 적용됨
- 🤖 **모델 (1개):** [Gemini 4 Hydrogen(모든 플랜의 핵심 에이전트 모델), 유료 티어는 Gemini 4 Neon/Carbon](https://antigravity.google/docs/plans)
- 🧾 **필요한 것:** 계정(개인 Google 계정)
- 📎 **출처:** [무료 조건](https://antigravity.google/docs/plans) · [개인정보 처리방침](https://antigravity.google/terms)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Q Developer](https://aws.amazon.com/q/developer/pricing/) 🟡

<sub>제공: [AWS](https://aws.amazon.com/)</sub>

- 🎁 **무료:** 영구 무료 티어(Perpetual Free Tier): IDE/CLI에서 월 50회 에이전트형 요청(Q&A 채팅, 에이전트형 코딩), Java/.NET 업그레이드 변환용으로 월 1,000줄 코드.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
- 🤖 **모델 (1개):** [최신 Claude 모델(가격 페이지 기준으로만 명시, 정확한 모델 ID는 없음)](https://aws.amazon.com/q/developer/pricing/)
- 🧾 **필요한 것:** 계정(AWS Builder ID 또는 IAM 사용자, IDE의 Free Tier 한도는 Builder ID 사용자에게만 적용됨)
- 📎 **출처:** [무료 조건](https://aws.amazon.com/q/developer/pricing/) · [개인정보 처리방침](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/service-improvement.html)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Kiro](https://kiro.dev/) 🟡

<sub>제공: [Amazon Kiro](https://kiro.dev/)</sub>

- 🎁 **무료:** Kiro Free: 월 $0, 월 50 크레딧, 오픈 웨이트(open weights) 모델과 Claude Sonnet 4.5 이용(한도 있음). Kiro Enterprise나 AWS GovCloud(US) 리전에서는 이용 불가.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: Free Tier 입력은 옵트아웃을 했더라도 오남용 탐지를 위해 최대 60일 보관될 수 있음;
- 🤖 **모델 (1개):** [오픈 웨이트 모델과 Claude Sonnet 4.5](https://kiro.dev/pricing/)
- 🧾 **필요한 것:** 계정
- 📎 **출처:** [무료 조건](https://kiro.dev/pricing/) · [개인정보 처리방침](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [Grok Build](https://cursor.com) 🟡

<sub>제공: [SpaceX SI(xAI)](https://spacexsi.com) · 이전 이름 Cursor</sub>

- 🎁 **무료:** Free 플랜: 월 $0, 제한된 AI 사용량, 제한된 Chat 요청, 제한된 Grok Build 에이전트 요청.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
  - 데이터 보관: 비식별화되거나 가명 처리되어 계정과 분리되지 않는 한, 삭제된 대화와 Private Chat은 30일 안에 제거됨. 단 안전, 보안, 법적 사유로는 보관될 수 있음;
- 🤖 **모델 (1개):** [Grok(무료 티어의 정확한 모델 버전은 명시 안 됨)](https://docs.grok.com/build/agents-window/models-and-pricing)
- 🧾 **필요한 것:** 계정, Free에서 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://grok.com/pricing) · [개인정보 처리방침](https://spacexsi.com/legal/faq)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [Codex](https://openai.com/codex) 🟡

<sub>제공: [OpenAI](https://openai.com)</sub>

- 🎁 **무료:** ChatGPT Free(월 $0)에는 제한된 Codex가 포함됩니다: Codex 데스크톱 앱에서 Standard 속도의 GPT-6 Luna, 순차 배포 대상.
  - 웹, CLI, IDE 확장, iOS 이용은 Plus(월 $20)부터 시작합니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
- 🤖 **모델 (1개):** [GPT-6 Luna](https://learn.chatgpt.com/docs/pricing)
- 🧾 **필요한 것:** 계정(무료 ChatGPT 계정), Codex 데스크톱 앱
- 📎 **출처:** [무료 조건](https://learn.chatgpt.com/docs/pricing) · [개인정보 처리방침](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/)

### <img src="../images/logos/aider.png" width="20" height="20" alt=""> [Aider CLI](https://aider.chat) ➖

<sub>제공: [Aider](https://aider.chat)</sub>

- 🎁 **무료:** Aider는 OpenRouter의 무료 모델을 문서화합니다("OpenRouter offers free access to many models, with limitations on daily usage"(OpenRouter는 많은 모델에 무료 접근을 제공하며, 일일 사용량에 제한이 있음)); 같은 페이지는 여전히 Google의 Gemini 2.5 Pro Exp를 Free models 아래에 aider와 아주 잘 맞는 모델로 올려두고 있습니다.
- 🛡️ **개인정보 보호:** ➖ 해당 없음
  - 데이터 보관: 내가 설정한 제공업체가 정함
- 🤖 **모델 (1개):** [OpenRouter 무료 모델(다양함)](https://aider.chat/docs/llms.html)
- 🧾 **필요한 것:** API 키(선택한 제공업체의 무료 API 키)
- 📎 **출처:** [무료 조건](https://aider.chat/docs/llms.html)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>제공: [Kilo Code](https://kilo.ai/)</sub>

- 🎁 **무료:** 월 $0, 호스팅 크레딧 불필요. 'Auto Free'는 가능한 경우 Kilo Gateway를 통해 요청을 무료 모델로 보내며, BYOK와 로컬(Ollama) 옵션도 함께 제공됩니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
- 🤖 **모델 (1개):** [Auto Free(Kilo Gateway의 무료 모델 풀에서 선택, 순환함)](https://kilo.ai/pricing)
- 🧾 **필요한 것:** 없음(익명 사용 가능, IP당 시간당 200회), 무료 kilo.ai 계정을 만들면 이 한도가 사라짐
- 📎 **출처:** [무료 조건](https://kilo.ai/pricing) · [개인정보 처리방침 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [개인정보 처리방침 2](https://kilo.ai/docs/gateway/models-and-providers)

### <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> [Windsurf / Devin](https://devin.ai/desktop) ❌

<sub>제공: [Windsurf(Cognition)](https://cognition.ai)</sub>

- 🎁 **무료:** Free 플랜: $0, 에이전트와 코딩할 수 있는 적은 할당량, 제한된 모델 이용, 무제한 인라인 편집, 무제한 Tab 완성, Slow 속도의 Free SWE 모델.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: Devin을 거쳐 처리된 데이터는 고객 관계가 지속되는 동안 보관됨;
- 🤖 **모델 (1개):** [Free SWE 모델(Free에서는 Slow), 그 외에는 제한된 모델 이용](https://devin.ai/pricing)
- 🧾 **필요한 것:** 계정, 카드 필요 여부는 명시 안 됨
- 📎 **출처:** [무료 조건](https://devin.ai/pricing) · [개인정보 처리방침](https://docs.devin.ai/admin/security)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://docs.github.com/en/copilot/get-started/plans>
2. <https://junie.jetbrains.com/>
3. <https://antigravity.google/pricing>
4. <https://antigravity.google/docs>
5. <https://antigravity.google/download>
6. <https://code.visualstudio.com/docs/setup/copilot>
7. <https://kiro.dev/docs/getting-started/installation/>
8. <https://kiro.dev/>
9. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
10. <https://opencode.ai/console>
11. <https://opencode.ai/>
12. <https://opencode.ai/docs/console/models/>
13. <https://www.jetbrains.com/>
14. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
15. <https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html>
16. <https://github.com/>
17. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
18. <https://antigravity.google/>
19. <https://www.google.com/>
20. <https://antigravity.google/docs/plans>
21. <https://antigravity.google/terms>
22. <https://aws.amazon.com/q/developer/pricing/>
23. <https://aws.amazon.com/>
24. <https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/service-improvement.html>
25. <https://kiro.dev/pricing/>
26. <https://kiro.dev/docs/privacy-and-security/data-protection/>
27. <https://cursor.com>
28. <https://spacexsi.com>
29. <https://docs.grok.com/build/agents-window/models-and-pricing>
30. <https://grok.com/pricing>
31. <https://spacexsi.com/legal/faq>
32. <https://openai.com/codex>
33. <https://openai.com>
34. <https://learn.chatgpt.com/docs/pricing>
35. <https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/>
36. <https://aider.chat>
37. <https://aider.chat/docs/llms.html>
38. <https://kilo.ai/>
39. <https://kilo.ai/pricing>
40. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
41. <https://kilo.ai/docs/gateway/models-and-providers>
42. <https://devin.ai/desktop>
43. <https://cognition.ai>
44. <https://devin.ai/pricing>
45. <https://docs.devin.ai/admin/security>

---

[🏠 홈](../README.md) · [◀ 무료 채팅 앱](03-chat-apps.md) · [OpenCode 무료 모델 ▶](05-opencode.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

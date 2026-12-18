[🏠 홈](../README.md) · [용어집: 이 페이지들에 나오는 단어를 쉬운 말로 ▶](02-glossary.md)

# 🚀 빠른 시작(Quick start): 5분 안에 무료 모델 사용하기

원하는 작업에 맞는 경로를 선택하세요. 각 경로는 2~4단계로 구성되며, 명령어는 공식 문서에서 그대로 가져왔습니다.

```mermaid
flowchart LR
  S(["무엇을 하고 싶으신가요?"]) --> A["💬 브라우저에서 채팅<br/>경로 1"]
  S --> B["🧑‍💻 터미널에서 코딩<br/>경로 2"]
  S --> C["🧩 VS Code에서 코딩<br/>경로 3"]
  S --> D["🔌 스크립트에서 API 호출<br/>경로 4"]
  S --> E["🔒 모든 걸 내 컴퓨터에만 유지<br/>경로 5"]
```

표시: 🔒 완전히 로컬(내 컴퓨터에서 실행) · ✅ 내 데이터로 학습 안 함 · 🟡 [옵트아웃](02-glossary.md#옵트아웃끌-수-있음)하지 않으면 학습에 사용 · ❌ 학습에 사용, 옵트아웃 불가. [표시의 의미](16-privacy.md).

![이 가이드 전체에서 사용되는 개인정보 보호 표시](../images/privacy_marks.png)

> 📑 **이 페이지에서:** [1. 브라우저에서 채팅, 설치 없음](#1-브라우저에서-채팅-설치-없음) · [2. OpenCode로 터미널에서 코딩, 계정 불필요](#2-opencode로-터미널에서-코딩-계정-불필요) · [3. VS Code에서 무료로 코딩](#3-vs-code에서-무료로-코딩) · [4. 스크립트에서 무료 API 호출](#4-스크립트에서-무료-api-호출) · [5. 내 컴퓨터에서 완전히 비공개로 모델 실행](#5-내-컴퓨터에서-완전히-비공개로-모델-실행) · [문제 해결(공식 문서 기준)](#문제-해결공식-문서-기준)

## 1. 브라우저에서 채팅, 설치 없음

**어떤 걸 선택해야 하나요?** 지금 바로 브라우저에 질문을 붙여넣고 싶고, 계정도 필요 없고 채팅 내용이 학습에 쓰이지 않길 원하는 분.

- <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[Duck.ai](https://duck.ai)** (duck.ai): ✅ 학습 안 함, 계정 불필요
  1. [duck.ai](https://duck.ai)로 가서 바로 입력을 시작하세요.
     - 가입도, 로그인도 필요 없습니다.
  2. 모델 전환 메뉴에서 모델을 선택하세요.
     - 선택지: GPT-6 Luna, GPT-5.4 mini, Claude Haiku 5.5, Mistral Small 4, gpt-oss-120b, Gemma 4 31B.
  3. 무료 사용에는 일일 한도가 있습니다.
     - 로컬에서도 채팅을 지우려면 앱 안의 Fire Button(브라우저 메인 기능이 아닌 Duck.ai 자체 기능)을 사용하세요.
  - **개인정보 보호:** 기본값으로 이미 꺼져 있습니다. DuckDuckGo의 도움말 페이지에 따르면 Duck.ai는 기본적으로 "does not record or store any of your chats"(채팅 내용을 기록하거나 저장하지 않습니다), 모델 제공업체들도 "never use your Duck.ai conversations to train their models"(Duck.ai 대화를 자사 모델 학습에 절대 사용하지 않습니다)에 동의했으므로 따로 끌 필요가 있는 스위치 자체가 없습니다.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Gemini 앱](https://gemini.google.com)** (gemini.google.com): 🟡 옵트아웃하지 않으면 학습에 사용, Google 계정 필요
  1. [gemini.google.com](https://gemini.google.com)으로 가서 Google 계정으로 로그인하세요.
  2. Auto 모드를 사용하세요.
     - 무료에는 수동 모델 선택 기능이 없습니다(Auto가 일부 요청은 Gemini 4 Hydrogen으로, 나머지는 더 가벼운 모델로 보냅니다).
  3. 학습을 [옵트아웃](02-glossary.md#옵트아웃끌-수-있음)하려면: Settings(설정) > Gemini History(제미니 기록) > History Off(기록 끄기)로 전환(또는 "Turn off and delete history"(끄고 기록 삭제)).
     - History를 꺼도 Google은 채팅을 약 2개월간, 사람이 검토한 채팅은 최대 3년까지 보관합니다.

## 2. OpenCode로 터미널에서 코딩, 계정 불필요

**어떤 걸 선택해야 하나요?** 터미널에서 코딩 에이전트(coding agent)를 쓰고 싶지만 아무것도 가입하고 싶지 않은 개발자. 단, 무료로 표시된 모델만 써야 합니다.

1. 설치: `curl -fsSL https://opencode.ai/v2/install | bash`
   - 다른 방법: `brew install anomalyco/tap/opencode-v2`, `npm install -g @opencode/cli`.
2. 프로젝트 폴더에서 `opencode`를 실행하세요.
   - 무료 모델은 계정이 필요 없습니다. 유료 제공업체도 쓰고 싶을 때만 `/connect`를 실행해 로그인하세요.
3. `/models`를 입력하고 "Free"로 표시된 모델을 선택하세요(대부분 이름 끝에 Free가 붙습니다).
   - ✅ 표시 모델을 우선 선택하세요. [OpenCode 페이지](05-opencode.md)에서 각 무료 모델이 주는 사용량과 데이터 보관 여부를 확인할 수 있습니다.

## 3. VS Code에서 무료로 코딩

**어떤 걸 선택해야 하나요?** 이미 VS Code를 쓰고 있고 Copilot의 무료 티어를 원하거나, 월 사용량이 더 넉넉한 카드 없는 대안을 찾는 분.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)**
  1. VS Code에서 제목 표시줄의 **Sign In**(로그인)을 선택하세요.
     - 또는 상태 표시줄의 Copilot 아이콘, 혹은 Accounts 메뉴 > "Sign in to use GitHub Copilot"(Copilot 사용을 위해 로그인)을 선택해도 됩니다.
  2. GitHub 계정으로 로그인하세요.
     - 유료 Copilot 플랜이 없으면 자동으로 Copilot Free에 등록됩니다.
  3. GitHub 공식 문서: Copilot Free는 "Limited to 2000 completions per month"(월 2000회 완성으로 제한)이며, 채팅용 AI 크레딧(credits)도 매달 일정량 제공됩니다.
  - **개인정보 보호** (🟡, 옵트아웃 가능): 4/24/26부터 Copilot Free 사용 내역은 [옵트아웃](02-glossary.md#옵트아웃끌-수-있음)하지 않으면 GitHub의 AI 모델 학습에 사용될 수 있습니다.
    - 옵트아웃하려면: 오른쪽 위 프로필 사진 클릭 > Copilot settings(Copilot 설정) > "Allow GitHub to use my data for AI model training"(GitHub가 내 데이터를 AI 모델 학습에 사용하도록 허용) 항목을 찾아 Disabled(사용 안 함)로 설정하세요.

- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **JetBrains Junie Lite** (모든 JetBrains IDE에서 작동)
  1. 설치: `curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - 또는 JetBrains IDE에서 Air를 열면 Junie가 이미 선택되어 있습니다.
  2. 카드 없이 사용 가능합니다.
     - Junie 공식 페이지: "Free with your JetBrains account. No card."(JetBrains 계정만 있으면 무료, 카드 불필요). 이 혜택은 12/31/26까지 유효하며, 약관과 모델은 바뀔 수 있습니다.
  3. 작업을 맡기면 코드를 읽고, 계획을 세우고, 변경하고, 테스트를 실행합니다.

## 4. 스크립트에서 무료 API 호출

**어떤 걸 선택해야 하나요?** 직접 스크립트나 앱을 만들면서 OpenAI 호환 [`base_url`(기본 URL)](02-glossary.md#기본-url) + [API 키](02-glossary.md#api-키)를 쓰고 싶은 개발자. 한 곳에서 여러 무료 모델을 쓰거나(OpenRouter), Google의 가장 강력한 무료 모델을 쓰고 싶다면(AI Studio, 내 데이터로 학습함) 선택하세요.

- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** (`:free` 모델, 표시는 모델마다 다름, 학습 여부가 신경 쓰이면 ✅ 모델 선택)
  1. `openrouter.ai/keys`에서 로그인하고 키를 생성하세요.
  2. OpenRouter의 인증 문서에 따라 Bearer 토큰으로 전송하세요("Send one credential per request in the Authorization header as `Bearer <credential>`"(요청마다 하나의 자격 증명을 Authorization 헤더에 `Bearer <credential>` 형식으로 보내세요)).
```bash
curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "google/gemma-4-31b-it:free", "messages": [{"role": "user", "content": "Hello"}]}'
```
  3. 기본값은 데이터 수집이 "allow"(허용)로 설정되어 있어서, 무료 모델이 학습할 수도 있는 제공업체를 거쳐 라우팅될 수 있습니다.
     - openrouter.ai/settings/privacy에서 끄거나, 개별 요청에 `"provider": {"data_collection": "deny"}`를 추가하세요.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** (Gemini API 무료 티어, [API 키 받는 방법](https://aistudio.google.com/docs/api-key)): ❌ 학습에 사용, 옵트아웃 불가
  1. `aistudio.google.com/apikey`에서 로그인하고 키를 생성하세요([방법](https://aistudio.google.com/docs/api-key)).
  2. Google의 OpenAI 호환 문서가 제시하는 정확한 호출 방법입니다.
```bash
curl "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $GEMINI_API_KEY" \
  -d '{"model": "gemini-4-hydrogen", "messages": [{"role": "user", "content": "Explain to me how AI works"}]}'
```
  3. 무료 티어에는 옵트아웃 스위치가 없습니다. 보내는 내용은 모두 학습에 쓰일 수 있다고 생각하세요.

## 5. 내 컴퓨터에서 완전히 비공개로 모델 실행

**어떤 걸 선택해야 하나요?** 기밀 데이터를 다루거나, 계정도 인터넷 의존도 [요청 한도](02-glossary.md#요청-한도rate-limit)도 없는 모델을 원하는 분. 대신 어느 정도 성능 있는 컴퓨터가 필요합니다.

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** 🔒
  1. 설치하세요.
     - macOS와 Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows (PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. 작은 모델을 실행하세요: `ollama run gpt-oss:20b`.
  3. Ollama의 gpt-oss 모델 페이지가 제시하는 RAM 기준입니다.
     - 20B 모델은 "as little as 16GB memory"(최소 16GB 메모리)면 됩니다.
     - 더 큰 120B 모델은 80GB GPU 1개가 필요합니다.
     - 크기를 고르기 전에 내 컴퓨터의 메모리를 확인하세요.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **[LM Studio](https://lmstudio.ai/download)** 🔒
  1. [lmstudio.ai/download](https://lmstudio.ai/download)에서 LM Studio를 다운로드하세요.
  2. Discover 탭을 열고(LM Studio 공식 문서 기준 Mac은 ⌘+2, Windows/Linux는 Ctrl+2), Gemma나 Qwen 같은 작은 모델을 검색하세요.
  3. 4비트 [양자화](02-glossary.md#양자화quantization)된 다운로드를 선택하고("Choose a 4-bit option or higher if your machine is capable enough for running it"(컴퓨터 성능이 충분하면 4비트 이상 옵션을 선택하세요)) 불러오세요.
     - LM Studio 문서는 이 단계에 대한 구체적인 RAM 수치를 공개하지 않습니다. 위의 Ollama gpt-oss-20b 16GB 수치를 비슷한 크기의 모델에 대한 대략적인 참고치로 삼으세요.

## 문제 해결(공식 문서 기준)

- **Duck.ai: 채팅을 시작하자마자 차단됨**
  - DuckDuckGo 도움말 페이지: 특히 VPN이나 모바일 데이터 네트워크에서 "due to the way we anonymously enforce usage limits"(익명으로 사용 한도를 적용하는 방식 때문에) 발생할 수 있습니다.
  - VPN 위치를 바꾸거나 모바일 데이터에서 WiFi로 전환해 보세요. 무료 사용에는 일일 한도가 있습니다.
- **OpenRouter: 429 / 요청 한도 초과**
  - OpenRouter의 요청 한도 문서에 따르면 무료 모델은 계정당 분당 20회, 일일 50회로 제한됩니다.
  - 크레딧을 $10 구매하면 일일 1,000회로 늘어납니다.
- **Groq: 요청 한도 오류**
  - Groq의 요청 한도 문서: 각 무료 모델은 조직 단위로 제한되며, 예를 들어 gpt-oss-120b는 분당 10회, 일일 100회입니다.
  - 분당 또는 일일 한도가 초기화될 때까지 기다리세요.
- **GitHub Copilot Free: "completions limit reached"(완성 한도 도달)**
  - GitHub 공식 플랜 페이지: Copilot Free는 "Limited to 2000 completions per month"(월 2000회 완성으로 제한)입니다.
  - 다음 달에 초기화되거나 업그레이드가 필요합니다.
- **OpenCode / OpenRouter: 무료 모델이 사라짐**
  - OpenCode의 Console 모델 문서에 따르면 각 무료 모델은 "for a limited time"(한정된 기간 동안) 무료입니다.
  - `/models`(OpenCode)를 다시 실행하거나 현재 무료 모델 목록(OpenRouter)을 다시 확인하세요.

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://duck.ai>
2. <https://gemini.google.com>
3. <https://docs.github.com/en/copilot/get-started/plans>
4. <https://openrouter.ai/>
5. <https://aistudio.google.com/>
6. <https://aistudio.google.com/docs/api-key>
7. <https://lmstudio.ai/download>

---

[🏠 홈](../README.md) · [용어집: 이 페이지들에 나오는 단어를 쉬운 말로 ▶](02-glossary.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

[🏠 홈](../README.md) · [◀ 빠른 시작: 5분 안에 무료 모델 사용하기](01-quick-start.md) · [무료 채팅 앱 ▶](03-chat-apps.md)

# 📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로

AI 도구가 처음이신가요? 각 용어마다 한 줄 설명, 무료 모델에서 왜 중요한지, 출처가 된 공식 페이지를 담았습니다.

> 📑 **이 페이지에서:** [🗺️ 용어들이 어떻게 연결되는지](#%EF%B8%8F-용어들이-어떻게-연결되는지) · [🔑 코드에서 모델 쓰기](#-코드에서-모델-쓰기) · [📏 얼마나 받을 수 있는지](#-얼마나-받을-수-있는지) · [🔒 모델을 직접 실행하기](#-모델을-직접-실행하기) · [🛡️ 개인정보 보호](#%EF%B8%8F-개인정보-보호)

## 🗺️ 용어들이 어떻게 연결되는지

```mermaid
flowchart TD
    subgraph S1["코드에서 모델 쓰기"]
        AK["API 키"] -->|"요청을 인증하는 대상"| BU["기본 URL"]
    end
    subgraph S2["얼마나 받을 수 있는지"]
        RL["요청 한도"] -->|"세는 단위"| TK["토큰"]
        CW["컨텍스트 창"] -->|"이것으로 구성됨"| TK
    end
    subgraph S3["모델을 직접 실행하기"]
        OW["오픈 웨이트"] -->|"이걸로 줄일 수 있음"| QZ["양자화"]
        OW -->|"이런 파일 형식으로 내 컴퓨터에서 실행"| GG["GGUF"]
    end
    subgraph S4["개인정보 보호"]
        RT["라우터"] -->|"여러 모델을 하나의 서비스, 하나의 키로"| AK
        OO["옵트아웃"]
    end
```

## 🔑 코드에서 모델 쓰기

### API 키

- **무엇인가요:** 내 스크립트가 제공업체의 모델을 쓸 수 있게 해주는 비밀번호입니다.
- **왜 중요한가요:** 대부분의 무료 티어는 가입하면 무료 키를 하나 줍니다.
  - 코드에 직접 넣지 말고 환경 변수로 저장하세요. 예를 들어 `export GROQ_API_KEY=...`처럼, [Groq의 빠른 시작 가이드](https://console.groq.com/docs/quickstart)가 권장하는 방식입니다.
- **쓰이는 곳:** [🔌 무료 모델 API](06-free-apis.md)

### 기본 URL

- **무엇인가요:** 내 도구가 요청을 보내는 웹 주소입니다.
- **왜 중요한가요:** 많은 도구가 OpenAI 방식 형식을 따르는 어떤 제공업체와도 작동합니다. 기본 URL과 키만 바꾸면 됩니다.
  - [OpenRouter의 빠른 시작 가이드](https://openrouter.ai/docs/quickstart) 예시: `base_url="https://openrouter.ai/api/v1"`
- **쓰이는 곳:** [⚙️ 기본 URL](06-free-apis.md#%EF%B8%8F-기본-url)

## 📏 얼마나 받을 수 있는지

### 토큰

- **무엇인가요:** 모델이 읽고 쓰는 작은 글 조각입니다.
  - 토큰은 글자 하나, 단어의 일부, 단어 전체, 또는 문장 부호가 될 수 있습니다 ([OpenAI 고객센터](https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens)).
  - 토큰 수는 단어 수와 다릅니다.
- **왜 중요한가요:** 많은 무료 한도가 분당 또는 일일 토큰 수로 정해집니다.

### 컨텍스트 창(context window)

- **무엇인가요:** 모델이 답할 때 볼 수 있는 모든 텍스트입니다. 답변 자체도 포함됩니다.
  - [Anthropic 문서](https://platform.claude.com/docs/en/build-with-claude/context-windows)는 이를 모델의 "working memory"(작업 기억)라고 부릅니다.
- **왜 중요한가요:** 창이 클수록 더 많은 코드나 더 긴 문서를 한 번의 요청에 담을 수 있습니다.

### 요청 한도(rate limit)

- **무엇인가요:** 정해진 시간 안에 API를 호출할 수 있는 횟수의 상한입니다.
- **일반적인 단위**, [Groq가 정리한 목록](https://console.groq.com/docs/rate-limits) 기준:
  - RPM: 분당 요청(requests per minute)
  - RPD: 일일 요청(requests per day)
  - TPM: 분당 토큰(tokens per minute)
  - TPD: 일일 토큰(tokens per day)
- **왜 중요한가요:** 대부분의 무료 티어가 "얼마나 무료인지"를 이렇게 표현합니다.
  - 모든 한도 보기: [🔐 비공개 무료 모델](07-private-models.md)

## 🔒 모델을 직접 실행하기

### 오픈 웨이트(open weights)

- **무엇인가요:** 누구나 내려받아 자기 컴퓨터에서 실행할 수 있는 파일을 가진 모델입니다.
  - 많은 모델이 [Hugging Face Model Hub](https://huggingface.co/docs/hub/en/models-the-hub)에 공유되어 있으며, 모델을 올리고 찾고 나누는 곳입니다.
- **왜 중요한가요:** 직접 실행하면 어디로도 전송되지 않습니다 (🔒).
- **쓰이는 곳:** [🔒 내 컴퓨터에서 모델 실행하기](10-run-locally.md)

### 양자화(quantization)

- **무엇인가요:** 모델의 수치를 더 적은 비트로 저장해서 메모리를 덜 쓰게 하는 방법입니다.
- **예시** ([Hugging Face 문서](https://huggingface.co/docs/transformers/main/en/quantization/overview)): 8B 모델은 대략
  - 16비트(bf16)에서 가중치만 16GB,
  - 8비트에서 8GB,
  - 4비트에서 4~5GB가 필요합니다.
- **트레이드오프:** 비트 수가 적을수록 정확도가 조금 떨어집니다.

### GGUF

- **무엇인가요:** 빠르게 불러오고 저장할 수 있도록 만든 모델 파일 형식으로, 효율적인 실행을 위해 설계되었습니다 ([Hugging Face 문서](https://huggingface.co/docs/hub/en/gguf)).
- **왜 중요한가요:** llama.cpp, Ollama, LM Studio처럼 모델을 내 컴퓨터에서 실행하는 인기 도구들이 이 형식을 씁니다.

## 🛡️ 개인정보 보호

### 라우터

- **무엇인가요:** 하나의 서비스와 하나의 키로 여러 제공업체의 여러 모델에 접근하는 것입니다.
  - 예시: [OpenRouter](https://openrouter.ai/docs/quickstart), "unified API for hundreds of AI models"(수백 개 AI 모델을 위한 통합 API)입니다.
- **왜 중요한가요:** 개인정보 보호 정책 두 개가 적용됩니다. 라우터의 정책과 제공업체의 정책입니다.
- **쓰이는 곳:** [🔀 라우터로 쓰는 무료 모델](08-routers.md)

### 옵트아웃(끌 수 있음)

- **무엇인가요:** 내 대화가 학습에 쓰이지 않도록 끄는 설정입니다.
  - 예시: [Gemini 앱 개인정보 보호 허브](https://support.google.com/gemini/answer/13594961)의 기록(History) 설정입니다.
- **왜 중요한가요:** 🟡 서비스는 내가 끄기 전까지 내 데이터로 학습합니다.
- **끄는 방법:** [🔧 개인정보 보호 설정](17-privacy-settings.md)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://console.groq.com/docs/quickstart>
2. <https://openrouter.ai/docs/quickstart>
3. <https://help.openai.com/en/articles/4936856-understanding-and-counting-tokens>
4. <https://platform.claude.com/docs/en/build-with-claude/context-windows>
5. <https://console.groq.com/docs/rate-limits>
6. <https://huggingface.co/docs/hub/en/models-the-hub>
7. <https://huggingface.co/docs/transformers/main/en/quantization/overview>
8. <https://huggingface.co/docs/hub/en/gguf>
9. <https://support.google.com/gemini/answer/13594961>

---

[🏠 홈](../README.md) · [◀ 빠른 시작: 5분 안에 무료 모델 사용하기](01-quick-start.md) · [무료 채팅 앱 ▶](03-chat-apps.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

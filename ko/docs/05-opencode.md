[🏠 홈](../README.md) · [◀ 무료 코딩 에이전트와 IDE](04-coding-tools.md) · [무료 모델 API ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 무료 모델

[OpenCode](https://opencode.ai/docs/)는 터미널용 코딩 에이전트(coding agent)입니다. 한정된 기간 동안 번갈아 바뀌는 모델 세트를 무료로 제공합니다. 이 페이지는 모델마다 두 가지 질문에 답합니다. **얼마나 쓸 수 있는가**, 그리고 **내 코드를 보관하거나 학습에 쓰는가**.

![OpenCode 무료 모델: 얼마나 무료인지와 내 데이터가 어떻게 되는지](../images/opencode_models.png)

> 📑 **이 페이지에서:** [⏱️ 얼마나 무료인가](#%EF%B8%8F-얼마나-무료인가) · [🔐 어떤 모델이 내 데이터를 보호하는가](#-어떤-모델이-내-데이터를-보호하는가) · [📋 모든 무료 모델](#-모든-무료-모델) · [▶️ 3단계로 시작하기](#%EF%B8%8F-3단계로-시작하기)

## ⏱️ 얼마나 무료인가

- **공개된 숫자가 없습니다.**
  - [OpenCode의 모델 목록](https://opencode.ai/docs/console/models/)에는 무료 모델의 일일 요청(requests per day)이나 일일 토큰(tokens per day) 한도가 나와 있지 않습니다.
  - 각 모델은 "for a limited time"(한정된 기간 동안)만 무료이며, 정해진 날짜 없이 제거되거나 유료로 바뀔 수 있습니다.
- **일부는 자체 일일 한도가 있습니다.**
  - OpenCode가 모델에 일일 요청 한도가 있다고 밝힌 경우에도, 정확한 숫자는 공개되지 않았습니다.
- **실용 팁:** 무료 모델이 응답을 멈추거나 사라지면
  - `/models`를 입력하고
  - Free로 표시된 다른 모델을 고르세요.

## 🔐 어떤 모델이 내 데이터를 보호하는가

```mermaid
flowchart LR
  P(["Your prompt and code"]) --> O["OpenCode Console<br/>hosted in the US and EU"]
  O --> G["✅ Most models<br/>zero retention, no training"]
  O --> X["❌ Listed exceptions<br/>data may be kept and used<br/>to improve the model"]
```

- ✅ **내 코드에 안전하게 사용 가능**
  - 모델 제공업체(provider)가 아무것도 보관하지 않고 학습에도 쓰지 않습니다.
- ❌ **비공개로 지켜야 할 내용에는 쓰지 마세요**
  - OpenCode가 예외로 표시한 모델입니다.
  - 무료 기간 동안 내 프롬프트가 보관되어 모델 개선에 쓰일 수 있습니다.
- ❔ **명시 안 됨**
  - OpenCode의 개인정보 보호(privacy) 목록에 해당 모델이 언급되지 않았습니다. "쓰일 수 있다"고 간주하세요.

## 📋 모든 무료 모델

**이 목록 (12개):**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-): DeepSeek 제공
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-): Xiaomi 제공
- ✅ [Hy4 flash Free](#hy4-flash-free-): OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-): OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-): OpenCode 페이지에 공개 안 됨
- ✅ [Jev 1.13 Free](#jev-113-free-): TypeSafe AI 제공
- ❌ [Big Pickle](#big-pickle-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부르며, 제작사 페이지를 찾지 못함)
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)
- ❌ [Iceman Free](#iceman-free-): 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)
- ❌ [Flint 1.1 Free](#flint-11-free-): OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-): NVIDIA 제공
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-): NVIDIA 제공

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. OpenCode가 공개한 숫자로 된 요청/토큰 한도는 없습니다.
  - 👍 이런 용도에 좋음: 코딩 및 장시간 에이전트/컴퓨터 사용(computer-use) 작업(병렬 도구 호출, 더 빠른 작업 완료), DeepSeek 자체 릴리스 노트 기준
  - 📏 컨텍스트: OpenCode가 무료 엔드포인트에 대해 명시하지 않음. DeepSeek 자체 뉴스 페이지(api-docs.deepseek.com)는 V4.1-Flash-1214를 에이전트형, 장시간 모델로 설명하지만 해당 페이지에 컨텍스트 창(context window) 숫자는 없음
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어(free tier) 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(제공업체 정책)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://api-docs.deepseek.com/news/news261214/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: Xiaomi</sub>

- 🎁 **무료:** 팀이 피드백을 모으는 동안 OpenCode에서 한정된 기간 동안 제공됩니다. OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 전체 모달리티, 고지능, 저비용 추론 모델로, Xiaomi는 전문 워크플로우에서 고빈도 호출과 대규모 작업에 가장 균형 잡힌 모델이라고 설명
  - 📏 컨텍스트: Xiaomi 자체 MiMo-V2.6-Flash 제품 페이지에는 컨텍스트 창 1M 토큰, 최대 출력 128K 토큰이라고 적혀 있음(이는 Xiaomi의 일반 API 페이지이며 OpenCode 무료 티어 수치로 확인되지는 않음)
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(기본 Console 정책, 개인정보 보호 예외 목록에 없음)
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Hy4 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(제공업체 정책)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료이며, 자체 일일 요청 한도가 있습니다(정확한 숫자는 OpenCode가 공개하지 않음)
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 학습에는 쓰이지 않지만 요청이 보관되어 오남용 탐지를 위해 제공업체가 검토할 수 있음(보관 기간 명시 안 됨)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: OpenCode 페이지에 공개 안 됨</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 특정 지역에서만 제공됩니다. 공개된 숫자 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 특정 지역에서만 제공(지역명 미공개)
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 30일
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>제공: TypeSafe AI</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다. 공개된 숫자 한도는 없습니다. 유료 Jev 1.13도 1M 입력 토큰당 $0.042로 등록되어 있으며, 출력은 Free로 표시됩니다.
  - 👍 이런 용도에 좋음: 텍스트 생성이 아니라 빠르고 구조화된 결정: 어떤 상태에 대해 입력된 예/아니오, 객관식, 점수 질문에 답함. OpenCode 문서에 따르면 Console API 키로 System One 엔드포인트에서 호출됨
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 보관 안 함(기본 Console 정책, 개인정보 보호 예외 목록에 없음)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부르며, 제작사 페이지를 찾지 못함)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자로 된 요청/토큰 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 모델 개선에 쓰일 수 있음(기간 명시 안 됨)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 보관되어 모델 개선에 쓰임(기간 명시 안 됨)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: 공개 안 됨 (OpenCode는 "stealth model"(스텔스 모델)이라고 부름)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 무료 기간 동안 수집된 데이터가 보관되어 모델 개선에 쓰임(기간 명시 안 됨)
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: OpenCode 페이지에 공개 안 됨 (제작사 사이트 확인 안 됨)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 무료입니다. 공개된 숫자 한도는 없습니다.
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 30일, 무료 기간 동안 수집된 데이터가 모델 개선에 쓰일 수 있음
- 📎 **출처:** [모델 목록](https://opencode.ai/docs/console/models/) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다(NVIDIA 무료 엔드포인트, 체험용). OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 장시간 자율 에이전트, 서브 에이전트 작업용 배포, 에이전트형 워크플로우(코딩 언어도 지원), NVIDIA 자체 모델 카드 기준
  - 📏 컨텍스트: 최대 1M 토큰, nemotron-3.5-lightning-30b-a3b에 대한 NVIDIA 자체 모델 카드 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 체험용으로만 사용, 개인 정보나 기밀 데이터는 제출하지 말 것. 사용 내역은 보안 및 NVIDIA 제품 개선을 위해 기록되며, 개선 목적으로 기록된 세션 데이터는 내 신원이나 지속적 식별자와 연결되지 않음
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>제공: [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **무료:** OpenCode에서 한정된 기간 동안 제공됩니다(NVIDIA 무료 엔드포인트, 체험용). OpenCode 전용 숫자 한도는 공개되지 않았습니다.
  - 👍 이런 용도에 좋음: 텍스트 및 비전-언어 에이전트의 효율적인 배포(텍스트, 이미지, 동영상 입력 지원), NVIDIA 자체 모델 카드 기준
  - 📏 컨텍스트: 최대 1M 토큰, nemotron-3.5-super-vl-120b-a12b에 대한 NVIDIA 자체 모델 카드 기준
  - ⏳ 무료 종료 시점: 한정된 기간, 종료일 미공개
  - 🌍 지역: 명시 안 됨
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 체험용으로만 사용, 개인 정보나 기밀 데이터는 제출하지 말 것. 사용 내역은 보안 및 NVIDIA 제품 개선을 위해 기록되며, 개선 목적으로 기록된 세션 데이터는 내 신원이나 지속적 식별자와 연결되지 않음
- 📎 **출처:** [모델 목록 1](https://opencode.ai/docs/console/models/) · [모델 목록 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [개인정보 보호 출처](https://opencode.ai/docs/console/models/)

## ▶️ 3단계로 시작하기

1. **설치**
   - `curl -fsSL https://opencode.ai/v2/install | bash`
   - 다른 설치 방법: [OpenCode README](https://github.com/anomalyco/opencode)
2. 프로젝트 폴더에서 `opencode`를 **실행**하세요.
3. **모델 고르기:** `/models`를 입력하고 Free로 표시된 ✅ 모델을 선택하세요([모델 목록](https://opencode.ai/docs/console/models/)).

- 💳 **이미 Copilot이나 다른 제공업체 요금을 내고 있나요?**
  - 같은 `/models` 목록에서 연결하세요. [유료 도구와 함께 쓰기](09-with-paid-tools.md)를 참고하세요.

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://opencode.ai/docs/>
2. <https://opencode.ai/docs/console/models/>
3. <https://www.deepseek.com/>
4. <https://api-docs.deepseek.com/news/news261214/>
5. <https://mimo.mi.com/models/en-US/mimo-v2.6-flash>
6. <https://www.nvidia.com/>
7. <https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard>
8. <https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard>
9. <https://github.com/anomalyco/opencode>

---

[🏠 홈](../README.md) · [◀ 무료 코딩 에이전트와 IDE](04-coding-tools.md) · [무료 모델 API ▶](06-free-apis.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

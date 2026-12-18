[🏠 홈](../README.md) · [◀ 비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음](07-private-models.md) · [Claude Code, Codex, Copilot과 함께 무료 모델 쓰기 ▶](09-with-paid-tools.md)

# 🔀 라우터로 쓰는 무료 모델

라우터(router)는 여러 제공업체(provider)의 여러 모델을 키 하나로 쓰게 해줍니다. 모델을 나란히 비교해볼 때 편리합니다.

```mermaid
flowchart LR
  Y(["Your app"]) --> RT["Router<br/>OpenRouter, Vercel, Cloudflare..."]
  RT --> P1["Provider A"]
  RT --> P2["Provider B"]
  RT --> P3["Provider C"]
```

![라우터마다 개인정보 보호 표시별로 무료 모델이 몇 개인지](../images/routers.png)

- ⚠️ **개인정보 처리방침(privacy policy)이 두 개 적용됩니다**
  - 라우터 자체의 방침, 그리고
  - 실제로 모델을 구동하는 제공업체의 방침.
- 🔧 **라우터의 개인정보 보호 필터를 켜세요.** 프롬프트로 학습하는 제공업체를 제외하는 설정이 있는 경우입니다([방법](17-privacy-settings.md)).

## 📋 무료 모델이 있는 모든 라우터

- **순서:** 개인정보 보호 수준이 높은 순.

**이 목록 (6개):**

- ✅ [OpenRouter 무료 모델](#-openrouter-무료-모델-): OpenRouter 제공
- ✅ [Workers AI](#-workers-ai-): Cloudflare 제공
- 🟡 [AI Gateway 무료 티어 (월 $5 크레딧, 가격이 0인 모델)](#-ai-gateway-무료-티어-월-5-크레딧-가격이-0인-모델-): Vercel 제공
- 🟡 [AI Gateway 무료 티어 (유료 카탈로그 모델, 월 $5 크레딧)](#-ai-gateway-무료-티어-유료-카탈로그-모델-월-5-크레딧-): Vercel 제공
- ❌ [Requesty 무료 플랜](#requesty-무료-플랜-): Requesty 제공
- ❌ [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](#-kilo-code-vs-codejetbrainscli-kilo-gateway-경유-auto-free-): Kilo Code 제공

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter 무료 모델](https://openrouter.ai/models?max_price=0) ✅🟡❌

<sub>제공: [OpenRouter](https://openrouter.ai/) · :free 접미사</sub>

- 🎁 **무료:** 모델에 따라 다름
  - **[ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[NVIDIA: Nemotron 3.5 Lightning (free)](https://openrouter.ai/nvidia/nemotron-3.5-lightning:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[NVIDIA: Nemotron 3 Ultra (free)](https://openrouter.ai/nvidia/nemotron-3-ultra-550b-a55b:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[NVIDIA: Nemotron 3 Nano Omni (free)](https://openrouter.ai/nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**: OpenRouter API를 통해 무료(토큰당 과금 없음).
  - **[Free Models Router](https://openrouter.ai/openrouter/free)**: 프롬프트 $0, 완료 $0 가격. 요청 기능을 지원하는 OpenRouter 무료 모델에 각 요청을 무작위로 라우팅합니다. OpenRouter FAQ는 이를 무료 모델로 분류하며, 일일 요청(requests per day) 50회로 제한됩니다(크레딧 10개를 구매하면 하루 1000회로...
- 🛡️ **개인정보 보호:** 모델마다 다름
  - ✅ 정책상 무료 티어(free tier) 데이터는 학습에 쓰이지 않음: ScaleDown: Toolcall Fast (free), Meta: Muse Ember 1.1 (free), Recursive: Flint Latest (free), Recursive: Flint 1.1 (free), ScaleDown: Toolcall (free) 외 4개
  - 🟡 옵트아웃(opt-out)하지 않으면 학습에 쓰임: Free Models Router
  - ❌ 무료 티어 데이터가 학습에 쓰일 수 있음: LiquidAI: LFM3-1.7B (free), NVIDIA: Nemotron 3.5 Super VL (free), NVIDIA: Nemotron 3.5 Lightning (free), NVIDIA: Nemotron 3 Ultra (free), NVIDIA: Nemotron 3 Nano Omni (free)
- 🤖 **모델 (15개):** [ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free), [Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free), [Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free), [Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free), [ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free), [LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free), [NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free), [Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free) 외 7개
- 🧾 **필요한 것:** 계정 / API 키(한도를 올리려고 크레딧 10개를 구매할 때만 카드 필요)
- 📎 **출처:** [무료 조건](https://openrouter.ai/api/v1/models) · [개인정보 처리방침](https://openrouter.ai/docs/features/privacy-and-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Workers AI](https://developers.cloudflare.com/workers-ai/platform/pricing/) ✅

<sub>제공: [Cloudflare](https://www.cloudflare.com/) · 카탈로그 전체가 공유하는 하루 무료 Neuron 10,000개</sub>

- 🎁 **무료:** 공유되는 하루 무료 Neurons 10,000개에서 차감: GPT-OSS 120B는 입력 백만 토큰당 31,818 Neurons, 출력 백만 토큰당 68,182 Neurons 소비
  - Llama 3.1 8B Instruct FP8 Fast는 4,119와 34,868 소비.
- 🛡️ **개인정보 보호:** ✅ 정책상 무료 티어 데이터는 학습에 쓰이지 않음
  - 데이터 보관: 일반 추론 요청은 보관 안 함.
- 🤖 **모델 (2개):** [GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/), [Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)
- 🧾 **필요한 것:** 계정 / API 키
- 📎 **출처:** [무료 조건](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [개인정보 처리방침](https://developers.cloudflare.com/workers-ai/platform/data-usage/)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway 무료 티어 (월 $5 크레딧, 가격이 0인 모델)](https://vercel.com/docs/ai-gateway/pricing) 🟡❌

<sub>제공: [Vercel](https://vercel.com/)</sub>

- 🎁 **무료:** 모델에 따라 다름
  - **[Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free)**: AI Gateway 모델 카탈로그에서 입력 $0, 출력 $0 가격.
  - **[Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5)**: 카탈로그에서 입력 $0, 출력 $0 가격
  - **[Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1)**: 카탈로그에서 입력 $0, 출력 $0 가격.
  - **[Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor)**: 카탈로그에서 입력 $0, 출력 $0 가격
  - **[Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall)**: 카탈로그에서 입력 $0, 출력 $0 가격.
  - **[Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster)**: 카탈로그에서 입력 $0, 출력 $0 가격(미공개 "스텔스" 모델로, 제공업체가 미출시 모델을 무료로 테스트할 때 게이트웨이에서 흔히 보이는 형태).
  - **[SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4)**: 카탈로그에서 입력 $0, 출력 $0 가격.
  - **[SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)**: 카탈로그에서 입력 $0, 출력 $0 가격.
- 🛡️ **개인정보 보호:** 모델마다 다름
  - 🟡 옵트아웃하지 않으면 학습에 쓰임: Arrow 2.5, Flint v1.1, Toolcall, Glyph Cluster, SubQ Savant 1.4 외 1개
  - ❌ 무료 티어 데이터가 학습에 쓰일 수 있음: Nemotron 3.5 Lightning Free, Beam 1.0 Contributor
- 🤖 **모델 (8개):** [Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free), [Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5), [Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1), [Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor), [Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall), [Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster), [SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4), [SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)
- 🧾 **필요한 것:**
  - 계정 / API 키(Vercel 팀
  - 모든 요청에는 양수 크레딧 잔액이 필요하며, 팀은 무료 크레딧을 쓰기 전에 유효한 결제 수단을 추가하라는 요청을 받을 수 있음)
- 📎 **출처:** [무료 조건](https://ai-gateway.vercel.sh/v1/models) · [개인정보 처리방침](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway 무료 티어 (유료 카탈로그 모델, 월 $5 크레딧)](https://vercel.com/docs/ai-gateway/pricing) 🟡

<sub>제공: [Vercel](https://vercel.com/)</sub>

- 🎁 **무료:** 모든 Vercel 팀은 무료 티어를 받습니다: 월 $5 포함 크레딧, 전체 카탈로그가 아니라 무료 티어 대상 모델 일부로 제한되며, 유료 티어보다 모델당 요청 한도(rate limit)가 낮고 BYOK(자체 키 사용)는 불가능합니다.
  - 무료 크레딧은 첫 AI Gateway 요청부터 시작하며, 유료 크레딧을 하나라도 구매하면 계정이 유료 티어로 전환되어 월 무료 크레딧이 더 이상 적용되지 않습니다.
- 🛡️ **개인정보 보호:** 🟡 옵트아웃하지 않으면 학습에 쓰임
- 🤖 **모델 (1개):** [무료 티어 대상 카탈로그 모델(전체)](https://vercel.com/docs/ai-gateway/pricing)
- 🧾 **필요한 것:** 계정(Vercel 팀), 팀은 무료 크레딧을 쓰기 전에 유효한 결제 수단을 추가하라는 요청을 받을 수 있음
- 📎 **출처:** [무료 조건](https://vercel.com/docs/ai-gateway/pricing) · [개인정보 처리방침](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### [Requesty 무료 플랜](https://www.requesty.ai/pricing) ❌

<sub>제공: [Requesty](https://www.requesty.ai/)</sub>

- 🎁 **무료:** 무료 플랜: $0, Requesty가 무료로 표시한 모든 모델 이용 가능, 일일 요청 200회로 제한, 신용카드 불필요.
  - 유료(종량제) 티어는 제공업체 토큰 비용에 5% 마크업이 붙으며, 600개 이상 전체 모델 카탈로그와 BYOK를 이용할 수 있습니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 셀프서브 플랜은 기본적으로 로깅이 켜져 있음: 프롬프트, 출력, 제한된 메타데이터가 EU에서 암호화되어 최대 30일 보관된 뒤 삭제됨;
- 🤖 **모델 (1개):** [무료 플랜으로 이용 가능한 Requesty의 무료 모델 4개(현재 nemotron-3.5-lightning-30b-a3b, nemotron-3-ultra-550b-a55b, nemotron-3-nano-omni-30b-a3b-reasoning, gemma-4-31b-it)](https://docs.requesty.ai/features/free-models)
- 🧾 **필요한 것:** 계정(무료 플랜은 신용카드 불필요)
- 📎 **출처:** [무료 조건](https://www.requesty.ai/pricing) · [개인정보 처리방침](https://www.requesty.ai/privacy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code (VS Code/JetBrains/CLI), Kilo Gateway 경유 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>제공: [Kilo Code](https://kilo.ai/)</sub>

- 🎁 **무료:** 월 $0, 호스팅 크레딧 불필요. kilo-auto/free는 Kilo Gateway에 정리된 무료 모델 세트에서 세션마다 모델 하나를 고릅니다.
  - 무료 모델은 로그인 사용자와 익명 사용자 모두 쓸 수 있으며, 익명 사용자는 IP 주소당 시간당 200회로 제한됩니다.
- 🛡️ **개인정보 보호:** ❌ 무료 티어 데이터가 학습에 쓰일 수 있음
  - 데이터 보관: 프롬프트에 대해 명시 안 됨(각 업스트림 제공업체 정책에 따름);
- 🤖 **모델 (1개):** [Auto Free 라우터(Kilo Gateway의 무료 모델 풀에서 선택)](https://kilo.ai/pricing)
- 🧾 **필요한 것:** 없음(익명 사용 가능, IP별 요청 한도 적용), 무료 계정을 만들면 익명 한도가 사라짐
- 📎 **출처:** [무료 조건](https://kilo.ai/pricing) · [개인정보 처리방침 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [개인정보 처리방침 2](https://kilo.ai/docs/gateway/models-and-providers)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

1. <https://openrouter.ai/models?max_price=0>
2. <https://openrouter.ai/>
3. <https://openrouter.ai/scaledown/toolcall-fast:free>
4. <https://openrouter.ai/meta/muse-ember-1.1:free>
5. <https://openrouter.ai/~recursive/flint-latest:free>
6. <https://openrouter.ai/recursive/flint-v1.1:free>
7. <https://openrouter.ai/scaledown/toolcall:free>
8. <https://openrouter.ai/liquid/lfm-3-1.7b:free>
9. <https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free>
10. <https://openrouter.ai/~z-ai/glm-latest:free>
11. <https://openrouter.ai/z-ai/glm-5.3:free>
12. <https://openrouter.ai/nvidia/nemotron-3.5-lightning:free>
13. <https://openrouter.ai/nvidia/nemotron-3-ultra-550b-a55b:free>
14. <https://openrouter.ai/nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free>
15. <https://openrouter.ai/google/gemma-4-26b-a4b-it:free>
16. <https://openrouter.ai/google/gemma-4-31b-it:free>
17. <https://openrouter.ai/openrouter/free>
18. <https://openrouter.ai/api/v1/models>
19. <https://openrouter.ai/docs/features/privacy-and-logging>
20. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
21. <https://www.cloudflare.com/>
22. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
23. <https://vercel.com/docs/ai-gateway/pricing>
24. <https://vercel.com/>
25. <https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free>
26. <https://vercel.com/ai-gateway/models/quiverai/arrow-2.5>
27. <https://vercel.com/ai-gateway/models/recursive/flint-v1.1>
28. <https://vercel.com/ai-gateway/models/reflection/beam-contributor>
29. <https://vercel.com/ai-gateway/models/scaledown/toolcall>
30. <https://vercel.com/ai-gateway/models/stealth/glyph-cluster>
31. <https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4>
32. <https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3>
33. <https://ai-gateway.vercel.sh/v1/models>
34. <https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training>
35. <https://www.requesty.ai/pricing>
36. <https://www.requesty.ai/>
37. <https://docs.requesty.ai/features/free-models>
38. <https://www.requesty.ai/privacy>
39. <https://kilo.ai/docs/getting-started/using-kilo-for-free>
40. <https://kilo.ai/>
41. <https://kilo.ai/pricing>
42. <https://kilo.ai/docs/code-with-ai/agents/auto-model>
43. <https://kilo.ai/docs/gateway/models-and-providers>

---

[🏠 홈](../README.md) · [◀ 비공개 무료 모델: 무료이고 내 데이터로 학습하지 않음](07-private-models.md) · [Claude Code, Codex, Copilot과 함께 무료 모델 쓰기 ▶](09-with-paid-tools.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

[🏠 首页](../README.md) · [◀ 私有免费模型：免费且不训练你的数据](07-private-models.md) · [在 Claude Code、Codex 和 Copilot 中使用免费模型 ▶](09-with-paid-tools.md)

# 🔀 通过路由平台使用免费模型

路由平台（router）给你一把密钥，就能用上多个提供商的多个模型。方便把多个模型放在一起对比。

```mermaid
flowchart LR
  Y(["你的应用"]) --> RT["路由平台<br/>OpenRouter、Vercel、Cloudflare..."]
  RT --> P1["提供商 A"]
  RT --> P2["提供商 B"]
  RT --> P3["提供商 C"]
```

![How many free models each router offers, by privacy mark](../images/routers.png)

- ⚠️ **同时适用两份隐私政策**
  - 路由平台自己的，
  - 以及实际运行该模型的提供商的。
- 🔧 **打开路由平台的隐私过滤器**，如果它有设置可以排除会用提示词训练的提供商（[方法](17-privacy-settings.md)）。

## 📋 所有提供免费模型的路由平台

- **顺序：** 隐私保护程度从高到低。

**本列表共 6 个：**

- ✅ [OpenRouter 免费模型](#-openrouter-免费模型-)：由 OpenRouter 提供
- ✅ [Workers AI](#-workers-ai-)：由 Cloudflare 提供
- 🟡 [AI Gateway 免费套餐（每月 $5 额度，零定价模型）](#-ai-gateway-免费套餐每月-5-额度零定价模型-)：由 Vercel 提供
- 🟡 [AI Gateway 免费套餐（付费目录模型，每月 $5 额度）](#-ai-gateway-免费套餐付费目录模型每月-5-额度-)：由 Vercel 提供
- ❌ [Requesty 免费方案](#requesty-免费方案-)：由 Requesty 提供
- ❌ [Kilo Code（VS Code/JetBrains/CLI），通过 Kilo Gateway 的"Auto Free"](#-kilo-codevs-codejetbrainscli通过-kilo-gateway-的auto-free-)：由 Kilo Code 提供

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter 免费模型](https://openrouter.ai/models?max_price=0) ✅🟡❌

<sub>由 [OpenRouter](https://openrouter.ai/) 提供 · :free 后缀</sub>

- 🎁 **免费：** 因模型而异
  - **[ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[NVIDIA: Nemotron 3.5 Lightning (free)](https://openrouter.ai/nvidia/nemotron-3.5-lightning:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[NVIDIA: Nemotron 3 Ultra (free)](https://openrouter.ai/nvidia/nemotron-3-ultra-550b-a55b:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[NVIDIA: Nemotron 3 Nano Omni (free)](https://openrouter.ai/nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**：通过 OpenRouter API 免费（不按 token 计费）。
  - **[Free Models Router](https://openrouter.ai/openrouter/free)**：提示词 $0 定价，补全 $0 定价。把每个请求随机路由到 OpenRouter 上支持该请求特性的某个免费模型。OpenRouter 的 FAQ 把它归为免费模型一类，限制为每天 50 次请求（购买...后提升到每天 1000 次请求
- 🛡️ **隐私：** 因模型而异
  - ✅ 政策说明免费套餐数据不用于训练：ScaleDown: Toolcall Fast (free)、Meta: Muse Ember 1.1 (free)、Recursive: Flint Latest (free)、Recursive: Flint 1.1 (free)、ScaleDown: Toolcall (free) 以及另外 4 个
  - 🟡 除非你关闭，否则用于训练：Free Models Router
  - ❌ 免费套餐数据可能被用于训练：LiquidAI: LFM3-1.7B (free)、NVIDIA: Nemotron 3.5 Super VL (free)、NVIDIA: Nemotron 3.5 Lightning (free)、NVIDIA: Nemotron 3 Ultra (free)、NVIDIA: Nemotron 3 Nano Omni (free)
- 🤖 **模型（15 个）：** [ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free)、[Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free)、[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)、[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)、[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)、[LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free)、[NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free)、[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free) 以及另外 7 个
- 🧾 **需要：** 账号 / API 密钥（只有想提高限额、购买 10 份额度时才需要信用卡）
- 📎 **来源：** [免费条款](https://openrouter.ai/api/v1/models) · [隐私政策](https://openrouter.ai/docs/features/privacy-and-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Workers AI](https://developers.cloudflare.com/workers-ai/platform/pricing/) ✅

<sub>由 [Cloudflare](https://www.cloudflare.com/) 提供 · 每天 10,000 个免费 Neurons，整个模型目录共享</sub>

- 🎁 **免费：** 从共享的每天 10,000 个免费 Neurons 中扣除：GPT-OSS 120B 每百万输入 token 消耗 31,818 个 Neurons，每百万输出 token 消耗 68,182 个
  - Llama 3.1 8B Instruct FP8 Fast 消耗 4,119 和 34,868。
- 🛡️ **隐私：** ✅ 政策说明免费套餐数据不用于训练
  - 数据保留：标准推理请求零保留。
- 🤖 **模型（2 个）：** [GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/)、[Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)
- 🧾 **需要：** 账号 / API 密钥
- 📎 **来源：** [免费条款](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [隐私政策](https://developers.cloudflare.com/workers-ai/platform/data-usage/)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway 免费套餐（每月 $5 额度，零定价模型）](https://vercel.com/docs/ai-gateway/pricing) 🟡❌

<sub>由 [Vercel](https://vercel.com/) 提供</sub>

- 🎁 **免费：** 因模型而异
  - **[Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free)**：在 AI Gateway 模型目录中输入 $0 定价，输出 $0 定价。
  - **[Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5)**：目录中输入 $0 定价，输出 $0 定价
  - **[Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1)**：目录中输入 $0 定价，输出 $0 定价。
  - **[Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor)**：目录中输入 $0 定价，输出 $0 定价
  - **[Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall)**：目录中输入 $0 定价，输出 $0 定价。
  - **[Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster)**：目录中输入 $0 定价，输出 $0 定价（一个身份未公开的 "stealth"（隐身）模型，网关上常见于正在免费测试未发布模型的提供商）。
  - **[SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4)**：目录中输入 $0 定价，输出 $0 定价。
  - **[SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)**：目录中输入 $0 定价，输出 $0 定价。
- 🛡️ **隐私：** 因模型而异
  - 🟡 除非你关闭，否则用于训练：Arrow 2.5、Flint v1.1、Toolcall、Glyph Cluster、SubQ Savant 1.4 以及另外 1 个
  - ❌ 免费套餐数据可能被用于训练：Nemotron 3.5 Lightning Free、Beam 1.0 Contributor
- 🤖 **模型（8 个）：** [Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free)、[Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5)、[Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1)、[Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor)、[Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall)、[Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster)、[SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4)、[SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)
- 🧾 **需要：**
  - 账号 / API 密钥（Vercel 团队
  - 每次请求都需要正余额，团队在使用免费额度前可能需要先添加有效的付款方式）
- 📎 **来源：** [免费条款](https://ai-gateway.vercel.sh/v1/models) · [隐私政策](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway 免费套餐（付费目录模型，每月 $5 额度）](https://vercel.com/docs/ai-gateway/pricing) 🟡

<sub>由 [Vercel](https://vercel.com/) 提供</sub>

- 🎁 **免费：** 每个 Vercel 团队都有一个免费套餐：每月含 $5 额度，仅限于免费套餐适用模型的一个子集（不是整个目录），每个模型的速率限制（rate limit）低于付费套餐，且不支持 BYOK（自带密钥）。
  - 首次调用 AI Gateway 即开始计算免费额度；一旦购买任何付费额度，账号就会转为付费套餐，每月免费额度不再适用。
- 🛡️ **隐私：** 🟡 除非你关闭，否则用于训练
- 🤖 **模型（1 个）：** [免费套餐适用的目录模型（统称）](https://vercel.com/docs/ai-gateway/pricing)
- 🧾 **需要：** 账号（Vercel 团队）；使用免费额度前团队可能需要先添加有效的付款方式
- 📎 **来源：** [免费条款](https://vercel.com/docs/ai-gateway/pricing) · [隐私政策](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### [Requesty 免费方案](https://www.requesty.ai/pricing) ❌

<sub>由 [Requesty](https://www.requesty.ai/) 提供</sub>

- 🎁 **免费：** 免费方案：$0，可使用 Requesty 标为免费的全部模型，限每天 200 次请求，无需信用卡。
  - 付费（按量计费）套餐在提供商 token 成本基础上加收 5%，可解锁完整的 600+ 模型目录和 BYOK。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：自助服务方案默认开启日志记录：提示词、输出和有限的元数据会在欧盟加密存储最多 30 天，然后删除；
- 🤖 **模型（1 个）：** [免费方案可用的 Requesty 4 个免费模型（目前为 nemotron-3.5-lightning-30b-a3b、nemotron-3-ultra-550b-a55b、nemotron-3-nano-omni-30b-a3b-reasoning、gemma-4-31b-it）](https://docs.requesty.ai/features/free-models)
- 🧾 **需要：** 账号（免费方案无需信用卡）
- 📎 **来源：** [免费条款](https://www.requesty.ai/pricing) · [隐私政策](https://www.requesty.ai/privacy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code（VS Code/JetBrains/CLI），通过 Kilo Gateway 的"Auto Free"](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>由 [Kilo Code](https://kilo.ai/) 提供</sub>

- 🎁 **免费：** 每月 $0，无需托管额度。kilo-auto/free 会在每个会话中，从 Kilo Gateway 上精选的一组免费模型中挑一个。
  - 登录用户和匿名用户都能使用免费模型；匿名用户按每个 IP 地址每小时限 200 次请求。
- 🛡️ **隐私：** ❌ 免费套餐数据可能被用于训练
  - 数据保留：对提示词未说明（按各上游提供商的政策处理）；
- 🤖 **模型（1 个）：** [Auto Free 路由（从 Kilo Gateway 的免费模型池中选择）](https://kilo.ai/pricing)
- 🧾 **需要：** 无（允许匿名使用，按 IP 限速）；免费账号可取消匿名上限
- 📎 **来源：** [免费条款](https://kilo.ai/pricing) · [隐私政策 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [隐私政策 2](https://kilo.ai/docs/gateway/models-and-providers)

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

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

[🏠 首页](../README.md) · [◀ 私有免费模型：免费且不训练你的数据](07-private-models.md) · [在 Claude Code、Codex 和 Copilot 中使用免费模型 ▶](09-with-paid-tools.md)

<sub>最后更新 12/18/26。仅限公开来源。</sub>

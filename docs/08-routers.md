[🏠 Home](../README.md) · [◀ Private free models: free and no training on your data](07-private-models.md) · [Use free models with Claude Code, Codex and Copilot ▶](09-with-paid-tools.md)

# 🔀 Free models through routers

A router gives you one key for many models from many providers. Handy for trying models side by side.

```mermaid
flowchart LR
  Y(["Your app"]) --> RT["Router<br/>OpenRouter, Vercel, Cloudflare..."]
  RT --> P1["Provider A"]
  RT --> P2["Provider B"]
  RT --> P3["Provider C"]
```

![How many free models each router offers, by privacy mark](../images/routers.png)

- ⚠️ **Two privacy policies apply**
  - the router's own, and
  - the policy of the provider that actually runs the model.
- 🔧 **Turn on the router's privacy filter** where it has a setting to exclude providers that train on prompts ([how](17-privacy-settings.md)).

## 📋 Every router with free models

- **Order:** most private first.

**On this list (6):**

- ✅ [OpenRouter free models](#-openrouter-free-models-): by OpenRouter
- ✅ [Workers AI](#-workers-ai-): by Cloudflare
- 🟡 [AI Gateway free tier ($5/month credit, zero-priced models)](#-ai-gateway-free-tier-5month-credit-zero-priced-models-): by Vercel
- 🟡 [AI Gateway Free Tier (paid-catalog models, $5/month credit)](#-ai-gateway-free-tier-paid-catalog-models-5month-credit-): by Vercel
- ❌ [Requesty free plan](#requesty-free-plan-): by Requesty
- ❌ [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](#-kilo-code-vs-codejetbrainscli-via-kilo-gateway-auto-free-): by Kilo Code

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter free models](https://openrouter.ai/models?max_price=0) ✅🟡❌

<sub>by [OpenRouter](https://openrouter.ai/) · :free suffix</sub>

- 🎁 **Free:** depends on the model
  - **[ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Z.ai: GLM 5.3 (free)](https://openrouter.ai/z-ai/glm-5.3:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[NVIDIA: Nemotron 3.5 Lightning (free)](https://openrouter.ai/nvidia/nemotron-3.5-lightning:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[NVIDIA: Nemotron 3 Ultra (free)](https://openrouter.ai/nvidia/nemotron-3-ultra-550b-a55b:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[NVIDIA: Nemotron 3 Nano Omni (free)](https://openrouter.ai/nvidia/nemotron-3-nano-omni-30b-a3b-reasoning:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Google: Gemma 4 26B A4B (free)](https://openrouter.ai/google/gemma-4-26b-a4b-it:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Google: Gemma 4 31B (free)](https://openrouter.ai/google/gemma-4-31b-it:free)**: Free (no per-token charge) via the OpenRouter API.
  - **[Free Models Router](https://openrouter.ai/openrouter/free)**: $0 prompt and $0 completion pricing. Routes each request at random to a free model on OpenRouter that supports the request's features. OpenRouter's FAQ groups it with the free models, which are limited to 50 requests/day (1000 requests/day after buying at...
- 🛡️ **Privacy:** varies by model
  - ✅ Policy says free-tier data is not used for training: ScaleDown: Toolcall Fast (free), Meta: Muse Ember 1.1 (free), Recursive: Flint Latest (free), Recursive: Flint 1.1 (free), ScaleDown: Toolcall (free) and 4 more
  - 🟡 Used for training unless you opt out: Free Models Router
  - ❌ Free-tier data can be used for training: LiquidAI: LFM3-1.7B (free), NVIDIA: Nemotron 3.5 Super VL (free), NVIDIA: Nemotron 3.5 Lightning (free), NVIDIA: Nemotron 3 Ultra (free), NVIDIA: Nemotron 3 Nano Omni (free)
- 🤖 **Models (15):** [ScaleDown: Toolcall Fast (free)](https://openrouter.ai/scaledown/toolcall-fast:free), [Meta: Muse Ember 1.1 (free)](https://openrouter.ai/meta/muse-ember-1.1:free), [Recursive: Flint Latest (free)](https://openrouter.ai/~recursive/flint-latest:free), [Recursive: Flint 1.1 (free)](https://openrouter.ai/recursive/flint-v1.1:free), [ScaleDown: Toolcall (free)](https://openrouter.ai/scaledown/toolcall:free), [LiquidAI: LFM3-1.7B (free)](https://openrouter.ai/liquid/lfm-3-1.7b:free), [NVIDIA: Nemotron 3.5 Super VL (free)](https://openrouter.ai/nvidia/nemotron-3.5-super-vl:free), [Z.ai: GLM Latest (free)](https://openrouter.ai/~z-ai/glm-latest:free) and 7 more
- 🧾 **Needs:** account / API key (card only needed if you choose to raise the limit by buying 10 credits)
- 📎 **Sources:** [Free terms](https://openrouter.ai/api/v1/models) · [Privacy policy](https://openrouter.ai/docs/features/privacy-and-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Workers AI](https://developers.cloudflare.com/workers-ai/platform/pricing/) ✅

<sub>by [Cloudflare](https://www.cloudflare.com/) · 10,000 free Neurons a day, shared across the catalog</sub>

- 🎁 **Free:** Drawn from the shared 10,000 free Neurons a day: GPT-OSS 120B costs 31,818 Neurons per M input tokens and 68,182 per M output tokens
  - Llama 3.1 8B Instruct FP8 Fast costs 4,119 and 34,868.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention for standard inference requests.
- 🤖 **Models (2):** [GPT-OSS 120B](https://developers.cloudflare.com/workers-ai/platform/pricing/), [Llama 3.1 8B Instruct FP8 Fast](https://developers.cloudflare.com/workers-ai/platform/pricing/)
- 🧾 **Needs:** account / API key
- 📎 **Sources:** [Free terms](https://developers.cloudflare.com/workers-ai/platform/pricing/) · [Privacy policy](https://developers.cloudflare.com/workers-ai/platform/data-usage/)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway free tier ($5/month credit, zero-priced models)](https://vercel.com/docs/ai-gateway/pricing) 🟡❌

<sub>by [Vercel](https://vercel.com/)</sub>

- 🎁 **Free:** depends on the model
  - **[Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free)**: $0 input and $0 output pricing in the AI Gateway model catalog.
  - **[Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5)**: $0 input and $0 output pricing in the catalog
  - **[Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1)**: $0 input and $0 output pricing in the catalog.
  - **[Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor)**: $0 input and $0 output pricing in the catalog
  - **[Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall)**: $0 input and $0 output pricing in the catalog.
  - **[Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster)**: $0 input and $0 output pricing in the catalog (an unidentified "stealth" model, common on gateways for providers testing unreleased models at no charge).
  - **[SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4)**: $0 input and $0 output pricing in the catalog.
  - **[SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)**: $0 input and $0 output pricing in the catalog.
- 🛡️ **Privacy:** varies by model
  - 🟡 Used for training unless you opt out: Arrow 2.5, Flint v1.1, Toolcall, Glyph Cluster, SubQ Savant 1.4 and 1 more
  - ❌ Free-tier data can be used for training: Nemotron 3.5 Lightning Free, Beam 1.0 Contributor
- 🤖 **Models (8):** [Nemotron 3.5 Lightning Free](https://vercel.com/ai-gateway/models/nvidia/nemotron-3.5-lightning-free), [Arrow 2.5](https://vercel.com/ai-gateway/models/quiverai/arrow-2.5), [Flint v1.1](https://vercel.com/ai-gateway/models/recursive/flint-v1.1), [Beam 1.0 Contributor](https://vercel.com/ai-gateway/models/reflection/beam-contributor), [Toolcall](https://vercel.com/ai-gateway/models/scaledown/toolcall), [Glyph Cluster](https://vercel.com/ai-gateway/models/stealth/glyph-cluster), [SubQ Savant 1.4](https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4), [SubQ Snap 1.3](https://vercel.com/ai-gateway/models/subquadratic/subq-snap-1.3)
- 🧾 **Needs:**
  - account / API key (Vercel team
  - every request needs a positive credit balance, and a team may be asked to add a valid payment method before using free credits)
- 📎 **Sources:** [Free terms](https://ai-gateway.vercel.sh/v1/models) · [Privacy policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [AI Gateway Free Tier (paid-catalog models, $5/month credit)](https://vercel.com/docs/ai-gateway/pricing) 🟡

<sub>by [Vercel](https://vercel.com/)</sub>

- 🎁 **Free:** Every Vercel team gets a free tier: $5/month included credit, restricted to a subset of Free Tier eligible models (not the full catalog), with lower rate limits per model than the paid tier and no BYOK.
  - Free credits start on first AI Gateway request; purchasing any paid credits moves the account to the paid tier and the monthly free credit no longer applies.
- 🛡️ **Privacy:** 🟡 Used for training unless you opt out
- 🤖 **Models (1):** [Free Tier eligible catalog models (general)](https://vercel.com/docs/ai-gateway/pricing)
- 🧾 **Needs:** account (Vercel team); a team may be asked to add a valid payment method before using free credits
- 📎 **Sources:** [Free terms](https://vercel.com/docs/ai-gateway/pricing) · [Privacy policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training)

### [Requesty free plan](https://www.requesty.ai/pricing) ❌

<sub>by [Requesty](https://www.requesty.ai/)</sub>

- 🎁 **Free:** Free plan: $0, access to all models Requesty labels as free, limited to 200 requests per day, no credit card required.
  - Paid (pay-as-you-go) tier is 5% markup over provider token cost and unlocks the full 600+ model catalog and BYOK.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Logging is on by default on self-serve plans: prompts, outputs and limited metadata stored up to 30 days, encrypted, in the EU, then deleted;
- 🤖 **Models (1):** [Free plan access to Requesty's 4 free models (currently nemotron-3.5-lightning-30b-a3b, nemotron-3-ultra-550b-a55b, nemotron-3-nano-omni-30b-a3b-reasoning, gemma-4-31b-it)](https://docs.requesty.ai/features/free-models)
- 🧾 **Needs:** account (no credit card required for the free plan)
- 📎 **Sources:** [Free terms](https://www.requesty.ai/pricing) · [Privacy policy](https://www.requesty.ai/privacy)

### <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free) ❌

<sub>by [Kilo Code](https://kilo.ai/)</sub>

- 🎁 **Free:** $0/mo, no hosted credit required. kilo-auto/free picks a model per session from a curated set of free models on Kilo Gateway.
  - Free models work for signed-in and anonymous users; anonymous users are limited to 200 requests per hour per IP address.
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: not stated for prompts (held under each upstream provider's policy);
- 🤖 **Models (1):** [Auto Free router (selects from Kilo Gateway's free-model pool)](https://kilo.ai/pricing)
- 🧾 **Needs:** none (anonymous use allowed, rate-limited per IP); a free account removes the anonymous cap
- 📎 **Sources:** [Free terms](https://kilo.ai/pricing) · [Privacy policy 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [Privacy policy 2](https://kilo.ai/docs/gateway/models-and-providers)

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Private free models: free and no training on your data](07-private-models.md) · [Use free models with Claude Code, Codex and Copilot ▶](09-with-paid-tools.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

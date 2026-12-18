[🏠 Home](../README.md) · [◀ OpenCode free models](05-opencode.md) · [Private free models: free and no training on your data ▶](07-private-models.md)

# 🔌 Free model APIs

Call a model from your own script or app, for free. The four providers below accept the OpenAI-style chat format, so most tools that ask for a "base URL" and an "API key" work with them.

![Free model API tiers at a glance: privacy and free amount per provider](../images/api_providers.png)

```mermaid
flowchart LR
  K["1. Get a free key<br/>on the provider site"] --> E["2. export API_KEY=..."] --> C["3. Point your tool at<br/>the base URL"] --> R(["Responses, within<br/>the free limit"])
```

> 📑 **On this page:** [⚙️ Base URLs](#%EF%B8%8F-base-urls) · [🔐 Want one that does not train on your data?](#-want-one-that-does-not-train-on-your-data) · [📋 Every free API](#-every-free-api)

## ⚙️ Base URLs

Copy the base URL into your tool, then add the key.

- <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://console.groq.com/docs/quickstart)** ✅ no training
  - 🌐 Base URL: `https://api.groq.com/openai/v1`
  - 🔑 Key: from the Groq console, see the [quickstart](https://console.groq.com/docs/quickstart)
- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/docs/api_reference/authentication)**: privacy depends on the model
  - 🌐 Base URL: `https://openrouter.ai/api/v1`
  - 🔑 Key: see [API keys](https://openrouter.ai/docs/api_reference/authentication)
  - 🆓 Use a model id ending in `:free`
  - 🎁 Free-model limit: 20 requests/min, 50 requests/day; buy $10+ of credits (all time) and it rises to 1,000 requests/day, see [API limits](https://openrouter.ai/docs/api_reference/limits)
- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/docs/api-key)** ❌ free tier can train
  - 🌐 Base URL: `https://generativelanguage.googleapis.com/v1beta/openai/`
  - 🔑 Key: `aistudio.google.com/apikey` (sign in), see [API key](https://aistudio.google.com/docs/api-key)
- <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare Workers AI](https://developers.cloudflare.com/workers-ai/get-started/rest-api/)** ✅ no training
  - 🌐 Base URL: `https://api.cloudflare.com/client/v4/accounts/<ACCOUNT_ID>/ai/v1`
  - 🔑 Token: in the dashboard, Workers AI, **Use REST API** ([REST API](https://developers.cloudflare.com/workers-ai/get-started/rest-api/))
  - 🎁 Free: 10,000 Neurons/day at no charge, resets 00:00 UTC, see [pricing](https://developers.cloudflare.com/workers-ai/platform/pricing/)

Example, adapted from [Groq's quickstart](https://console.groq.com/docs/quickstart):

```bash
curl -X POST "https://api.groq.com/openai/v1/chat/completions" \
  -H "Authorization: Bearer $GROQ_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "openai/gpt-oss-120b", "messages": [{"role": "user", "content": "Hello"}]}'
```

## 🔐 Want one that does not train on your data?

- Every ✅ cloud model, grouped by provider, with exactly how much is free: [🔐 Private free models](07-private-models.md)
- Nothing may leave your machine: [🔒 Run a model on your own machine](10-run-locally.md)

## 📋 Every free API

- **Order:** most private first.
- **One-time credits** are marked: they run out, unlike a free tier.

**On this list (9):**

- ✅ [GroqCloud API](#-groqcloud-api-): by Groq
- ✅ [Z.ai API platform](#-zai-api-platform-): by Z.ai
- ❌ [Gemini Developer API](#-gemini-developer-api-): by Google AI Studio
- ❌ [Cohere API](#-cohere-api-): by Cohere
- ❌ [NVIDIA API Catalog / NIM inference endpoints](#-nvidia-api-catalog--nim-inference-endpoints-): by NVIDIA
- ✅ [Cerebras Inference](#-cerebras-inference-): by Cerebras (one-time credit)
- ✅ [Scaleway Generative APIs](#-scaleway-generative-apis-): by Scaleway (one-time credit)
- ✅ [Alibaba Cloud Model Studio](#-alibaba-cloud-model-studio-): by Alibaba Cloud (one-time credit)
- ❔ [SiliconFlow API](#-siliconflow-api-): by SiliconFlow (one-time credit)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [GroqCloud API](https://console.groq.com/docs/overview) ✅

<sub>by [Groq](https://groq.com/)</sub>

- 🎁 **Free:** 10 RPM, 100 RPD, 8K TPM, 200K TPD
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Inference inputs/outputs not retained by default;
- 🤖 **Models (3):** [openai/gpt-oss-120b](https://console.groq.com/docs/rate-limits), [openai/gpt-oss-20b](https://console.groq.com/docs/rate-limits), [qwen/qwen3.8-27b](https://console.groq.com/docs/rate-limits)
- 🧾 **Needs:** account / API key
- 📎 **Sources:** [Free terms](https://console.groq.com/docs/rate-limits) · [Privacy policy](https://console.groq.com/docs/legal/services-agreement)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai API platform](https://z.ai/model-api) ✅

<sub>by [Z.ai](https://z.ai/model-api)</sub>

- 🎁 **Free:** depends on the model
  - **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**: Input, Cached Input, Cached Input Storage, and Output all listed as Free (per 1M tokens) on the live pricing page.
  - **[GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing)**: Input, Cached Input, Cached Input Storage, and Output all listed as Free (per 1M tokens) on the live pricing page.
  - **[GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)**: Vision model; Input, Cached Input, Cached Input Storage, and Output all listed as Free (per 1M tokens) on the Z.ai pricing page.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Stored temporarily to provide the API Services, then deleted once the minimum necessary period has elapsed unless law requires otherwise
- 🤖 **Models (3):** [GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash), [GLM-4.5-Flash](https://docs.z.ai/guides/overview/pricing), [GLM-4.6V-Flash](https://huggingface.co/zai-org/GLM-4.6V-Flash)
- 🧾 **Needs:** account / API key
- 📎 **Sources:** [Free terms](https://docs.z.ai/guides/overview/pricing) · [Privacy policy](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemini Developer API](https://ai.google.dev/gemini-api/docs) ❌

<sub>by [Google AI Studio](https://aistudio.google.com/)</sub>

- 🎁 **Free:** depends on the model
  - **[Gemini 3.8 Flash](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier
  - **[Gemini 3.6 Flash](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier
  - **[Gemini 3.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier
  - **[Gemini 3.1 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier
  - **[Gemini 3 Flash Preview](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier (preview model)
  - **[Gemini 2.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing)**: Input and output free of charge on the Free tier
  - **[Gemini Decision 2](https://ai.google.dev/gemini-api/docs/rate-limits)**: Free tier: 200 RPM, 50,000 TPM, 10,000 RPD.
  - **[Gemini Decision 1](https://ai.google.dev/gemini-api/docs/rate-limits)**: Free tier: 200 RPM, 50,000 TPM, 10,000 RPD.
  - **[Gemma 4](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output on the Free tier (open model served via Gemini API).
  - **[Gemini 4 Hydrogen](https://ai.google.dev/gemini-api/docs/pricing)**: Free of charge for input and output tokens on the Free tier
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Not stated precisely for prompts/outputs;
- 🤖 **Models (10):** [Gemini 3.8 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.6 Flash](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3.1 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 3 Flash Preview](https://ai.google.dev/gemini-api/docs/pricing), [Gemini 2.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing), [Gemini Decision 2](https://ai.google.dev/gemini-api/docs/rate-limits), [Gemini Decision 1](https://ai.google.dev/gemini-api/docs/rate-limits) and 2 more
- 🧾 **Needs:**
  - Google account / API key (active Google Cloud project
  - some projects need verification)
  - available regions only
  - apps serving users in the EEA, Switzerland or UK must use Paid Services
- 📎 **Sources:** [Free terms](https://ai.google.dev/gemini-api/docs/pricing) · [More terms](https://ai.google.dev/gemini-api/docs/rate-limits) · [Privacy policy](https://ai.google.dev/gemini-api/terms)

### <img src="../images/logos/cohere.png" width="20" height="20" alt=""> [Cohere API](https://docs.cohere.com/docs/rate-limits) ❌

<sub>by [Cohere](https://cohere.com/) · Trial key</sub>

- 🎁 **Free:** depends on the model
  - **[Command A+](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, trial keys limited to 1,000 API calls/month
  - **[Command A Reasoning](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[Command A Vision](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[Command A](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[Command R+](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[Command R](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[Command R7B](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
  - **[North Mini Code](https://docs.cohere.com/docs/rate-limits)**: 20 req/min, 1,000 calls/month
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: not stated for Trial keys
- 🤖 **Models (8):** [Command A+](https://docs.cohere.com/docs/rate-limits), [Command A Reasoning](https://docs.cohere.com/docs/rate-limits), [Command A Vision](https://docs.cohere.com/docs/rate-limits), [Command A](https://docs.cohere.com/docs/rate-limits), [Command R+](https://docs.cohere.com/docs/rate-limits), [Command R](https://docs.cohere.com/docs/rate-limits), [Command R7B](https://docs.cohere.com/docs/rate-limits), [North Mini Code](https://docs.cohere.com/docs/rate-limits)
- 🧾 **Needs:** Cohere account / Trial API key (auto-created); trial keys may not be used for production or commercial purposes
- 📎 **Sources:** [Free terms](https://docs.cohere.com/docs/rate-limits) · [Privacy policy](https://cohere.com/privacy)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/) ❌

<sub>by [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **Free:** Listed under "Use Inference Endpoints - Free inference with leading models" on the build.nvidia.com homepage; exact rate limits not published (account-based API key required).
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: not stated; inputs and outputs are recorded to improve NVIDIA products, including AI models, and use is logged for security and abuse monitoring
- 🤖 **Models (4):** [nemotron-3.5-super-vl-120b-a12b](https://build.nvidia.com/), [nemotron-3.5-lightning-30b-a3b](https://build.nvidia.com/), [kimi-k3.1-pro](https://build.nvidia.com/), [nemotron-3-ultra-550b-a55b](https://build.nvidia.com/)
- 🧾 **Needs:** account / API key
- 📎 **Sources:** [Free terms](https://build.nvidia.com/) · [Privacy policy](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras Inference](https://www.cerebras.ai/inference) ✅

<sub>by [Cerebras](https://www.cerebras.ai) (one-time credit) · Free Trial tier</sub>

- 🎁 **Free:** depends on the model
  - **[GPT OSS 120B](https://www.cerebras.ai/pricing)**: Free Trial tier: one-time $5 credit after adding a verified payment method, expires 30 days after it is granted
  - **[Qwen 3.8 27B](https://www.cerebras.ai/pricing)**: Same Free Trial $5 one-time credit (verified payment method required, expires 30 days after grant).
  - **[Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)**: Covered by the Free Trial one-time $5 credit (verified payment method required, expires 30 days after grant).
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Cerebras does not retain inputs and outputs associated with its inference service
- 🤖 **Models (3):** [GPT OSS 120B](https://www.cerebras.ai/pricing), [Qwen 3.8 27B](https://www.cerebras.ai/pricing), [Inkling 2 Small (Preview)](https://inference-docs.cerebras.ai/support/rate-limits)
- 🧾 **Needs:** account / API key / card (to receive the $5 credit)
- 📎 **Sources:** [Free terms](https://www.cerebras.ai/pricing) · [More terms](https://inference-docs.cerebras.ai/support/rate-limits) · [Privacy policy](https://www.cerebras.ai/privacy-policy)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> Scaleway Generative APIs ✅

<sub>by [Scaleway](https://www.scaleway.com/) (one-time credit) · serverless</sub>

- 🎁 **Free:** depends on the model
  - **[GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)**: Part of the Scaleway free tier: every new customer gets 1,000,000 free tokens total (then billed per-million-token rates)
  - **[DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)**: Covered by the 1,000,000 free-token new-customer allowance.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: not stated beyond "we do not collect/read/reuse/analyse" inputs/outputs
- 🤖 **Models (2):** [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3), [DeepSeek V4.1 Flash 1017](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017)
- 🧾 **Needs:** account / API key; a payment method on file
- 📎 **Sources:** [Free terms 1](https://www.scaleway.com/en/docs/generative-apis/faq/) · [Free terms 2](https://www.scaleway.com/en/pricing/model-as-a-service/) · [Free terms 3](https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/) · [Privacy policy](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud Model Studio](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio) ✅

<sub>by [Alibaba Cloud](https://www.alibabacloud.com/) (one-time credit) · Singapore region</sub>

- 🎁 **Free:** New Model Studio accounts (Singapore region only) automatically receive a free quota (typically ~1,000,000 tokens per model) valid 90 days from activation/model release/approval, covering real-time inference only (not batch, fine-tuning, deployment).
  - Free quota has been removed from most older models (for example qwen-max, qwen-plus and qwen3-max); only recently launched models still carry it.
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Inference prompts and responses retained no more than 30 days by default (longer where required by law or for security);
- 🤖 **Models (1):** Varies (newly released Qwen and GLM models)
- 🧾 **Needs:**
  - Alibaba Cloud account with completed account information
  - activate Model Studio in the Singapore region (free quota is Singapore-only)
- 📎 **Sources:** [Free terms](https://www.alibabacloud.com/help/en/model-studio/new-free-quota) · [Privacy policy](https://www.alibabacloud.com/help/en/model-studio/privacy-notice)

### <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction) ❔

<sub>by [SiliconFlow](https://www.siliconflow.com/) (one-time credit)</sub>

- 🎁 **Free:** Pricing FAQ: no minimum commitment, pay for what you use, start with $1 in free credits.
  - No public page names any free model.
- 🛡️ **Privacy:** ❔ Not stated in the public policy
  - Keeps your data: No obligation to store Interaction Data (business/customer data generated through the service) unless required by law or specific service rules.
- 🤖 **Models (1):** [any model (the credit is not tied to a model)](https://www.siliconflow.com/pricing)
- 🧾 **Needs:** account / API key
- 📎 **Sources:** [Free terms](https://www.siliconflow.com/pricing) · [Privacy policy](https://docs.siliconflow.com/en/legals/privacy-policy)

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://console.groq.com/docs/quickstart>
2. <https://openrouter.ai/docs/api_reference/authentication>
3. <https://openrouter.ai/docs/api_reference/limits>
4. <https://aistudio.google.com/docs/api-key>
5. <https://developers.cloudflare.com/workers-ai/get-started/rest-api/>
6. <https://developers.cloudflare.com/workers-ai/platform/pricing/>
7. <https://console.groq.com/docs/overview>
8. <https://groq.com/>
9. <https://console.groq.com/docs/rate-limits>
10. <https://console.groq.com/docs/legal/services-agreement>
11. <https://z.ai/model-api>
12. <https://huggingface.co/zai-org/GLM-4.7-Flash>
13. <https://docs.z.ai/guides/overview/pricing>
14. <https://huggingface.co/zai-org/GLM-4.6V-Flash>
15. <https://docs.z.ai/legal-agreement/privacy-policy>
16. <https://ai.google.dev/gemini-api/docs>
17. <https://aistudio.google.com/>
18. <https://ai.google.dev/gemini-api/docs/pricing>
19. <https://ai.google.dev/gemini-api/docs/rate-limits>
20. <https://ai.google.dev/gemini-api/terms>
21. <https://docs.cohere.com/docs/rate-limits>
22. <https://cohere.com/>
23. <https://cohere.com/privacy>
24. <https://build.nvidia.com/>
25. <https://www.nvidia.com/>
26. <https://www.nvidia.com/en-us/about-nvidia/privacy-policy/>
27. <https://www.cerebras.ai/inference>
28. <https://www.cerebras.ai>
29. <https://www.cerebras.ai/pricing>
30. <https://inference-docs.cerebras.ai/support/rate-limits>
31. <https://www.cerebras.ai/privacy-policy>
32. <https://www.scaleway.com/>
33. <https://huggingface.co/zai-org/GLM-5.3>
34. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1017>
35. <https://www.scaleway.com/en/docs/generative-apis/faq/>
36. <https://www.scaleway.com/en/pricing/model-as-a-service/>
37. <https://www.scaleway.com/en/docs/organizations-and-projects/organization/organization-quotas/>
38. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
39. <https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio>
40. <https://www.alibabacloud.com/>
41. <https://www.alibabacloud.com/help/en/model-studio/new-free-quota>
42. <https://www.alibabacloud.com/help/en/model-studio/privacy-notice>
43. <https://docs.siliconflow.com/en/userguide/introduction>
44. <https://www.siliconflow.com/>
45. <https://www.siliconflow.com/pricing>
46. <https://docs.siliconflow.com/en/legals/privacy-policy>

---

[🏠 Home](../README.md) · [◀ OpenCode free models](05-opencode.md) · [Private free models: free and no training on your data ▶](07-private-models.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

[🏠 Home](../README.md) · [◀ Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md) · [Privacy settings: switch training off ▶](17-privacy-settings.md)

# 🛡️ Privacy: can I trust it with my data?

Every offering in this list carries one mark, taken from the provider's own public policy for the **free** tier. Free and paid tiers often differ.

![The privacy marks and how many offerings carry each](../images/privacy_marks.png)

> 📑 **On this page:** [🏷️ The marks](#%EF%B8%8F-the-marks) · [🧭 Where your prompt goes](#-where-your-prompt-goes) · [⚠️ What the marks cannot promise](#%EF%B8%8F-what-the-marks-cannot-promise) · [📜 Every provider's free-tier policy](#-every-providers-free-tier-policy) · [👉 Next](#-next)

## 🏷️ The marks

- 🔒 **Runs on your own machine**
  - Nothing is sent anywhere
- ✅ **No training**
  - The policy says free-tier prompts and outputs are not used for training
- 🟡 **Opt-out**
  - Used for training unless you switch it off: [how to switch it off](17-privacy-settings.md)
- ❌ **Trains**
  - Free-tier data can be used for training, with no general opt-out
- ❔ **Not stated**
  - The policy does not say: treat it as "may be used"
- ➖ **Not applicable**
  - The tool sends nothing itself; the provider you choose decides

![Does the free tier train on your data? Counts by type of offering](../images/privacy_by_type.png)

## 🧭 Where your prompt goes

![Where your prompt goes: local, cloud with no training, cloud that can train](../images/where_prompt_goes.png)

```mermaid
flowchart LR
  Y(["Your prompt"]) --> L{"Runs on your<br/>machine?"}
  L -->|Yes| S["🔒 Stays with you"]
  L -->|No| C["Sent to the provider's servers"]
  C --> T{"Free-tier policy"}
  T --> A["✅ Not used for training<br/>(may still be kept for abuse checks)"]
  T --> B["🟡 Used unless you opt out"]
  T --> X["❌ Can be used for training"]
```

## ⚠️ What the marks cannot promise

- **Only local models are private by design.**
  - Even a ✅ cloud service still receives your prompt.
- **A policy is not a contract.**
  - Free tiers rarely come with a data processing agreement, and policies change.
  - Most keep data for a while for abuse checks.
- **Routers stack two policies:**
  - the router's own, and
  - the upstream provider's that runs the model.
- **Work data:** follow your employer's rules first.
  - For confidential material, use a [local model](10-run-locally.md) or a paid plan with a signed zero-retention agreement.

## 📜 Every provider's free-tier policy

- **Order:** most private first. A provider with different marks per model appears once per mark.

- ✅ <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> **[Alibaba Cloud](https://www.alibabacloud.com/)** [Alibaba Cloud Model Studio (Singapore region)](https://www.alibabacloud.com/help/en/model-studio/what-is-model-studio): Policy says free-tier data is not used for training ([policy](https://www.alibabacloud.com/help/en/model-studio/privacy-notice))
- ✅ <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> **[Cerebras](https://www.cerebras.ai)** [Cerebras Inference (Free Trial tier)](https://www.cerebras.ai/inference): Policy says free-tier data is not used for training ([policy](https://www.cerebras.ai/privacy-policy))
- ✅ <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> **[Cloudflare](https://www.cloudflare.com/)** [Workers AI (10,000 free Neurons a day, shared across the catalog)](https://developers.cloudflare.com/workers-ai/platform/pricing/): Policy says free-tier data is not used for training ([policy](https://developers.cloudflare.com/workers-ai/platform/data-usage/))
- ✅ <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[DuckDuckGo](https://duckduckgo.com/)** [Duck.ai (duck.ai)](https://duck.ai/): Policy says free-tier data is not used for training ([policy](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy))
- ✅ <img src="../images/logos/groq.png" width="20" height="20" alt=""> **[Groq](https://groq.com/)** [GroqCloud API](https://console.groq.com/docs/overview): Policy says free-tier data is not used for training ([policy](https://console.groq.com/docs/legal/services-agreement))
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [JetBrains AI (AI Assistant), AI Free tier](https://www.jetbrains.com/help/ai-assistant/licensing-and-subscriptions.html): Policy says free-tier data is not used for training ([policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - only if you allow it; detailed data sharing is on by default for non-commercial IDE licenses, with opt-out
- ✅ <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **[JetBrains](https://www.jetbrains.com/)** [Junie (coding agent in JetBrains IDEs via Air, Junie CLI, GitHub/GitLab)](https://junie.jetbrains.com/): Policy says free-tier data is not used for training ([policy](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/))
  - only if you allow it; detailed data sharing is on by default for non-commercial IDE licenses, with opt-out
- ✅ <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> **[Microsoft](https://www.microsoft.com/)** [Microsoft Copilot (free, standalone app)](https://copilot.com/): Policy says free-tier data is not used for training ([policy](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history))
  - updated Copilot app since 8/18/26: prompts, responses and files not used to train foundation models
- ✅ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): Policy says free-tier data is not used for training ([policy](https://opencode.ai/docs/console/models/))
  - Models: DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free, Hy4 flash Free, SubQ Savant 1.4 Free, Muse Ember 1.1 Free, Jev 1.13 Free
- ✅ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Policy says free-tier data is not used for training ([policy](https://openrouter.ai/docs/features/privacy-and-logging))
  - Models: ScaleDown: Toolcall Fast (free), Meta: Muse Ember 1.1 (free), Recursive: Flint Latest (free), Recursive: Flint 1.1 (free), ScaleDown: Toolcall (free), Z.ai: GLM Latest (free) and 3 more
- ✅ <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> **[Scaleway](https://www.scaleway.com/)** Scaleway Generative APIs (serverless): Policy says free-tier data is not used for training ([policy](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/))
- ✅ <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai API platform](https://z.ai/model-api): Policy says free-tier data is not used for training ([policy](https://docs.z.ai/legal-agreement/privacy-policy))
  - API content not used for training except abuse prevention, safety, or feedback you submit
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[Amazon Kiro](https://kiro.dev/)** [Kiro](https://kiro.dev/): Used for training unless you opt out ([policy](https://kiro.dev/docs/privacy-and-security/data-protection/))
- 🟡 <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> **[Anthropic](https://www.anthropic.com/)** [Claude Free](https://claude.com/pricing): Used for training unless you opt out ([policy](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data))
- 🟡 <img src="../images/logos/aws.png" width="20" height="20" alt=""> **[AWS](https://aws.amazon.com/)** [Amazon Q Developer](https://aws.amazon.com/q/developer/pricing/): Used for training unless you opt out ([policy](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/service-improvement.html))
- 🟡 <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> **[DeepSeek](https://www.deepseek.com/)** DeepSeek Chat (chat.deepseek.com): Used for training unless you opt out ([policy](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html))
  - policy lists a right to opt out of training, depending on where you live, by emailing privacy@deepseek.com; no self-serve toggle stated
- 🟡 <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub](https://github.com/)** [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans): Used for training unless you opt out ([policy](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/))
  - opt-out available
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Gemini app Free](https://gemini.google.com/): Used for training unless you opt out ([policy](https://support.google.com/gemini/answer/13594961))
  - Gemini History setting controls training on chat content; temporary chats not used for training; human-reviewed chats kept up to 3 years
- 🟡 <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google](https://www.google.com/)** [Google Antigravity (IDE/CLI)](https://antigravity.google/): Used for training unless you opt out ([policy](https://antigravity.google/terms))
  - Interactions are used to improve Google products and ML unless you change the setting
- 🟡 <img src="../images/logos/mistral.png" width="20" height="20" alt=""> **[Mistral AI](https://mistral.ai/)** [Mistral Vibe (Free plan; chat at chat.mistral.ai)](https://mistral.ai/pricing/): Used for training unless you opt out ([policy](https://mistral.ai/pricing))
- 🟡 <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> **[Moonshot AI](https://www.moonshot.ai/)** [Kimi (kimi.com chat)](https://www.kimi.com/): Used for training unless you opt out ([policy](https://www.kimi.com/en/help/others/data-usage))
  - via support request, not a self-serve toggle
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [ChatGPT Free](https://openai.com/chatgpt/pricing): Used for training unless you opt out ([policy](https://help.openai.com/en/articles/7730893-data-controls-faq))
- 🟡 <img src="../images/logos/openai.png" width="20" height="20" alt=""> **[OpenAI](https://openai.com)** [Codex](https://openai.com/codex): Used for training unless you opt out ([policy](https://openai.com/policies/how-your-data-is-used-to-improve-model-performance/))
- 🟡 <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Used for training unless you opt out ([policy](https://openrouter.ai/docs/guides/privacy/provider-logging))
  - Models: Free Models Router
  - some candidate free endpoints, e.g. NVIDIA and Liquid, log or train on prompts; OpenRouter's free-model training opt-out excludes providers that train
- 🟡 <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> **Perplexity** Perplexity Free (Standard): Used for training unless you opt out ([policy](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity))
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Build (formerly Cursor)](https://cursor.com): Used for training unless you opt out ([policy](https://spacexsi.com/legal/faq))
- 🟡 <img src="../images/logos/xai.png" width="20" height="20" alt=""> **[SpaceX SI (xAI)](https://spacexsi.com)** [Grok Free](https://grok.com/): Used for training unless you opt out ([policy](https://spacexsi.com/legal/faq))
  - not available for unauthenticated use outside EU/UK
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway free tier ($5/month credit, zero-priced models)](https://vercel.com/docs/ai-gateway/pricing): Used for training unless you opt out ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - Models: Arrow 2.5, Flint v1.1, Toolcall, Glyph Cluster, SubQ Savant 1.4, SubQ Snap 1.3
- 🟡 <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway Free Tier (paid-catalog models, $5/month credit)](https://vercel.com/docs/ai-gateway/pricing): Used for training unless you opt out ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
- 🟡 <img src="../images/logos/zai.png" width="20" height="20" alt=""> **[Z.ai](https://z.ai/model-api)** [Z.ai Chat (chat.z.ai)](https://chat.z.ai/): Used for training unless you opt out ([policy](https://docs.z.ai/legal-agreement/privacy-policy))
- ➖ <img src="../images/logos/aider.png" width="20" height="20" alt=""> **[Aider](https://aider.chat)** [Aider CLI](https://aider.chat): Not applicable ([policy](https://aider.chat/docs/llms.html))
  - Aider sends prompts only to the provider you configure, whose policy applies
- ❔ <img src="../images/logos/siliconflow.png" width="20" height="20" alt=""> **[SiliconFlow](https://www.siliconflow.com/)** [SiliconFlow API](https://docs.siliconflow.com/en/userguide/introduction): Not stated in the public policy ([policy](https://docs.siliconflow.com/en/legals/privacy-policy))
  - the public international privacy policy says SiliconFlow has no obligation to store Interaction Data but makes no training statement
- ❌ <img src="../images/logos/qwen.png" width="20" height="20" alt=""> **[Alibaba Qwen](https://qwen.ai/)** [Qwen Chat (chat.qwen.ai)](https://chat.qwen.ai/): Free-tier data can be used for training ([policy](https://qwen.ai/privacypolicy))
  - de-identified content and feedback only; no opt-out control stated in the policy beyond withdrawing consent
- ❌ <img src="../images/logos/cohere.png" width="20" height="20" alt=""> **[Cohere](https://cohere.com/)** [Cohere API (Trial key)](https://docs.cohere.com/docs/rate-limits): Free-tier data can be used for training ([policy](https://cohere.com/privacy))
- ❌ <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** [Gemini Developer API](https://ai.google.dev/gemini-api/docs): Free-tier data can be used for training ([policy](https://ai.google.dev/gemini-api/terms))
- ❌ <img src="../images/logos/kilo-code.png" width="20" height="20" alt=""> **[Kilo Code](https://kilo.ai/)** [Kilo Code (VS Code/JetBrains/CLI) via Kilo Gateway, 'Auto Free'](https://kilo.ai/docs/getting-started/using-kilo-for-free): Free-tier data can be used for training ([policy 1](https://kilo.ai/docs/code-with-ai/agents/auto-model) · [policy 2](https://kilo.ai/docs/gateway/models-and-providers))
  - Auto Free may route to providers that log prompts and outputs and use them to improve their services
- ❌ <img src="../images/logos/meta.png" width="20" height="20" alt=""> **[Meta](https://ai.meta.com/)** [Meta AI (meta.ai / Messenger / Instagram / WhatsApp)](https://ai.meta.com/meta-ai/): Free-tier data can be used for training ([policy](https://www.meta.com/help/artificial-intelligence/943942350800511/))
  - Meta uses your interactions with AIs to improve AI at Meta
- ❌ <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> **[NVIDIA](https://www.nvidia.com/)** [NVIDIA API Catalog / NIM inference endpoints](https://build.nvidia.com/): Free-tier data can be used for training ([policy](https://www.nvidia.com/en-us/about-nvidia/privacy-policy/))
  - trial inputs and outputs recorded to improve NVIDIA products, including AI models
- ❌ <img src="../images/logos/opencode.png" width="20" height="20" alt=""> **[OpenCode](https://opencode.ai/)** [OpenCode Console](https://opencode.ai/console): Free-tier data can be used for training ([policy](https://opencode.ai/docs/console/models/))
  - Models: Big Pickle, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free
  - Tidepool Alpha, Iceman, Flint 1.1 and the NVIDIA Nemotron free endpoints
- ❌ <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** [OpenRouter free models (:free suffix)](https://openrouter.ai/models?max_price=0): Free-tier data can be used for training ([policy](https://openrouter.ai/docs/features/privacy-and-logging))
  - Models: LiquidAI: LFM3-1.7B (free), NVIDIA: Nemotron 3.5 Super VL (free), NVIDIA: Nemotron 3.5 Lightning (free), NVIDIA: Nemotron 3 Ultra (free), NVIDIA: Nemotron 3 Nano Omni (free)
  - model page: prompts and outputs may be retained and used to train Liquid models
  - free endpoint use is logged to improve NVIDIA products and services, per the model page
- ❌ <img src="../images/logos/poe.png" width="20" height="20" alt=""> **[Poe](https://poe.com/explore)** [Poe.com (free tier)](https://poe.com/explore): Free-tier data can be used for training ([policy](https://poe.com/pages/privacy-center))
  - third-party developer bots with a half-shaded shield may be used for training; official bots with a fully shaded shield are not
- ❌ **[Requesty](https://www.requesty.ai/)** [Requesty free plan](https://www.requesty.ai/pricing): Free-tier data can be used for training ([policy](https://www.requesty.ai/privacy))
- ❌ <img src="../images/logos/vercel.png" width="20" height="20" alt=""> **[Vercel](https://vercel.com/)** [AI Gateway free tier ($5/month credit, zero-priced models)](https://vercel.com/docs/ai-gateway/pricing): Free-tier data can be used for training ([policy](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training))
  - Models: Nemotron 3.5 Lightning Free, Beam 1.0 Contributor
  - catalog: the provider may retain prompts and responses for model improvement; no provider marked No Training
  - contributor terms: Reflection may use prompts and outputs to improve its models
- ❌ <img src="../images/logos/windsurf.png" width="20" height="20" alt=""> **[Windsurf (Cognition)](https://cognition.ai)** [Windsurf / Devin](https://devin.ai/desktop): Free-tier data can be used for training ([policy](https://docs.devin.ai/admin/security))
  - opt-out only on paid plans

## 👉 Next

- 🔧 Switch training off where you can: [Privacy settings](17-privacy-settings.md)
- 🔐 Pick a model that does not train: [Private free models](07-private-models.md)

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md) · [Privacy settings: switch training off ▶](17-privacy-settings.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

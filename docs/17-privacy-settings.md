[🏠 Home](../README.md) · [◀ Privacy: can I trust it with my data?](16-privacy.md) · [How good are the free models? ▶](18-rankings.md)

# 🔧 Privacy settings: switch training off

Step-by-step menus to stop a free service from training on your chats, and extra settings for services that already do not train.

> 📑 **On this page:** [🧭 Before you start](#-before-you-start) · [🟡 Trains unless you opt out: how to switch training off](#-trains-unless-you-opt-out-how-to-switch-training-off) · [✅ Already no training: settings that tighten it further](#-already-no-training-settings-that-tighten-it-further)

## 🧭 Before you start

- **Menu names** are copied from each provider's help pages, checked 12/18/26.
  - They move often: follow the source link if one is missing.
- **🟡 services:** the steps below switch training off.
- **✅ services:** already no training; the steps tighten it further.
- **❌ services:** there is no switch. Use a ✅ or 🔒 option instead ([what the marks mean](16-privacy.md)).

## 🟡 Trains unless you opt out: how to switch training off

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub](https://github.com/): [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)

- ⚙️ **Default:** Since 4/24/26, Copilot Free interactions may be used for AI model training unless you opt out.
- 🪜 **Steps:**
  1. Click your profile picture (upper-right) and select Copilot settings.
  2. Find "Allow GitHub to use my data for AI model training".
  3. Set the dropdown to Disabled.
- ⚠️ **Still applies:** Your code is still processed to run the service. An earlier opt-out is kept.
- 📎 **Source:** [Help page 1](https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies) · [Help page 2](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/): Google Antigravity (IDE/CLI), personal Google account

- ⚙️ **Default:** Your interactions are used to improve Google products and models, and may be reviewed by people; the docs do not state the toggle's default for personal accounts.
- 🪜 **Steps:**
  1. Open Settings and go to the Account section.
  2. Turn off "Enable Telemetry".
  3. In the CLI: open "AI credits and feedback" and turn off Enable Telemetry.
- ⚠️ **Still applies:** Google still uses your data to run the service, process feedback and keep Antigravity safe. Some third-party models need telemetry on and keep data 30 days.
- 📎 **Source:** [Help page 1](https://antigravity.google/docs/settings/) · [Help page 2](https://antigravity.google/terms/)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [AWS](https://aws.amazon.com/): Amazon Q Developer Free tier

- ⚙️ **Default:** On the Free Tier, Amazon Q collects your content for service improvement unless you opt out.
- 🪜 **Steps:**
  1. VS Code: Settings > search "Amazon Q: Share Content" > deselect it (also on the Workspace tab if you use workspaces).
  2. JetBrains: Settings > Tools > AWS > Amazon Q > Data sharing > deselect "Share Amazon Q content with AWS".
  3. Eclipse: Settings > Amazon Q > deselect "Share Amazon Q content with AWS" > Apply.
  4. Visual Studio: Tools > Options > AWS Toolkit > Amazon Q > set "Share Amazon Q Content with AWS" to False.
- ⚠️ **Still applies:** The setting is per IDE, so set it in every IDE you use. Telemetry is a separate setting.
- 📎 **Source:** [Help page](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Kiro](https://kiro.dev/): Kiro (Free Tier)

- ⚙️ **Default:** Telemetry and content collection are on by default for Free Tier users.
- 🪜 **Steps:**
  1. Open Settings and select the User sub-tab.
  2. Go to Application > Telemetry and Content.
  3. Uncheck "Data Sharing and Prompt Logging: Content Collection for Service Improvement".
  4. Optional: also uncheck "Data Sharing and Prompt Logging: Usage Analytics And Performance Metrics".
- ⚠️ **Still applies:** Free Tier inputs may still be stored up to 60 days for abuse detection. Some third-party models keep traffic 30 days, and flagged traffic may get human review.
- 📎 **Source:** [Help page](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com): Grok Build (formerly Cursor), free plan

- ⚙️ **Default:** With Privacy Mode off, code data may be stored and used for training; it is on by default only for teams and Enterprise.
- 🪜 **Steps:**
  1. Open Grok Build Settings (Cmd+Shift+J or Ctrl+Shift+J).
  2. Go to General.
  3. Turn Privacy Mode on.
- ⚠️ **Still applies:** With Privacy Mode on, risk classifiers may still store flagged data.
- 📎 **Source:** [Help page 1](https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy) · [Help page 2](https://cursor.com/data-use) · [Help page 3](https://cursor.com/security)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com): Codex in ChatGPT Free

- ⚙️ **Default:** Codex uses your ChatGPT data controls, and data sharing is on by default for Free accounts.
- 🪜 **Steps:**
  1. In ChatGPT on the web, open the profile menu > Settings > Data controls.
  2. Turn off "Improve the model for everyone".
- ⚠️ **Still applies:** Same limits as ChatGPT: feedback you rate can still be used for training.
- 📎 **Source:** [Help page](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com): [ChatGPT Free](https://openai.com/chatgpt/pricing)

- ⚙️ **Default:** On ChatGPT Free, data sharing for model training is on by default.
- 🪜 **Steps:**
  1. Web: profile menu > Settings > Data controls.
  2. Turn off "Improve the model for everyone".
  3. iOS/Android: sidebar > profile icon > Settings > Data controls.
  4. Signed out: change it in Settings; it is saved in that browser.
- ⚠️ **Still applies:** Thumbs up or down feedback makes that whole chat usable for training. Saved chats are not deleted, and Temporary Chats are kept up to 30 days.
- 📎 **Source:** [Help page](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> [Anthropic](https://www.anthropic.com/): [Claude Free](https://claude.com/pricing)

- ⚙️ **Default:** You choose at sign-up or in a pop-up whether your chats help train Claude.
- 🪜 **Steps:**
  1. Open Settings > Privacy.
  2. Under "Help Improve our AI models", turn the toggle off.
- ⚠️ **Still applies:** Chats flagged for safety can still be used for trust and safety and kept up to 2 years. Feedback you send is kept 5 years and may be used for training.
- 📎 **Source:** [Help page 1](https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings) · [Help page 2](https://www.anthropic.com/news/updates-to-our-consumer-terms)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/): [Gemini app Free](https://gemini.google.com/)

- ⚙️ **Default:** If you are 18 or over, Gemini History is on by default.
- 🪜 **Steps:**
  1. On gemini.google.com, open Settings > Gemini History.
  2. Click On, then Turn off (or Turn off and delete history).
- ⚠️ **Still applies:** Chats are still saved about 2 months, and Google uses chats to respond and protect, including with human reviewers. Human-reviewed chats are kept up to 3 years.
- 📎 **Source:** [Help page 1](https://support.google.com/gemini/answer/13278892) · [Help page 2](https://support.google.com/gemini/answer/13594961)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com): [Grok Free](https://grok.com/)

- ⚙️ **Default:** Grok may use your content for training unless you turn it off.
- 🪜 **Steps:**
  1. Grok.com: Settings > Data > turn off "Improve the Model".
  2. Mobile app: Settings > Data Controls > turn off "Improve the model".
  3. Or use Private Chat (ghost icon, top right) for a single chat.
- ⚠️ **Still applies:** Opting out applies to new chats only. Feedback you send can still be used, and authorized staff may review chats.
- 📎 **Source:** [Help page](https://spacexsi.com/legal/faq)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek](https://www.deepseek.com/): DeepSeek Chat

- ⚙️ **Default:** De-identified inputs and outputs may be used to improve the service unless you turn it off.
- 🪜 **Steps:**
  1. In DeepSeek settings, turn off "Improve the model for everyone".
  2. Or email privacy@deepseek.com to use your right to opt out of training.
- ⚠️ **Still applies:** Chats are still stored in the People's Republic of China and kept as long as you have an account.
- 📎 **Source:** [Help page 1](https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html) · [Help page 2](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Moonshot AI](https://www.moonshot.ai/): Kimi (kimi.com)

- ⚙️ **Default:** Kimi may use de-identified chats for model training; there is no in-app switch.
- 🪜 **Steps:**
  1. Email customer support at support@moonshot.cn and ask to opt out of model training.
  2. Verify your identity; the opt-out is registered within 1-5 working days.
- ⚠️ **Still applies:** The opt-out is for the whole account only, not per chat or per file. Once registered, both past and new chats are excluded from training.
- 📎 **Source:** [Help page](https://www.kimi.com/en/help/others/data-usage)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral AI](https://mistral.ai/): Mistral Vibe (formerly Le Chat) Free plan

- ⚙️ **Default:** Vibe users are not opted out of training by default.
- 🪜 **Steps:**
  1. Open the Admin panel and select Vibe under the Manage section.
  2. Under Privacy, turn off "Allow your interactions to be used to train our models".
  3. Mobile: Settings > Data & Account Controls > deselect "Enable data sharing".
  4. API: Admin panel > Privacy > turn off the "Anonymous improvement data" toggle.
- ⚠️ **Still applies:** The Vibe and API toggles are separate, so turning off one does not turn off the other.
- 📎 **Source:** [Help page](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> Perplexity: Perplexity Free

- ⚙️ **Default:** For Free users, AI Data Retention is on by default.
- 🪜 **Steps:**
  1. Open Settings and go to the Preferences page.
  2. Under Artificial Intelligence, find the AI data retention toggle.
  3. Turn it off.
- ⚠️ **Still applies:** Only data after the opt-out is covered, and earlier training data cannot be removed. Data may still be processed for service operation, legal compliance and product improvement.
- 📎 **Source:** [Help page](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api): Z.ai Chat (Consumer Services, GLM models)

- ⚙️ **Default:** Z.ai may use de-identified chats and files to improve products and train models.
- 🪜 **Steps:**
  1. Opt out in your Z.ai settings (the policy does not name the setting).
  2. Or email user_feedback@z.ai to opt out.
- ⚠️ **Still applies:** Opting out does not affect your use of the service. The policy does not say whether past data is removed.
- 📎 **Source:** [Help page](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/): OpenRouter free models

- ⚙️ **Default:** Data collection is set to "allow" by default, so free models can route to providers that store data and may train on it.
- 🪜 **Steps:**
  1. Open Privacy settings (openrouter.ai/settings/privacy); free and paid models have separate settings.
  2. Turn off providers that may train on your data.
  3. Or add provider.data_collection: "deny" to a single request.
- ⚠️ **Still applies:** Many free models are offered only by providers that train, so they may stop working. Providers with unknown policies are treated as storing and training.
- 📎 **Source:** [Help page 1](https://openrouter.ai/docs/guides/routing/provider-selection) · [Help page 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [Vercel](https://vercel.com/): AI Gateway free tier (zero-priced models)

- ⚙️ **Default:** By default the Gateway does not filter providers by whether they train on prompts.
- 🪜 **Steps:**
  1. Add disallowPromptTraining: true to providerOptions.gateway in each request.
  2. This works on the free tier at no extra charge.
- ⚠️ **Still applies:** Team-wide restrictions and ZDR need a paid plan or purchased credits. Short-lived provider prompt caches do not count as retention.
- 📎 **Source:** [Help page](https://vercel.com/docs/ai-gateway/security-and-compliance/zdr)

## ✅ Already no training: settings that tighten it further

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/): OpenCode Zen (Console)

- ⚙️ **Default:** Most models use zero data retention and no training, but some free models are exceptions.
- 🪜 **Steps:**
  1. Check the Privacy list on the Zen models page before picking a free model.
  2. Avoid Big Pickle, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Muse Ember 1.1 Free, SubQ Savant 1.4 Free, Nemotron 3.5 Lightning Free and Nemotron 3.5 Super VL Free if you do not want your data kept or used.
  3. To hide free models, set OPENCODE_DISABLE_FREE_MODELS=1 on the server, or run: opencode service set env OPENCODE_DISABLE_FREE_MODELS 1
- ⚠️ **Still applies:** The exception models may keep data (for example 30 days) or use it to improve models. Paid zero-retention models still go through the model provider.
- 📎 **Source:** [Help page 1](https://opencode.ai/docs/console/models/) · [Help page 2](https://opencode.ai/docs/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/): JetBrains AI / Junie (IDE data sharing)

- ⚙️ **Default:** Detailed code-related data collection is on by default only with a non-commercial license; other licenses have it off.
- 🪜 **Steps:**
  1. In the IDE, open Settings / Appearance & Behavior / System Settings / Data Sharing.
  2. Clear "Send detailed code-related data".
  3. Repeat in each IDE and on each machine you use.
- ⚠️ **Still applies:** The setting is per IDE and per machine. When on, data can be used to train JetBrains models such as Mellum.
- 📎 **Source:** [Help page](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/): Microsoft Copilot (free app)

- ⚙️ **Default:** The new Copilot app (copilot.com and updated apps, from 8/18/26) does not use your chats or files to train foundation models.
- 🪜 **Steps:**
  1. Use copilot.com or update the Copilot app to the new version.
  2. Optional: in Settings > Personalization, turn off "Saved memories" (Manage > Delete all memories) and "Allow ads personalization".
  3. On an older, not-yet-updated app: opt out of model training on your conversation and voice activity in Copilot's privacy settings.
- ⚠️ **Still applies:** Chats are still saved in your activity history until you delete them. Older app versions train by default outside the excluded countries and account types.
- 📎 **Source:** [Help page 1](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history) · [Help page 2](https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls) · [Help page 3](https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/): Duck.ai

- ⚙️ **Default:** Recent chats are saved only on your device, and DuckDuckGo removes your IP address; model providers agree to no training.
- 🪜 **Steps:**
  1. Disable chat history at any time in Duck.ai settings.
  2. To delete saved chats, use the Fire Button inside Duck.ai (the browser's main Fire Button does not clear them by default).
  3. Leave Sync & Backup off if you do not want chats synced.
- ⚠️ **Still applies:** Feedback you choose to share is stored and reviewed. Chats may be kept where required by law or to combat malicious use.
- 📎 **Source:** [Help page 1](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy) · [Help page 2](https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/): [GroqCloud API](https://console.groq.com/docs/overview)

- ⚙️ **Default:** Groq does not keep your prompts by default, but logs may be kept up to 30 days for troubleshooting or abuse checks.
- 🪜 **Steps:**
  1. Open Data Controls in GroqCloud settings (console.groq.com/settings/data-controls).
  2. Enable Zero Data Retention, for all features or per feature.
- ⚠️ **Still applies:** Batch files are kept 30 days and fine-tuning data until you delete it.
- 📎 **Source:** [Help page](https://console.groq.com/docs/your-data)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai): Cerebras Inference (Free Trial and paid)

- ⚙️ **Default:** Cerebras does not keep your inputs and outputs, so no setting is needed.
- 🪜 **Steps:**
  1. No action needed: inference inputs and outputs are not retained.
- ⚠️ **Still applies:** Account and billing data are still collected under the privacy policy.
- 📎 **Source:** [Help page 1](https://www.cerebras.ai/privacy-policy) · [Help page 2](https://www.cerebras.ai/cloud)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/): Scaleway Generative APIs

- ⚙️ **Default:** Zero data retention applies by default and your data is not used for training.
- 🪜 **Steps:**
  1. No action needed for prompts and responses.
  2. Use Dedicated Deployments if you do not want misuse or error requests stored.
  3. Use the privacy section of your account or privacy@scaleway.com for data requests.
- ⚠️ **Still applies:** Anonymized usage metadata is kept up to 6 months, and caching cannot be turned off. On Serverless, misuse or error requests may be stored up to two weeks.
- 📎 **Source:** [Help page](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api): Z.ai API platform (Business/API Services)

- ⚙️ **Default:** API content is not used for training, except for abuse, safety, or feedback you submit.
- 🪜 **Steps:**
  1. No action needed for the API.
  2. In ZCode, the Optimization Program is off by default; to withdraw, go to Settings - General and turn off the Optimization Program.
- ⚠️ **Still applies:** Content can still be used for abuse and safety checks and for feedback or troubleshooting you submit.
- 📎 **Source:** [Help page 1](https://docs.z.ai/legal-agreement/privacy-policy) · [Help page 2](https://zcode.z.ai/en/privacy)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/): Model Studio (Singapore region, API)

- ⚙️ **Default:** Prompts and responses are kept no more than 30 days and are not used for training without your permission.
- 🪜 **Steps:**
  1. Enterprise customers can ask their account manager for Zero Data Retention.
  2. ZDR is set per workspace.
- ⚠️ **Still applies:** ZDR keeps a 24-hour encrypted cache, does not cover third-party models or stateful features, and does not turn off content security review. Data can be kept longer if law or security requires.
- 📎 **Source:** [Help page](https://www.alibabacloud.com/help/en/model-studio/data-retention-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/): OpenRouter (all models)

- ⚙️ **Default:** OpenRouter itself does not store your prompts unless you turn on logging; ZDR routing is off by default.
- 🪜 **Steps:**
  1. Open Privacy settings (openrouter.ai/settings/privacy).
  2. Turn on Zero Data Retention globally or per model group (Anthropic, OpenAI, Google, SpaceXSI, All other models).
  3. For Google and All other models, choose "ZDR only" instead of "Allow Safety Retention".
  4. Or add zdr: true to a single request.
- ⚠️ **Still applies:** ZDR does not cover plugins or tools such as web search. Self-serve accounts allow Safety Retention by default.
- 📎 **Source:** [Help page 1](https://openrouter.ai/docs/guides/features/zdr) · [Help page 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/): Workers AI

- ⚙️ **Default:** Workers AI does not train on your data and keeps no data for standard inference, but AI Gateway logs are on by default.
- 🪜 **Steps:**
  1. In the dashboard, go to AI Gateway > Settings for your gateway.
  2. Change the Logs setting to turn logging off.
  3. Or send the header cf-aig-collect-log: false per request.
- ⚠️ **Still applies:** Stateful features (R2, KV, Gateway caching, batch) store data. Unified Billing requests are always logged (metadata only).
- 📎 **Source:** [Help page 1](https://developers.cloudflare.com/workers-ai/platform/data-usage/) · [Help page 2](https://developers.cloudflare.com/ai-gateway/observability/logging/)

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://github.com/>
2. <https://docs.github.com/en/copilot/get-started/plans>
3. <https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies>
4. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
5. <https://www.google.com/>
6. <https://antigravity.google/docs/settings/>
7. <https://antigravity.google/terms/>
8. <https://aws.amazon.com/>
9. <https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html>
10. <https://kiro.dev/>
11. <https://kiro.dev/docs/privacy-and-security/data-protection/>
12. <https://spacexsi.com>
13. <https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy>
14. <https://cursor.com/data-use>
15. <https://cursor.com/security>
16. <https://openai.com>
17. <https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt>
18. <https://openai.com/chatgpt/pricing>
19. <https://www.anthropic.com/>
20. <https://claude.com/pricing>
21. <https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings>
22. <https://www.anthropic.com/news/updates-to-our-consumer-terms>
23. <https://gemini.google.com/>
24. <https://support.google.com/gemini/answer/13278892>
25. <https://support.google.com/gemini/answer/13594961>
26. <https://grok.com/>
27. <https://spacexsi.com/legal/faq>
28. <https://www.deepseek.com/>
29. <https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html>
30. <https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html>
31. <https://www.moonshot.ai/>
32. <https://www.kimi.com/en/help/others/data-usage>
33. <https://mistral.ai/>
34. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
35. <https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity>
36. <https://z.ai/model-api>
37. <https://docs.z.ai/legal-agreement/privacy-policy>
38. <https://openrouter.ai/>
39. <https://openrouter.ai/docs/guides/routing/provider-selection>
40. <https://openrouter.ai/docs/guides/privacy/provider-logging>
41. <https://vercel.com/>
42. <https://vercel.com/docs/ai-gateway/security-and-compliance/zdr>
43. <https://opencode.ai/>
44. <https://opencode.ai/docs/console/models/>
45. <https://opencode.ai/docs/models/>
46. <https://www.jetbrains.com/>
47. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
48. <https://www.microsoft.com/>
49. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history>
50. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls>
51. <https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot>
52. <https://duckduckgo.com/>
53. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
54. <https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats>
55. <https://groq.com/>
56. <https://console.groq.com/docs/overview>
57. <https://console.groq.com/docs/your-data>
58. <https://www.cerebras.ai>
59. <https://www.cerebras.ai/privacy-policy>
60. <https://www.cerebras.ai/cloud>
61. <https://www.scaleway.com/>
62. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
63. <https://zcode.z.ai/en/privacy>
64. <https://www.alibabacloud.com/>
65. <https://www.alibabacloud.com/help/en/model-studio/data-retention-policy>
66. <https://openrouter.ai/docs/guides/features/zdr>
67. <https://www.cloudflare.com/>
68. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
69. <https://developers.cloudflare.com/ai-gateway/observability/logging/>

---

[🏠 Home](../README.md) · [◀ Privacy: can I trust it with my data?](16-privacy.md) · [How good are the free models? ▶](18-rankings.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

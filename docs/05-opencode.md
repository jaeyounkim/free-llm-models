[🏠 Home](../README.md) · [◀ Free coding agents and IDEs](04-coding-tools.md) · [Free model APIs ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode free models

[OpenCode](https://opencode.ai/docs/) is a coding agent for the terminal. It offers a rotating set of models for free, for a limited time. This page answers two questions per model: **how much can I use it**, and **does it keep or train on my code**.

![OpenCode free models: how much is free and what happens to your data](../images/opencode_models.png)

> 📑 **On this page:** [⏱️ How much is free](#%EF%B8%8F-how-much-is-free) · [🔐 Which ones protect your data](#-which-ones-protect-your-data) · [📋 Every free model](#-every-free-model) · [▶️ Start in 3 steps](#%EF%B8%8F-start-in-3-steps)

## ⏱️ How much is free

- **No numbers are published.**
  - [OpenCode's model list](https://opencode.ai/docs/console/models/) states no requests-per-day or tokens-per-day limit for its free models.
  - Each one is free "for a limited time" and can be removed or become paid without a fixed date.
- **Some have their own daily cap.**
  - Where OpenCode says a model has a daily request limit, the exact number is not published either.
- **Practical tip:** if a free model stops answering or disappears,
  - type `/models`, and
  - pick another one marked Free.

## 🔐 Which ones protect your data

```mermaid
flowchart LR
  P(["Your prompt and code"]) --> O["OpenCode Console<br/>hosted in the US and EU"]
  O --> G["✅ Most models<br/>zero retention, no training"]
  O --> X["❌ Listed exceptions<br/>data may be kept and used<br/>to improve the model"]
```

- ✅ **Safe to use with your own code**
  - The model's provider keeps nothing and does not train.
- ❌ **Avoid for anything private**
  - Models OpenCode lists as exceptions.
  - During their free period, your prompts may be kept and used to improve the model.
- ❔ **Not stated**
  - OpenCode's privacy list does not mention the model: treat it as "may be used".

## 📋 Every free model

**On this list (12):**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-): by DeepSeek
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-): by Xiaomi
- ✅ [Hy4 flash Free](#hy4-flash-free-): by Not disclosed on OpenCode's page (no maker site identified)
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-): by Not disclosed on OpenCode's page (no maker site identified)
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-): by Not disclosed on OpenCode's page
- ✅ [Jev 1.13 Free](#jev-113-free-): by TypeSafe AI
- ❌ [Big Pickle](#big-pickle-): by Not disclosed (OpenCode calls it a "stealth model"; no maker page found)
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-): by Not disclosed (OpenCode calls it a "stealth model")
- ❌ [Iceman Free](#iceman-free-): by Not disclosed (OpenCode calls it a "stealth model")
- ❌ [Flint 1.1 Free](#flint-11-free-): by Not disclosed on OpenCode's page (no maker site identified)
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-): by NVIDIA
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-): by NVIDIA

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric request/token cap published by OpenCode.
  - 👍 Good for: Coding and long-horizon agent / computer-use tasks (parallel tool calls, faster task completion), per DeepSeek's own release notes
  - 📏 Context: Not stated by OpenCode for the free endpoint. DeepSeek's own news page (api-docs.deepseek.com) describes V4.1-Flash-1214 as an agentic, long-horizon model but does not state a context-window number on that page.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (provider policy)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://api-docs.deepseek.com/news/news261214/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>by Xiaomi</sub>

- 🎁 **Free:** Available on OpenCode for a limited time while the team collects feedback. No numeric OpenCode-specific cap published.
  - 👍 Good for: Full-modality, high-intelligence, low-cost reasoning model, described by Xiaomi as the best balance for high-frequency calls and large-scale tasks in professional workflows
  - 📏 Context: Xiaomi's own product page for MiMo-V2.6-Flash states Context Window 1M tokens, Max Output 128K tokens (this is Xiaomi's general API page, not confirmed as OpenCode's free-tier figure)
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (default Console policy; not listed among the privacy exceptions)
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Hy4 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>by Not disclosed on OpenCode's page (no maker site identified)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (provider policy)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by Not disclosed on OpenCode's page (no maker site identified)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time, with its own daily request limit (exact number not published by OpenCode)
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Not used for training, but requests are retained and may be reviewed by the provider to detect misuse (retention length not stated)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by Not disclosed on OpenCode's page</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. Only available in certain regions. No numeric cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: Only available in certain regions (regions not named)
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: 30 days
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>by TypeSafe AI</sub>

- 🎁 **Free:** Available on OpenCode for a limited time. No numeric cap published. A paid Jev 1.13 is also listed at $0.042 per 1M input tokens, with output listed as Free.
  - 👍 Good for: Fast, structured decisions, not text generation: it answers typed yes/no, multiple-choice and score questions about a state. Called on the System One endpoint with a Console API key, per OpenCode's docs
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ✅ Policy says free-tier data is not used for training
  - Keeps your data: Zero retention (default Console policy; not listed among the privacy exceptions)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model"; no maker page found)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric request/token cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Data collected during the free period may be used to improve the model (duration not stated)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model")</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: During its free period, collected data is retained and used to improve the model (duration not stated)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed (OpenCode calls it a "stealth model")</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: During its free period, collected data is retained and used to improve the model (duration not stated)
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>by Not disclosed on OpenCode's page (no maker site identified)</sub>

- 🎁 **Free:** Free on OpenCode for a limited time. No numeric cap published.
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: 30 days; during the free period, collected data may be used to improve the model
- 📎 **Sources:** [Model list](https://opencode.ai/docs/console/models/) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>by [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **Free:** Available on OpenCode for a limited time (NVIDIA free endpoint, trial use only). No numeric OpenCode-specific cap published.
  - 👍 Good for: Long-running autonomous agents, sub-agent workhorse deployments, and agentic workflows (also supports coding languages), per NVIDIA's own model card
  - 📏 Context: Up to 1M tokens, per NVIDIA's own model card for nemotron-3.5-lightning-30b-a3b
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Trial use only, do not submit personal or confidential data; usage is logged for security and to improve NVIDIA products; logged session data for improvement purposes is not linked to your identity or a persistent identifier
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [Privacy source](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>by [NVIDIA](https://www.nvidia.com/)</sub>

- 🎁 **Free:** Available on OpenCode for a limited time (NVIDIA free endpoint, trial use only). No numeric OpenCode-specific cap published.
  - 👍 Good for: Efficient deployment of text and vision-language agents (accepts text, images and video), per NVIDIA's own model card
  - 📏 Context: Up to 1M tokens, per NVIDIA's own model card for nemotron-3.5-super-vl-120b-a12b
  - ⏳ Free until: Limited time, no end date published
  - 🌍 Regions: None stated
- 🛡️ **Privacy:** ❌ Free-tier data can be used for training
  - Keeps your data: Trial use only, do not submit personal or confidential data; usage is logged for security and to improve NVIDIA products; logged session data for improvement purposes is not linked to your identity or a persistent identifier
- 📎 **Sources:** [Model list 1](https://opencode.ai/docs/console/models/) · [Model list 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [Privacy source](https://opencode.ai/docs/console/models/)

## ▶️ Start in 3 steps

1. **Install**
   - `curl -fsSL https://opencode.ai/v2/install | bash`
   - Other ways: the [OpenCode README](https://github.com/anomalyco/opencode)
2. **Run** `opencode` in your project folder.
3. **Pick a model:** type `/models` and choose a ✅ model marked Free ([model list](https://opencode.ai/docs/console/models/)).

- 💳 **Already pay for Copilot or another provider?**
  - Connect it in the same `/models` list: see [Use with paid tools](09-with-paid-tools.md).

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Free coding agents and IDEs](04-coding-tools.md) · [Free model APIs ▶](06-free-apis.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

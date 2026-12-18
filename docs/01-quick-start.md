[🏠 Home](../README.md) · [Glossary: the words on these pages, in plain English ▶](02-glossary.md)

# 🚀 Quick start: use a free model in 5 minutes

Pick the path that matches what you want to do. Each one takes 2 to 4 steps, with commands copied from the official docs.

```mermaid
flowchart LR
  S(["What do you want?"]) --> A["💬 Chat in a browser<br/>Path 1"]
  S --> B["🧑‍💻 Code in the terminal<br/>Path 2"]
  S --> C["🧩 Code in VS Code<br/>Path 3"]
  S --> D["🔌 Call an API from a script<br/>Path 4"]
  S --> E["🔒 Keep everything on my machine<br/>Path 5"]
```

Marks: 🔒 fully local, ✅ no training on your data, 🟡 trains unless you [opt out](02-glossary.md#opt-out), ❌ trains, no opt-out. [What the marks mean](16-privacy.md).

![The privacy marks used throughout this guide](../images/privacy_marks.png)

> 📑 **On this page:** [1. Chat in a browser, no install](#1-chat-in-a-browser-no-install) · [2. Code in the terminal with OpenCode, no account](#2-code-in-the-terminal-with-opencode-no-account) · [3. Code in VS Code for free](#3-code-in-vs-code-for-free) · [4. Call a free API from a script](#4-call-a-free-api-from-a-script) · [5. Run a model fully privately on your own machine](#5-run-a-model-fully-privately-on-your-own-machine) · [Troubleshooting (from official docs only)](#troubleshooting-from-official-docs-only)

## 1. Chat in a browser, no install

**Which one should I pick?** Anyone who wants to paste a question into a browser right now, with no account and no training on your chats.

- <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> **[Duck.ai](https://duck.ai)** (duck.ai): ✅ no training, no account needed
  1. Go to [duck.ai](https://duck.ai) and start typing.
     - No sign-up, no login.
  2. Pick a model from the model switcher.
     - Options: GPT-6 Luna, GPT-5.4 mini, Claude Haiku 5.5, Mistral Small 4, gpt-oss-120b, or Gemma 4 31B.
  3. Free use has a daily limit.
     - To clear chats even locally, use the in-app Fire Button (Duck.ai's own, not the browser's main one).
  - **Privacy:** already off by default. DuckDuckGo's help page states that by default Duck.ai "does not record or store any of your chats," and model providers agree to "never use your Duck.ai conversations to train their models," so there is no toggle to flip.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Gemini app](https://gemini.google.com)** (gemini.google.com): 🟡 trains unless you opt out, needs a Google account
  1. Go to [gemini.google.com](https://gemini.google.com) and sign in with a Google account.
  2. Use Auto mode.
     - Free has no manual model picker (Auto routes some prompts to Gemini 4 Hydrogen, others to a lighter model).
  3. To [opt out](02-glossary.md#opt-out) of training: Settings > Gemini History > turn History Off (or "Turn off and delete history").
     - Even with History off, Google still keeps chats about 2 months, and human-reviewed chats up to 3 years.

## 2. Code in the terminal with OpenCode, no account

**Which one should I pick?** Developers who want a coding agent in the terminal without signing up for anything, as long as they stick to the free-marked models.

1. Install: `curl -fsSL https://opencode.ai/v2/install | bash`
   - Alternatives: `brew install anomalyco/tap/opencode-v2`, `npm install -g @opencode/cli`.
2. Run `opencode` in your project folder.
   - Free models need no account; only run `/connect` and sign in if you want a paid provider too.
3. Type `/models` and pick a model marked "Free" (most end in the word Free).
   - Prefer a ✅ model: the [OpenCode page](05-opencode.md) shows how much each free model gives you and whether it keeps your data.

## 3. Code in VS Code for free

**Which one should I pick?** Anyone who already lives in VS Code and wants Copilot's free tier, or a card-free alternative with more monthly budget.

- <img src="../images/logos/github.png" width="20" height="20" alt=""> **[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)**
  1. In VS Code, select **Sign In** in the title bar.
     - Or the Copilot icon in the Status Bar, or Accounts menu > "Sign in to use GitHub Copilot".
  2. Sign in with a GitHub account.
     - Without a paid Copilot plan, you are automatically enrolled in Copilot Free.
  3. GitHub's own docs: Copilot Free is "Limited to 2000 completions per month," plus a monthly allowance of AI credits for chat.
  - **Privacy** (🟡, opt-out available): since 4/24/26 Copilot Free interactions may train GitHub's AI models unless you [opt out](02-glossary.md#opt-out).
    - To opt out: click your profile picture (top-right) > Copilot settings > find "Allow GitHub to use my data for AI model training" > set to Disabled.

- <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> **JetBrains Junie Lite** (works across JetBrains IDEs)
  1. Install: `curl -fsSL https://junie.jetbrains.com/install.sh | bash`
     - Or open Air in your JetBrains IDE, where Junie is already selected.
  2. No card needed.
     - Junie's own page says "Free with your JetBrains account. No card." The offer is valid until 12/31/26, and terms and models may change.
  3. Give it a task; it reads the code, writes a plan, makes the change and runs tests.

## 4. Call a free API from a script

**Which one should I pick?** Developers writing their own script or app who want an OpenAI-compatible [`base_url`](02-glossary.md#base-url) + [API key](02-glossary.md#api-key), either many free models in one place (OpenRouter) or Google's strongest free model (AI Studio, which trains on your data).

- <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> **[OpenRouter](https://openrouter.ai/)** (a `:free` model, mark varies by model, pick a ✅ one if you care about training)
  1. Sign in and create a key at `openrouter.ai/keys`.
  2. Send it as a Bearer token, per OpenRouter's own auth docs ("Send one credential per request in the Authorization header as `Bearer <credential>`").
```bash
curl https://openrouter.ai/api/v1/chat/completions \
  -H "Authorization: Bearer $OPENROUTER_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "google/gemma-4-31b-it:free", "messages": [{"role": "user", "content": "Hello"}]}'
```
  3. Default: data collection is set to "allow," so free models can route through providers that may train.
     - Turn it off at openrouter.ai/settings/privacy, or add `"provider": {"data_collection": "deny"}` to a single request.

- <img src="../images/logos/google.png" width="20" height="20" alt=""> **[Google AI Studio](https://aistudio.google.com/)** (Gemini API free tier, [how to get an API key](https://aistudio.google.com/docs/api-key)): ❌ trains, no opt-out
  1. Sign in and create a key at `aistudio.google.com/apikey` ([how](https://aistudio.google.com/docs/api-key)).
  2. Google's own OpenAI-compatibility docs give this exact call:
```bash
curl "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $GEMINI_API_KEY" \
  -d '{"model": "gemini-4-hydrogen", "messages": [{"role": "user", "content": "Explain to me how AI works"}]}'
```
  3. There is no opt-out switch for the free tier; treat anything you send as usable for training.

## 5. Run a model fully privately on your own machine

**Which one should I pick?** Anyone with confidential data, or anyone who just wants a model with no account, no internet dependency and no [rate limit](02-glossary.md#rate-limit), at the cost of needing a decent machine.

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** 🔒
  1. Install.
     - macOS and Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows (PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. Run a small model: `ollama run gpt-oss:20b`.
  3. RAM guidance, straight from Ollama's gpt-oss model page:
     - The 20B model needs "as little as 16GB memory."
     - The larger 120B model needs a single 80GB GPU.
     - Check the memory you have before picking a size.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **[LM Studio](https://lmstudio.ai/download)** 🔒
  1. Download LM Studio from [lmstudio.ai/download](https://lmstudio.ai/download).
  2. Open the Discover tab (⌘+2 on Mac, Ctrl+2 on Windows/Linux, per LM Studio's own docs), search for a small model such as Gemma or Qwen.
  3. Choose a 4-bit [quantized](02-glossary.md#quantization) download ("Choose a 4-bit option or higher if your machine is capable enough for running it") and load it.
     - LM Studio's docs do not publish a specific RAM number for this step; use Ollama's 16GB gpt-oss-20b figure above as a rough reference point for a similarly sized model.

## Troubleshooting (from official docs only)

- **Duck.ai: blocked immediately after starting a chat**
  - DuckDuckGo's help page: this can happen "due to the way we anonymously enforce usage limits," especially on a VPN or cellular network.
  - Try switching VPN location or switching from cellular to WiFi. Free use has a daily limit.
- **OpenRouter: 429 / rate limited**
  - OpenRouter's rate-limits docs show a per-account limit on free models: 20 requests a minute, 50 requests a day.
  - This rises to 1,000 requests a day once you have bought $10 of credits.
- **Groq: rate limit error**
  - Groq's rate-limits docs: each free model is capped per organization, for example gpt-oss-120b at 10 requests/minute and 100 requests/day.
  - Wait for the per-minute or per-day reset.
- **GitHub Copilot Free: "completions limit reached"**
  - GitHub's own plans page: Copilot Free is "Limited to 2000 completions per month."
  - It resets the next month or requires upgrading.
- **OpenCode / OpenRouter: a free model disappeared**
  - OpenCode's Console models docs say each free model is free "for a limited time."
  - Re-run `/models` (OpenCode) or re-check the models list (OpenRouter) for a current free name.

## 📚 Sources

Every public page this section cites, opened and checked:

1. <https://duck.ai>
2. <https://gemini.google.com>
3. <https://docs.github.com/en/copilot/get-started/plans>
4. <https://openrouter.ai/>
5. <https://aistudio.google.com/>
6. <https://aistudio.google.com/docs/api-key>
7. <https://lmstudio.ai/download>

---

[🏠 Home](../README.md) · [Glossary: the words on these pages, in plain English ▶](02-glossary.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

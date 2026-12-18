# 🆓 Free LLM Models

🌐 **English** · [한국어](ko/README.md) · [简体中文](zh/README.md)

**Every free way to use an AI model today: in the cloud on a free plan, or on your own computer with an open-weight model. How much you get, how good it is, and whether your data stays private.**

<p>
<img src="images/logos/opencode.png" width="36" height="36" alt="OpenCode">
<img src="images/logos/github.png" width="36" height="36" alt="GitHub Copilot">
<img src="images/logos/google.png" width="36" height="36" alt="Google">
<img src="images/logos/openrouter.png" width="36" height="36" alt="OpenRouter">
<img src="images/logos/groq.png" width="36" height="36" alt="Groq">
<img src="images/logos/cloudflare.png" width="36" height="36" alt="Cloudflare">
<img src="images/logos/ollama.png" width="36" height="36" alt="Ollama">
</p>

Public sources only: every card links to the official page it came from. Re-checked every hour. **Last updated 12/18/26.**

## 🧭 Two ways to use a free model

```mermaid
flowchart TD
  A{"Can your data leave<br/>your machine?"} -->|"Yes"| B{"What do you need?"}
  A -->|"No, it is confidential"| L{"Which computer?"}
  B -->|Chat| D["💬 Duck.ai ✅<br/>Gemini app 🟡"]
  B -->|Code| C["🧑‍💻 OpenCode, Copilot Free,<br/>Junie Lite, Antigravity"]
  B -->|"API for a script"| E["🔌 Groq ✅<br/>OpenRouter, Google AI Studio"]
  L -->|"NVIDIA GPU"| N["🟩 NVIDIA guide"]
  L -->|"AMD GPU or Ryzen AI"| M["🟥 AMD guide"]
  L -->|"Mac"| P["🍎 Mac guide"]
```

- ☁️ **In the cloud:** nothing to install, but your prompts go to a provider. Check the privacy mark first.
- 💻 **On your own computer:** fully private 🔒 and no usage limit, but you need enough memory.

## 👉 I want to...

- 🚀 **Try something in 5 minutes**
  - [Quick start](docs/01-quick-start.md): 5 paths, 2 to 4 steps each
- 💬 **Chat privately**
  - **[Duck.ai](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy)** ✅: see [chat apps](docs/03-chat-apps.md)
- 🧑‍💻 **Code for free**
  - In the terminal: [OpenCode](docs/05-opencode.md), and which models keep your data
  - In VS Code or JetBrains: **[Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡 or **[Junie Lite](https://junie.jetbrains.com/)** ✅ (data sharing is on by default for non-commercial licenses, with opt-out): see [coding tools](docs/04-coding-tools.md)
- 🔌 **Call an API that does not train on my data**
  - **[Groq](https://console.groq.com/docs/quickstart)** ✅ and more: see [private free models](docs/07-private-models.md)
- 🔒 **Keep everything on my machine**
  - Start with [run locally](docs/10-run-locally.md): which machine, which app, which model
  - Step by step for your hardware: [NVIDIA](docs/11-local-nvidia.md), [AMD](docs/12-local-amd.md) or [Mac](docs/13-local-mac.md)
  - Then [connect your tools](docs/14-local-tools.md) (OpenCode, VS Code, chat UIs) to the local model
- 📖 **Understand a word like "token" or "rate limit"**
  - [Glossary](docs/02-glossary.md)

## 🛡️ Privacy marks

![The privacy marks and how many offerings carry each](images/privacy_marks.png)

- 🔒 **Runs on your machine:** nothing is sent
- ✅ **No training:** the policy says free-tier data is not used for training
- 🟡 **Opt-out:** trains unless you switch it off ([how](docs/17-privacy-settings.md))
- ❌ **Trains:** free-tier data can be used for training
- ❔ **Not stated:** treat it as "may be used"
- More: [what the marks mean](docs/16-privacy.md)

![The strongest free models, colored by the most private free way to use each](images/top_free_models.png)

## 📚 Table of contents

20 short pages in 5 parts: start, cloud, your own computer, privacy, and how we compare and check.

### 🚀 Start here

- **[🚀 Quick start: use a free model in 5 minutes](docs/01-quick-start.md)**
  - Pick the path that matches what you want to do
- **[📖 Glossary: the words on these pages, in plain English](docs/02-glossary.md)**
  - New to AI tools? Each term has a one-line meaning, why it matters for free models, and the official page it comes from

### ☁️ Free AI in the cloud

- **[💬 Free chat apps](docs/03-chat-apps.md)**
  - Chat in a browser or phone app with a free plan
- **[🧑‍💻 Free coding agents and IDEs](docs/04-coding-tools.md)**
  - Coding assistants you can use for free today: terminal agents, IDE extensions and full AI editors
- **[<img src="images/logos/opencode.png" width="28" height="28" alt=""> OpenCode free models](docs/05-opencode.md)**
  - OpenCode is a coding agent for the terminal
- **[🔌 Free model APIs](docs/06-free-apis.md)**
  - Call a model from your own script or app, for free
- **[🔐 Private free models: free and no training on your data](docs/07-private-models.md)**
  - Every free cloud model whose provider's policy says your prompts and outputs are not used for training (✅), grouped by provider, with exactly how much of it is free
- **[🔀 Free models through routers](docs/08-routers.md)**
  - A router gives you one key for many models from many providers
- **[💳 Use free models with Claude Code, Codex and Copilot](docs/09-with-paid-tools.md)**
  - Already paying for Claude, ChatGPT or Copilot? You can keep the paid model for hard reasoning and send routine or confidential work to a free one

### 💻 Run models on your own computer

- **[🔒 Run a model on your own machine](docs/10-run-locally.md)**
  - The only fully private option: you download an open-weight model and run it yourself
- **[🟩 Run models on an NVIDIA GPU (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md)**
  - This guide covers running free, open-weight LLMs on your own NVIDIA GPU, on Windows 11 or Linux (Ubuntu 24.04), using Ollama, LM Studio, llama.cpp, and vLLM, plus the NVIDIA DGX Spark (GB10)
- **[🟥 Run models on AMD (Radeon, Ryzen AI)](docs/12-local-amd.md)**
  - Covers Radeon desktop GPUs, Ryzen AI Max+ (Strix Halo) mini PCs and laptops with unified memory, and Ryzen AI 300 laptops
- **[🍎 Run models on a Mac (Apple silicon)](docs/13-local-mac.md)**
  - A beginner-friendly guide to running open-weight language models on your own Mac, with no cloud account and no per-token bill
- **[🧰 Use your local model from your tools](docs/14-local-tools.md)**
  - Run a model locally with Ollama, LM Studio, llama.cpp, or vLLM, then point your coding tools (OpenCode, Continue, Aider, Claude Code) or a chat UI (Open WebUI) at it
- **[📊 Qwen4-35B-A3B on AMD and NVIDIA mini workstations](docs/15-qwen4-on-pcs.md)**
  - Running the Qwen4-35B-A3B model on the two 128GB mini workstations, an NVIDIA GB10 box (DGX Spark, RTX Spark and partner boxes such as the ASUS Ascent GX10) or an AMD Ryzen AI Max+ 395 mini PC, with public numbers and our own measurement

### 🔒 Keep your data private

- **[🛡️ Privacy: can I trust it with my data?](docs/16-privacy.md)**
  - Every offering in this list carries one mark, taken from the provider's own public policy for the free tier
- **[🔧 Privacy settings: switch training off](docs/17-privacy-settings.md)**
  - Step-by-step menus to stop a free service from training on your chats, and extra settings for services that already do not train

### 🏆 Compare and check

- **[🏆 How good are the free models?](docs/18-rankings.md)**
  - Public leaderboard scores for every model that is free somewhere, best first
- **[🚫 Checked and not free](docs/19-not-free.md)**
  - Offerings people often expect to be free, checked 12/18/26
- **[🧪 How this list is made](docs/20-how-we-check.md)**
  - Every fact comes from a public page anyone can read without signing in or paying

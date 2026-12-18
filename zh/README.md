# 🆓 免费 LLM 模型

🌐 [English](../README.md) · [한국어](../ko/README.md) · **简体中文**

**今天能用上 AI 模型的每一种免费方式：在云端用免费方案，或在自己的电脑上用开放权重（open weights）模型。能用多少、好不好用，以及你的数据是否保持私密。**

<p>
<img src="images/logos/opencode.png" width="36" height="36" alt="OpenCode">
<img src="images/logos/github.png" width="36" height="36" alt="GitHub Copilot">
<img src="images/logos/google.png" width="36" height="36" alt="Google">
<img src="images/logos/openrouter.png" width="36" height="36" alt="OpenRouter">
<img src="images/logos/groq.png" width="36" height="36" alt="Groq">
<img src="images/logos/cloudflare.png" width="36" height="36" alt="Cloudflare">
<img src="images/logos/ollama.png" width="36" height="36" alt="Ollama">
</p>

仅使用公开来源：每张卡片都链接到它所来自的官方页面。每小时重新核查一次。**最后更新 12/18/26。**

## 🧭 使用免费模型的两种方式

```mermaid
flowchart TD
  A{"你的数据能离开<br/>你的电脑吗？"} -->|"可以"| B{"你需要什么？"}
  A -->|"不能，是机密数据"| L{"用哪台电脑？"}
  B -->|聊天| D["💬 Duck.ai ✅<br/>Gemini app 🟡"]
  B -->|编程| C["🧑‍💻 OpenCode、Copilot Free、<br/>Junie Lite、Antigravity"]
  B -->|"脚本用的 API"| E["🔌 Groq ✅<br/>OpenRouter、Google AI Studio"]
  L -->|"NVIDIA GPU"| N["🟩 NVIDIA 指南"]
  L -->|"AMD GPU 或 Ryzen AI"| M["🟥 AMD 指南"]
  L -->|"Mac"| P["🍎 Mac 指南"]
```

- ☁️ **云端：** 不用安装任何东西，但你的提示词会发送给提供商。先看一下隐私标记。
- 💻 **自己的电脑：** 完全私密 🔒，没有使用限制，但需要足够的内存。

## 👉 我想要...

- 🚀 **5 分钟内试一下**
  - [快速开始](docs/01-quick-start.md)：5 条路径，每条 2 到 4 步
- 💬 **私密地聊天**
  - **[Duck.ai](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy)** ✅：见[聊天应用](docs/03-chat-apps.md)
- 🧑‍💻 **免费编程**
  - 在终端里：[OpenCode](docs/05-opencode.md)，以及哪些模型会保留你的数据
  - 在 VS Code 或 JetBrains 里：**[Copilot Free](https://docs.github.com/en/copilot/get-started/plans)** 🟡 或 **[Junie Lite](https://junie.jetbrains.com/)** ✅（非商业许可默认开启数据共享，可以手动关闭）：见[编程工具](docs/04-coding-tools.md)
- 🔌 **调用一个不训练我数据的 API**
  - **[Groq](https://console.groq.com/docs/quickstart)** ✅ 及其他：见[私有免费模型](docs/07-private-models.md)
- 🔒 **把一切留在我自己的电脑上**
  - 从[在自己的电脑上运行](docs/10-run-locally.md)开始：用哪台机器、哪个应用、哪个模型
  - 按你的硬件逐步操作：[NVIDIA](docs/11-local-nvidia.md)、[AMD](docs/12-local-amd.md) 或 [Mac](docs/13-local-mac.md)
  - 然后把你的工具（OpenCode、VS Code、聊天界面）[连接](docs/14-local-tools.md)到本地模型
- 📖 **搞懂像 "token" 或 "速率限制" 这样的词**
  - [术语表](docs/02-glossary.md)

## 🛡️ 隐私标记

![隐私标记及每个标记对应的服务数量](images/privacy_marks.png)

- 🔒 **在你自己的电脑上运行：** 什么都不会被发送出去
- ✅ **不用于训练：** 其政策说明免费套餐的数据不用于训练
- 🟡 **可关闭（默认训练）：** 除非你手动关闭，否则会用于训练（[怎么关](docs/17-privacy-settings.md)）
- ❌ **用于训练：** 免费套餐的数据可能被用于训练
- ❔ **未说明：** 按"可能会被使用"处理
- 更多：[这些标记的含义](docs/16-privacy.md)

![按每个模型最私密的免费使用方式着色的最强免费模型](images/top_free_models.png)

## 📚 目录

20 个短页面，分为 5 个部分：入门、云端、自己的电脑、隐私，以及我们如何比较和核查。

### 🚀 从这里开始

- **[🚀 快速开始：5 分钟内用上免费模型](docs/01-quick-start.md)**
  - 选择与你想做的事匹配的路径
- **[📖 术语表：这些页面里的词，用大白话讲清楚](docs/02-glossary.md)**
  - 刚接触 AI 工具？每个术语都有一句话的解释、它对免费模型为什么重要，以及它出自的官方页面

### ☁️ 云端的免费 AI

- **[💬 免费聊天应用](docs/03-chat-apps.md)**
  - 在浏览器或手机应用里免费聊天
- **[🧑‍💻 免费编程智能体和 IDE](docs/04-coding-tools.md)**
  - 今天就能免费使用的编程助手：终端智能体、IDE 扩展和完整的 AI 编辑器
- **[<img src="images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 免费模型](docs/05-opencode.md)**
  - OpenCode 是一个面向终端的编程智能体（coding agent）
- **[🔌 免费模型 API](docs/06-free-apis.md)**
  - 从你自己的脚本或应用里免费调用模型
- **[🔐 私有免费模型：免费且不训练你的数据](docs/07-private-models.md)**
  - 每一个提供商政策明确说明不把你的提示词和输出用于训练（✅）的免费云端模型，按提供商分组，并给出具体的免费额度
- **[🔀 通过路由平台使用免费模型](docs/08-routers.md)**
  - 路由平台（router）让你用一把密钥访问来自多家提供商的许多模型
- **[💳 在 Claude Code、Codex 和 Copilot 中使用免费模型](docs/09-with-paid-tools.md)**
  - 已经在付费用 Claude、ChatGPT 或 Copilot？你可以把付费模型留给高难度推理，把常规或机密工作交给免费模型

### 💻 在自己的电脑上运行模型

- **[🔒 在自己的电脑上运行模型](docs/10-run-locally.md)**
  - 唯一完全私密的选项：你下载一个开放权重（open weights）模型并自己运行它
- **[🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](docs/11-local-nvidia.md)**
  - 本指南介绍如何在你自己的 NVIDIA GPU 上运行免费的开放权重 LLM，涵盖 Windows 11 或 Linux（Ubuntu 24.04），使用 Ollama、LM Studio、llama.cpp 和 vLLM，以及 NVIDIA DGX Spark（GB10）
- **[🟥 在 AMD 上运行模型（Radeon、Ryzen AI）](docs/12-local-amd.md)**
  - 涵盖 Radeon 桌面 GPU、带统一内存的 Ryzen AI Max+（Strix Halo）迷你主机和笔记本电脑，以及 Ryzen AI 300 系列笔记本电脑
- **[🍎 在 Mac 上运行模型（Apple 芯片）](docs/13-local-mac.md)**
  - 一份面向新手的指南，教你在自己的 Mac 上运行开放权重语言模型，不需要云账号，也不按 token 计费
- **[🧰 在你的工具里使用本地模型](docs/14-local-tools.md)**
  - 用 Ollama、LM Studio、llama.cpp 或 vLLM 在本地运行模型，然后把你的编程工具（OpenCode、Continue、Aider、Claude Code）或聊天界面（Open WebUI）指向它
- **[📊 在 AMD 和 NVIDIA 迷你工作站上运行 Qwen4-35B-A3B](docs/15-qwen4-on-pcs.md)**
  - 在两款 128GB 迷你工作站上运行 Qwen4-35B-A3B 模型：NVIDIA GB10 机型（DGX Spark、RTX Spark 及 ASUS Ascent GX10 等合作伙伴机型）或 AMD Ryzen AI Max+ 395 迷你主机，附公开数据和我们自己的实测结果

### 🔒 保护你的数据隐私

- **[🛡️ 隐私：我的数据能放心交给它吗？](docs/16-privacy.md)**
  - 本清单中的每一项都有一个标记，取自提供商自己针对免费套餐公开发布的政策
- **[🔧 隐私设置：关闭训练](docs/17-privacy-settings.md)**
  - 逐步操作，阻止某个免费服务用你的聊天内容训练，也包含那些本来就不训练的服务的额外设置

### 🏆 比较和核对

- **[🏆 免费模型表现如何？](docs/18-rankings.md)**
  - 每个在某处免费可用的模型的公开排行榜（leaderboard）得分，从高到低排列
- **[🚫 已核实的非免费项目](docs/19-not-free.md)**
  - 人们常误以为免费的服务，12/18/26 核对
- **[🧪 这份清单是怎么做出来的](docs/20-how-we-check.md)**
  - 每条事实都来自任何人都能免登录、免付费阅读的公开页面

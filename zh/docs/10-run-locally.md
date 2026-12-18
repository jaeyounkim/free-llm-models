[🏠 首页](../README.md) · [◀ 在 Claude Code、Codex 和 Copilot 中使用免费模型](09-with-paid-tools.md) · [在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）▶](11-local-nvidia.md)

# 🔒 在自己的电脑上运行模型

唯一完全私密的方案：下载一个[开放权重（open-weight）](02-glossary.md#开放权重open-weights)模型，自己运行。数据不会发往任何地方，除了你自己的硬件之外没有使用限制。

![按厂商和参数规模划分的可在本地运行的开放权重模型](../images/local_models.png)

```mermaid
flowchart LR
  D["下载一次<br/>（Ollama 或 LM Studio）"] --> M["模型在<br/>你的电脑上运行"] --> Y(["回答只留在<br/>你的电脑上 🔒"])
```

> 📑 **本页内容：** [▶️ 2 步开始](#%EF%B8%8F-2-步开始) · [🖥️ 按你的电脑逐步操作](#%EF%B8%8F-按你的电脑逐步操作) · [📋 值得一试的开放权重模型](#-值得一试的开放权重模型)

## ▶️ 2 步开始

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama**（[README](https://github.com/ollama/ollama)）
  1. 安装。
     - macOS 和 Linux：`curl -fsSL https://ollama.com/install.sh | sh`。
     - Windows（PowerShell）：`irm https://ollama.com/install.ps1 | iex`。
  2. 运行模型：`ollama run gpt-oss:20b`、`ollama run gemma4` 或 `ollama run qwen3.8`。
     - 在每个模型的[库页面](https://ollama.com/library)上，选择适合自己内存大小的版本。

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio**（[文档](https://lmstudio.ai/docs/app/basics/download-model)）
  1. 从 [lmstudio.ai](https://lmstudio.ai/download) 下载 LM Studio。
  2. 打开 **Discover**，搜索 Gemma 或 Qwen 这类模型，选择一个 4 位（4-bit）量化（quantization）版本下载并加载。

- **需要多大的机器？**
  - gpt-oss-20b 在 16 GB 内存以内即可运行。
  - gpt-oss-120b 可在单张 80 GB 显卡上运行（[Ollama 上的 gpt-oss](https://ollama.com/library/gpt-oss)）。

## 🖥️ 按你的电脑逐步操作

| 你的电脑 | 指南 |
|---|---|
| 带 NVIDIA GPU 的 Windows 或 Linux PC，或 DGX Spark | [NVIDIA 指南](11-local-nvidia.md)：驱动、安装、GPU 设置 |
| Radeon GPU、Ryzen AI Max+ 或 Ryzen AI 笔记本电脑 | [AMD 指南](12-local-amd.md)：驱动或 ROCm、安装、内存设置 |
| 搭载 Apple 芯片的 Mac（M1 或更新） | [Mac 指南](13-local-mac.md)：安装、内存限制、引擎 |

- 模型运行起来之后：[把你的工具连接上去](14-local-tools.md)（OpenCode、VS Code、聊天界面）。
- 深入了解一个模型：[在 AMD 和 NVIDIA 迷你工作站上运行 Qwen4-35B-A3B](15-qwen4-on-pcs.md)，两款 128GB 迷你主机的速度对比。

## 📋 值得一试的开放权重模型

**本清单（共 39 项）：**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b)：由 Qwen（阿里巴巴）提供
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b)：由 Qwen（阿里巴巴）提供
- 🔒 [Qwen3.8-27B](#qwen38-27b)：由 Qwen（阿里巴巴）提供
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it)：由 Google（Gemma）提供
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it)：由 Google（Gemma）提供
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it)：由 Google（Gemma）提供
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct)：由 Meta（Llama）提供
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct)：由 Meta（Llama）提供
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b)：由 Mistral AI 提供
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b)：由 Mistral AI 提供
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603)：由 Mistral AI 提供
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214)：由 DeepSeek 提供
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813)：由 DeepSeek 提供
- 🔒 [GLM-5.3](#-glm-53)：由 Z.ai（GLM）提供
- 🔒 [GLM-5.3-Flash](#-glm-53-flash)：由 Z.ai（GLM）提供
- 🔒 [gpt-oss-120b](#-gpt-oss-120b)：由 OpenAI（gpt-oss）提供
- 🔒 [gpt-oss-20b](#-gpt-oss-20b)：由 OpenAI（gpt-oss）提供
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b)：由 NVIDIA（Nemotron）提供
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b)：由 NVIDIA（Nemotron）提供
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b)：由 NVIDIA（Nemotron）提供
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b)：由 Microsoft（Phi/Aion）提供
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct)：由 Microsoft（Phi/Aion）提供
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro)：由 Moonshot AI 提供
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash)：由 MiniMax AI 提供
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd)：由 Xiaomi（MiMo）提供
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd)：由 Xiaomi（MiMo）提供
- 🔒 [LFM3-1.7B](#lfm3-17b)：由 Liquid AI 提供
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b)：由 Liquid AI 提供
- 🔒 [Granite 4.2 30B](#granite-42-30b)：由 IBM（Granite）提供
- 🔒 [Granite 4.2 8B](#granite-42-8b)：由 IBM（Granite）提供
- 🔒 [Granite 4.2 3B](#granite-42-3b)：由 IBM（Granite）提供
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think)：由 Allen Institute for AI（OLMo）提供
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b)：由 NVIDIA（Nemotron）提供
- 🔒 [Amazon Ergo](#-amazon-ergo)：由 Amazon（FMR）提供
- 🔒 [Hy4](#hy4)：由 Tencent（Hy）提供
- 🔒 [Inkling 2 Mini](#inkling-2-mini)：由 Thinking Machines Lab 提供
- 🔒 [Molmo3-8B](#molmo3-8b)：由 Allen Institute for AI（Ai2）提供

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 35B，激活 3B（MoE，混合专家）；另有 20B n-gram 嵌入和 2B MTP；原生上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Qwen3.8-Max License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 US$50M 的"模型即服务"（Model-as-a-Service）或 AI 编程/办公助手业务需向 Qwen 另行取得授权，月活跃用户超过 100M 或月营收超过 US$20M 的产品必须展示模型名称
- 💻 **硬件需求：**
  - 规模：总计 2.4T，激活 95B（MoE）
  - 原生上下文 262,144 token，可扩展至 1,010,000
  - 显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>由 [Qwen（阿里巴巴）](https://qwen.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 27B（稠密模型，dense）；原生上下文 262,144 token，可扩展至 1,000,000
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 11.95B（稠密模型）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 30.7B（稠密模型）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>由 [Google（Gemma）](https://deepmind.google/models/gemma/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0（Google 的 Gemma 4 许可证页面即 Apache License 2.0）；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 25.2B，激活 3.8B（MoE）；上下文 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>由 [Meta（Llama）](https://dev.meta.ai/llama/models/llama-4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载（受限访问，需先同意条款）并在本地运行；许可证 Llama 4 Community License；允许商用，但月活跃用户超过 700M 的公司需向 Meta 另行取得授权
- 💻 **硬件需求：** 规模：总计 400B，激活 17B（MoE，128 个专家）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>由 [Meta（Llama）](https://dev.meta.ai/llama/models/llama-4) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载（受限访问，需先同意条款）并在本地运行；许可证 Llama 4 Community License；允许商用，但月活跃用户超过 700M 的公司需向 Meta 另行取得授权
- 💻 **硬件需求：** 规模：总计 109B，激活 17B（MoE，16 个专家）；上下文 10M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Mistral Ecosystem Open-Weight License（MIT 改版）；允许商用，但经营"模型即服务"业务的公司需向 Mistral 另行取得商业许可
- 💻 **硬件需求：** 规模：约 1T 总计，含嵌入约 52B 激活（不含嵌入 49B），MoE；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Modified MIT（Mistral）；仅当公司全球月营收不超过 $20M 时允许商用，否则需向 Mistral 取得商业许可
- 💻 **硬件需求：** 规模：总计 128B（稠密模型）；按卡片说明上下文 256k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>由 [Mistral AI](https://mistral.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 119B，激活 6.5B（MoE，128 个专家，每个 token 激活 4 个）；上下文 256k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 文件元数据显示约 763B 参数）
  - MoE，权重为 FP8/INT8
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 文件元数据显示约 1.65T 参数）
  - MoE，权重为 FP8/INT8
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>由 [Z.ai（GLM）](https://z.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 GLM-5.3 License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 $10B 的"模型即服务"运营商必须通过 Z.AI 的安全审查
- 💻 **硬件需求：**
  - 规模：卡片未说明（Hugging Face 元数据约 753B 参数，MoE）
  - 本仓库为 FP8 权重，完整 BF16 权重在 zai-org/GLM-5.3-BF16
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>由 [Z.ai（GLM）](https://z.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 320B，激活 18B（MoE，原生多模态）
  - 本仓库为 FP8 权重，BF16 权重在 zai-org/GLM-5.3-Flash-BF16
  - 按 config.json 上下文 1,048,576 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>由 [OpenAI（gpt-oss）](https://openai.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 117B，激活 5.1B（MoE，按 OpenAI 公布的规格）
  - 上下文 128k（按 config.json 为 131,072 token
  - 卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>由 [OpenAI（gpt-oss）](https://openai.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：**
  - 规模：总计 21B，激活 3.6B（MoE，按 OpenAI 公布的规格）
  - 上下文 128k（按 config.json 为 131,072 token
  - 卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 5B（有效 2B），基于 Google gemma-4-E2B-it 微调；上下文最多输入 64K、输出 64K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 74B，激活 9B（MoE，衍生自 Nemotron-3.5-Super-VL-120B-A12B）；上下文最多 256K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业或非商业用途）
- 💻 **硬件需求：** 规模：总计 8B（有效 4B），基于 Google gemma-4-E4B-it 微调；上下文最多输入 64K、输出 64K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>由 [Microsoft（Phi/Aion）](https://www.microsoft.com/en-us/ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 2.3B（稠密模型）；按卡片说明上下文 32k
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>由 [Microsoft（Phi/Aion）](https://www.microsoft.com/en-us/ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 3.8B（稠密模型）；上下文 128K token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>由 [Moonshot AI](https://www.moonshot.ai/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Kimi K3.1-Pro License（定制条款，MIT 风格）；允许商用，但 12 个月内营收超过 $20M 的"模型即服务"运营商需与 Moonshot 另行签约，月活跃用户超过 100M 或月营收超过 $20M 的产品必须展示 "Kimi K3.1-Pro"
- 💻 **硬件需求：**
  - 规模：总计 2.8T，激活 104B（MoE）
  - 上下文 1,048,576 token
  - 权重为 MXFP4，激活为 MXFP8（量化感知训练，quantization-aware training）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>由 [MiniMax AI](https://www.minimax.io/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MiniMax Community License；如果展示 "Built with MiniMax M3.1-Flash" 并向 MiniMax 发送一次性通知即允许商用；年营收超过 $20M 的产品需事先获得 MiniMax 书面授权
- 💻 **硬件需求：** 规模：约 428B 总计，激活 23B（MoE，原生多模态）；上下文最多 1,000,000 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>由 [Xiaomi（MiMo）](https://mimo.xiaomi.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 1.02T，激活 42B（MoE）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>由 [Xiaomi（MiMo）](https://mimo.xiaomi.com/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 MIT；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 309B，激活 15B（MoE）；上下文 1M token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>由 [Liquid AI](https://www.liquid.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 LFM Open License v1.0；仅年营收低于 US$10M 的实体允许商用（更大的公司需另行取得许可）；非商业和研究用途免费
- 💻 **硬件需求：** 规模：总计 1.7B（稠密模型，面向边缘设备优化）；上下文 256K token（262,144）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>由 [Liquid AI](https://www.liquid.ai) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 LFM Open License v1.0；仅年营收低于 US$10M 的实体允许商用（更大的公司需另行取得许可）；非商业和研究用途免费
- 💻 **硬件需求：** 规模：总计 24.0B，激活 2.45B（MoE，端侧推理模型）；上下文 131,072 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 30B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 8B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>由 [IBM（Granite）](https://www.ibm.com/granite) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 3B（推理/思考/工具调用模型）；原生上下文 128K，长上下文可扩展至 512K
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 32B（稠密模型）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 7B（稠密模型）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>由 [Allen Institute for AI（OLMo）](https://allenai.org) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；允许商用，无限制
- 💻 **硬件需求：** 规模：总计 32B（稠密模型，推理调优）；按 config.json 上下文 65,536 token（卡片未说明）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>由 [NVIDIA（Nemotron）](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/) 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 OpenMDW 1.1；允许商用（卡片说明：可用于商业和非商业用途）
- 💻 **硬件需求：** 规模：总计 550B，激活 55B（混合 Mamba-2/LatentMoE 架构）；上下文最多 1M token；显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> Amazon Ergo

<sub>由 Amazon（FMR）提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Amazon Ergo Open-Weights License（定制条款）；允许商用，但任何 12 个月内合计总营收超过 US$20,000,000 的"模型即服务"业务（向第三方提供该模型的 API 或托管访问）需与 Amazon 另行签订书面协议
- 💻 **硬件需求：**
  - 规模：总计 1.1T，激活 55B（MoE，256 个路由专家加 1 个共享专家，每个 token 激活 8 个）
  - 上下文 1,048,576 token（1M）
  - 最大输出 131,072 token
  - 最小下载版本（MXFP4）为 626 GB
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/Amazon-FMR/Ergo)

### Hy4

<sub>由 Tencent（Hy）提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Tencent Hy License v1.0（定制条款，基于 Apache 2.0 派生）；如果你运营"模型即服务"（Model-as-a-Service, MaaS）业务，在任何连续 12 个月内合计全球总营收超过 US$50 million，或面向任何自然月内月活用户超过 100 million 的产品或服务，需与 Tencent 另行签订书面许可；仅限内部使用可豁免
- 💻 **硬件需求：**
  - 规模：总计 770B（不含视觉/推测部分），文本激活 49B + 视觉激活 1.23B（MoE）
  - 上下文 1,048,576 token（1M）
  - 显存（VRAM）远超消费级硬件
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/tencent/Hy4)

### Inkling 2 Mini

<sub>由 Thinking Machines Lab 提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0 加一份 Model Acceptable Use Policy（模型可接受使用政策）
- 💻 **硬件需求：**
  - 规模：总计 26.4B，激活 3.4B（MoE，循环层共 3 次前向传递，每个 token 有效激活参数约 5.4B，原生多模态，支持文本和图像输入、文本输出）
  - 上下文最高 1,000,000 token
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### Molmo3-8B

<sub>由 Allen Institute for AI（Ai2）提供</sub>

- 🎁 **免费：** 开放权重
  - 可免费下载并在本地运行；许可证 Apache 2.0；用途为研究和教育用途，需遵守 Ai2 的 Responsible Use Guidelines（负责任使用准则），模型卡片指出部分训练数据仅限非商业研究使用，商业部署前请先查证相关来源
- 💻 **硬件需求：**
  - 规模：8B（视觉语言模型，基于 Qwen3-8B 微调）
  - 在 Molmo2 的图像/视频/多图能力基础上，新增 2D/3D 定位、指向、分割、深度和空间推理能力
  - 推荐 GPU：至少 24 GB（较小的 4B 版本 Molmo3-4B 需要至少 16 GB）
- 🛡️ **隐私：** 🔒 在你自己的电脑上运行，不会发送任何数据
- 📎 **来源：** [模型卡片](https://huggingface.co/allenai/Molmo3-8B)

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

1. <https://github.com/ollama/ollama>
2. <https://ollama.com/library>
3. <https://lmstudio.ai/docs/app/basics/download-model>
4. <https://lmstudio.ai/download>
5. <https://ollama.com/library/gpt-oss>
6. <https://huggingface.co/Qwen/Qwen4-35B-A3B>
7. <https://qwen.ai/>
8. <https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B>
9. <https://huggingface.co/Qwen/Qwen3.8-27B>
10. <https://huggingface.co/google/gemma-4-12B-it>
11. <https://deepmind.google/models/gemma/>
12. <https://huggingface.co/google/gemma-4-31B-it>
13. <https://huggingface.co/google/gemma-4-26B-A4B-it>
14. <https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct>
15. <https://dev.meta.ai/llama/models/llama-4>
16. <https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct>
17. <https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B>
18. <https://mistral.ai/>
19. <https://huggingface.co/mistralai/Mistral-Medium-3.5-128B>
20. <https://huggingface.co/mistralai/Mistral-Small-4-119B-2603>
21. <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>
22. <https://www.deepseek.com/>
23. <https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813>
24. <https://huggingface.co/zai-org/GLM-5.3>
25. <https://z.ai>
26. <https://huggingface.co/zai-org/GLM-5.3-Flash>
27. <https://huggingface.co/openai/gpt-oss-120b>
28. <https://openai.com/>
29. <https://huggingface.co/openai/gpt-oss-20b>
30. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16>
31. <https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/>
32. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16>
33. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16>
34. <https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B>
35. <https://www.microsoft.com/en-us/ai>
36. <https://huggingface.co/microsoft/Phi-4-mini-instruct>
37. <https://huggingface.co/moonshotai/Kimi-K3.1-Pro>
38. <https://www.moonshot.ai/>
39. <https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash>
40. <https://www.minimax.io/>
41. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD>
42. <https://mimo.xiaomi.com/>
43. <https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD>
44. <https://huggingface.co/LiquidAI/LFM3-1.7B>
45. <https://www.liquid.ai>
46. <https://huggingface.co/LiquidAI/LFM2.5-24B-A2B>
47. <https://huggingface.co/ibm-granite/granite-4.2-30b>
48. <https://www.ibm.com/granite>
49. <https://huggingface.co/ibm-granite/granite-4.2-8b>
50. <https://huggingface.co/ibm-granite/granite-4.2-3b>
51. <https://huggingface.co/allenai/Olmo-3.1-32B-Instruct>
52. <https://allenai.org>
53. <https://huggingface.co/allenai/Olmo-3-7B-Instruct>
54. <https://huggingface.co/allenai/Olmo-3.1-32B-Think>
55. <https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16>
56. <https://huggingface.co/Amazon-FMR/Ergo>
57. <https://huggingface.co/tencent/Hy4>
58. <https://huggingface.co/thinkingmachines/Inkling-2-Mini>
59. <https://huggingface.co/allenai/Molmo3-8B>

---

[🏠 首页](../README.md) · [◀ 在 Claude Code、Codex 和 Copilot 中使用免费模型](09-with-paid-tools.md) · [在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）▶](11-local-nvidia.md)

<sub>最后更新 12/18/26。仅限公开来源。</sub>

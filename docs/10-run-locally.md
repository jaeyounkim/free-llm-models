[🏠 Home](../README.md) · [◀ Use free models with Claude Code, Codex and Copilot](09-with-paid-tools.md) · [Run models on an NVIDIA GPU (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

# 🔒 Run a model on your own machine

The only fully private option: you download an [open-weight](02-glossary.md#open-weights) model and run it yourself. Nothing is sent anywhere, and there is no usage limit beyond your own hardware.

![Open-weight models you can run locally, by maker and parameter size](../images/local_models.png)

```mermaid
flowchart LR
  D["Download once<br/>(Ollama or LM Studio)"] --> M["Model runs on<br/>your computer"] --> Y(["Answers stay<br/>on your machine 🔒"])
```

> 📑 **On this page:** [▶️ Start in 2 steps](#%EF%B8%8F-start-in-2-steps) · [🖥️ Step by step for your computer](#%EF%B8%8F-step-by-step-for-your-computer) · [📋 Open-weight models worth running](#-open-weight-models-worth-running)

## ▶️ Start in 2 steps

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** ([README](https://github.com/ollama/ollama))
  1. Install.
     - macOS and Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows (PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. Run a model: `ollama run gpt-oss:20b`, `ollama run gemma4` or `ollama run qwen3.8`.
     - Pick a size that fits your memory from each model's [library page](https://ollama.com/library).

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio** ([docs](https://lmstudio.ai/docs/app/basics/download-model))
  1. Download LM Studio from [lmstudio.ai](https://lmstudio.ai/download).
  2. Open **Discover**, search for a model such as Gemma or Qwen, pick a 4-bit download, and load it.

- **How big a machine?**
  - gpt-oss-20b runs within 16 GB of memory.
  - gpt-oss-120b runs on a single 80 GB GPU ([gpt-oss on Ollama](https://ollama.com/library/gpt-oss)).

## 🖥️ Step by step for your computer

| Your computer | Guide |
|---|---|
| Windows or Linux PC with an NVIDIA GPU, or a DGX Spark | [NVIDIA guide](11-local-nvidia.md): driver, install, GPU settings |
| Radeon GPU, Ryzen AI Max+ or Ryzen AI laptop | [AMD guide](12-local-amd.md): driver or ROCm, install, memory settings |
| Mac with Apple silicon (M1 or newer) | [Mac guide](13-local-mac.md): install, memory limit, engines |

- After the model runs: [connect your tools](14-local-tools.md) (OpenCode, VS Code, chat UIs) to it.
- One model in depth: [Qwen4-35B-A3B on AMD and NVIDIA mini workstations](15-qwen4-on-pcs.md), a speed comparison of the two 128GB minis.

## 📋 Open-weight models worth running

**On this list (39):**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b): by Qwen (Alibaba)
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b): by Qwen (Alibaba)
- 🔒 [Qwen3.8-27B](#qwen38-27b): by Qwen (Alibaba)
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it): by Google (Gemma)
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it): by Google (Gemma)
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it): by Google (Gemma)
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct): by Meta (Llama)
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct): by Meta (Llama)
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b): by Mistral AI
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b): by Mistral AI
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603): by Mistral AI
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214): by DeepSeek
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813): by DeepSeek
- 🔒 [GLM-5.3](#-glm-53): by Z.ai (GLM)
- 🔒 [GLM-5.3-Flash](#-glm-53-flash): by Z.ai (GLM)
- 🔒 [gpt-oss-120b](#-gpt-oss-120b): by OpenAI (gpt-oss)
- 🔒 [gpt-oss-20b](#-gpt-oss-20b): by OpenAI (gpt-oss)
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b): by NVIDIA (Nemotron)
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b): by NVIDIA (Nemotron)
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b): by NVIDIA (Nemotron)
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b): by Microsoft (Phi/Aion)
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct): by Microsoft (Phi/Aion)
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro): by Moonshot AI
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash): by MiniMax AI
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd): by Xiaomi (MiMo)
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd): by Xiaomi (MiMo)
- 🔒 [LFM3-1.7B](#lfm3-17b): by Liquid AI
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b): by Liquid AI
- 🔒 [Granite 4.2 30B](#granite-42-30b): by IBM (Granite)
- 🔒 [Granite 4.2 8B](#granite-42-8b): by IBM (Granite)
- 🔒 [Granite 4.2 3B](#granite-42-3b): by IBM (Granite)
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct): by Allen Institute for AI (OLMo)
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct): by Allen Institute for AI (OLMo)
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think): by Allen Institute for AI (OLMo)
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b): by NVIDIA (Nemotron)
- 🔒 [Amazon Ergo](#-amazon-ergo): by Amazon (FMR)
- 🔒 [Hy4](#hy4): by Tencent (Hy)
- 🔒 [Inkling 2 Mini](#inkling-2-mini): by Thinking Machines Lab
- 🔒 [Molmo3-8B](#molmo3-8b): by Allen Institute for AI (Ai2)

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 35B total, 3B active (MoE), plus 20B n-gram embedding and 2B MTP; context 1,048,576 tokens natively
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Qwen3.8-Max License (custom, MIT-style); commercial use allowed, but Model-as-a-Service or AI coding/office assistant businesses with over US$50M revenue in 12 months need a separate license from Qwen, and products over 100M MAU or US$20M monthly revenue must display the model name
- 💻 **Needs:**
  - size: 2.4T total, 95B active (MoE)
  - context 262,144 tokens natively, extensible to 1,010,000
  - VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>by [Qwen (Alibaba)](https://qwen.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 27B total (dense); context 262,144 tokens natively, extensible to 1,000,000
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 11.95B total (dense); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 30.7B total (dense); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>by [Google (Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 (Google's Gemma 4 license page is the Apache License 2.0); commercial use allowed, no restrictions
- 💻 **Needs:** size: 25.2B total, 3.8B active (MoE); context 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>by [Meta (Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **Free:** open weights
  - Free to download (gated, requires accepting terms) and run locally; license Llama 4 Community License; commercial use allowed except companies with >700M monthly active users need a separate license from Meta
- 💻 **Needs:** size: 400B total, 17B active (MoE, 128 experts); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>by [Meta (Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **Free:** open weights
  - Free to download (gated, requires accepting terms) and run locally; license Llama 4 Community License; commercial use allowed except companies with >700M monthly active users need a separate license from Meta
- 💻 **Needs:** size: 109B total, 17B active (MoE, 16 experts); context 10M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Mistral Ecosystem Open-Weight License (modified MIT); commercial use allowed, except companies operating a Model-as-a-Service business need a separate commercial license from Mistral
- 💻 **Needs:** size: ~1T total, ~52B active incl. embeddings (49B excl.), MoE; context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Modified MIT (Mistral); commercial use allowed only if your company's global monthly revenue is $20M or less, otherwise a commercial license from Mistral is needed
- 💻 **Needs:** size: 128B total (dense); context 256k per card
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>by [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 119B total, 6.5B active (MoE, 128 experts, 4 per token); context 256k
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: not stated on card (HF file metadata lists ~763B params)
  - MoE with FP8/INT8 weights
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>by [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: not stated on card (HF file metadata lists ~1.65T params)
  - MoE with FP8/INT8 weights
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>by [Z.ai (GLM)](https://z.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license GLM-5.3 License (custom, MIT-style); commercial use allowed, except Model-as-a-Service operators with over $10B revenue in 12 months must pass Z.AI's security review
- 💻 **Needs:**
  - size: not stated on card (HF metadata ~753B params, MoE)
  - this repo holds FP8 weights, full BF16 weights are at zai-org/GLM-5.3-BF16
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>by [Z.ai (GLM)](https://z.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 320B total, 18B active (MoE, natively multimodal)
  - this repo holds FP8 weights, BF16 weights are at zai-org/GLM-5.3-Flash-BF16
  - context 1,048,576 tokens per config.json
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>by [OpenAI (gpt-oss)](https://openai.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 117B total, 5.1B active (MoE, per OpenAI's published specs)
  - context 128k (131,072 tokens per config.json
  - not stated on the card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>by [OpenAI (gpt-oss)](https://openai.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:**
  - size: 21B total, 3.6B active (MoE, per OpenAI's published specs)
  - context 128k (131,072 tokens per config.json
  - not stated on the card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 5B total (2B effective), fine-tuned from Google gemma-4-E2B-it; context up to 64K input and 64K output tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 74B total, 9B active (MoE, derived from Nemotron-3.5-Super-VL-120B-A12B); context up to 256K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial or non-commercial use)
- 💻 **Needs:** size: 8B total (4B effective), fine-tuned from Google gemma-4-E4B-it; context up to 64K input and 64K output tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>by [Microsoft (Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 2.3B total (dense); context 32k per card
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>by [Microsoft (Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 3.8B total (dense); context 128K tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>by [Moonshot AI](https://www.moonshot.ai/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Kimi K3.1-Pro License (custom, MIT-style); commercial use allowed, but Model-as-a-Service operators with over $20M revenue in 12 months need a separate agreement with Moonshot, and products over 100M MAU or $20M monthly revenue must display "Kimi K3.1-Pro"
- 💻 **Needs:**
  - size: 2.8T total, 104B active (MoE)
  - context 1,048,576 tokens
  - weights MXFP4 with MXFP8 activations (quantization-aware training)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>by [MiniMax AI](https://www.minimax.io/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MiniMax Community License; commercial use allowed if you display "Built with MiniMax M3.1-Flash" and send MiniMax a one-time notice; products over $20M yearly revenue need prior written authorization from MiniMax
- 💻 **Needs:** size: ~428B total, 23B active (MoE, native multimodal); context up to 1,000,000 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>by [Xiaomi (MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 1.02T total, 42B active (MoE); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>by [Xiaomi (MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license MIT; commercial use allowed, no restrictions
- 💻 **Needs:** size: 309B total, 15B active (MoE); context 1M tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>by [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license LFM Open License v1.0; commercial use allowed only for entities under US$10M annual revenue (larger companies need a separate license); non-commercial and research use free
- 💻 **Needs:** size: 1.7B total (dense, edge-optimized); context 256K tokens (262,144)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>by [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license LFM Open License v1.0; commercial use allowed only for entities under US$10M annual revenue (larger companies need a separate license); non-commercial and research use free
- 💻 **Needs:** size: 24.0B total, 2.45B active (MoE, on-device reasoning model); context 131,072 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 30B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 8B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>by [IBM (Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 3B total (reasoning/thinking/tool-calling model); context 128K natively, long-context extension to 512K
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 32B total (dense); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 7B total (dense); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>by [Allen Institute for AI (OLMo)](https://allenai.org)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; commercial use allowed, no restrictions
- 💻 **Needs:** size: 32B total (dense, reasoning-tuned); context 65,536 tokens per config.json (not stated on card)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>by [NVIDIA (Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license OpenMDW 1.1; commercial use allowed (card: ready for commercial and non-commercial use)
- 💻 **Needs:** size: 550B total, 55B active (hybrid Mamba-2/LatentMoE); context up to 1M tokens; VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> Amazon Ergo

<sub>by Amazon (FMR)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Amazon Ergo Open-Weights License (custom); commercial use allowed, but a Model-as-a-Service business (providing third parties API/hosted access to the model) whose aggregate gross revenue exceeds US$20,000,000 in any 12-month period needs a separate written agreement with Amazon
- 💻 **Needs:**
  - size: 1.1T total, 55B active (MoE, 256 routed experts + 1 shared, 8 active per token)
  - context 1,048,576 tokens (1M)
  - max output 131,072 tokens
  - smallest download (MXFP4) is 626 GB
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/Amazon-FMR/Ergo)

### Hy4

<sub>by Tencent (Hy)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Tencent Hy License v1.0 (custom, Apache 2.0 derivative); if you operate a Model-as-a-Service (MaaS) business, a separate written license from Tencent is needed if your aggregate worldwide gross revenue exceeds US$50 million in any consecutive 12-month period, or for a product or service with more than 100 million monthly active users in any calendar month; use solely for internal purposes is exempt
- 💻 **Needs:**
  - size: 770B total (excl. vision/speculative parts), 49B active for text + 1.23B for vision (MoE)
  - context 1,048,576 tokens (1M)
  - VRAM far beyond consumer hardware
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/tencent/Hy4)

### Inkling 2 Mini

<sub>by Thinking Machines Lab</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0 plus a Model Acceptable Use Policy
- 💻 **Needs:**
  - size: 26.4B total, 3.4B active (MoE, looped layers with 3 passes, about 5.4B effective active parameters per token, natively multimodal text and image input, text output)
  - context up to 1,000,000 tokens
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### Molmo3-8B

<sub>by Allen Institute for AI (Ai2)</sub>

- 🎁 **Free:** open weights
  - Free to download and run locally; license Apache 2.0; intended for research and educational use under Ai2's Responsible Use Guidelines, and the card flags that some training data is limited to non-commercial research use, so check those sources before any commercial deployment
- 💻 **Needs:**
  - size: 8B (vision-language, fine-tuned from Qwen3-8B)
  - adds 2D/3D grounding, pointing, segmentation, depth and spatial reasoning on top of Molmo2's image/video/multi-image abilities
  - recommended GPU: at least 24 GB (smaller 4B sibling Molmo3-4B needs at least 16 GB)
- 🛡️ **Privacy:** 🔒 runs on your machine, nothing is sent
- 📎 **Source:** [Model card](https://huggingface.co/allenai/Molmo3-8B)

## 📚 Sources

Every public page this section cites, opened and checked:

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

[🏠 Home](../README.md) · [◀ Use free models with Claude Code, Codex and Copilot](09-with-paid-tools.md) · [Run models on an NVIDIA GPU (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

<sub>Last updated 12/18/26. Public sources only.</sub>

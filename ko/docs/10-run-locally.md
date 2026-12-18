[🏠 홈](../README.md) · [◀ Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](09-with-paid-tools.md) · [NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

# 🔒 내 컴퓨터에서 모델 실행하기

완전히 비공개인 유일한 방법입니다. [오픈 웨이트(open-weight)](02-glossary.md#오픈-웨이트open-weights) 모델을 내려받아 직접 실행하는 것입니다. 아무것도 어디로도 전송되지 않고, 내 하드웨어 한계 말고는 사용량 제한도 없습니다.

![내려받아 로컬에서 실행할 수 있는 오픈 웨이트 모델, 제작사와 파라미터 크기별 정리](../images/local_models.png)

```mermaid
flowchart LR
  D["Download once<br/>(Ollama or LM Studio)"] --> M["Model runs on<br/>your computer"] --> Y(["Answers stay<br/>on your machine 🔒"])
```

> 📑 **이 페이지에서:** [▶️ 2단계로 시작하기](#%EF%B8%8F-2단계로-시작하기) · [🖥️ 내 컴퓨터별 단계별 안내](#%EF%B8%8F-내-컴퓨터별-단계별-안내) · [📋 실행해 볼 만한 오픈 웨이트 모델](#-실행해-볼-만한-오픈-웨이트-모델)

## ▶️ 2단계로 시작하기

- <img src="../images/logos/ollama.png" width="20" height="20" alt=""> **Ollama** ([README](https://github.com/ollama/ollama))
  1. 설치합니다.
     - macOS와 Linux: `curl -fsSL https://ollama.com/install.sh | sh`.
     - Windows(PowerShell): `irm https://ollama.com/install.ps1 | iex`.
  2. 모델을 실행합니다: `ollama run gpt-oss:20b`, `ollama run gemma4`, 또는 `ollama run qwen3.8`.
     - 각 모델의 [라이브러리 페이지](https://ollama.com/library)에서 내 메모리에 맞는 크기를 고릅니다.

- <img src="../images/logos/lm-studio.png" width="20" height="20" alt=""> **LM Studio** ([문서](https://lmstudio.ai/docs/app/basics/download-model))
  1. [lmstudio.ai](https://lmstudio.ai/download)에서 LM Studio를 내려받습니다.
  2. **Discover**를 열어 Gemma나 Qwen 같은 모델을 검색하고, 4비트 버전을 내려받아 불러옵니다.

- **어느 정도 사양이 필요할까요?**
  - gpt-oss-20b는 메모리 16GB 안에서 실행됩니다.
  - gpt-oss-120b는 80GB GPU 하나로 실행됩니다([Ollama의 gpt-oss](https://ollama.com/library/gpt-oss)).

## 🖥️ 내 컴퓨터별 단계별 안내

| 내 컴퓨터 | 안내 |
|---|---|
| NVIDIA GPU가 있는 Windows 또는 Linux PC, 또는 DGX Spark | [NVIDIA 안내](11-local-nvidia.md): 드라이버, 설치, GPU 설정 |
| Radeon GPU, Ryzen AI Max+ 또는 Ryzen AI 노트북 | [AMD 안내](12-local-amd.md): 드라이버 또는 ROCm, 설치, 메모리 설정 |
| Apple 실리콘(M1 이상)을 탑재한 Mac | [Mac 안내](13-local-mac.md): 설치, 메모리 제한, 엔진 |

- 모델이 실행된 후: [내 도구를 연결합니다](14-local-tools.md)(OpenCode, VS Code, 채팅 UI 등).
- 모델 하나를 깊이 있게 다룬 글: [AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](15-qwen4-on-pcs.md), 128GB 미니 두 대의 속도 비교.

## 📋 실행해 볼 만한 오픈 웨이트 모델

**이 목록 (39개):**

- 🔒 [Qwen4-35B-A3B](#qwen4-35b-a3b): Qwen(Alibaba)
- 🔒 [Qwen3.8-2.4T-A95B](#qwen38-24t-a95b): Qwen(Alibaba)
- 🔒 [Qwen3.8-27B](#qwen38-27b): Qwen(Alibaba)
- 🔒 [Gemma 4 12B-it](#-gemma-4-12b-it): Google(Gemma)
- 🔒 [Gemma 4 31B-it](#-gemma-4-31b-it): Google(Gemma)
- 🔒 [Gemma 4 26B-A4B-it](#-gemma-4-26b-a4b-it): Google(Gemma)
- 🔒 [Llama 4 Maverick 17B-128E-Instruct](#-llama-4-maverick-17b-128e-instruct): Meta(Llama)
- 🔒 [Llama 4 Scout 17B-16E-Instruct](#-llama-4-scout-17b-16e-instruct): Meta(Llama)
- 🔒 [Mistral Large 4 1T-A52B](#-mistral-large-4-1t-a52b): Mistral AI
- 🔒 [Mistral Medium 3.5 128B](#-mistral-medium-35-128b): Mistral AI
- 🔒 [Mistral Small 4 119B-2603](#-mistral-small-4-119b-2603): Mistral AI
- 🔒 [DeepSeek-V4.1-Flash-1214](#-deepseek-v41-flash-1214): DeepSeek
- 🔒 [DeepSeek-V4-Pro-0813](#-deepseek-v4-pro-0813): DeepSeek
- 🔒 [GLM-5.3](#-glm-53): Z.ai(GLM)
- 🔒 [GLM-5.3-Flash](#-glm-53-flash): Z.ai(GLM)
- 🔒 [gpt-oss-120b](#-gpt-oss-120b): OpenAI(gpt-oss)
- 🔒 [gpt-oss-20b](#-gpt-oss-20b): OpenAI(gpt-oss)
- 🔒 [Nemotron 3.5 Bolt E2B](#-nemotron-35-bolt-e2b): NVIDIA(Nemotron)
- 🔒 [Nemotron 3.5 Bolt 74B-A9B](#-nemotron-35-bolt-74b-a9b): NVIDIA(Nemotron)
- 🔒 [Nemotron 3.5 Bolt E4B](#-nemotron-35-bolt-e4b): NVIDIA(Nemotron)
- 🔒 [Aion 1.0 Instruct 2.3B](#-aion-10-instruct-23b): Microsoft(Phi/Aion)
- 🔒 [Phi-4-mini-instruct](#-phi-4-mini-instruct): Microsoft(Phi/Aion)
- 🔒 [Kimi K3.1 Pro](#-kimi-k31-pro): Moonshot AI
- 🔒 [MiniMax M3.1 Flash](#minimax-m31-flash): MiniMax AI
- 🔒 [MiMo V2.6 Pro MOPD](#mimo-v26-pro-mopd): Xiaomi(MiMo)
- 🔒 [MiMo V2.6 Flash MOPD](#mimo-v26-flash-mopd): Xiaomi(MiMo)
- 🔒 [LFM3-1.7B](#lfm3-17b): Liquid AI
- 🔒 [LFM2.5-24B-A2B](#lfm25-24b-a2b): Liquid AI
- 🔒 [Granite 4.2 30B](#granite-42-30b): IBM(Granite)
- 🔒 [Granite 4.2 8B](#granite-42-8b): IBM(Granite)
- 🔒 [Granite 4.2 3B](#granite-42-3b): IBM(Granite)
- 🔒 [Olmo 3.1 32B Instruct](#olmo-31-32b-instruct): Allen Institute for AI(OLMo)
- 🔒 [Olmo 3-7B Instruct](#olmo-3-7b-instruct): Allen Institute for AI(OLMo)
- 🔒 [Olmo 3.1 32B Think](#olmo-31-32b-think): Allen Institute for AI(OLMo)
- 🔒 [Nemotron 3 Ultra 550B-A55B](#-nemotron-3-ultra-550b-a55b): NVIDIA(Nemotron)
- 🔒 [Amazon Ergo](#-amazon-ergo): Amazon(FMR)
- 🔒 [Hy4](#hy4): Tencent(Hy)
- 🔒 [Inkling 2 Mini](#inkling-2-mini): Thinking Machines Lab
- 🔒 [Molmo3-8B](#molmo3-8b): Allen Institute for AI(Ai2)

### [Qwen4-35B-A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트(open weights)
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 35B, 활성 3B(MoE), 추가로 n-gram 임베딩 20B와 MTP 2B; 네이티브 컨텍스트(context) 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen4-35B-A3B)

### [Qwen3.8-2.4T-A95B](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Qwen3.8-Max License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출이 US$50M을 넘는 Model-as-a-Service 또는 AI 코딩/오피스 어시스턴트 사업은 Qwen으로부터 별도 라이선스가 필요하고, 100M MAU 또는 월 매출 US$20M을 넘는 제품은 모델 이름을 표시해야 함
- 💻 **필요 사양:**
  - 크기: 총 2.4T, 활성 95B(MoE)
  - 네이티브 컨텍스트 262,144 토큰, 1,010,000까지 확장 가능
  - 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen3.8-2.4T-A95B)

### [Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)

<sub>제작사: [Qwen(Alibaba)](https://qwen.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 27B(밀집형, dense); 네이티브 컨텍스트 262,144 토큰, 1,000,000까지 확장 가능
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Qwen/Qwen3.8-27B)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 12B-it](https://huggingface.co/google/gemma-4-12B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 11.95B(밀집형); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-12B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 31B-it](https://huggingface.co/google/gemma-4-31B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 30.7B(밀집형); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-31B-it)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Gemma 4 26B-A4B-it](https://huggingface.co/google/gemma-4-26B-A4B-it)

<sub>제작사: [Google(Gemma)](https://deepmind.google/models/gemma/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0(Google의 Gemma 4 라이선스 페이지가 Apache License 2.0임), 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 25.2B, 활성 3.8B(MoE); 컨텍스트 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/google/gemma-4-26B-A4B-it)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Maverick 17B-128E-Instruct](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

<sub>제작사: [Meta(Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받기(게이트형, 약관 동의 필요)와 로컬 실행 모두 무료, 라이선스는 Llama 4 Community License, 상업적 이용 허용하지만 월간 활성 사용자(MAU) 700M을 넘는 기업은 Meta로부터 별도 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 400B, 활성 17B(MoE, 전문가 128개); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/meta-llama/Llama-4-Maverick-17B-128E-Instruct)

### <img src="../images/logos/meta.png" width="20" height="20" alt=""> [Llama 4 Scout 17B-16E-Instruct](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

<sub>제작사: [Meta(Llama)](https://dev.meta.ai/llama/models/llama-4)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받기(게이트형, 약관 동의 필요)와 로컬 실행 모두 무료, 라이선스는 Llama 4 Community License, 상업적 이용 허용하지만 월간 활성 사용자(MAU) 700M을 넘는 기업은 Meta로부터 별도 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 109B, 활성 17B(MoE, 전문가 16개); 컨텍스트 10M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/meta-llama/Llama-4-Scout-17B-16E-Instruct)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Large 4 1T-A52B](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Mistral Ecosystem Open-Weight License(수정된 MIT), 상업적 이용 허용하지만 Model-as-a-Service 사업을 운영하는 기업은 Mistral로부터 별도 상업 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 약 1T, 활성 약 52B(임베딩 포함, 제외 시 49B), MoE; 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Large-4-1T-A52B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Medium 3.5 128B](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Modified MIT(Mistral), 상업적 이용은 전사 월간 글로벌 매출이 $20M 이하인 경우에만 허용하고, 그 이상이면 Mistral로부터 상업 라이선스가 필요
- 💻 **필요 사양:** 크기: 총 128B(밀집형); 카드 기준 컨텍스트 256k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Medium-3.5-128B)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral Small 4 119B-2603](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

<sub>제작사: [Mistral AI](https://mistral.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 119B, 활성 6.5B(MoE, 전문가 128개 중 토큰당 4개 활성); 컨텍스트 256k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/mistralai/Mistral-Small-4-119B-2603)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4.1-Flash-1214](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

<sub>제작사: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 파일 메타데이터 기준 약 763B 파라미터)
  - FP8/INT8 가중치를 쓰는 MoE
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek-V4-Pro-0813](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

<sub>제작사: [DeepSeek](https://www.deepseek.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 파일 메타데이터 기준 약 1.65T 파라미터)
  - FP8/INT8 가중치를 쓰는 MoE
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/deepseek-ai/DeepSeek-V4-Pro-0813)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3](https://huggingface.co/zai-org/GLM-5.3)

<sub>제작사: [Z.ai(GLM)](https://z.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 GLM-5.3 License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출 $10B를 넘는 Model-as-a-Service 운영자는 Z.AI의 보안 심사를 통과해야 함
- 💻 **필요 사양:**
  - 크기: 카드에 명시 안 됨(HF 메타데이터 약 753B 파라미터, MoE)
  - 이 저장소는 FP8 가중치 보유, 전체 BF16 가중치는 zai-org/GLM-5.3-BF16에 있음
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/zai-org/GLM-5.3)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)

<sub>제작사: [Z.ai(GLM)](https://z.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 320B, 활성 18B(MoE, 네이티브 멀티모달)
  - 이 저장소는 FP8 가중치 보유, BF16 가중치는 zai-org/GLM-5.3-Flash-BF16에 있음
  - config.json 기준 컨텍스트 1,048,576 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/zai-org/GLM-5.3-Flash)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)

<sub>제작사: [OpenAI(gpt-oss)](https://openai.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 117B, 활성 5.1B(MoE, OpenAI가 공개한 사양 기준)
  - 컨텍스트 128k(config.json 기준 131,072 토큰
  - 카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/openai/gpt-oss-120b)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)

<sub>제작사: [OpenAI(gpt-oss)](https://openai.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:**
  - 크기: 총 21B, 활성 3.6B(MoE, OpenAI가 공개한 사양 기준)
  - 컨텍스트 128k(config.json 기준 131,072 토큰
  - 카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/openai/gpt-oss-20b)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E2B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 5B(실질 2B), Google gemma-4-E2B-it에서 파인튜닝; 입력 최대 64K, 출력 최대 64K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E2B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt 74B-A9B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 74B, 활성 9B(MoE, Nemotron-3.5-Super-VL-120B-A12B에서 파생); 컨텍스트 최대 256K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-74B-A9B-BF16)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3.5 Bolt E4B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용 또는 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 8B(실질 4B), Google gemma-4-E4B-it에서 파인튜닝; 입력 최대 64K, 출력 최대 64K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3.5-Bolt-E4B-BF16)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Aion 1.0 Instruct 2.3B](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

<sub>제작사: [Microsoft(Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 2.3B(밀집형); 카드 기준 컨텍스트 32k
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/microsoft/Aion-1.0-Instruct-2.3B)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Phi-4-mini-instruct](https://huggingface.co/microsoft/Phi-4-mini-instruct)

<sub>제작사: [Microsoft(Phi/Aion)](https://www.microsoft.com/en-us/ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 3.8B(밀집형); 컨텍스트 128K 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/microsoft/Phi-4-mini-instruct)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Kimi K3.1 Pro](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

<sub>제작사: [Moonshot AI](https://www.moonshot.ai/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Kimi K3.1-Pro License(커스텀, MIT 스타일), 상업적 이용 허용하지만 12개월 매출 $20M을 넘는 Model-as-a-Service 운영자는 Moonshot과 별도 계약이 필요하고, 100M MAU 또는 월 매출 $20M을 넘는 제품은 "Kimi K3.1-Pro"를 표시해야 함
- 💻 **필요 사양:**
  - 크기: 총 2.8T, 활성 104B(MoE)
  - 컨텍스트 1,048,576 토큰
  - 가중치는 MXFP4, 활성화는 MXFP8(양자화 인지 학습, quantization-aware training)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/moonshotai/Kimi-K3.1-Pro)

### [MiniMax M3.1 Flash](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

<sub>제작사: [MiniMax AI](https://www.minimax.io/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MiniMax Community License, "Built with MiniMax M3.1-Flash"를 표시하고 MiniMax에 1회 통지를 보내면 상업적 이용 허용, 연 매출 $20M을 넘는 제품은 MiniMax의 사전 서면 승인이 필요
- 💻 **필요 사양:** 크기: 총 약 428B, 활성 23B(MoE, 네이티브 멀티모달); 컨텍스트 최대 1,000,000 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/MiniMaxAI/MiniMax-M3.1-Flash)

### [MiMo V2.6 Pro MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

<sub>제작사: [Xiaomi(MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 1.02T, 활성 42B(MoE); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Pro-MOPD)

### [MiMo V2.6 Flash MOPD](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

<sub>제작사: [Xiaomi(MiMo)](https://mimo.xiaomi.com/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 MIT, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 309B, 활성 15B(MoE); 컨텍스트 1M 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/XiaomiMiMo/MiMo-V2.6-Flash-MOPD)

### [LFM3-1.7B](https://huggingface.co/LiquidAI/LFM3-1.7B)

<sub>제작사: [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 LFM Open License v1.0, 연 매출 US$10M 미만 기업만 상업적 이용 허용(그 이상 기업은 별도 라이선스 필요), 비상업적 이용과 연구용은 무료
- 💻 **필요 사양:** 크기: 총 1.7B(밀집형, 엣지 최적화); 컨텍스트 256K 토큰(262,144)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/LiquidAI/LFM3-1.7B)

### [LFM2.5-24B-A2B](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

<sub>제작사: [Liquid AI](https://www.liquid.ai)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 LFM Open License v1.0, 연 매출 US$10M 미만 기업만 상업적 이용 허용(그 이상 기업은 별도 라이선스 필요), 비상업적 이용과 연구용은 무료
- 💻 **필요 사양:** 크기: 총 24.0B, 활성 2.45B(MoE, 온디바이스 추론 모델); 컨텍스트 131,072 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/LiquidAI/LFM2.5-24B-A2B)

### [Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 30B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-30b)

### [Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 8B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-8b)

### [Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)

<sub>제작사: [IBM(Granite)](https://www.ibm.com/granite)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 3B(추론/사고/도구 호출 모델); 네이티브 컨텍스트 128K, 장문 컨텍스트 확장 시 512K
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/ibm-granite/granite-4.2-3b)

### [Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 32B(밀집형); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)

### [Olmo 3-7B Instruct](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 7B(밀집형); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3-7B-Instruct)

### [Olmo 3.1 32B Think](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

<sub>제작사: [Allen Institute for AI(OLMo)](https://allenai.org)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 상업적 이용 허용, 제한 없음
- 💻 **필요 사양:** 크기: 총 32B(밀집형, 추론 특화 튜닝); config.json 기준 컨텍스트 65,536 토큰(카드에는 명시 안 됨)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Olmo-3.1-32B-Think)

### <img src="../images/logos/nvidia.png" width="20" height="20" alt=""> [Nemotron 3 Ultra 550B-A55B](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

<sub>제작사: [NVIDIA(Nemotron)](https://www.nvidia.com/en-us/ai-data-science/foundation-models/nemotron/)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 OpenMDW 1.1, 상업적 이용 허용(카드: 상업용과 비상업용 모두 사용 가능)
- 💻 **필요 사양:** 크기: 총 550B, 활성 55B(하이브리드 Mamba-2/LatentMoE); 컨텍스트 최대 1M 토큰; 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/nvidia/NVIDIA-Nemotron-3-Ultra-550B-A55B-BF16)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> Amazon Ergo

<sub>제작사: Amazon(FMR)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Amazon Ergo Open-Weights License(커스텀), 상업적 이용 허용하지만 12개월 누적 총매출이 US$20,000,000을 넘는 Model-as-a-Service 사업(제3자에게 모델의 API나 호스팅 접근을 제공)은 Amazon과 별도 서면 계약이 필요
- 💻 **필요 사양:**
  - 크기: 총 1.1T, 활성 55B(MoE, 라우팅 전문가 256개 + 공유 1개, 토큰당 8개 활성)
  - 컨텍스트 1,048,576 토큰(1M)
  - 최대 출력 131,072 토큰
  - 가장 작은 다운로드(MXFP4)는 626GB
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/Amazon-FMR/Ergo)

### Hy4

<sub>제작사: Tencent(Hy)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Tencent Hy License v1.0(커스텀, Apache 2.0 파생), Model-as-a-Service(MaaS) 사업을 운영한다면 연속 12개월 누적 전 세계 총매출이 US$50M을 넘거나 특정 월의 월간 활성 사용자(MAU)가 100M을 넘는 제품/서비스는 Tencent로부터 별도 서면 라이선스가 필요하고, 내부 용도로만 사용하는 경우는 예외
- 💻 **필요 사양:**
  - 크기: 770B 총합(비전/추론용 부가 모듈 제외), 텍스트용 49B 활성 + 비전용 1.23B(MoE)
  - 컨텍스트 1,048,576 토큰(1M)
  - 소비자용 하드웨어를 훨씬 뛰어넘는 VRAM 필요
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/tencent/Hy4)

### Inkling 2 Mini

<sub>제작사: Thinking Machines Lab</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0에 Model Acceptable Use Policy 추가
- 💻 **필요 사양:**
  - 크기: 총 26.4B, 활성 3.4B(MoE, 반복 레이어로 3회 패스, 토큰당 실질 활성 파라미터 약 5.4B, 네이티브 멀티모달 텍스트/이미지 입력, 텍스트 출력)
  - 컨텍스트 최대 1,000,000 토큰
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/thinkingmachines/Inkling-2-Mini)

### Molmo3-8B

<sub>제작사: Allen Institute for AI(Ai2)</sub>

- 🎁 **무료:** 오픈 웨이트
  - 내려받아 로컬에서 실행하는 것은 무료, 라이선스는 Apache 2.0, 연구 및 교육 목적용으로 Ai2의 Responsible Use Guidelines(책임 있는 사용 가이드라인)에 따라 사용해야 하며, 카드에는 일부 학습 데이터가 비상업적 연구용으로만 제한된다고 표시되어 있으니 상업적 배포 전에 해당 출처를 확인해야 함
- 💻 **필요 사양:**
  - 크기: 8B(비전-언어, Qwen3-8B에서 파인튜닝)
  - Molmo2의 이미지/영상/다중 이미지 능력에 더해 2D/3D 그라운딩, 포인팅, 세그멘테이션, 깊이 및 공간 추론 기능 추가
  - 권장 GPU: 최소 24GB(더 작은 4B 버전인 Molmo3-4B는 최소 16GB 필요)
- 🛡️ **개인정보 보호:** 🔒 내 컴퓨터에서 실행, 아무것도 전송되지 않음
- 📎 **출처:** [모델 카드](https://huggingface.co/allenai/Molmo3-8B)

## 📚 출처

이 섹션에서 인용한 모든 공개 페이지이며, 직접 열어서 확인했습니다.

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

[🏠 홈](../README.md) · [◀ Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](09-with-paid-tools.md) · [NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark) ▶](11-local-nvidia.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용합니다.</sub>

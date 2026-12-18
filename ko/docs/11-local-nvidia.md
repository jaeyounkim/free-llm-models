[🏠 홈](../README.md) · [◀ 내 컴퓨터에서 모델 실행](10-run-locally.md) · [AMD(Radeon, Ryzen AI)에서 모델 실행 ▶](12-local-amd.md)

# 🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)

이 가이드는 Windows 11 또는 Linux(Ubuntu 24.04)에서 Ollama, LM Studio, llama.cpp, vLLM을 사용해 자신의 NVIDIA GPU에서, 그리고 NVIDIA DGX Spark(GB10)에서 무료 오픈 웨이트(open weights) LLM을 실행하는 방법을 다룹니다.

> 🧭 [내 컴퓨터에서 모델 실행하기](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [도구 연결하기](14-local-tools.md) · [Qwen4 속도: AMD 대 NVIDIA 미니](15-qwen4-on-pcs.md)

최종 확인 12/18/26. 아래 버전과 수치는 해당 날짜 기준이며, 의존하기 전에 릴리스 페이지에서 다시 확인하세요.

> 📑 **이 페이지에서:** [1. GPU와 VRAM 확인, 모델 크기 맞추기](#1-gpu와-vram-확인-모델-크기-맞추기) · [2. NVIDIA 드라이버 설치 및 확인](#2-nvidia-드라이버-설치-및-확인) · [3. 엔진](#3-엔진) · [4. NVIDIA DGX Spark / GB10](#4-nvidia-dgx-spark--gb10) · [5. 중요한 설정](#5-중요한-설정) · [6. 문제 해결](#6-문제-해결) · [7. 어떤 하드웨어를 사야 할까?](#7-어떤-하드웨어를-사야-할까)

## 1. GPU와 VRAM 확인, 모델 크기 맞추기

**Windows**: 작업 관리자(Ctrl+Shift+Esc)를 열고 성능 탭 > GPU를 보세요. "전용 GPU 메모리"(Dedicated GPU memory)가 VRAM입니다([Microsoft DirectX 블로그: 작업 관리자의 GPU](https://devblogs.microsoft.com/directx/gpus-in-the-task-manager/)).

**Linux 또는 WSL2**, NVIDIA 드라이버가 설치된 상태에서:
```
nvidia-smi
```
이 명령은 GPU 이름, 드라이버 버전, 전체/사용 중인 VRAM을 보여줍니다.

### 크기 산정의 기본 원칙

- 모델의 다운로드 크기(그리고 대략적인 VRAM 필요량)는 파라미터 수와 양자화(quantization)에 비례합니다. Ollama의 라이브러리 페이지는 Ollama 기본 양자화 기준의 실제 크기를 보여줍니다:
  - Llama 3.1 ([ollama.com/library/llama3.1](https://ollama.com/library/llama3.1)):
    - 8B: 4.9 GB
    - 70B: 43 GB
    - 405B: 243 GB
  - Qwen3 ([ollama.com/library/qwen3](https://ollama.com/library/qwen3)):
    - 8B: 5.2 GB
    - 14B: 9.3 GB
    - 30B (MoE): 19 GB
    - 32B: 20 GB
    - 235B: 142 GB
  - gpt-oss ([ollama.com/library/gpt-oss](https://ollama.com/library/gpt-oss)):
    - 20B: 14 GB
    - 120B: 65 GB
- 가중치 외에도 KV 캐시(컨텍스트 길이가 늘어날수록 커짐)와 OS/드라이버 오버헤드를 위한 여유 공간이 필요합니다.
  - Ollama의 기본 컨텍스트 길이는 VRAM에 따라 달라집니다: 24 GiB 미만은 4K, 24 GiB에서 48 GiB까지는 32K, 48 GiB 이상은 256K입니다([Ollama 컨텍스트 길이 문서](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).
- 양자화: LM Studio 문서에 따르면 낮은 비트 양자화(예: Q3_K_S)는 품질을 다소 희생하는 대신 크기가 작아지며, 기기가 감당할 수 있다면 4비트 옵션 이상을 권장합니다([LM Studio: LLM 다운로드하기](https://lmstudio.ai/docs/app/basics/download-model)).

### VRAM별 실전 시작점 (위 크기를 기준으로)

| VRAM | 일반적으로 맞는 모델 |
|---|---|
| 8 GB | 4비트 7-8B 모델 (Llama 3.1 8B 4.9 GB, Qwen3 8B 5.2 GB) |
| 12 GB | 4비트 8-14B 모델 (Qwen3 14B 9.3 GB), 짧거나 중간 길이 컨텍스트 |
| 16 GB | 14B는 여유 있게, 또는 gpt-oss 20B(14 GB)를 적당한 컨텍스트로 |
| 24 GB | 최대 약 32B 밀집(dense) 모델 (Qwen3 32B 20 GB) 또는 30B MoE(19 GB) |
| 32 GB | 긴 컨텍스트의 32B 밀집 모델, 또는 짧은 컨텍스트의 2비트 70B 양자화([Ollama](https://ollama.com/library/llama3.1/tags) 기준 Llama 3.1 70B q2_K가 26 GB) |
| 128 GB (DGX Spark, GB10 통합 메모리) | NVIDIA에 따르면 최대 70B 파인튜닝과 최대 200B 파라미터 추론 가능([DGX Spark 제품 페이지](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)) |

이는 보장이 아닌 출발점입니다. KV 캐시를 위한 VRAM 여유를 남기고, 테스트 실행으로 확인하며, 메모리 부족 오류가 나면 양자화나 컨텍스트 길이를 낮추세요.

![위에 나열된 각 모델(Llama 3.1, Qwen3, gpt-oss)의 다운로드 크기를 로그 스케일로 나타낸 막대 그래프, 8, 12, 16, 24, 32, 128 GB VRAM 구간에 점선 표시](../images/p11_vram_fit.png)

## 2. NVIDIA 드라이버 설치 및 확인

### Windows 11
- GeForce Game Ready와 NVIDIA Studio 드라이버를 제공하는 NVIDIA 앱을 설치하거나([NVIDIA 앱](https://www.nvidia.com/en-us/software/nvidia-app/)), [nvidia.com/drivers](https://www.nvidia.com/drivers/)에서 드라이버를 직접 다운로드하세요.
- 최소 드라이버 버전:
  - Windows용 Ollama: NVIDIA 드라이버 551.61 이상([Ollama Windows 문서](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).
  - CUDA 13.x용으로 빌드된 것(예: llama.cpp의 CUDA 13.5 빌드): 드라이버 580 이상([CUDA Toolkit 릴리스 노트](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)).
- 설치 후 PowerShell을 열고 실행하세요:
```
nvidia-smi
```
GPU와 드라이버 버전이 표시되는지 확인하세요.

### Linux (Ubuntu 24.04)
Ubuntu 문서는 `ubuntu-drivers` 도구 사용을 권장합니다. 특히 Secure Boot 환경에서는 기본적으로 사전 빌드되고 서명된 드라이버만 설치하기 때문입니다. 다른 출처의 드라이버는 이를 덮어써서 Secure Boot를 깨뜨릴 수 있습니다([Ubuntu Server: NVIDIA 드라이버 설치](https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/)):
```
sudo apt update && sudo apt upgrade
sudo reboot
```
재부팅 후 드라이버를 설치하고 다시 재부팅하세요:
```
sudo ubuntu-drivers list
sudo ubuntu-drivers install
sudo reboot
```
- 서버나 연산 전용 기기에서는 `sudo ubuntu-drivers list --gpgpu`와 `-server` 드라이버 패키지를 대신 사용하세요(같은 Ubuntu 페이지).

재부팅 후 확인하세요:
```
nvidia-smi
```

### 드라이버와 CUDA 버전
- CUDA 13.x 애플리케이션은 드라이버 580 이상에서, CUDA 12.x 애플리케이션은 525 이상에서 실행됩니다([CUDA Toolkit 릴리스 노트](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)).
- vLLM v0.35.0 휠은 CUDA 13.2용으로 빌드되어, vLLM은 드라이버 580 이상이 필요합니다([vLLM v0.35.0 릴리스](https://github.com/vllm-project/vllm/releases/tag/v0.35.0)).

### 각 엔진에 CUDA Toolkit이 필요한가?

- **Ollama**: 필요 없습니다. GPU 드라이버만 있으면 됩니다. Windows 다운로드에는 NVIDIA GPU 라이브러리가 포함되어 있고, Linux 문서의 CUDA 설치 단계는 선택 사항으로 표시되어 있습니다([Ollama Windows 문서](https://github.com/ollama/ollama/blob/main/docs/windows.mdx); [Ollama Linux 문서](https://github.com/ollama/ollama/blob/main/docs/linux.mdx)).
- **LM Studio**: 필요 없습니다. 자체 추론 런타임을 다운로드하고 관리합니다(`lms runtime ls`로 목록 확인)([LM Studio: lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)).
- **llama.cpp**: 직접 빌드할 때만 필요합니다.
  - 사전 빌드된 CUDA zip에는 짝이 맞는 `cudart-llama-*` 런타임 패키지가 함께 제공됩니다([llama.cpp 릴리스](https://github.com/ggml-org/llama.cpp/releases)).
  - `-DGGML_CUDA=ON`으로 빌드하려면 CUDA Toolkit이 필요합니다([llama.cpp 빌드 문서](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)).
- **vLLM**: 별도 툴킷은 필요 없습니다. 휠에 CUDA 바이너리가 사전 컴파일되어 들어있습니다. 다만 CUDA 13.2를 지원할 만큼 새로운 드라이버는 필요합니다(위 참고).

## 3. 엔진

아래에서 설명하는 설정 및 제어 방식의 차이를 기준으로 어떤 엔진을 고를지 정하세요:

```mermaid
flowchart TD
  A["가장 쉬운 설정과<br/>자동 GPU 오프로드를 원하나요?"] -->|"예"| B["Ollama<br/>(CUDA Toolkit 불필요)"]
  A -->|"아니요, GUI를 원함"| C["LM Studio<br/>(자체 런타임을<br/>다운로드하고 관리)"]
  A -->|"아니요, 빌드 플래그와<br/>오프로드를 완전히 제어하고 싶음"| D["llama.cpp<br/>(사전 빌드 CUDA zip, 또는<br/>CUDA Toolkit으로 직접 빌드)"]
  A -->|"Linux, 더 큰 GPU,<br/>OpenAI 호환 서버 필요"| E["vLLM<br/>(Linux 전용, 컴퓨트 능력<br/>7.5 이상)"]
```

### Ollama

12/18/26 기준 현재 안정 버전: v0.40.24, 12/17/26 공개([Ollama 릴리스](https://github.com/ollama/ollama/releases)). `-rc`로 끝나는 태그(예: v0.40.24-rc1)는 프리릴리스입니다.

**설치**

Windows 11 (PowerShell, [ollama.com/download/windows](https://ollama.com/download/windows)에서):
```
irm https://ollama.com/install.ps1 | iex
```
또는 `OllamaSetup.exe`를 실행하면 관리자(Administrator) 권한 없이 내 계정에 설치됩니다([Ollama Windows 문서](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).

Linux:
```
curl -fsSL https://ollama.com/install.sh | sh
```
([Ollama Linux 문서](https://github.com/ollama/ollama/blob/main/docs/linux.mdx))

**첫 실행**
```
ollama run llama3.1
```
이 명령은 모델을 (로컬에 없으면) 다운로드하고 채팅 프롬프트를 시작합니다.

**GPU 사용 확인**

다른 터미널에서, 모델이 로드된 상태로:
```
ollama ps
```
`PROCESSOR` 열이 GPU/CPU 분배를 보여줍니다(예: `100% GPU`). `CONTEXT` 열은 할당된 컨텍스트를 보여줍니다([Ollama 컨텍스트 길이 문서](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).

**주요 환경 변수** ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)):
- `OLLAMA_CONTEXT_LENGTH`: 기본 컨텍스트 창을 덮어씁니다
  - 기본값은 VRAM에 따라 달라집니다(1절 참고). FAQ는 여전히 4096이라고 적혀 있지만, 더 최신의 컨텍스트 길이 페이지에는 VRAM 기반 표가 있습니다.
- `OLLAMA_FLASH_ATTENTION`: Ollama는 백엔드와 디바이스가 지원하면 이미 자동으로 Flash Attention을 사용합니다
  - `1`은 강제로 켜고, `0`은 끕니다.
- `OLLAMA_KV_CACHE_TYPE`: Flash Attention이 켜져 있을 때 K/V 캐시를 양자화해 메모리를 줄입니다
  - `f16`: 기본값, 가장 높은 정밀도와 메모리 사용
  - `q8_0`: `f16`의 약 1/2 메모리, 정밀도 손실이 매우 적음(`f16`을 쓰지 않는다면 권장)
  - `q4_0`: 약 1/4 메모리, 작거나 중간 정도의 정밀도 손실(긴 컨텍스트에서 더 두드러짐)

설정하는 방법 ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)):
- Windows: 작업 표시줄에서 Ollama를 종료하고, 설정을 열어 "환경 변수"를 검색한 뒤 "내 계정의 환경 변수 편집"(Edit environment variables for your account)을 선택해 변수를 추가하고 Ollama를 다시 시작하세요.
- Linux (설치 스크립트가 Ollama를 systemd 서비스로 실행합니다): `sudo systemctl edit ollama.service`를 실행하고 `[Service]` 아래에 추가하세요:
```
[Service]
Environment="OLLAMA_CONTEXT_LENGTH=8192"
Environment="OLLAMA_KV_CACHE_TYPE=q8_0"
```
  그다음:
```
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

### LM Studio

**설치**: [lmstudio.ai/download](https://lmstudio.ai/download)에서 다운로드하세요([LM Studio 시스템 요구사항](https://lmstudio.ai/docs/app/system-requirements)).
- Windows: x64는 AVX2를 지원하는 CPU가 필요합니다. 16 GB 이상 RAM과 4 GB 이상 전용 VRAM을 권장합니다.
- Linux: AppImage 형태로 배포됩니다. Ubuntu 20.04 이상이지만, LM Studio는 22보다 새로운 버전은 "충분히 테스트되지 않았다"(not well tested)고 밝히고 있습니다.

**첫 실행**: LM Studio를 열고 Discover 탭(Ctrl+2)에서 모델을 검색한 뒤(예: "qwen") GGUF 빌드를 다운로드하세요. 기기가 감당할 수 있다면 4비트 옵션 이상을 선택하세요([LM Studio: LLM 다운로드하기](https://lmstudio.ai/docs/app/basics/download-model)).

**CLI로 GPU 오프로드와 컨텍스트 설정**:
```
lms load <model_key> --gpu max --context-length 8192
```
- `--gpu`는 `0`-`1`(오프로드 비율), `off`, `max`를 받습니다. 생략하면 LM Studio가 자동으로 선택합니다
- `--context-length`는 토큰 단위로 컨텍스트 창을 설정합니다
- `--ttl`은 N초 동안 유휴 상태면 모델을 언로드합니다
([LM Studio CLI: lms load](https://lmstudio.ai/docs/cli/local-models/load))

**GPU 사용 확인**:
- `lms load --estimate-only <model_key>`는 로드 전에 예상 GPU 메모리를 출력합니다([LM Studio CLI: lms load](https://lmstudio.ai/docs/cli/local-models/load)).
- `lms runtime ls`는 설치된 런타임 목록을 보여주고 `lms runtime select`는 활성 런타임을 전환합니다([LM Studio: lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)).
- 채팅 중 `nvidia-smi`를 실행해 VRAM 사용량이 올라가는지 확인하세요.

### llama.cpp

12/17/26 기준 릴리스 ([llama.cpp 릴리스](https://github.com/ggml-org/llama.cpp/releases)):
- 최신 안정 버전: v1.2.0, 12/16/26 공개. 릴리스 페이지에는 노트만 있고, 바이너리는 짝이 되는 빌드 태그 [b13368](https://github.com/ggml-org/llama.cpp/releases/tag/b13368)에 있습니다.
- `b#####` 태그는 프리릴리스로 표시되는 롤링 빌드로, 하루에도 여러 번 공개됩니다(12/17/26 기준 b13435가 최신).

**Windows: 사전 빌드 바이너리**: b13368 빌드(또는 더 새로운 `b#####` 태그)에서 둘 다 받아 같은 폴더에 압축을 풀어주세요:
- `llama-b13368-bin-win-cuda-13.5-x64.zip`과 `cudart-llama-bin-win-cuda-13.5-x64.zip`(드라이버 580+), 또는
- 이전 드라이버용으로 `llama-b13368-bin-win-cuda-12.4-x64.zip`과 `cudart-llama-bin-win-cuda-12.4-x64.zip`.

llama.cpp 자체 문서에 나온 다른 Windows 옵션들 ([README](https://github.com/ggml-org/llama.cpp/blob/master/README.md); [설치 문서](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)):
- `winget install llama.cpp`
- `irm https://llama.app/install.ps1 | iex`: 이 스크립트는 CUDA Toolkit이 설치되어 있으면 CUDA를 활성화하고, 없으면 설치하라고 안내합니다.

**Linux**: 사전 빌드된 `llama-b13368-bin-ubuntu-cuda-12.8-x64.tar.gz`와 `-cuda-13.5-x64` 빌드가 같은 릴리스 페이지에 있습니다. CUDA로 소스에서 빌드하려면 먼저 빌드 도구와 NVIDIA 네트워크 저장소에서 CUDA Toolkit을 설치하세요([Linux용 CUDA 설치 가이드](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html)):
```
sudo apt install -y git cmake build-essential libssl-dev
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
sudo apt update
sudo apt install -y cuda-toolkit
export PATH=/usr/local/cuda/bin:$PATH
```
그다음 빌드하세요([llama.cpp 빌드 문서](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)):
```
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
cmake -B build -DGGML_CUDA=ON
cmake --build build --config Release -j
```
- 기본적으로는 해당 기기의 GPU용으로 빌드됩니다. 모든 CUDA GPU를 포괄하는 빌드를 원하면 `-DGGML_NATIVE=OFF`를, 특정 아키텍처를 고르려면 `-DCMAKE_CUDA_ARCHITECTURES="86;89"` 형태의 값을 추가하세요(같은 빌드 문서).

**서버 실행**. 압축을 푼 폴더에서 Windows PowerShell:
```
.\llama-server.exe -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
`llama.cpp` 소스 폴더에서 Linux:
```
./build/bin/llama-server -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
([llama.cpp 서버 문서](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))
- `-hf`는 Hugging Face 저장소에서 GGUF를 다운로드합니다(기본 양자화 Q4_K_M)
- `-ngl`(`--gpu-layers`)은 VRAM으로 보낼 레이어 수를 설정합니다: 숫자, `auto`(기본값), 또는 `all`
- `-c`는 토큰 단위 컨텍스트 크기를 설정합니다(기본값 `0`은 모델 자체 값을 사용)
- `-fa`(`--flash-attn`)는 `on`, `off`, `auto`(기본값 `auto`)를 받습니다
- Jinja 채팅 템플릿 엔진은 기본으로 켜져 있어 `--jinja`는 필요 없습니다
- 서버는 기본적으로 `http://127.0.0.1:9931`에서 대기합니다(8080이 아님). 내장 채팅 앱을 쓰려면 이 URL을 여세요

**GPU 사용 확인**: 시작 로그에 CUDA 디바이스와 오프로드된 레이어 수가 나타납니다. 요청 중 `nvidia-smi`로 GPU 메모리와 사용률이 올라가는지 확인하세요.

### vLLM (Linux, 더 큰 GPU)

12/17/26 기준 현재 릴리스: v0.35.0, 12/8/26 공개 ([vLLM 릴리스](https://github.com/vllm-project/vllm/releases)).
- PyPI 휠과 기본 Docker 이미지가 CUDA 13.0에서 CUDA 13.2로 이동했습니다([v0.35.0 릴리스 노트](https://github.com/vllm-project/vllm/releases/tag/v0.35.0)).
- v0.32.0이 CUDA 12.9 휠을 제공한 마지막 릴리스입니다. 이후 릴리스는 CUDA 13을 지원하는 드라이버가 필요합니다([vLLM GPU 설치 문서](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)).

**요구 사항** ([vLLM GPU 설치 문서](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)):
- Linux, Python 3.11에서 3.14까지
- 컴퓨트 능력(compute capability) 7.5 이상의 GPU (예: T4, RTX 20 시리즈 이상, A100, L4, H100, B200)
- 네이티브 Windows 지원 없음. WSL2를 사용하세요

**설치** (같은 문서와 릴리스 노트 기준). `uv`가 아직 없다면 먼저 설치하세요([uv 설치 문서](https://docs.astral.sh/uv/getting-started/installation/)):
```
curl -LsSf https://astral.sh/uv/install.sh | sh
```
새 셸을 열고 실행하세요:
```
uv venv --python 3.12 --seed --managed-python
source .venv/bin/activate
uv pip install vllm --torch-backend=auto
vllm download-kernels
```
- 또는 일반 pip로: `pip install vllm`(v0.35.0 PyPI 휠은 CUDA 13.2 대상)을 실행한 뒤 `vllm download-kernels`.
- `vllm download-kernels`는 사전 컴파일된 FlashInfer 커널을 받아옵니다. 받지 않으면 vLLM이 시작 시 커널을 컴파일하는데, 특히 Blackwell에서는 몇 분이 더 걸릴 수 있습니다.

**모델 서빙**:
```
vllm serve Qwen/Qwen2.5-1.5B-Instruct
```
이 명령은 `http://localhost:8000`에서 OpenAI 호환 API 서버를 시작합니다([vLLM 빠른 시작](https://docs.vllm.ai/en/latest/getting_started/quickstart/)).

### 선택 사항: Windows의 WSL2와 Docker

**CUDA를 사용하는 WSL2** ([WSL용 CUDA 사용자 가이드](https://docs.nvidia.com/cuda/wsl-user-guide/index.html)):
- Windows NVIDIA 드라이버만 설치하세요. NVIDIA는 WSL 내부에 Linux용 디스플레이 드라이버를 설치하지 말라고 안내합니다.
- 그다음 "관리자 권한으로 실행"한 PowerShell에서 ([Microsoft: WSL 설치](https://learn.microsoft.com/en-us/windows/wsl/install)), 설치 후 Windows를 재시작하세요:
```
wsl.exe --install
wsl.exe --update
```
- WSL 내부에 CUDA Toolkit이 필요하다면, 해당 배포판용 NVIDIA 저장소에서 `cuda-toolkit` 패키지를 설치하세요(구식 WSL-Ubuntu 저장소는 더 이상 사용되지 않으며(deprecated) CUDA 13.3에서 멈춰 있습니다).

**NVIDIA Container Toolkit을 사용하는 Docker** (Ubuntu, WSL2 Ubuntu 내부에서도 동작) ([NVIDIA Container Toolkit 설치 가이드](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)):
- Docker의 Ubuntu 가이드를 따라 먼저 Docker Engine을 설치하세요(Ubuntu 24.04를 지원 목록에 올려둠) ([Docker: Ubuntu에 Docker Engine 설치](https://docs.docker.com/engine/install/ubuntu/)).
- 그다음 툴킷을 추가하고 Docker가 이를 가리키게 하세요:
```
sudo apt-get update && sudo apt-get install -y --no-install-recommends ca-certificates curl gnupg2
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg \
  && curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | \
    sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#g' | \
    sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list
sudo apt-get update
sudo apt-get install -y nvidia-container-toolkit
sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker
```
- NVIDIA 가이드는 정확한 버전(12/17/26 기준 1.20.3-1)을 고정합니다. 위의 버전 고정 없는 설치는 최신 버전을 가져옵니다.

llama.cpp 서버 문서를 참고해 GPU 접근 권한으로 llama.cpp 서버 컨테이너를 실행하세요([llama.cpp 서버 문서](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md), `/path/to/models`와 `model.gguf`를 내 폴더와 파일로 교체):
```
docker run -p 8080:8080 -v /path/to/models:/models --gpus all ghcr.io/ggml-org/llama.cpp:server-cuda -m /models/model.gguf -c 8192 --host 0.0.0.0 --port 8080 --n-gpu-layers 99
```

## 4. NVIDIA DGX Spark / GB10

제품 개요 ([NVIDIA DGX Spark 제품 페이지](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)):
- GB10 Grace Blackwell Superchip 기반의 소형 데스크톱 AI 시스템
- 최대 20코어 Grace CPU와 최대 1 petaFLOP의 FP4 AI 성능
- 128 GB의 코히런트(coherent) 통합 메모리(64 GB 구성은 OEM 파트너를 통해서만 판매)
- NVIDIA의 수치: 128 GB 한 대에서 최대 70B 파라미터 파인튜닝, 최대 200B 추론(64 GB에서는 최대 100B). ConnectX 네트워킹으로 최대 4대까지 연결 가능
- NVIDIA의 Ubuntu 기반 Linux 배포판인 DGX OS와 함께 제공
- GB10은 컴퓨트 능력 12.1이며 Ollama 지원 목록에 포함됩니다([Ollama GPU 문서](https://github.com/ollama/ollama/blob/main/docs/gpu.mdx))

NVIDIA는 [build.nvidia.com/spark](https://build.nvidia.com/spark)에서 단계별 플레이북을 공개하고 있습니다. 다음을 포함합니다:
- "Open WebUI와 Ollama"([플레이북](https://build.nvidia.com/spark/open-webui))
- "하나의 장치에서 vLLM으로 LLM 서빙하기"([플레이북](https://build.nvidia.com/spark/vllm))
- "LM Studio로 LLM 서빙하기"와 llama.cpp 플레이북([플레이북](https://build.nvidia.com/spark/llama-cpp))

**GB10에서의 llama.cpp: `sm_121`용으로 직접 빌드하세요.** NVIDIA의 llama.cpp 플레이북은 GB10 아키텍처용으로 소스에서 빌드합니다 ([NVIDIA dgx-spark-playbooks: llama.cpp README](https://github.com/NVIDIA/dgx-spark-playbooks/blob/main/nvidia/llama-cpp/README.md)):
```
sudo apt update
sudo apt install -y git clang cmake libcurl4-openssl-dev libssl-dev
git clone https://github.com/ggml-org/llama.cpp ~/llama.cpp
cd ~/llama.cpp
cmake -B build -DGGML_NATIVE=ON -DGGML_CUDA=ON -DGGML_CURL=ON -DGGML_RPC=ON -DCMAKE_CUDA_ARCHITECTURES=121a-real
cmake --build build --config Release --target llama-server -j
```
- 빌드에는 약 5-10분이 걸립니다. `llama-server`는 `build/bin/`에 생성됩니다.
- CMake가 "CUDA not found"를 보고하면 `export PATH=/usr/local/cuda/bin:$PATH`를 실행하고 깨끗한 빌드 디렉터리에서 다시 시도하세요(같은 플레이북).

**공개된 llama.cpp 이슈의 주의사항(12/14/26 등록)** ([ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651)):
- `CMAKE_CUDA_ARCHITECTURES`가 `1200`/`120a`에서 멈추고 `1210`이 없는 빌드는, 각 GB10 프로세스가 시작할 때마다 모든 CUDA 커널에 대해 Hopper `compute_90` PTX를 조용히 JIT 컴파일합니다.
- 이로 인해 GB10 전용 코드 경로가 명확한 오류 없이 비활성화됩니다.
- 보고자는 세 가지 방식으로 이를 확인했습니다:
  - `llama-server -lv 4` 로그에 컴파일된 아키텍처 목록에 `1210`이 없음
  - `cuobjdump`에서 `sm_121` 코드가 보이지 않음
  - `CUDA_DISABLE_PTX_JIT=1`로 실행하면 중단됨
- 35B-A3B Q4_K_M 모델에서 113초의 콜드 워밍업과 약 29-31 tok/s의 디코드 속도를 관찰했는데, 네이티브 `sm_121` 속도로 기대되는 것보다 훨씬 느리다고 밝혔습니다.
- 결론: GB10에서는 `CMAKE_CUDA_ARCHITECTURES`에 GB10을 포함시키세요(플레이북처럼 `121a-real`, 또는 문제 해결 표에 따라 `121`). `llama-server -lv 4`로 컴파일된 아키텍처를 확인하세요.

```mermaid
flowchart TD
  A["GB10용으로 llama.cpp 빌드<br/>(-DCMAKE_CUDA_ARCHITECTURES=121a-real)"] --> B["확인: llama-server -lv 4"]
  B --> C{"컴파일된 아키텍처에<br/>1210이 포함되나요?"}
  C -->|"예"| D["네이티브 sm_121 경로,<br/>정상 속도"]
  C -->|"아니요, 1200/120a에서 멈춤"| E["조용히 compute_90 PTX를<br/>JIT 컴파일<br/>(기대 속도보다 훨씬 느림)"]
  E --> F["GB10을 포함하는 아키텍처<br/>목록으로 재빌드<br/>(121a-real 또는 121)"]
```

## 5. 중요한 설정

- **GPU 오프로드 / 레이어**: 몇 개의 레이어가 VRAM에, 몇 개가 시스템 RAM에 있는지.
  - llama.cpp: `-ngl`(기본값 `auto`) ([llama.cpp 서버 문서](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md))
  - LM Studio: `--gpu` 비율, `max`, `off` ([LM Studio CLI](https://lmstudio.ai/docs/cli/local-models/load))
  - Ollama: 자동. `ollama ps`의 `PROCESSOR` 열에서 결과를 확인하세요
- **컨텍스트 길이 대 VRAM**: 컨텍스트가 길수록 KV 캐시가 커집니다. Ollama의 VRAM 기반 기본값(24 GiB 미만은 4K, 24 GiB에서 48 GiB까지는 32K, 48 GiB 이상은 256K)이 합리적인 기준입니다([Ollama 컨텍스트 길이 문서](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)).
- **Flash Attention**: 컨텍스트가 커질 때 메모리 사용을 줄여줍니다.
  - Ollama: `OLLAMA_FLASH_ATTENTION`(지원될 때 자동) ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx))
  - llama.cpp: `-fa`(기본값 `auto`)
  - LM Studio: `flashAttention` 로드 설정 ([LM Studio SDK: 로드 설정](https://github.com/lmstudio-ai/docs/blob/main/1_python/_7_api-reference/llm-load-model-config.md))
- **KV 캐시 양자화**: 약간의 정밀도를 희생해 KV 캐시를 줄여, 더 긴 컨텍스트를 수용합니다.
  - Ollama: `OLLAMA_KV_CACHE_TYPE`(`f16`/`q8_0`/`q4_0`)
  - llama.cpp: `-ctk`/`--cache-type-k`와 `-ctv`/`--cache-type-v`(예: `q8_0`, 기본값 `f16`)
- **다중 GPU**: llama.cpp의 `-sm`/`--split-mode`는 `none`(GPU 1개), `layer`(기본값), `row`, `tensor`(실험적)를 받습니다([llama.cpp 서버 문서](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

## 6. 문제 해결

- **모델이 CPU로 폴백되거나 0% GPU로 표시됨**:
  - `nvidia-smi`가 카드를 인식하는지 확인하세요.
  - Ollama: `ollama ps`의 `PROCESSOR` 열을 확인하세요.
  - LM Studio: `lms runtime ls`로 설치된 런타임을 확인하고, `lms runtime select`로 전환하세요.
  - llama.cpp: 시작 로그에서 CPU만이 아니라 CUDA 디바이스가 있는지 확인하고, `cuda` 빌드와 그 `cudart` 패키지를 받았는지 확인하세요.
- **메모리 부족**:
  - 더 작은 양자화를 사용하세요(예: Q8에서 Q4로).
  - 컨텍스트를 줄이세요(`-c`, `--context-length`, `OLLAMA_CONTEXT_LENGTH`).
  - GPU 오프로드를 줄이세요(`-ngl`, `--gpu 0.5`).
  - KV 캐시를 양자화하세요(`OLLAMA_KV_CACHE_TYPE=q8_0`, 또는 llama.cpp의 `-ctk q8_0 -ctv q8_0`).
- **지원되는 GPU인데 생성이 느림**:
  - 모델이 완전히 오프로드되었는지 확인하세요(`-ngl all`, `--gpu max`, `ollama ps`의 `100% GPU`).
  - Flash Attention이 켜져 있는지 확인하세요(`-fa on`, `OLLAMA_FLASH_ATTENTION=1`).
  - vLLM: 설치하거나 업그레이드할 때마다 `vllm download-kernels`를 실행하세요.
- **드라이버가 너무 오래됨**:
  - CUDA 13.x 빌드(vLLM v0.35.0, llama.cpp의 `cuda-13.5` zip)는 드라이버 580+가 필요합니다. Windows용 Ollama는 551.61+가 필요합니다([CUDA Toolkit 릴리스 노트](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html); [Ollama Windows 문서](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)).
  - `nvidia-smi`로 드라이버 버전을 확인하세요. 오래된 드라이버에서는 llama.cpp의 `cuda-12.4` Windows zip이나 vLLM 0.32.0(CUDA 12.9)을 사용하세요.
- **GB10 / DGX Spark가 조용히 느림**: 4절의 `sm_121` 주의사항을 참고하세요. `llama-server -lv 4`로 컴파일된 아키텍처를 확인하거나 `121a-real`로 다시 빌드하세요.

## 7. 어떤 하드웨어를 사야 할까?

12/18/26 확인. 가격은 매주 바뀌므로(2026년의 메모리 품귀 현상만으로도 128 GB 시스템 대부분이 50~100% 올랐습니다), 구매 전에 가격을 다시 확인하세요.

- **[NVIDIA DGX Spark](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)와 그 OEM 쌍둥이들 (같은 GB10 칩, 128 GB, 273 GB/s)**
  - NVIDIA Founders Edition 128 GB/4 TB: 약 $6,950 (출시 당시에는 $3,999).
  - 같은 실리콘을 쓰는 OEM 제품들: [Lenovo ThinkStation PGX](https://www.bhphotovideo.com/c/product/1927563-REG/lenovo_30kl0002us_thinkstation_pgx_small_form.html) 약 $5,859부터(보고된 최저가); [ASUS Ascent GX10](https://www.spheron.network/blog/dgx-spark-alternatives-dell-asus-hp-lenovo-gb10-compared-2026/) $5,999(1 TB); GB10을 탑재한 Dell Pro Precision 약 $8,103; HP ZGX Nano G1n $7,699; MSI EdgeXpert $7,999.
  - 프리필(prefill)은 빠르지만(최대 1 PFLOP FP4), 디코드는 대역폭에 발목이 잡힙니다. [gpt-oss-120b는 약 50~59 tok/s, 밀집(dense) 모델인 Llama 3.1 70B는 4비트에서 약 4.4~6 tok/s에 불과합니다](https://github.com/ggml-org/llama.cpp/discussions/16578).
  - CUDA 개발, 파인튜닝, 또는 나중에 NVIDIA 서버에서 돌릴 코드를 프로토타이핑하는 용도로는 구매할 가치가 있지만, 주로 큰 밀집 모델과 채팅만 한다면 건너뛰세요.
- **[NVIDIA RTX PRO 6000 Blackwell](https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000/) 워크스테이션 구성 (96 GB)**
  - 1,792 GB/s, 24,064개의 CUDA 코어. 출시가는 $8,565였으나, [시중가는 12/13/26 기준 약 $15,000~$16,399](https://www.thundercompute.com/blog/nvidia-rtx-pro-6000-pricing)로(나머지 PC 부품 비용은 제외) 올랐습니다.
  - [gpt-oss-120b 약 182 tok/s, Llama 70B 약 28 tok/s](https://www.hardware-corner.net/gpu-ranking-local-llm/). gpt-oss-120b를 VRAM에 완전히 올려 실행합니다. 속도와 책상 위 파인튜닝이 가장 중요하다면 최고의 단일 GPU 선택지입니다.
- **NVIDIA RTX 5090 데스크톱 구성 (32 GB, 1,792 GB/s)**: 32 GB에 들어가는 모델(최대 약 30B 밀집 또는 30B급 MoE)에는 가장 빠른 선택지입니다. 더 큰 모델은 시스템 RAM으로 넘쳐 나가며, [gpt-oss-120b 결과는 오프로드 설정에 따라 25~112 tok/s로 다양합니다](https://www.hardware-corner.net/rtx-5090-llm-benchmarks/).
- **NVIDIA 노트북 (24 GB VRAM 상한)**
  - [RTX 5090 노트북 GPU](https://llmconfigurator.com/en/gpu/rtx-5090-laptop): 7B Q4 모델에서 약 157 tok/s(데스크톱 카드의 약 절반); 한 리뷰에서는 배터리 구동 시 디코드가 40~50% 떨어졌습니다. 70B급 모델은 오프로드가 많이 필요합니다.
  - [RTX PRO 5000 Blackwell 노트북 GPU](https://www.notebookcheck.net/Nvidia-RTX-PRO-5000-Blackwell-Generation-Laptop-Benchmarks-and-Specs.996483.0.html) (24 GB ECC, 896 GB/s): Lenovo ThinkPad P16 Gen 3, HP ZBook Fury G1i, Dell Pro Max 16 Plus에 탑재. Dell 구성은 $4,190부터.
  - [NVIDIA N1X "RTX Spark" 노트북](https://www.tomshardware.com/laptops/nvidia-rtx-spark-devices-are-now-officially-on-sale-secure-the-surface-laptop-ultra-or-other-rtx-spark-laptops-here-starting-at-usd2-599-where-to-buy-pricing-and-availability-revealed-on-several-models) (GB10급 Arm 칩, Windows on Arm): 10/16/26부터 $2,599부터 판매 중(예: Surface Laptop Ultra). 아직 독립적인 LLM 벤치마크는 없습니다.
- **[NVIDIA DGX Station](https://www.tomshardware.com/desktops/nvidias-gb300-powered-dgx-station-desktop-tower-listed-for-nearly-usd100-000-online-enterprise-ai-powerhouse-now-available-to-buy-for-mere-mortals-with-lots-of-cash) (GB300 Grace Blackwell Ultra, 748 GB 코히런트 메모리)**: NVIDIA 공식 정가는 없음. OEM 제품(Supermicro, ASUS, Bizon, HP ZGX Fury G1n, Dell)은 약 $99,000~$160,000입니다. 개인이 아닌 팀을 위한 제품입니다.
- **예산 가이드**: CUDA가 필수인 작업이라면 약 $6,000~$7,000으로 DGX Spark나 OEM GB10 박스를 구할 수 있습니다. RTX PRO 6000 워크스테이션은 책상 아래 들어가는 크기 중 가장 빠른 단일 머신입니다. 긴 프롬프트를 쓰는 에이전틱 코딩에는 DGX Spark의 빠른 프리필이 유리하며, 가장 어려운 턴은 클라우드 모델에 맡겨두는 것이 좋습니다.

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지를 열어서 확인했습니다:

1. <https://devblogs.microsoft.com/directx/gpus-in-the-task-manager/>
2. <https://ollama.com/library/llama3.1>
3. <https://ollama.com/library/qwen3>
4. <https://ollama.com/library/gpt-oss>
5. <https://github.com/ollama/ollama/blob/main/docs/context-length.mdx>
6. <https://lmstudio.ai/docs/app/basics/download-model>
7. <https://ollama.com/library/llama3.1/tags>
8. <https://www.nvidia.com/en-us/products/workstations/dgx-spark/>
9. <https://www.nvidia.com/en-us/software/nvidia-app/>
10. <https://www.nvidia.com/drivers/>
11. <https://github.com/ollama/ollama/blob/main/docs/windows.mdx>
12. <https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html>
13. <https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/>
14. <https://github.com/vllm-project/vllm/releases/tag/v0.35.0>
15. <https://github.com/ollama/ollama/blob/main/docs/linux.mdx>
16. <https://lmstudio.ai/docs/cli/runtime/runtime>
17. <https://github.com/ggml-org/llama.cpp/releases>
18. <https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md>
19. <https://github.com/ollama/ollama/releases>
20. <https://ollama.com/download/windows>
21. <https://github.com/ollama/ollama/blob/main/docs/faq.mdx>
22. <https://lmstudio.ai/download>
23. <https://lmstudio.ai/docs/app/system-requirements>
24. <https://lmstudio.ai/docs/cli/local-models/load>
25. <https://github.com/ggml-org/llama.cpp/releases/tag/b13368>
26. <https://github.com/ggml-org/llama.cpp/blob/master/README.md>
27. <https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md>
28. <https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html>
29. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
30. <https://github.com/vllm-project/vllm/releases>
31. <https://docs.vllm.ai/en/latest/getting_started/installation/gpu/>
32. <https://docs.astral.sh/uv/getting-started/installation/>
33. <https://docs.vllm.ai/en/latest/getting_started/quickstart/>
34. <https://docs.nvidia.com/cuda/wsl-user-guide/index.html>
35. <https://learn.microsoft.com/en-us/windows/wsl/install>
36. <https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html>
37. <https://docs.docker.com/engine/install/ubuntu/>
38. <https://github.com/ollama/ollama/blob/main/docs/gpu.mdx>
39. <https://build.nvidia.com/spark>
40. <https://build.nvidia.com/spark/open-webui>
41. <https://build.nvidia.com/spark/vllm>
42. <https://build.nvidia.com/spark/llama-cpp>
43. <https://github.com/NVIDIA/dgx-spark-playbooks/blob/main/nvidia/llama-cpp/README.md>
44. <https://github.com/ggml-org/llama.cpp/issues/34651>
45. <https://github.com/lmstudio-ai/docs/blob/main/1_python/_7_api-reference/llm-load-model-config.md>
46. <https://www.bhphotovideo.com/c/product/1927563-REG/lenovo_30kl0002us_thinkstation_pgx_small_form.html>
47. <https://www.spheron.network/blog/dgx-spark-alternatives-dell-asus-hp-lenovo-gb10-compared-2026/>
48. <https://github.com/ggml-org/llama.cpp/discussions/16578>
49. <https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000/>
50. <https://www.thundercompute.com/blog/nvidia-rtx-pro-6000-pricing>
51. <https://www.hardware-corner.net/gpu-ranking-local-llm/>
52. <https://www.hardware-corner.net/rtx-5090-llm-benchmarks/>
53. <https://llmconfigurator.com/en/gpu/rtx-5090-laptop>
54. <https://www.notebookcheck.net/Nvidia-RTX-PRO-5000-Blackwell-Generation-Laptop-Benchmarks-and-Specs.996483.0.html>
55. <https://www.tomshardware.com/laptops/nvidia-rtx-spark-devices-are-now-officially-on-sale-secure-the-surface-laptop-ultra-or-other-rtx-spark-laptops-here-starting-at-usd2-599-where-to-buy-pricing-and-availability-revealed-on-several-models>
56. <https://www.tomshardware.com/desktops/nvidias-gb300-powered-dgx-station-desktop-tower-listed-for-nearly-usd100-000-online-enterprise-ai-powerhouse-now-available-to-buy-for-mere-mortals-with-lots-of-cash>

---

[🏠 홈](../README.md) · [◀ 내 컴퓨터에서 모델 실행](10-run-locally.md) · [AMD(Radeon, Ryzen AI)에서 모델 실행 ▶](12-local-amd.md)

<sub>최종 업데이트 12/18/26. 공개된 출처만 사용했습니다.</sub>

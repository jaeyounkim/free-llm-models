[🏠 홈](../README.md) · [◀ NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](11-local-nvidia.md) · [Mac(Apple silicon)에서 모델 실행하기 ▶](13-local-mac.md)

# 🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기

Radeon 데스크톱 GPU, 통합 메모리(unified memory)를 사용하는 Ryzen AI Max+ (Strix Halo) 미니 PC 및 노트북, Ryzen AI 300 노트북을 다룹니다. Windows 11과 Linux(Ubuntu 24.04) 기준입니다. 12/18/26 기준 최신 정보입니다.

> 🧭 [내 컴퓨터에서 모델 실행하기](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구와 연결하기](14-local-tools.md) · [Qwen4 속도: AMD 대 NVIDIA 미니 PC](15-qwen4-on-pcs.md)

- 라이선스 참고: 여기서 소개하는 엔진(llama.cpp, Ollama, Lemonade Server, vLLM, ROCm)은 모두 오픈소스입니다.
  - 예외: LM Studio 데스크톱 앱은 무료로 다운로드할 수 있지만 자체 [앱 이용약관(app terms)](https://lmstudio.ai/app-terms)을 따르며, Adrenalin 그래픽 드라이버는 벤더(vendor) 소프트웨어입니다.

> 📑 **이 페이지에서:** [1. 하드웨어와 메모리 확인하기](#1-하드웨어와-메모리-확인하기) · [2. Windows 11 설정](#2-windows-11-설정) · [3. Linux (Ubuntu 24.04): ROCm 설치](#3-linux-ubuntu-2404-rocm-설치) · [4. Linux에서 엔진 사용하기](#4-linux에서-엔진-사용하기) · [5. Ryzen AI Max+ (Strix Halo, gfx1151) 세부사항](#5-ryzen-ai-max-strix-halo-gfx1151-세부사항) · [6. 중요한 설정과 문제 해결](#6-중요한-설정과-문제-해결) · [7. 어떤 하드웨어를 사야 할까요?](#7-어떤-하드웨어를-사야-할까요)

## 1. 하드웨어와 메모리 확인하기

![GPU와 APU 메모리(RX 7900 XTX, RX 9070, Ryzen AI Max+ 395)를 4비트 양자화 시 들어가는 대략적인 모델 크기와 비교한 막대 그래프](../images/p12_amd_memory.png)

1단계: 어떤 GPU를 가지고 있고 얼마나 메모리를 쓸 수 있는지 확인합니다.

- Radeon 디스크리트(discrete) GPU (RX 7000 / RX 9000 시리즈): VRAM은 카드에 납땜된 고정 용량입니다.
  - RX 7900 XTX: 24GB GDDR6, 최대 960GB/s 대역폭. [AMD 제품 페이지](https://www.amd.com/en/products/graphics/desktops/radeon/7000-series/amd-radeon-rx-7900xtx.html)
  - RX 9070: 16GB GDDR6, 최대 640GB/s 대역폭, 256비트 인터페이스. [AMD 제품 페이지](https://www.amd.com/en/products/graphics/desktops/radeon/9000-series/amd-radeon-rx-9070.html)
- Ryzen AI Max+ 395 ("Strix Halo"): 별도의 VRAM 칩이 없습니다. CPU와 시스템 LPDDR5x 메모리를 공유합니다.
  - 공식 사양: 256비트 LPDDR5x, 최대 128GB 메모리, LPDDR5x-8000, 내장 Radeon 8060S (그래픽 코어 40개). [AMD 제품 페이지](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)
  - GPU가 이 메모리 중 얼마를 쓸 수 있는지는 펌웨어/드라이버 설정(Windows: 2장 5단계) 또는 Linux 커널 한도(5장)에 따라 달라집니다.
- Ryzen AI 300 시리즈 노트북(Max+가 아닌, 예: Ryzen AI 9 HX 375): 더 작은 내장 Radeon 그래픽(Radeon 890M/880M/860M/840M)이며 메모리를 공유하는 방식은 동일합니다.

2단계: Linux에서 시스템이 지금 무엇을 보고하는지 확인합니다.

- VRAM과 메모리 사용량은 벤더 제공 도구인 `amd-smi`로 확인합니다.
  ```
  amd-smi static --vram
  amd-smi monitor --vram-usage
  amd-smi process
  ```
  - `amd-smi process`는 각 GPU 프로세스의 GTT(공유 메모리)와 VRAM 사용량을 나열합니다. [ROCm amd-smi 문서](https://rocm.docs.amd.com/projects/amdsmi/en/latest/how-to/amdsmi-cli-tool.html)
- ROCm이 장치를 인식하는지 확인: `rocminfo` (3장 참고).
- Strix Halo의 경우, ROCm RDNA3.5 최적화 페이지에서 메모리 분할 방식을 설명합니다.
  - 별도의 VRAM 풀이 없고, 메모리는 GART/GTT를 통해 매핑됩니다.
  - GTT는 PyTorch 같은 앱이나 다른 AI/연산 워크로드가 사용하는 풀입니다.
  - 기본적으로 GTT 한도는 전체 시스템 RAM의 약 50퍼센트입니다. [ROCm RDNA3.5 시스템 최적화](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

3단계: 대략적인 사이징 가이드입니다.

- 양자화(quantization)는 모델 가중치의 정밀도를 낮춰 모델 크기를 줄이며, llama.cpp의 quantize 문서는 이 과정에서 정확도가 일부 희생될 수 있고 이는 perplexity나 KL divergence로 측정된다고 설명합니다. [llama.cpp quantize README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/quantize/README.md)
- 대략적인 계산법(공식 표가 아님)입니다.
  - 8비트 가중치: 파라미터당 약 1바이트. 4비트: 약 0.5바이트, 여기에 컨텍스트(KV 캐시)를 위한 추가 용량이 필요합니다.
  - 7-8B 모델을 4비트로 돌리려면 대략 5-6GB의 여유 메모리가 필요하므로 8GB 이상 카드면 충분합니다.
  - 70B 모델을 4비트로 돌리려면 대략 40GB 이상이 필요하므로, 여러 GPU를 쓰거나 128GB Strix Halo 박스 같은 대용량 통합 메모리 머신이 필요합니다.
- Ollama는 사용 가능한 VRAM에 따라 기본 컨텍스트 길이를 정하며, 컨텍스트가 길어질수록 가중치 외에 더 많은 메모리가 필요합니다. [Ollama 컨텍스트 길이 문서](https://docs.ollama.com/context-length)
  - VRAM 24GiB 미만: 4k 컨텍스트.
  - 24-48GiB: 32k 컨텍스트.
  - 48GiB 이상: 256k 컨텍스트.

![VRAM 용량 구간별 Ollama 기본 컨텍스트 길이(4k, 32k, 256k) 막대 그래프](../images/p12_amd_context.png)

## 2. Windows 11 설정

### 1단계: AMD 그래픽 드라이버 설치

1. AMD 드라이버 및 지원 페이지에서 사용 중인 GPU에 맞는 AMD Software: Adrenalin Edition을 다운로드합니다. [AMD 드라이버 및 지원](https://www.amd.com/en/support/download/drivers.html)
2. 다운로드한 파일을 실행하고 Yes를 눌러 압축을 해제한 다음, 설치 프로그램이 호환성을 확인하게 두고 Accept & Express Install(또는 Custom Install)을 선택합니다. [AMD 설치 안내 (2/9/26 업데이트)](https://www.amd.com/en/resources/support-articles/faqs/RSX2-INSTALL.html)
   - Windows 11 버전 21H2 이상, Windows 10 64비트 버전 1809 이상에서 지원됩니다.
3. 메시지가 뜨면 재부팅합니다.

### 2단계: LM Studio

1. lmstudio.ai에서 LM Studio를 다운로드해 일반적인 방법으로 설치합니다. 12/17/26 기준 최신 버전: 0.4.31. [LM Studio 변경 이력](https://lmstudio.ai/changelog/lmstudio)
2. Windows 요구 사항: [LM Studio 시스템 요구 사항](https://lmstudio.ai/docs/app/system-requirements)
   - AVX2를 지원하는 x64 CPU(필수), 또는 ARM(Snapdragon X Elite).
   - 16GB 이상 RAM 권장, 최소 4GB 전용 VRAM 권장.
3. 엔진("런타임"): LM Studio는 Vulkan과 ROCm 두 가지 버전의 llama.cpp 엔진을 제공합니다.
   - Vulkan llama.cpp 엔진: 0.3.32 릴리스 노트(11/19/25)에서 소개됨. [LM Studio 0.3.32](https://lmstudio.ai/blog/lmstudio-v0.3.32)
   - ROCm 런타임: 0.4.27 (10/29/26)에서 ROCm 런타임 호환성을 위한 Radeon 8065S 감지 기능이 추가됨. [LM Studio 변경 이력](https://lmstudio.ai/changelog/lmstudio)
   - 0.4.29 (11/25/26)부터 Load 설정에서 모델별로 엔진과 버전을 직접 지정할 수 있습니다.
   - 런타임 관리는 앱 내 Ctrl+Shift+R 또는 CLI에서 `lms runtime ls`, `lms runtime get`, `lms runtime select`, `lms runtime remove`, `lms runtime update`로 할 수 있습니다. [LM Studio 런타임 CLI 문서](https://lmstudio.ai/docs/cli/runtime/runtime)
4. 모델을 로드할 때 GPU offload를 설정해 레이어를 GPU에 올립니다.

### 3단계: Windows에서 Ollama

1. 설치: PowerShell에서 `irm https://ollama.com/install.ps1 | iex`를 실행하거나, ollama.com에서 OllamaSetup.exe를 다운로드합니다. [Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
   - 12/18/26 기준 최신 안정 버전: v0.40.24 (12/17/26). [Ollama 릴리스](https://github.com/ollama/ollama/releases)
2. Windows에서 Ollama는 AMD ROCm v7 / HIP7을 지원하는 드라이버 스택이 필요하며, Windows용 ROCm 목록은 Linux용 목록보다 짧습니다. [Ollama GPU 문서](https://docs.ollama.com/gpu)
   - Radeon RX: 7900 XTX, 7900 XT, 7900 GRE, 7800 XT, 7700 XT, 7600 XT, 7600.
   - Radeon PRO: W7900, W7800, W7700, W7600, W7500.
   - RX 9000 시리즈와 Ryzen AI Max+ 395는 Linux ROCm 표에만 있습니다.
3. 같은 문서에 따르면 Windows와 Linux에서 추가 GPU 지원은 기본적으로 활성화된 Vulkan을 통해 이루어지며, 대부분의 Windows GPU 드라이버는 Vulkan을 포함합니다. Windows ROCm 목록에 없는 Radeon GPU는 이 경로를 사용합니다.

### 4단계: Lemonade Server (오픈소스)

1. Lemonade는 자신의 GPU와 NPU에서 채팅, 코딩, 음성, 이미지 모델을 돌리는 로컬 AI 서버입니다. [Lemonade GitHub README](https://github.com/lemonade-sdk/lemonade)
2. 12/17/26 기준 최신 안정 릴리스: v2026.51.5 (12/16/26). `candidate-*` 태그는 프리릴리스입니다. [Lemonade 릴리스](https://github.com/lemonade-sdk/lemonade/releases)
3. Windows에서는 [Lemonade MSI 설치 프로그램](https://github.com/lemonade-sdk/lemonade/releases/latest/download/lemonade.msi)으로 설치합니다. Linux, macOS, Docker, 소스 설치 방법도 문서화되어 있습니다.
4. llama.cpp 모델용 백엔드(Windows, Linux):
   - `vulkan`: x86_64 CPU, AMD 내장 GPU, AMD 디스크리트 GPU.
   - `rocm`: ROCm이 지원하는 AMD GPU.
   - `npu`: 지원되는 모델용 XDNA2 NPU.
5. `http://localhost:13305/v1`에서 OpenAI 호환 API를 제공하므로 어떤 OpenAI 클라이언트 라이브러리로도 연결할 수 있으며, Anthropic 호환, Ollama 호환 API도 제공합니다.

### 5단계: Windows에서 Ryzen AI Max+ - Variable Graphics Memory

- 출처: [AMD VGM / VRAM / AI 모델 크기 FAQ, 7/29/25](https://www.amd.com/en/blogs/2025/faqs-amd-variable-graphics-memory-vram-ai-model-sizes-quantization-mcp-more.html) (오래된 페이지지만 설정 자체는 그대로 유지되어 참고용으로 남겼습니다).
- Variable Graphics Memory(VGM)는 Ryzen AI 300 시리즈 이상에서 지원하는 BIOS 수준 기능으로, 시스템 RAM 일부를 전용 그래픽 메모리로 전환합니다.
- 설정 방법: 바탕화면에서 우클릭 후 AMD Software: Adrenalin Edition을 열고 Performance > Tuning으로 들어가 드롭다운에서 Variable Graphics Memory를 선택합니다. 재시작이 필요합니다.
- 같은 페이지의 예시입니다.
  - 128GB 시스템은 기본적으로 512MB 전용 그래픽 메모리로 설정됩니다.
  - VGM을 96GB로 설정하면 iGPU가 최대 112GB의 그래픽 메모리에 접근할 수 있습니다.
- 페이지의 권장 설정: 일반 사용자는 Default, 게이머는 Medium, 파워유저는 High, AI 애호가는 Custom(75%).
- VGM으로 할당된 메모리는 더 이상 시스템 RAM으로 CPU가 쓸 수 없습니다.

## 3. Linux (Ubuntu 24.04): ROCm 설치

12/17/26 기준 현재 ROCm 버전은 10.2.0이며, 11/18/26에 출시되었습니다. [ROCm 릴리스 이력](https://rocm.docs.amd.com/en/latest/release/versions.html)

시작하기 전에(Radeon 디스크리트 GPU): 설치 가이드의 안내대로 BIOS에서 "Above 4G Decoding"을 활성화합니다. ROCm 7.2.4 이하 버전이 설치되어 있다면 먼저 제거하세요. [ROCm 설치 가이드](https://rocm.docs.amd.com/en/latest/install/rocm.html)

옵션 A, 빠른 시작: 안내형 대화식 설치 프로그램.
```
curl -fsSLO https://stable.repo.amd.com/rocm/core/linux-installers/rocm-installer-10.2.0-6.run && bash rocm-installer-10.2.0-6.run
```

옵션 B, amdgpu-install (Radeon과 Ryzen 전용). 1단계: 패키지 저장소를 등록합니다.
```
sudo apt update
wget https://repo.radeon.com/amdgpu-install/31.70.1/ubuntu/noble/amdgpu-install_31.70.1.317001-1_all.deb
sudo apt install ./amdgpu-install_31.70.1.317001-1_all.deb
```

2단계: ROCm을 설치합니다.
- Radeon 디스크리트 GPU (ROCm, graphics, amdgpu 드라이버 패키지를 함께 설치):
  ```
  sudo amdgpu-install --usecase=rocm,graphics --gfxversion=auto
  ```
- Ryzen APU, Strix Halo 포함 (Ubuntu에 포함된 인박스(inbox) 커널 드라이버를 사용하므로 AMD GPU 드라이버는 건너뜁니다):
  ```
  sudo amdgpu-install --usecase=rocm --gfxversion=auto --no-dkms
  ```
- 설치 후 재부팅합니다.

3단계(Ryzen APU 전용): 커널.
- 설치 가이드에 따르면 Ryzen APU(gfx1150, gfx1151, gfx1152, gfx1153, gfx1103)는 Ubuntu 24.04에서 OEM 커널 6.14 이상이 필요합니다.
  ```
  sudo apt update && sudo apt install linux-oem-24.04d
  ```
  설치 후 재부팅합니다.
- 호환성 매트릭스에는 Radeon GPU와 Ryzen APU 모두 HWE 7.0 커널을 쓰는 Ubuntu 24.04.5가 올라 있습니다. `uname -r`로 현재 버전을 확인하세요.

4단계: root 권한 없이 GPU에 접근할 수 있게 합니다.
```
sudo usermod -a -G render,video $LOGNAME
```
적용하려면 재부팅하세요. [ROCm 설치 가이드](https://rocm.docs.amd.com/en/latest/install/rocm.html)

5단계: 설치를 확인합니다.
```
rocminfo
amd-smi version
```
- `rocminfo`는 ROCm이 감지한 AMD GPU 목록을 보여줍니다.
- `amd-smi version`은 AMD SMI 도구가 설치되었는지 확인합니다. [ROCm 설치 가이드](https://rocm.docs.amd.com/en/latest/install/rocm.html)

### 지원되는 gfx 타겟

12/17/26 기준 공식 ROCm 호환성 매트릭스에 따른 예시입니다(전체 목록 아님). [ROCm 호환성 매트릭스](https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html)

| 하드웨어 | gfx 타겟 |
|---|---|
| RX 7900 XTX / XT / GRE, PRO W7900/W7800 (RDNA3) | gfx1100 |
| RX 7800 XT / 7700 XT / 7700, PRO W7700 | gfx1101 |
| RX 7600 | gfx1102 |
| RX 9070 / 9070 XT / 9070 GRE, AI PRO R9700 (RDNA4) | gfx1201 |
| RX 9060 XT / 9060 / 9050 (RDNA4) | gfx1200 |
| Ryzen AI Max+ 395 / PRO 395, Ryzen AI Max 390/385, Max PRO 385/380 (Strix Halo, RDNA 3.5) | gfx1151 |
| Ryzen AI 9 HX 370/375, Ryzen AI 9 365 (Radeon 890M/880M) | gfx1150 |
| Instinct MI300X/MI300A/MI325X | gfx942 |

매트릭스가 지원하는 Ubuntu 버전입니다.
- Radeon GPU: 26.04.1, 24.04.5 (HWE 7.0 커널), 22.04.5 (HWE 6.8 커널).
- Ryzen APU: 26.04.1, 24.04.5 (HWE 7.0 커널), 인박스 커널 드라이버 사용.

### HSA_OVERRIDE_GFX_VERSION

- 12/17/26 기준 ROCm 환경 변수 레퍼런스에는 올라 있지 않습니다. [ROCm 환경 변수 레퍼런스](https://rocm.docs.amd.com/en/latest/reference/environment-variables/index.html)
- 다운스트림 프로젝트들은 ROCm이 공식 지원하지 않는 GPU에 대해 비슷한 지원 타겟을 지정하는 우회 방법으로 이를 문서화하고 있습니다.
  - llama.cpp 빌드 문서: "GPU가 공식적으로 지원되지 않는다면 환경 변수 `HSA_OVERRIDE_GFX_VERSION`을 비슷한 GPU 값으로 설정할 수 있습니다. 예를 들어 RDNA2는 10.3.0, ... RDNA3는 11.0.0입니다." Windows에서는 지원되지 않는다고도 명시합니다. [llama.cpp 빌드 문서](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)
  - Ollama의 GPU 문서(Linux): 예를 들어 `HSA_OVERRIDE_GFX_VERSION="10.3.0"`. gfx 버전이 다른 여러 GPU가 있다면 `HSA_OVERRIDE_GFX_VERSION_0=10.3.0`, `HSA_OVERRIDE_GFX_VERSION_1=11.0.0`처럼 설정합니다. [Ollama GPU 문서](https://docs.ollama.com/gpu)
- 사용 중인 카드가 정확히 매트릭스에 없을 때만 사용하세요. 지원되는 카드라면 필요 없습니다.

## 4. Linux에서 엔진 사용하기

```mermaid
flowchart TD
    A["내 GPU가 ROCm 호환성 매트릭스에 있나요? (3장)"] -->|"Yes"| B["ROCm 사용: Ollama, llama.cpp HIP 빌드, 또는 vLLM ROCm"]
    A -->|"No"| C["대신 Vulkan 사용: llama.cpp Vulkan 빌드, 또는 Vulkan이 기본 활성화된 Ollama"]
    B -->|"느리거나 불안정함"| C
    C -->|"지원되는 카드와 비슷한 카드"| D["HSA_OVERRIDE_GFX_VERSION 시도 (3장), Windows에서는 지원 안 함"]
```

### Ollama (ROCm)

1. 설치:
   ```
   curl -fsSL https://ollama.com/install.sh | sh
   ```
   [Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
2. Ollama 문서에 따르면 Linux에서는 AMD ROCm v7 드라이버가 필요하며, `amdgpu-install` 도구(3장 참고)로 설치하거나 업그레이드합니다. [Ollama GPU 문서](https://docs.ollama.com/gpu)
3. Linux용 ROCm 목록이 Windows용보다 더 깁니다.
   - Radeon RX 9000 시리즈(9070 XT ~ 9060), RX 7000 시리즈, RX 6000 일부 카드.
   - Radeon AI PRO R9700과 R9600D.
   - Ryzen AI Max+ 395, Max 390, Max 385, 그리고 Ryzen AI 9 HX 475/470/375/370, AI 9 465/365.
   - Instinct MI100 ~ MI350X.
4. 그 외 AMD GPU는 기본적으로 활성화된 Vulkan 백엔드를 쓸 수 있습니다. Linux에서는 먼저 Vulkan 드라이버 패키지 설치가 필요할 수 있습니다. 문제가 생기면 `OLLAMA_VULKAN=0`으로 Vulkan GPU를 끌 수 있습니다.

### llama.cpp: 소스 받기

```
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
```

### llama.cpp (HIP / ROCm 빌드)

```
HIPCXX="$(hipconfig -l)/clang" HIP_PATH="$(hipconfig -R)" \
  cmake -S . -B build -DGGML_HIP=ON -DGPU_TARGETS=gfx1100 -DCMAKE_BUILD_TYPE=Release \
  && cmake --build build --config Release -- -j 16
```
- `GPU_TARGETS`는 선택 사항이며, 지정하지 않으면 현재 시스템의 모든 GPU를 대상으로 빌드됩니다.
- `gfx1100`을 3장의 표에서 확인한 자신의 카드 타겟으로 바꾸세요(예: Strix Halo는 `gfx1151`). [llama.cpp 빌드 문서](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### llama.cpp (Vulkan 빌드)

```
sudo apt-get install libvulkan-dev python3
cmake -B build -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build
```
테스트:
```
./build/bin/llama-cli -m "PATH_TO_MODEL" -p "Hi you how are you" -ngl 99
```
- `-ngl 99`는 대부분의 모델에서 모든 레이어를 GPU로 옮겨줍니다.
- Vulkan 빌드는 Shaderc를 소스에서 컴파일하므로 CMake 3.22.1 이상과 Python 3가 필요합니다. [llama.cpp 빌드 문서](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### 미리 빌드된 llama.cpp 바이너리

- 12/17/26 기준 최신 안정 릴리스: v1.2.0 (12/16/26). 릴리스 노트는 바이너리로 나이틀리 빌드 b13368을 가리킵니다. [llama.cpp 릴리스](https://github.com/ggml-org/llama.cpp/releases)
- `bNNNNN` 태그(12/17/26 기준 b13435)는 하루에도 여러 번 빌드되는 롤링 프리릴리스입니다.
- 각 빌드는 Linux와 Windows용 AMD 바이너리를 제공합니다. 예를 들어 b13368:
  - `llama-b13368-bin-ubuntu-rocm-10.0-x64.tar.gz`
  - `llama-b13368-bin-ubuntu-vulkan-x64.tar.gz`
  - `llama-b13368-bin-win-rocm-10.0-x64.zip`
  - `llama-b13368-bin-win-vulkan-x64.zip`

### llama-server 플래그

`llama-server`의 주요 플래그입니다. [llama.cpp server 문서](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)

| 플래그 | 역할 |
|---|---|
| `-ngl`, `--gpu-layers` | VRAM에 올릴 최대 레이어 수: 숫자, `auto`, `all` (기본값 `auto`) |
| `-c`, `--ctx-size` | 프롬프트 컨텍스트 크기 (기본값 0 = 모델에서 가져옴) |
| `-fa`, `--flash-attn [on\|off\|auto]` | Flash Attention 사용 여부, 기본값 `auto` |
| `--jinja` / `--no-jinja` | jinja 채팅 템플릿 엔진, 기본적으로 활성화 |
| `-hf`, `--hf-repo <user>/<model>[:quant]` | Hugging Face 저장소에서 다운로드해 실행, 예: `-hf ggml-org/GLM-4.7-Flash-GGUF:Q4_K_M` |

### Ubuntu 24.04에서 Lemonade Server

```
sudo add-apt-repository ppa:lemonade-team/stable
sudo apt install lemonade-server
```
- snap 버전도 제공됩니다: `sudo snap install lemonade-server`.
- 웹 UI는 `http://localhost:13305`에서 열립니다. [Lemonade Ubuntu 설치](https://github.com/lemonade-sdk/lemonade/blob/main/docs/guide/install/ubuntu.md)

### ROCm에서 vLLM

1. 지원되는 GPU를 문서에서 그대로 인용하면 다음과 같습니다. "MI200s (gfx90a), MI300 (gfx942), MI350 (gfx950), Radeon RX 7900 series (gfx1100/1101), Radeon RX 9000 series (gfx1200/1201), Ryzen AI MAX / AI 300 Series (gfx1151/1150)". [vLLM ROCm 설치 문서](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)
   - ROCm 6.3 이상. MI350은 ROCm 7.0+ 필요. Ryzen AI MAX / AI 300은 ROCm 7.0.2+ 필요.
2. 공식 Docker 이미지: Docker Hub의 `vllm/vllm-openai-rocm`.
   - `:latest`는 ROCm 10.1 기반 안정 릴리스이고, `:nightly`는 프리뷰 빌드입니다.
   - `latest-rocm72` / `nightly-rocm72`는 더 이상 업데이트되지 않는 ROCm 7.2 기반 이전 빌드입니다.
   - 기존 `rocm/vllm`, `rocm/vllm-dev` 이미지는 폐기 예정(deprecated)이며 이 이미지로 대체됩니다.
   - ROCm 10.1 이미지를 받으려면 Docker 23 이상이 필요합니다.
3. 실행 예시:
   ```
   docker run --rm \
     --group-add=video \
     --cap-add=SYS_PTRACE \
     --security-opt seccomp=unconfined \
     --device /dev/kfd \
     --device /dev/dri \
     -v ~/.cache/huggingface:/root/.cache/huggingface \
     --env "HF_TOKEN=$HF_TOKEN" \
     -p 8000:8000 \
     --ipc=host \
     vllm/vllm-openai-rocm:latest \
     --model Qwen/Qwen3-0.6B
   ```
   [vLLM ROCm 설치 문서](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)

## 5. Ryzen AI Max+ (Strix Halo, gfx1151) 세부사항

목표: 128GB 통합 메모리 시스템 대부분을 GPU가 사용하도록 해서 대형 로컬 모델을 돌리는 것입니다. 1, 2단계 출처: [ROCm RDNA3.5 시스템 최적화](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

```mermaid
flowchart TD
    A["1단계: BIOS에서 고정 VRAM 예약량을 작게 유지 (예: 0.5GB)"] --> B["2단계: amd-ttm --set으로 Linux TTM/GTT 한도를 높임"]
    B --> C["3단계: -DGPU_TARGETS=gfx1151로 llama.cpp 빌드, 또는 Vulkan 빌드 사용"]
    C --> D["4단계: Ollama가 gfx1151을 자동 인식, 2단계 설정도 함께 적용"]
```

1단계: BIOS/UEFI에서 고정 VRAM 예약량을 작게 유지합니다.
- ROCm 문서는 BIOS에서 전용 VRAM 예약량을 작게(예: 0.5GB) 설정하고, 대신 공유(TTM/GTT) 한도를 크게(2단계) 가져가라고 권장합니다.
- 펌웨어 메뉴마다 이 설정의 이름이 다릅니다. VRAM, Carve-out, GART, Dedicated GPU memory, Firmware-reserved GPU memory 등으로 불립니다.
- 이유: 메모리가 물리적으로 공유되므로, 펌웨어 예약은 대부분의 워크로드에 큰 이득이 없으면서 시스템 메모리만 영구적으로 줄입니다.

2단계: Linux에서 공유 GPU 메모리(TTM 페이지) 한도를 올립니다.
- 이 한도는 `/sys/module/ttm/parameters/pages_limit`에 있는 커널 TTM 페이지 한도이며, 단위는 GB가 아니라 페이지입니다.
- 벤더 제공 도구 `amd-ttm`은 이를 GB 단위로 설정할 수 있게 해줍니다.
  ```
  sudo apt install pipx
  pipx ensurepath
  pipx install amd-debug-tools
  amd-ttm              # 현재 한도 표시
  amd-ttm --set 100    # 예: 100GB
  ```
  - `/etc/modprobe.d/ttm.conf`에 설정을 기록하며, 적용하려면 재부팅이 필요합니다. `amd-ttm --clear`로 제거할 수 있습니다.
- 예전 방식인 `amdgpu.gttsize` 모듈 파라미터는 Linux 커널 문서에서 "앞으로 제거될 예정인 폐기 예정(deprecated) 기능"으로 표시되어 있으니, 대신 TTM 한도를 사용하세요. [Linux 커널 amdgpu 모듈 파라미터](https://docs.kernel.org/gpu/amdgpu/module-parameters.html)

3단계: Strix Halo에서 llama.cpp.
- `-DGPU_TARGETS=gfx1151`(4장)로 HIP 백엔드를 빌드하거나, Vulkan 빌드를 사용합니다.
- llama.cpp의 HIP 문서에 따르면, Linux에서 `GGML_CUDA_ENABLE_UNIFIED_MEMORY=1`을 설정하면 CPU와 내장 GPU가 메인 메모리를 공유할 수 있게 됩니다. 디스크리트 GPU에서는 성능이 떨어지지만 내장 GPU에서는 이 덕분에 작업이 가능해집니다. [llama.cpp 빌드 문서](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

4단계: Strix Halo에서 Ollama.
- Ollama의 Linux ROCm 표에는 Ryzen AI Max+ 395, Max 390, Max 385가 올라 있고, LLVM 타겟 표는 Ryzen AI Max+ 395를 gfx1151에 매핑합니다. [Ollama GPU 문서](https://docs.ollama.com/gpu)
- 이 문서에는 Strix Halo용 메모리 튜닝(GTT/TTM 사이징) 내용이 없으므로, Ollama와 함께 2단계 설정을 적용하세요.

## 6. 중요한 설정과 문제 해결

- CPU로 폴백되거나 "GPU를 찾을 수 없음"이 뜨는 경우:
  - 카드가 호환성 매트릭스(3장)나 해당 엔진 자체 목록(Ollama의 Windows 목록은 Linux 목록보다 짧음, 2장과 4장)에 있는지 확인하세요.
  - 사용자 계정이 `render`, `video` 그룹에 속해 있고(3장 4단계), 그 이후 재부팅했는지 확인하세요.
  - ROCm이 장치를 인식하는지 확인: `rocminfo`에 GPU가 보여야 합니다.
- 로드나 생성 중 메모리 부족(OOM)이 발생하는 경우:
  - `-ngl`을 낮춰서(GPU에 올리는 레이어 수를 줄여서) 또는 `-c`로 컨텍스트 크기를 줄여 보세요.
  - 1장의 사이징 가이드를 참고해 더 작은 양자화(예: Q8에서 Q4로)를 사용하세요.
  - Strix Halo라면, 모델이 통합 메모리에 들어갈 크기인데 GPU가 보는 풀이 너무 작다면 TTM/GTT 한도(5장 2단계)를 올려 보세요.
- ROCm 기반 도구에서 "지원되지 않는 GPU" 오류가 뜨는 경우:
  - 카드가 매트릭스에는 없지만 지원되는 카드와 비슷하다면 `HSA_OVERRIDE_GFX_VERSION`(3장)을 고려하세요. 이는 다운스트림의 우회 방법으로 ROCm 환경 변수 레퍼런스에는 없으며, llama.cpp 문서는 Windows에서 지원되지 않는다고 명시합니다.
  - 그렇지 않다면 Vulkan 백엔드를 사용하세요. llama.cpp는 Vulkan 빌드를 제공하고, Ollama도 Vulkan을 추가 AMD GPU 경로로 문서화하고 있습니다.
- Vulkan과 ROCm 중 어느 쪽이 나은가:
  - 이 가이드를 작성하며 확인한 문서들 중 어느 쪽이 항상 더 빠르다고 명시한 것은 없습니다.
  - llama.cpp, LM Studio, Ollama, Lemonade Server 모두 두 가지를 다 제공하므로, 사용 중인 카드에서 한쪽이 느리거나 불안정하다면 다른 쪽을 시도해 보세요.

## 7. 어떤 하드웨어를 사야 할까요?

12/18/26 기준으로 확인했습니다. 가격은 매주 바뀌고(2026년 메모리 품귀로 128GB 시스템 대부분이 50~100% 올랐습니다), 구매 전에 가격을 다시 확인하세요.

- **AMD Ryzen AI Max+ 395 ("Strix Halo") 미니 PC**
  - Zen 5 코어 16개, Radeon 8060S 내장 GPU(코어 40개), 50 TOPS NPU, 최대 128GB LPDDR5X-8000, 사양상 256GB/s(실측 약 215GB/s) ([DataHardware, AMD AI Max 395 explained](https://datahardware.ai/blog/amd-ai-max-395-explained)).
  - 128GB 모델(2026년 말, 출시가 $1,499~$1,999): [Framework Desktop](https://frame.work/desktop) $3,449, [GMKtec EVO-X2](https://www.gmktec.com/) $3,499.99, Minisforum MS-S1 Max $3,799, HP Z2 Mini G1a(비즈니스용, ECC)도 판매 중 ([compute-market, Strix Halo mini PC local AI 2026](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)).
  - 후속 모델: Ryzen AI Max+ PRO 495("Gorgon Halo")는 메모리를 192GB로 늘렸으며, 주로 용량 업그레이드입니다. GMKtec EVO-X5 192GB는 $7,099로 책정되어 있습니다.
  - 성능: gpt-oss-120b 약 31~34 tok/s, Qwen3-30B-A3B 72~75 tok/s, 밀집(dense) 70B 약 5 tok/s ([compute-market](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)).
  - 추천 대상: CUDA가 필요 없고 128GB 통합 메모리를 가진 x86 Linux/Windows 박스를 원한다면 구매하세요. 128GB Mac Studio M5 Max는 약 $1,600 더 비싸지만 대역폭이 2.4배입니다([Mac](13-local-mac.md) 참고).
- **AMD Strix Halo 노트북 (Windows 또는 Linux, 최대 128~192GB)**
  - **HP ZBook Ultra G1a 14"** (Ryzen AI Max+ PRO 395, 최대 128GB, BIOS에서 최대 112GB를 GPU에 할당): Phoronix의 12/3/26 Linux 재테스트는 "놀라울 만큼 잘 숙성되었다(aged incredibly well)"고 평가했고, 웹캠도 이제는 바로 작동합니다 ([Phoronix](https://www.phoronix.com/review/hp-zbook-ultra-g1a-2026); [Wccftech 리뷰](https://wccftech.com/review/hp-zbook-ultra-g1a-ryzen-ai-max-395-laptop-review-top-strix-halo-vs-top-panther-lake/)). 가격 변동이 큽니다: 플래그십 정가 $18,706, 사이버 위크 $5,898.
  - **HP ZBook Ultra G3a 16"** (Ryzen AI Max+ PRO 495, 최대 192GB, 100W 지속, 최대 160GB를 GPU에 할당): 출시가는 $7,999(128GB/1TB)부터 $16,611(192GB/2TB)까지였고, HP는 그 뒤 192GB/1TB 모델을 $6,379에 판매하기도 했습니다 ([TechRadar 딜](https://www.techradar.com/pro/i-have-just-spotted-the-first-gorgon-halo-laptop-deal-and-hps-zbook-ultra-g3a-with-192gb-of-memory-is-under-half-price-at-usd6-379); [TechRadar 출시 기사](https://www.techradar.com/pro/hp-debuts-usd7-449-ryzen-ai-max-pro-495-laptop-zbook-ultra-g3a-has-192gb-ram-512gb-ssd-and-can-handle-up-to-300b-parameters)). 아직 프리뷰만 나왔고 정식 리뷰는 없으며, 14" G3a는 2027년 2월 HP.com 출시가 12/9/26에 발표되었습니다 ([Ubergizmo](https://www.ubergizmo.com/2026/12/hp-ai-workstations-zbook-ultra-g3a-14-z2-mini-g3a/)).
  - **ASUS ROG Flow Z13** (13.4인치 태블릿형, 최대 128GB): 128GB 모델이 약 $2,700~$3,300이며, Windows에서 최대 96GB를 GPU에 할당할 수 있습니다 ([ASUS ROG 가이드](https://rog.asus.com/articles/guides/how-to-adjust-the-rog-flow-z13s-vram-allocation/)).
  - 성능(Ryzen AI Max+ 395 기준): gpt-oss-120b 약 30~40 tok/s, Qwen3-30B-A3B 약 72~75 tok/s, 밀집 70B 약 5~7 tok/s ([Framework 커뮤니티](https://community.frame.work/t/amd-strix-halo-ryzen-ai-max-395-gpu-llm-performance-tests/72521), [HotHardware](https://hothardware.com/reviews/hp-zbook-ultra-g1a-128gb-review)). llama.cpp + Vulkan이 손쉬운 기본값이고(LM Studio도 이를 사용), ROCm은 긴 프롬프트에서 더 빠릅니다.
  - 장점: x86, Linux 친화적, 노트북 중 최대 메모리(G3a 192GB). 단점: MacBook Pro M5 Max 대역폭의 약 40% 수준이며, 지속 부하 시 팬 소음이 큽니다.
- **비즈니스/Ubuntu 노트북**: 일상용 AMD 비즈니스 노트북은 소음, 휴대성, Ubuntu 지원을 기준으로 고르는 제품이지 대형 로컬 모델 구동용이 아니므로, 로컬 LLM은 위의 워크스테이션이나 미니 PC/노트북에 맡기고 이 제품군에서는 돌리지 마세요.
  - [Lenovo ThinkPad T14s Gen 7 AMD](https://www.lenovo.com/): 동급에서 가장 가벼움(1.19kg), 측정상 가장 조용하며, Notebookcheck 테스트에서 Wi-Fi 배터리 약 17.5시간.
  - [HP ZBook Ultra G1a 14"](https://www.hp.com/): 완전한 Zen 5 코어 16개와 40-CU GPU를 1.57~1.60kg에 담았고 Ubuntu 인증을 받았습니다. Wi-Fi 배터리 약 10.5시간이며 지속 부하 시 소음이 큽니다. 후속 모델 ZBook Ultra G3a 14"는 2027년 2월 HP.com에 출시됩니다.
  - [Lenovo ThinkPad P14s Gen 7 AMD](https://www.lenovo.com/), Ryzen AI 9 HX PRO 470 탑재: 듀얼 팬, 75Wh 배터리, Lenovo가 Ubuntu와 RHEL을 공식 지원 목록에 올림.
  - [HP EliteBook X G2a](https://www.hp.com/): 최대 Ryzen AI 9 HX PRO 470 탑재 모델 중 가장 가벼움(약 1.11kg). 부하 시 소음이 크고 아직 Ubuntu 인증은 확인되지 않았습니다.
  - 현재 세대만 다룹니다: AMD Ryzen AI PRO 400("Gorgon Point")와 Ryzen AI Max PRO. 이전 세대 모델은 이 목록에서 제외했습니다.

## 📚 출처

이 섹션이 인용한 모든 공개 페이지이며, 하나하나 열어서 확인했습니다.

1. <https://lmstudio.ai/app-terms>
2. <https://www.amd.com/en/products/graphics/desktops/radeon/7000-series/amd-radeon-rx-7900xtx.html>
3. <https://www.amd.com/en/products/graphics/desktops/radeon/9000-series/amd-radeon-rx-9070.html>
4. <https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html>
5. <https://rocm.docs.amd.com/projects/amdsmi/en/latest/how-to/amdsmi-cli-tool.html>
6. <https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html>
7. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/quantize/README.md>
8. <https://docs.ollama.com/context-length>
9. <https://www.amd.com/en/support/download/drivers.html>
10. <https://www.amd.com/en/resources/support-articles/faqs/RSX2-INSTALL.html>
11. <https://lmstudio.ai/changelog/lmstudio>
12. <https://lmstudio.ai/docs/app/system-requirements>
13. <https://lmstudio.ai/blog/lmstudio-v0.3.32>
14. <https://lmstudio.ai/docs/cli/runtime/runtime>
15. <https://raw.githubusercontent.com/ollama/ollama/main/README.md>
16. <https://github.com/ollama/ollama/releases>
17. <https://docs.ollama.com/gpu>
18. <https://github.com/lemonade-sdk/lemonade>
19. <https://github.com/lemonade-sdk/lemonade/releases>
20. <https://github.com/lemonade-sdk/lemonade/releases/latest/download/lemonade.msi>
21. <https://www.amd.com/en/blogs/2025/faqs-amd-variable-graphics-memory-vram-ai-model-sizes-quantization-mcp-more.html>
22. <https://rocm.docs.amd.com/en/latest/release/versions.html>
23. <https://rocm.docs.amd.com/en/latest/install/rocm.html>
24. <https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html>
25. <https://rocm.docs.amd.com/en/latest/reference/environment-variables/index.html>
26. <https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md>
27. <https://github.com/ggml-org/llama.cpp/releases>
28. <https://github.com/ggml-org/llama.cpp/tree/master/tools/server>
29. <https://github.com/lemonade-sdk/lemonade/blob/main/docs/guide/install/ubuntu.md>
30. <https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm>
31. <https://docs.kernel.org/gpu/amdgpu/module-parameters.html>
32. <https://datahardware.ai/blog/amd-ai-max-395-explained>
33. <https://frame.work/desktop>
34. <https://www.gmktec.com/>
35. <https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026>
36. <https://www.phoronix.com/review/hp-zbook-ultra-g1a-2026>
37. <https://wccftech.com/review/hp-zbook-ultra-g1a-ryzen-ai-max-395-laptop-review-top-strix-halo-vs-top-panther-lake/>
38. <https://www.techradar.com/pro/i-have-just-spotted-the-first-gorgon-halo-laptop-deal-and-hps-zbook-ultra-g3a-with-192gb-of-memory-is-under-half-price-at-usd6-379>
39. <https://www.techradar.com/pro/hp-debuts-usd7-449-ryzen-ai-max-pro-495-laptop-zbook-ultra-g3a-has-192gb-ram-512gb-ssd-and-can-handle-up-to-300b-parameters>
40. <https://www.ubergizmo.com/2026/12/hp-ai-workstations-zbook-ultra-g3a-14-z2-mini-g3a/>
41. <https://rog.asus.com/articles/guides/how-to-adjust-the-rog-flow-z13s-vram-allocation/>
42. <https://community.frame.work/t/amd-strix-halo-ryzen-ai-max-395-gpu-llm-performance-tests/72521>
43. <https://hothardware.com/reviews/hp-zbook-ultra-g1a-128gb-review>
44. <https://www.lenovo.com/>
45. <https://www.hp.com/>

---

[🏠 홈](../README.md) · [◀ NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](11-local-nvidia.md) · [Mac(Apple silicon)에서 모델 실행하기 ▶](13-local-mac.md)

<sub>최종 업데이트 12/18/26. 공개된 출처만 사용했습니다.</sub>

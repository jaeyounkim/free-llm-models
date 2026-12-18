[🏠 Home](../README.md) · [◀ Run models on AMD (Radeon, Ryzen AI)](12-local-amd.md) · [Use your local model from your tools ▶](14-local-tools.md)

# 🍎 Mac(Apple 실리콘)에서 모델 실행하기

클라우드 계정도, 토큰당 요금도 없이 내 Mac에서 오픈 웨이트(open weights) 언어 모델을 돌려보는 초보자용 가이드입니다. 하드웨어 확인, 엔진 설치, 메모리 제한 설정, 서버를 비공개로 유지하는 방법까지 다룹니다.

> 🧭 [내 컴퓨터에서 모델 실행하기](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구에 연결하기](14-local-tools.md) · [Qwen4 속도: AMD vs NVIDIA 미니 PC](15-qwen4-on-pcs.md)

12/17/26 확인. 버전과 가격은 빠르게 바뀌니 숫자를 믿기 전에 링크된 출처를 다시 확인하세요.

> 📑 **이 페이지에서:** [1. 칩, 메모리, macOS 버전 확인하기](#1-칩-메모리-macos-버전-확인하기) · [2. Homebrew 설치하기](#2-homebrew-설치하기) · [3. 엔진 선택하기](#3-엔진-선택하기) · [4. 엔진 전반에 적용되는 설정](#4-엔진-전반에-적용되는-설정) · [5. OpenAI 호환 엔드포인트를 127.0.0.1로만 서빙하기](#5-openai-호환-엔드포인트를-127001로만-서빙하기) · [6. 문제 해결](#6-문제-해결) · [7. 선더볼트 5(Thunderbolt 5): 여러 Mac에서 모델 하나 실행하기](#7-선더볼트-5thunderbolt-5-여러-mac에서-모델-하나-실행하기) · [8. Mac에서 Qwen4-35B-A3B](#8-mac에서-qwen4-35b-a3b) · [9. 어떤 Mac을 사야 할까요?](#9-어떤-mac을-사야-할까요)

## 1. 칩, 메모리, macOS 버전 확인하기

Apple 메뉴 > 시스템 설정 > 일반 > 정보에서 칩, 메모리, macOS 버전을 확인할 수 있습니다 ([Apple 지원, Mac 정보 설정 보기](https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac)).

또는 터미널에 아래 명령을 붙여 넣어도 됩니다 ([sysctl](https://ss64.com/mac/sysctl.html), [sw_vers](https://ss64.com/mac/sw_vers.html) 참조):

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                        # free disk (Avail column)
```

### 통합 메모리(unified memory) 기준 사이징 가이드 (커뮤니티)

![아래 사이징 표를 바탕으로 모델별로 필요한 통합 메모리, 타이트 기준과 여유 기준](../images/p13_sizing.png)

Apple 실리콘 Mac은 CPU와 GPU가 공유하는 통합 메모리를 사용하므로, 전체 RAM이 실질적으로 모델 크기의 상한선이 됩니다. macOS의 압축과 스왑 덕분에 아슬아슬한 모델이 켜지긴 하지만, 이것이 충분한 메모리를 대신해주지는 않습니다 ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). 한 커뮤니티 사이징 가이드(Apple이나 엔진 제작사의 공식 자료가 아님)는 일반적인 등급을 다음과 같이 제시합니다 ([AI on Mac, 통합 메모리는 얼마나 필요한가](https://ai-on-mac.com/articles/unified-memory-mac-en/), 최종 검토 11/3/26):

| 통합 메모리 | 실행 가능한 범위 (커뮤니티) |
|---|---|
| 16GB | 7B-8B 모델을 Q4/Q5로, 짧거나 보통 길이의 컨텍스트 |
| 24-32GB | Q4로 12B-32B: 가장 무난한 시작 등급 |
| 48-64GB | 32B 워크로드 다수; 64GB에서 70B Q4는 모델별 확인 필요 |
| 96-128GB+ | 더 높은 정밀도의 70B, Q4로 100B-120B, 긴 컨텍스트 |

같은 글은 특정 모델에 대한 (실측이 아닌 계산상의) 계획용 추정치도 제시합니다 ([같은 출처](https://ai-on-mac.com/articles/unified-memory-mac-en/)):

- "타이트(Tight)"는 8K 컨텍스트에, macOS와 기타 앱을 위해 약 5GB를 남겨둔 경우입니다.
- "여유(Comfortable)"는 32K 컨텍스트에, 앱용으로 8GB를 예비해 두고 메모리 사용률을 최대 85%로 유지한 경우입니다.

| 모델 (Q4 가중치) | 타이트 / 여유 기준 |
|---|---|
| Qwen 3.5 9B (5.1GB) | 16GB / 24GB |
| Gemma 4 12B (6.8GB) | 16GB / 24GB |
| gpt-oss 20B MoE (11.9GB) | 24GB / 32GB |
| Qwen 3.8 27B (15.4GB) | 24GB / 36GB |
| Gemma 4 31B (17.5GB) | 32GB / 48GB |
| Qwen 3.6 35B-A3B MoE (19.9GB) | 32GB / 48GB |
| Llama 3.1 70B (39.9GB) | 64GB / 96GB |

경험칙 (커뮤니티, 같은 출처의 정의 기준):

- 컨텍스트 길이에 맞춰 양자화된 파일 크기에 KV 캐시 분량을 더해 예산을 잡으세요.
- 그다음 macOS와 다른 앱을 위해 약 5GB(타이트) ~ 8GB(여유)를 남겨두세요.

## 2. Homebrew 설치하기

아래 엔진들은 대부분 Homebrew로 설치합니다. `brew --version`이 이미 동작한다면 이 단계는 건너뛰세요.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- [Homebrew 홈페이지](https://brew.sh)에서 그대로 복사해 터미널에 붙여 넣으세요 (Cmd+Space, `Terminal` 입력, Return).
- Mac 비밀번호를 묻고, Apple의 Command Line Tools를 함께 설치할 수 있습니다 ([install.sh](https://github.com/Homebrew/install/blob/HEAD/install.sh)).
- 설치가 끝나면 "Next steps"가 출력됩니다. 거기 나온 줄을 실행하세요. zsh에서는 보통 이런 모습입니다:

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

다른 것을 설치하거나 문제를 해결하기 전에 Homebrew를 최신 상태로 유지하세요:

```bash
brew update && brew upgrade
```

## 3. 엔진 선택하기

12/17/26 기준 현재 안정 버전:

| 엔진 | 최신 버전 |
|---|---|
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24 (12/17/26) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31 (12/9/26) |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0 (12/16/26); 매일 나오는 `b*` 빌드는 프리릴리스 |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | v0.32.2 (10/15/26, 이후 신규 릴리스 없음) |
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2 (12/14/26) |
| [oMLX](https://github.com/jundot/omlx/releases) | v0.8.6rc2 (12/13/26, 릴리스 후보); 릴리스 후보가 아닌 최신 태그는 v0.8.5 |

어느 쪽을 고를지 모르겠다면, 이 절 끝의 [어떤 엔진이 가장 빠른가요?](#어떤-엔진이-가장-빠른가요)를 보세요.

### Ollama

가장 시작하기 쉬운 선택지입니다: 바이너리 하나, 모델 라이브러리, OpenAI 호환 서버를 제공합니다 ([OpenAI 호환성 문서](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).

```bash
brew install ollama
ollama serve
```

그 창은 열어둔 채로, 두 번째 터미널 창(Cmd+N)에서:

```bash
ollama run qwen3.8
```

- [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0)부터, Apple 실리콘에서는 MLX 런타임이 지원하는 모델 아키텍처가 자동으로 MLX에서 실행됩니다. 릴리스 노트는 이를 "Models run on MLX on Apple Silicon by default"라는 제목으로 소개합니다.
- v0.40.23(12/14/26)은 Apple 실리콘에서 Qwen4, Qwen3.8 Flash Next, Qwen 3.6, Qwen 3.5를 더 빠르게 만들었습니다 ([릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.23)).
- v0.40.24(12/17/26)는 Apple 실리콘에서 드래프트 모델과 함께 Qwen4를 로드할 때 발생하던 충돌을 수정하고 macOS의 메모리 추적을 개선했습니다 ([릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.24)).
- 기본 바인드 주소는 `127.0.0.1:11434`입니다 ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). `OLLAMA_HOST` 환경 변수로 바꿀 수 있지만, LAN 접근이 필요한 게 아니라면 그대로 두세요.
- 컨텍스트 창(context window)은 `OLLAMA_CONTEXT_LENGTH`로 설정합니다. 예: `OLLAMA_CONTEXT_LENGTH=8192 ollama serve` ([같은 FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- 모델은 `~/.ollama/models`에 저장됩니다. 다른 폴더를 쓰려면 `OLLAMA_MODELS`를 설정하세요 ([같은 FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

### LM Studio

모델 브라우저와 내장 OpenAI 호환 서버를 갖춘 데스크톱 앱입니다 ([LM Studio 개발자 문서](https://lmstudio.ai/docs/developer/openai-compat)). LM Studio는 "with MLX and llama.cpp under the hood"(내부적으로 MLX와 llama.cpp를 사용)라고 설명합니다 ([lmstudio.ai](https://lmstudio.ai)).

- [lmstudio.ai](https://lmstudio.ai)에서 내려받아 일반 Mac 앱처럼 설치하세요.
- 처음 실행 시: 앱 내 검색에서 모델을 골라, MLX 또는 GGUF(llama.cpp) 빌드를 선택해 내려받으세요.
- 로컬 서버는 기본적으로 localhost에 바인딩됩니다. "Serve on Local Network"(로컬 네트워크에 서빙)를 켜면 바인드 주소가 localhost가 아닌 주소로 바뀝니다. LM Studio 공식 문서는 이 경우 인증을 켜라고 권장합니다 ([Serve on network 문서](https://lmstudio.ai/docs/developer/core/server/serve-on-network)).
- 별도 에이전트 앱인 LM Studio Bionic(1.1.5 이상)은 Splash 모델도 실행할 수 있습니다. LM Studio에 따르면 Bionic에서 Splash를 쓰려면 M3 이상 Mac, macOS 26.4 이상, 통합 메모리 최소 36GB(48GB 이상 권장)가 필요합니다 ([LM Studio 블로그, Splash engine](https://lmstudio.ai/blog/splash-engine)).

### llama.cpp (Homebrew로 설치)

레퍼런스 C/C++ 엔진입니다. Homebrew는 macOS 15(Sequoia) 이상용 Apple 실리콘 사전 빌드 바이너리(bottle)를 제공합니다 ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).

```bash
brew install llama.cpp
llama-server --version
```

- 현재 Homebrew formula 버전: 1.2.0 ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).
- 내려받은 GGUF 파일로 서버를 시작합니다:

```bash
llama-server --model /path/to/model.gguf --jinja
```

- `llama-server`의 기본 포트는 이제 **9931**입니다. 예전 빌드는 8080이 기본값이었습니다 ([예전 server README](https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md)). 기본 바인드 주소는 `127.0.0.1`입니다 ([현재 server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). 예전 튜토리얼과 맞추려면 `--port 8080`을 넘기세요.
- `--jinja`는 도구 사용(tool use)에 필요한 Jinja 채팅 템플릿 엔진을 사용합니다. 현재 빌드는 이미 기본으로 켜두므로, 이 옵션을 넘겨도 무해합니다 ([같은 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- 자체 기능 목록에 따르면 OpenAI 호환 채팅 완성(chat completions), responses, 임베딩 라우트와 더불어 Anthropic Messages 호환 채팅 완성도 구현합니다 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- `--api-key`, `--api-key-file`, 또는 `LLAMA_API_KEY` 환경 변수로 API 키(API key)를 설정할 수 있습니다 ([같은 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

### mlx-lm

MLX로 Apple 실리콘에서 LLM을 실행하고 파인튜닝하는 Python 패키지입니다 ([mlx-lm README](https://github.com/ml-explore/mlx-lm)). MLX는 Apple 머신러닝 연구팀의 배열 프레임워크입니다 ([MLX README](https://github.com/ml-explore/mlx)).

가장 쉬운 설치 방법은 Homebrew formula를 쓰는 것입니다 (현재 0.32.2, [formulae.brew.sh](https://formulae.brew.sh/formula/mlx-lm)):

```bash
brew install mlx-lm
```

또는 가상 환경 안에서 pip로 설치합니다. Homebrew의 Python은 "externally managed"로 표시되어 있어, 그 안에 바로 `pip install`을 하면 실패합니다 ([Homebrew, Language Runtimes and Packages](https://docs.brew.sh/Language-Runtimes-and-Packages)):

```bash
brew install python
python3 -m venv ~/.venvs/mlx
source ~/.venvs/mlx/bin/activate
python -m pip install -U mlx-lm
```

처음 실행하며 서빙하기:

```bash
mlx_lm.server --model mlx-community/Mistral-7B-Instruct-v0.3-4bit
```

- 이 명령은 "on port `8080` of the `localhost`"(localhost의 8080 포트)에서 텍스트 생성 서버를 시작합니다 ([mlx-lm SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)). 모델이 아직 캐시되어 있지 않으면 처음 실행 시 Hugging Face에서 내려받습니다.
- mlx-lm 공식 문서는 이 서버를 "not recommended for production as it only implements basic security checks"(기본적인 보안 점검만 구현되어 있어 프로덕션에는 권장하지 않음)라고 설명합니다 ([같은 문서](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)). localhost에만 두세요.
- `--kv-bits`, `--kv-group-size`, `--quantized-kv-start`(기본값 5000)는 긴 컨텍스트에서 메모리를 아끼기 위해 KV 캐시를 양자화(quantization)합니다 ([같은 문서](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)).
  - `--kv-bits`를 설정하면 서버는 요청을 한 번에 하나씩만 처리합니다(배치 없음).
- 현재 릴리스: v0.32.2 ([mlx-lm 릴리스](https://github.com/ml-explore/mlx-lm/releases)).

### Splash

자동 메모리 계획 기능과 내장 채팅 페이지를 갖춘, Apple 실리콘용 비교적 새로운 추론 엔진입니다 ([Splash README](https://github.com/incoai/splash)).

- Apple M3 이상 칩과 macOS 26.4 이상이 필요합니다 ([Splash README](https://github.com/incoai/splash)).

```bash
brew install incoai/tap/splash
splash serve --model mlx-community/Qwen3.8-27B-4bit
```

- 기본 수신 주소는 `127.0.0.1:8000`입니다. 직접 설정하지 않는 한 API 키는 필요 없습니다 (5절 참고) ([Splash 서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)).
- 현재 버전: 1.8.2 ([Splash 릴리스](https://github.com/incoai/splash/releases)).

### oMLX

메뉴 바 앱이 딸린 MLX 기반 서버로, macOS 15.0 이상, Python 3.11~3.13, Apple 실리콘이 필요합니다 ([oMLX README](https://github.com/jundot/omlx)).

```bash
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx          # add --with-custom-kernel if you have the full Xcode app installed
```

- 최신 태그 빌드는 v0.8.6rc2(12/13/26)이며 릴리스 후보입니다. 릴리스 후보가 아닌 최신 태그는 v0.8.5입니다 ([oMLX 릴리스](https://github.com/jundot/omlx/releases)).

### 어떤 엔진이 가장 빠른가요?

```mermaid
flowchart TD
  A["M3 이상 칩에,<br/>macOS 26.4 이상인 Mac인가요?"] -->|"예"| B["Splash 사용<br/>(저희 테스트와 대부분의<br/>공개 비교에서 가장 빠름)"]
  A -->|"아니오"| C["Ollama 사용<br/>(Apple 실리콘에서 자동 MLX,<br/>두 번째로 빠름, 튜닝 불필요)"]
  B -.->|"예외, 커뮤니티 테스트 한 건:<br/>Qwen3.6-35B를 Mac mini M6에서 실행"| D["LM Studio의 MLX가 산문에서 더 빠르고,<br/>Kapitsa가 전반적으로 더 빠름"]
  C -->|"더 세밀한 제어를 원하고<br/>플래그 조작이 익숙하다면"| E["llama.cpp, MTP 플래그 사용<br/>(디코드 약 1.7배 빠름)"]
  F["mlx-lm 0.32.2"] -.->|"오늘은 이 모델을<br/>불러오지 못함"| G["당분간 피하세요"]
```

간단히 말하면, M3 이상 칩의 Mac 기준:
- **Splash**가 저희 테스트에서, 그리고 Splash를 포함한 대부분의 공개 비교에서 가장 빨랐고, 종종 큰 차이로 앞섰습니다.
  - 예외: Mac mini M6 테스트에서는 LM Studio의 MLX가 35B 모델의 산문(prose) 작업에서 Splash를 앞섰고, 그 모델 전반에서는 Kapitsa가 Splash를 앞섰습니다(아래 참고).
  - M3 이상 칩과 macOS 26.4 이상이 필요합니다 ([Splash README](https://github.com/incoai/splash)).
- **Ollama**는 저희 테스트에서 별도 튜닝 없이 2위를 차지했습니다. v0.40.0부터 Apple 실리콘에서 지원 모델을 자동으로 MLX로 실행하기 때문입니다 ([v0.40.0 릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.0)).
- **llama.cpp**는 저희 테스트에서 가장 느렸습니다. MTP(multi-token prediction, 다중 토큰 예측)를 켜면 요청 1개 기준 디코드 속도가 약 1.7배(동시 요청 4개 기준 약 1.3배) 빨라졌습니다.
- **mlx-lm** 0.32.2(최신 릴리스)는 저희 테스트에서 Qwen4를 불러오지 못했습니다 (`Model type qwen4_moe not supported`).

모든 수치는 기기 한 대, 모델 한 개, 하루치 결과로 받아들이세요. 믿고 쓰기 전에 해당 엔진의 현재 버전을 확인하세요.

#### 저희 자체 테스트: M5 Pro에서 Qwen4-35B-A3B, 12/18/26

![저희 자체 M5 Pro 테스트의 엔진별 디코드 tok/s, 동시 요청 4개 기준 총 tok/s, 프롬프트 읽기 시간](../images/p13_engine_speed.png)

설정(자체 측정):
- 20코어 GPU와 64GB 메모리를 갖춘 Apple M5 Pro, macOS 27.2.1, AC 전원 연결, 스왑 없음.
- 한 번에 엔진 하나씩, 매번 새 서버로, 모두 같은 클라이언트 사용: Splash 저장소의 `speed.py` ([speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py)).
  - 짧은 케이스: 코딩 프롬프트 16개, greedy, thinking 끔, 출력 토큰 최대 1024개.
  - 긴 케이스: 약 33,170토큰짜리 프롬프트 1개(엔진마다 토큰 수를 약간 다르게 셉니다), 그다음 프롬프트 캐싱(prompt caching) 테스트를 위해 같은 프롬프트를 다시 전송.
- Splash와 llama.cpp는 같은 GGUF, Unsloth의 UD-Q4_K_M을 사용했습니다 ([Unsloth GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)).
- Ollama는 자체 `qwen4:35b-a3b` 모델을 사용했습니다 ([Ollama 라이브러리](https://ollama.com/library/qwen4)). 서버 로그를 보면 Ollama의 MLX 엔진에서 실행되고 있습니다 ([Ollama 서버 로그](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)).

디코드 속도, 요청 1개 기준(초당 토큰 수, 높을수록 좋음):

| 엔진 | 디코드 tok/s |
|---|---|
| Splash 1.8.2 | 217 |
| Ollama 0.40.23 | 150 |
| llama.cpp 1.2.0 (MTP 사용) | 85 |
| llama.cpp 1.2.0 | 51 |
| mlx-lm 0.32.2 | 모델을 불러오지 못함 |

동시 요청 4개(총 초당 토큰 수):

| 엔진 | 총 tok/s |
|---|---|
| Splash | 356 |
| Ollama | 241 |
| llama.cpp (MTP 사용) | 134 |
| llama.cpp | 103 |

약 33,170토큰짜리 프롬프트 읽기(첫 토큰까지 걸린 시간, 낮을수록 좋음):

| 엔진 | 첫 읽기 / 같은 프롬프트 재전송 |
|---|---|
| Splash | 12.5초 / 0.04초 |
| Ollama | 14.9초 / 14.8초 (재사용 흔적 없음) |
| llama.cpp (MTP 사용) | 35.0초 / 0.05초 |
| llama.cpp | 33.3초 / 0.05초 |

알아둘 점:
- Splash와 Ollama는 기본적으로 한 스텝에 토큰 여러 개를 미리 예측합니다(투기적 디코딩, speculative decoding). llama.cpp는 MTP 플래그를 켠 경우에만 그렇게 합니다.
  - Ollama의 서버 로그를 보면 DFlash2 드래프트 모델을 불러오고 있고, Splash의 로그는 스텝당 최대 8개 토큰을 보고합니다.
- Ollama는 다른 엔진들이 쓴 GGUF 파일이 아니라 자체 모델 빌드로 돌았으므로, 이 행은 엔진과 모델 포맷을 함께 비교하는 셈입니다.
- 당일 Homebrew 버전은 Ollama 0.40.23이었고, v0.40.24는 이미 GitHub에 올라와 있었습니다.
- 실행하지 않은 엔진: oMLX(Homebrew 설치 시 전체 Xcode 앱이 필요한 커스텀 커널 빌드를 안내함)와 LM Studio(llama.cpp와 MLX 엔진을 돌리는 데스크톱 앱).
- 원본 결과: [설정](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-setup.txt), [스크립트](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-engine_bench.sh).
  - mlx-lm 실패: [서버 로그](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.server.log), [실행 세부 정보](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.meta.txt).
  - 출력된 표: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.log).
  - 모든 요청: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.json), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.json), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.json), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.json).
  - 서버 로그: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.server.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.server.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.server.log).

#### 공개된 비교 자료

**Splash 자체 수치** ([Splash 성능 문서](https://github.com/incoai/splash/blob/main/docs/performance.md), 벤더 공개):
- Qwen3.6-35B-A3B 디코드: M5 Pro(20코어 GPU)에서 Splash 175 tok/s, M3 Max(40코어 GPU)에서 209 tok/s, 대조군 llama.cpp는 각각 69와 66.
- Qwen3.8-27B 디코드: Splash 74와 92, 대조군 llama.cpp는 16과 17(MTP 사용 시 27과 20).
- 출시 포스트, M5 Pro 48GB: 35B 모델에서 Splash가 210 tok/s로 디코드한 반면 oMLX는 126, Ollama는 75 ([Inco AI 블로그, 9/17/26](https://inco.ai/blog/splash/)).
- 이후 릴리스: M5 Pro 64GB에서 Qwen4 디코드 최대 246 tok/s ([Splash 1.7.6](https://github.com/incoai/splash/releases/tag/1.7.6)), 36GB M5 Max에서 256 tok/s ([Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1)).

**독립 비교: Splash vs Ollama vs mlx-lm** ([tudalex.com, 10/8/26](https://tudalex.com/blog/splash-vs-ollama-vs-mlx/)):
- M4 Max(40코어 GPU) 128GB, Qwen 3.8 27B 4비트. Splash 1.0.2, Ollama 0.34.3, mlx-lm 0.31.3.
- 코드 작성: Splash 122 tok/s, Ollama 65, mlx-lm 29.
- 산문: Splash 64, Ollama 53, mlx-lm 29.

**독립 비교: oMLX vs llama.cpp** ([Halfpenny Mac](https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark)):
- M4 Pro 24GB, Qwen3.8-27B: oMLX가 15.8 tok/s 생성, llama.cpp는 10.4. 프롬프트 읽기 속도는 거의 동일(96.6 대 96.1).
- 반복 프롬프트는 oMLX 캐시에서 4.0초, 캐시 없이는 18.4초.

**독립 비교: 베이스 M4에서 Ollama, LM Studio, mlx-lm** ([computingforgeeks, 12/7/26 업데이트](https://computingforgeeks.com/ollama-lm-studio-mlx-mac/)):
- M4와 24GB를 갖춘 AWS EC2 Mac, Qwen3.5-9B, 생성 tok/s:
  - Ollama 기본값(MTP 사용 MLX): 약 27.
  - mlx-lm 0.32.2: 약 21.
  - LM Studio: MLX 사용 시 약 20, llama.cpp 사용 시 약 17.
  - GGUF 모델을 쓴 Ollama: 약 17.

**커뮤니티: Mac mini M6 32GB** ([HDZucht 벤치마크](https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks), AI 어시스턴트와 함께 작성):
- Qwen3.6-35B-A3B: LM Studio의 MLX 63~69 tok/s. Splash는 산문 52~70, 코드 136.
- Qwen3.8-27B: LM Studio의 GGUF 약 11~12 tok/s. Splash는 산문 15~20.
- 10/22/26 업데이트에서 Kapitsa(Nace AI)가 추가되었는데, 35B 모델에서 Splash를 앞섰습니다: 산문 69~84 tok/s, 코드 160.

## 4. 엔진 전반에 적용되는 설정

### GPU 고정(wired) 메모리 제한

macOS는 GPU가 고정(wired)해둘 수 있는 메모리 양을 제한합니다. 모델이 RAM 대비 크지만 그래도 들어가는 경우, 이 상한을 올리면 속도가 빨라지는 경우가 많습니다 ([mlx-lm README](https://github.com/ml-explore/mlx-lm)):

```bash
sudo sysctl iogpu.wired_limit_mb=114688
```

- `114688`을 모델 크기(메가바이트)보다는 크고 Mac 전체 메모리보다는 작은 값으로 바꾸세요 ([mlx-lm README](https://github.com/ml-explore/mlx-lm)).
- 이 예시는 128GB Mac 기준입니다. 114688MB는 112GB로, 나머지는 macOS와 다른 앱을 위해 남겨둡니다.
- 재부팅할 때마다 초기화되며, `sudo sysctl iogpu.wired_limit_mb=0`으로 기본값을 되돌릴 수 있습니다 (커뮤니티: [ModelPiper](https://modelpiper.com/blog/iogpu-wired-limit-mb-mac), [Peddals Blog](https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/)). 재시작 후에는 명령을 다시 실행하세요.
- Splash는 시작 시 Mac 메모리의 최대 10분의 9까지를 기준으로 자체 메모리 예산을 계획합니다 ([Splash 서버 문서](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)).
  - 고정 메모리 제한을 올리면 그 예산이 따르는 GPU 권장치도 함께 올라갑니다.
  - 명시적으로 `--max-memory`를 지정해야만 10분의 9 상한을 넘을 수 있습니다.

### 컨텍스트 길이와 메모리

컨텍스트 창(context window)이 길어질수록 모델 가중치 자체 외에 KV 캐시용 메모리가 더 필요합니다. 1절의 표에서 "여유(comfortable)" 열은 32K 컨텍스트, "타이트(tight)" 열은 8K 컨텍스트를 가정합니다 ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). 컨텍스트 길이를 올린다면 Activity Monitor(활성 상태 보기)의 Memory Pressure(메모리 압박)를 지켜보고(문제 해결 참고), 노란색이나 빨간색으로 바뀌면 되돌리세요.

### 모델 저장 위치와 디스크 공간

Hugging Face 다운로드(mlx-lm, Splash, `hf download`가 사용)는 `HF_HUB_CACHE`에 캐시되며, 기본값은 `$HF_HOME/hub`입니다. `HF_HOME` 자체의 기본값은 `~/.cache/huggingface`이고 여기에 액세스 토큰도 함께 보관됩니다 ([Hugging Face Hub 환경 변수](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)). Ollama는 자체 모델을 `~/.ollama/models`에 보관합니다 ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

Hugging Face 모델을 내장 SSD 대신 외장 디스크에 두려면:

```bash
export HF_HUB_CACHE="/Volumes/MyDisk/huggingface/hub"
```

- `MyDisk`는 `ls /Volumes` 결과 중 하나로 바꾸세요.
- `export`는 그 터미널 창에서만 유지됩니다. 계속 적용하려면 `~/.zprofile`에 이 줄을 추가하세요.
- 기존 캐시를 옮기려면 `hub` 폴더 전체를 옮기세요. 개별 파일만 옮기면 안 됩니다.
  - 각 `snapshots` 폴더 안의 파일들은 모델의 `blobs` 폴더를 가리키는 심볼릭 링크입니다 ([Hugging Face, 캐시 관리](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)).
  - snapshots 폴더만 복사하면 링크가 깨집니다.

## 5. OpenAI 호환 엔드포인트를 127.0.0.1로만 서빙하기

위에서 소개한 엔진 모두 기본적으로 루프백 주소를 사용합니다. 즉 같은 Mac에 있는 프로그램만 접근할 수 있습니다:

| 엔진 | 기본 주소와 인증 |
|---|---|
| Ollama | `127.0.0.1:11434` ([FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). 키 없음; `OLLAMA_HOST`로 바인드 주소 변경 |
| llama-server | `127.0.0.1:9931` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). 기본적으로 키 없음; `--api-key` / `--api-key-file` / `LLAMA_API_KEY`로 키 요구 가능 |
| LM Studio | "Serve on Local Network"를 켜지 않는 한 localhost 전용 ([문서](https://lmstudio.ai/docs/developer/core/server/serve-on-network)). 기본적으로 인증 꺼짐; 켜려면 API 토큰 필요 ([인증 문서](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | `127.0.0.1:8080`, API 키 옵션 자체가 없음 ([server.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py)); 공식 문서도 "not recommended for production"(프로덕션에는 권장하지 않음)이라고 명시 ([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |
| Splash | `127.0.0.1:8000` ([server 문서](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)). `--api-key`나 `SPLASH_API_KEY`를 설정하지 않으면 키 없음 |
| oMLX | `127.0.0.1:8000` ([oMLX CLI](https://github.com/jundot/omlx/blob/main/omlx/cli.py)). `--api-key`로 키 설정; oMLX는 키 없이는 비루프백 바인드를 거부함 ([README](https://github.com/jundot/omlx)) |

실무 조언:

- 다른 기기가 꼭 접근해야 하는 경우가 아니라면 모든 서버를 `127.0.0.1`에 그대로 두세요.
- Splash와 oMLX는 둘 다 기본 포트가 8000이므로, 한 번에 하나만 실행하거나 한쪽에 다른 `--port`를 지정하세요.
- 다른 Mac이나 네트워크상의 다른 머신에서 서버를 쓰려면, 포트를 여는 대신 SSH 터널을 쓰는 편이 낫습니다 ([ssh `-L`](https://man.openbsd.org/ssh)):
  - 서버를 돌리는 Mac은 원격 로그인(Remote Login)이 켜져 있어야 합니다 ([Apple 지원](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac)).

```bash
ssh -L 8000:127.0.0.1:8000 my-mac.local
```

`my-mac.local`은 서버 Mac의 호스트 이름으로 바꾸세요.

그다음 원격 클라이언트를 `http://127.0.0.1:8000`로 향하게 하면, 마치 서버가 그 클라이언트에 로컬로 있는 것처럼 동작합니다.

- 네트워크에 직접 바인드해야만 한다면, 키 옵션이 있는 엔진(llama-server, LM Studio, Splash, oMLX)을 쓰고 먼저 키를 설정하세요. 키 옵션이 없는 엔진(mlx_lm.server)은 localhost에만 두세요.
- OpenAI 호환 클라이언트(Python의 `openai` 패키지, 다양한 채팅 UI)를 엔진의 기본 URL(base URL)로 지정하세요.
  - Ollama: `http://localhost:11434/v1/`, API 키는 아무 문자열이나 넣어도 됩니다. Ollama가 이를 무시합니다 ([OpenAI 호환성 문서](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).
  - llama-server: `http://localhost:9931/v1` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - 엔진이 키를 강제하지 않는 한, 비어 있지 않은 아무 문자열이나 API 키로 통합니다.

## 6. 문제 해결

**메모리 압박(memory pressure) 또는 스와핑:**
- Activity Monitor(활성 상태 보기) > Memory(메모리)를 열어 Memory Pressure 그래프를 확인하세요 ([Apple 지원, Mac에 RAM이 더 필요한지 확인하기](https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac)).
  - Apple 기준: 초록색은 RAM을 효율적으로 쓰고 있다는 뜻, 노란색은 조만간 RAM이 더 필요할 수 있다는 뜻, 빨간색은 RAM이 더 필요하다는 뜻입니다.
  - 모델이 실행 중일 때 노란색이나 빨간색이 뜨면, 보통 모델과 컨텍스트와 macOS를 합친 용량이 통합 메모리에 다 들어가지 못한다는 뜻입니다 (일반 안내).
- 해결 순서: 메모리를 많이 쓰는 다른 앱 닫기, 더 작거나 더 강하게 양자화된 모델 선택, 컨텍스트 길이 낮추기, `iogpu.wired_limit_mb`를 올렸다면 몇 GB 낮추기.

**느린 생성 속도:**
- "디코드(decode)" 속도(모델이 답을 쓰는 동안의 초당 토큰 수)와 "프리필(prefill)" 속도(입력을 읽는 동안의 속도)를 구분하세요. 입력이 길면 흔히 디코드가 아니라 프리필이 병목입니다 (일반 안내).
- 모델이 실제로 시스템 메모리가 아니라 GPU에서 돌고 있는지 확인하세요. `ollama ps`의 PROCESSOR 열에 `100% GPU`, `100% CPU`, 또는 분할된 값이 나타납니다 ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- 최신 엔진 버전을 쓰고 있는지 확인하세요. 예를 들어 Ollama v0.40.23은 Apple 실리콘에서 여러 Qwen 모델을 더 빠르게 만들었습니다 ([릴리스 노트](https://github.com/ollama/ollama/releases/tag/v0.40.23)).

**서버가 시작되지 않거나, 포트가 이미 사용 중일 때:**
- 엔진이 실제로 기본값으로 쓰는 포트를 확인하세요 (5절의 표 참고).
  - 예전 튜토리얼은 llama-server의 이전 기본값인 8080을 가정하지만, 현재 기본값은 9931입니다 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Splash와 oMLX는 둘 다 8000을 씁니다.
- 비어 있는 포트를 골라 클라이언트의 기본 URL도 함께 맞추세요:
  - llama-server, mlx_lm.server, Splash, oMLX: `--port 8001`을 추가하세요.
  - Ollama: `OLLAMA_HOST=127.0.0.1:8001 ollama serve` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
  - LM Studio: 서버 설정에서 Server Port를 바꾸세요 ([문서](https://lmstudio.ai/docs/developer/core/server/settings)).

**디스크가 꽉 찰 때:**
- 모델 파일은 Hugging Face 캐시와 `~/.ollama/models`에 쌓입니다 (4절 참고).
  - `du -sh ~/.cache/huggingface ~/.ollama/models`로 크기를 확인하세요.
  - 쓰지 않는 모델을 지우거나, `HF_HUB_CACHE`와 `OLLAMA_MODELS`로 캐시를 외장 디스크로 옮기세요.

**팬 소음이 크거나 Mac이 뜨거울 때:**
- 먼저 무엇이 바쁜지 확인하세요: Activity Monitor(활성 상태 보기)를 열어 CPU를 클릭하고 Window > CPU History를 선택하면 최근 활동을 볼 수 있습니다 ([Apple 지원, CPU 활동 보기](https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac)).
  - 모델이 텍스트를 생성하는 동안에는 칩이 계속 바쁘므로, 실행 중 약간의 팬 소음은 정상입니다 (일반 안내).
  - 직접 실행하지 않은 프로세스가 몇 시간 동안 코어 하나(100%) 이상을 차지하고 있다면 이는 모델이 아니라 별개의 백그라운드 문제이니, 해당 앱을 재시작하거나 업데이트하세요 (일반 안내).
- 큰 소리가 항상 팬 소리는 아닙니다. 원격 데스크톱을 쓴다면, 원격 세션의 소리가 Mac 스피커로 재생될 수 있습니다.
  - Windows App에서는 원격 PC마다 소리를 이 컴퓨터에서 재생할지, 원격 PC에서 재생할지, 아니면 재생하지 않을지 선택할 수 있습니다 ([Microsoft Learn, Windows App에서 오디오 리디렉션](https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams)).

**모델 다운로드가 VPN이나 네트워크 보안 클라이언트를 계속 바쁘게 만들 때:**
- 트래픽을 검사하거나 터널링하는 클라이언트는 바이트마다 작업을 수행하므로, 여러 파일을 빠르게 내려받는 모델 다운로드가 끝날 때까지 이들을 계속 바쁘게 만들 수 있습니다 (일반 안내).
- `hf download <repo> --max-workers 2`로 다운로드 워커 수를 줄이세요. 기본값은 8입니다 ([hf CLI 참고 문서](https://huggingface.co/docs/huggingface_hub/package_reference/cli)).
- 다운로드가 끝난 뒤에 모델을 실행하세요. 그러면 두 작업 부하가 겹치지 않습니다 (일반 안내).

**다른 Apple 기기로 가는 백그라운드 트래픽 줄이기:**
- Handoff(핸드오프)는 블루투스와 Wi-Fi가 켜져 있고 같은 Apple 계정을 쓰는 근처 기기 사이에서 작동합니다. macOS Ventura 13 이상에서는 System Settings(시스템 설정) > General(일반) > AirDrop & Continuity(에어드롭 및 연속성, 또는 AirDrop & Handoff)에서 끌 수 있습니다 ([Apple 지원, Handoff](https://support.apple.com/en-us/102426)).
- 이 Mac에서 쓰지 않는다면, Messages(메시지) > Settings(설정) > iMessage에서 iMessage를 로그아웃하고 ([Apple 지원, Messages 설정하기](https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac)), FaceTime > Settings(설정) > General(일반)에서 FaceTime을 로그아웃하세요 ([Apple 지원, FaceTime 로그아웃](https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac)).
  - FaceTime에서 로그아웃하면, 다시 로그인하기 전까지는 이 Mac에서 전화를 걸거나 받을 수 없습니다.

## 7. 선더볼트 5(Thunderbolt 5): 여러 Mac에서 모델 하나 실행하기

12/18/26 확인.

- macOS 26.2에 Thunderbolt 5를 통한 RDMA가 추가되었습니다. [MLX의 분산 백엔드(JACCL)](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)가 이를 이용해 모델 하나를 여러 Mac에 나눠 실행하므로, Mac 한 대의 메모리로는 감당 못 할 만큼 큰 모델도 돌릴 수 있습니다.
- 요구 사항: 그룹에 속한 모든 Mac에 Thunderbolt 5 포트가 있어야 하고, 각 Mac에서 RDMA를 한 번씩 켜야 합니다.
  - macOS 복구 모드(Recovery)에서 켭니다: 거기서 터미널을 열어 `rdma_ctl enable`을 실행한 다음 재부팅하세요. 일반 OS가 올라오기 전에 실행되는 과정이라 `sudo`를 쓰더라도 원격으로는 할 수 없습니다.
  - `ibv_devices`로 적용됐는지 확인하세요.
- 이 기능은 Splash, Ollama, llama.cpp가 아니라 MLX의 기능입니다. 클러스터 전체에 모델을 분산하려면 `mlx-lm`의 분산 실행(distributed launch)을 쓰세요.

## 8. Mac에서 Qwen4-35B-A3B

12/18/26 확인. Qwen4-35B-A3B는 혼합 전문가(mixture-of-experts) 모델로, 토큰마다 전체 가중치 중 일부만 활성화되기 때문에 통합 메모리에서도 잘 돌아갑니다. Mac이 아닌 하드웨어에서 같은 모델을 다루는 내용은 [Qwen4-35B-A3B: AMD vs NVIDIA 미니 워크스테이션](15-qwen4-on-pcs.md)을 참고하세요.

### 메모리 등급

사용 모델은 [`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)(PLE 테이블, 비전 프로젝터, 드래프트 모델까지 합쳐 다운로드 용량 약 37GB)이며, M3 이상 칩과 macOS 26.4 이상에서 [Splash](https://github.com/incoai/splash) 1.8.2 이상으로 서빙합니다. Splash의 유일한 메모리 조절 옵션인 `--max-memory`는 등급별로 다음과 같이 설정합니다:

- **24GB** (MacBook Air/Pro, M3 이상): `--max-memory 16G --max-context 128K`. 느립니다: 모델 대부분이 SSD에서 스트리밍됩니다. `UD-IQ2_M`이나 `UD-IQ4_XS` 같은 더 작은 양자화(Unsloth가 24GB Mac에 직접 권장)를 쓰면 더 빠릅니다.
- **32GB**: `--max-memory 24G --max-context 200K`. 라우팅된 전문가(expert)와 KV 중 약 77%가 이 예산 안에 들어갑니다.
- **48GB** (M4 Pro/Max): `--max-memory 34G --max-context 512K`. 커뮤니티 보고(Splash 1.8.0, M5 Pro 48GB)에 따르면 요청 1개 기준 디코드 속도는 약 150 tok/s입니다.
- **64GB** (M4/M5 Max, Mac Studio): `--max-memory 34G --max-context 1M`, DFlash2 투기적 디코딩(speculative decoding) 드래프트가 자동으로 켜집니다.
- **128GB** (M4/M5 Max, Mac Studio): 더 이상 메모리가 제약이 되지 않습니다. 빠른 기본값은 `--max-memory 64G --max-context 1M`이며, 긴 에이전트 작업에서 정확도를 조금 더 높이려면 더 큰 llama.cpp 양자화(UD-Q6_K/UD-Q8_K_XL)로 바꾸세요.
- 모든 등급에서 모델 파일과 SSD로 넘치는 KV 캐시를 위해 여유 디스크 약 70GB가 필요합니다.

### 설정 (개략적으로)

1. 칩/RAM/macOS/디스크를 확인하세요 (`sysctl -n machdep.cpu.brand_string`, `sw_vers -productVersion`, `df -h ~`). Splash는 M3 이상 칩, macOS 26.4 이상, 최소 24GB RAM, 여유 디스크 약 70GB가 필요합니다.
2. 아직 없다면 [Homebrew](https://brew.sh)를 설치한 다음 `brew install incoai/tap/splash`를 실행하세요.
3. 위에서 확인한 메모리 등급 설정으로 서버를 시작하세요. 샘플링, 추론 노력(reasoning effort), 유휴 시 메모리 해제(idle-release) 동작도 등급별로 일관되게 함께 설정됩니다.
4. OpenAI/Anthropic 호환 엔드포인트를 간단히 테스트한 다음, 코딩 에이전트를 연결하세요(Splash는 Claude Code, Codex, OpenCode 등을 위한 한 줄 실행 런처를 제공합니다).
5. M1이나 M2 Mac, 또는 macOS 26.4보다 낮은 버전에서는 Splash가 실행되지 않습니다. 대신 llama.cpp를 쓰세요(아래 대안 엔진 참고).

### 대안 엔진

M5 Max 128GB 기준 엔진별 디코드 속도(공개 수치, 설정이 달라 완전히 비교하긴 어려움): llama.cpp 약 91~118.5 tok/s(MTP 투기적 디코딩 사용), MLX(`mlx-lm`) 약 69~75 tok/s, Ollama 약 90 tok/s(M5 Max 64GB), LM Studio 약 98.5 tok/s, oMLX 약 127~178 tok/s(40코어 M5 Max). [LiteRT-LM](https://ai.google.dev/edge/litert)은 Splash가 권장하는 24GB보다 낮은, 16GB와 24GB Mac에 맞춘 빌드를 제공합니다.

### 알려진 문제

- **권장 Splash 버전: 1.8.2 이상** (기본값인 INT8 KV 캐시 사용). `--kv-format nvfp4` 옵션은 150k~426k 토큰 구간의 긴 에이전트 세션에서 루프에 빠질 수 있으니, INT8 기본값을 그대로 쓰세요.
- 일부 Splash 버전에서는 컨텍스트가 약 200k 토큰을 넘으면 디코드 속도가 급격히 느려집니다. 1.8.2에서 이 문제가 고쳐졌다고 보고됩니다.
- 도구 호출이 많은 긴 에이전트 대화에서는 모델이 자신의 계획(planning) 텍스트를 답변에 그대로 흘려보낼 수 있습니다. 여러 Splash 버전에서 보고되었지만, Splash만의 문제인지는 확인되지 않았습니다.
- 모델이 도구 호출 후 자기 차례를 끝내지 않는 경우가 있고, 일부 llama.cpp 빌드에서는 매개변수가 여러 개인 도구 호출의 인자(argument)가 비어버리는 경우가 있습니다.

### 하드웨어 추천

이 모델 기준으로 실측상 가장 빠른 구성은 M5 Ultra를 탑재한 Mac Studio이며, 그다음은 64GB 이상의 M5 Max 칩을 가진 모든 Mac입니다(디코드 속도는 메모리 용량보다 메모리 대역폭에 더 좌우됩니다). M5 Pro에 48GB나 64GB를 단 Mac도 Max 등급 칩 없이 강력한 속도를 냅니다. Splash를 실행하기 위한 최소 사양은 M3 이상, macOS 26.4 이상, 24GB입니다(모델이 SSD에서 스트리밍되므로 느립니다). M1과 M2 Mac에서는 Splash를 아예 실행할 수 없습니다.

### 벤치마크 데이터

이 저장소에서 Apple M5 Pro 64GB, Splash 1.8.2(DFlash2 드래프트 사용, INT8 KV 캐시)로 측정한 결과: 짧은 코딩 프롬프트에서 디코드 약 201~218 tok/s, 33K 토큰 프롬프트에서 첫 토큰까지 12.89~12.96초(프리필 2,560~2,574 tok/s)였습니다. 원본 요청 로그, 출력된 표, 참고용 Hermes 에이전트 설정은 [`benchmarks/qwen4-35b-a3b/`](../benchmarks/qwen4-35b-a3b/)에 있습니다(파일명은 `m5pro-64gb-`로 시작). 다른 하드웨어에서 같은 모델을 다룬 내용은 [AMD vs NVIDIA 미니 워크스테이션 비교](15-qwen4-on-pcs.md)도 참고하세요.

## 9. 어떤 Mac을 사야 할까요?

12/18/26 확인. 가격은 매주 바뀌니, 구매 전에 현재 가격을 다시 확인하세요.

- **[Mac Studio](https://www.apple.com/mac-studio/) M5 Max 또는 M5 Ultra**, 채팅과 대형 모델 모두를 위한 가장 균형 잡힌 워크스테이션
  - M5 Max: 18코어 CPU, 최대 40코어 GPU, 최대 128GB 통합 메모리, 460~614 GB/s. $2,499부터 시작하며, 128GB는 40코어 GPU가 필요하고 $5,099부터 시작합니다.
  - M5 Ultra: 36코어 CPU, 최대 80코어 GPU, 최대 512GB, 1.2 TB/s. $5,499부터 시작하며, 512GB/16TB 구성은 약 $29,799입니다.
  - 통합 메모리 기기 중 달러당 메모리 대역폭이 가장 높아 토큰 생성이 가장 빠릅니다. CUDA는 없으므로 MLX, llama.cpp, Ollama, LM Studio만 쓸 수 있습니다.
  - 128GB에서는 gpt-oss-120b와 약 200B 파라미터급 MoE 모델이 돌아가고, 512GB에서는 DeepSeek급(약 670B 파라미터) 모델을 4비트로 돌릴 수 있습니다.
- **[MacBook Pro](https://www.apple.com/macbook-pro/) 16인치 M5 Max**, 속도와 배터리 수명을 모두 갖춘, 대형 모델을 위한 최고의 노트북
  - 최대 128GB, 614 GB/s. 외부 리뷰 테스트에서 Wi-Fi 사용 기준 배터리 수명 약 18.5시간이 측정되었습니다.
  - 14인치와 16인치 모두 출시되며, 지속적인 작업 부하에는 16인치가 더 낫습니다(더 큰 쿨러, 더 조용한 팬).
- **다른 플랫폼과 비교한 트레이드오프**: CUDA가 없어 NVIDIA 스택 대신 MLX/llama.cpp/Ollama/LM Studio를 써야 하고, 아주 긴 문서의 프롬프트 처리(프리필)는 NVIDIA GPU나 DGX Spark보다 느립니다. 비교를 위해 NVIDIA 페이지의 [어떤 하드웨어를 사야 할까요?](11-local-nvidia.md#7-어떤-하드웨어를-사야-할까)와 AMD 페이지의 [12-local-amd.md](12-local-amd.md#7-어떤-하드웨어를-사야-할까요)를 참고하세요.

---

## 📚 출처

이 섹션이 인용하는 공개 페이지 전부를 열어 확인했습니다:

1. <https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac>
2. <https://ss64.com/mac/sysctl.html>
3. <https://ss64.com/mac/sw_vers.html>
4. <https://ai-on-mac.com/articles/unified-memory-mac-en/>
5. <https://brew.sh>
6. <https://github.com/Homebrew/install/blob/HEAD/install.sh>
7. <https://github.com/ollama/ollama/releases>
8. <https://lmstudio.ai/changelog/lmstudio>
9. <https://github.com/ggml-org/llama.cpp/releases>
10. <https://github.com/ml-explore/mlx-lm/releases>
11. <https://github.com/incoai/splash/releases>
12. <https://github.com/jundot/omlx/releases>
13. <https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx>
14. <https://github.com/ollama/ollama/releases/tag/v0.40.0>
15. <https://github.com/ollama/ollama/releases/tag/v0.40.23>
16. <https://github.com/ollama/ollama/releases/tag/v0.40.24>
17. <https://github.com/ollama/ollama/blob/main/docs/faq.mdx>
18. <https://lmstudio.ai/docs/developer/openai-compat>
19. <https://lmstudio.ai>
20. <https://lmstudio.ai/docs/developer/core/server/serve-on-network>
21. <https://lmstudio.ai/blog/splash-engine>
22. <https://formulae.brew.sh/formula/llama.cpp>
23. <https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md>
24. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
25. <https://github.com/ml-explore/mlx-lm>
26. <https://github.com/ml-explore/mlx>
27. <https://formulae.brew.sh/formula/mlx-lm>
28. <https://docs.brew.sh/Language-Runtimes-and-Packages>
29. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md>
30. <https://github.com/incoai/splash>
31. <https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication>
32. <https://github.com/jundot/omlx>
33. <https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py>
34. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF>
35. <https://ollama.com/library/qwen4>
36. <https://github.com/incoai/splash/blob/main/docs/performance.md>
37. <https://inco.ai/blog/splash/>
38. <https://github.com/incoai/splash/releases/tag/1.7.6>
39. <https://github.com/incoai/splash/releases/tag/1.8.1>
40. <https://tudalex.com/blog/splash-vs-ollama-vs-mlx/>
41. <https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark>
42. <https://computingforgeeks.com/ollama-lm-studio-mlx-mac/>
43. <https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks>
44. <https://modelpiper.com/blog/iogpu-wired-limit-mb-mac>
45. <https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/>
46. <https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context>
47. <https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables>
48. <https://huggingface.co/docs/huggingface_hub/guides/manage-cache>
49. <https://lmstudio.ai/docs/developer/core/authentication>
50. <https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py>
51. <https://github.com/jundot/omlx/blob/main/omlx/cli.py>
52. <https://man.openbsd.org/ssh>
53. <https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac>
54. <https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac>
55. <https://lmstudio.ai/docs/developer/core/server/settings>
56. <https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac>
57. <https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams>
58. <https://huggingface.co/docs/huggingface_hub/package_reference/cli>
59. <https://support.apple.com/en-us/102426>
60. <https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac>
61. <https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac>
62. <https://ml-explore.github.io/mlx/build/html/usage/distributed.html>
63. <https://ai.google.dev/edge/litert>
64. <https://www.apple.com/mac-studio/>
65. <https://www.apple.com/macbook-pro/>

---

[🏠 Home](../README.md) · [◀ Run models on AMD (Radeon, Ryzen AI)](12-local-amd.md) · [Use your local model from your tools ▶](14-local-tools.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용했습니다.</sub>

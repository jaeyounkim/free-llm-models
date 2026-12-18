[🏠 홈](../README.md) · [◀ 내 도구에서 로컬 모델(local model) 사용하기](14-local-tools.md) · [개인정보 보호(privacy): 내 데이터를 믿고 맡겨도 될까요? ▶](16-privacy.md)

# 📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 돌려보기

Qwen4-35B-A3B 모델을 128GB급 미니 워크스테이션 두 종류, 즉 NVIDIA GB10 박스(DGX Spark, RTX Spark, ASUS Ascent GX10 같은 파트너 제품)나 AMD Ryzen AI Max+ 395 미니 PC에서 돌려본 내용입니다. 공개된 수치와 직접 측정한 값을 함께 담았습니다. RTX 5090 데스크톱 카드는 참고용으로만 실었고, Mac 수치, 메모리 단계, 설정 단계는 Mac 페이지의 [Mac에서 Qwen4-35B-A3B 돌리기](13-local-mac.md#8-mac에서-qwen4-35b-a3b) 섹션에 있습니다.

> 🧭 [내 컴퓨터에서 모델 실행하기(run models on your own computer)](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구 연결하기](14-local-tools.md) · [Qwen4 속도: AMD vs NVIDIA 미니](15-qwen4-on-pcs.md)

12/18/26 확인.

> 📑 **이 페이지 목차:** [AMD vs NVIDIA 미니 워크스테이션: 속도 비교](#amd-vs-nvidia-미니-워크스테이션-속도-비교) · [얼마나 들어가는지(메모리)](#얼마나-들어가는지메모리) · [NVIDIA에서 돌리는 법 (llama.cpp CUDA)](#nvidia에서-돌리는-법-llamacpp-cuda) · [AMD에서 돌리는 법 (llama.cpp ROCm 또는 Vulkan)](#amd에서-돌리는-법-llamacpp-rocm-또는-vulkan) · [직접 측정: Ryzen AI Max+ 395 128GB, llama.cpp ROCm](#직접-측정-ryzen-ai-max-395-128gb-llamacpp-rocm)

## AMD vs NVIDIA 미니 워크스테이션: 속도 비교

![AMD Ryzen AI Max+ 395와 NVIDIA GB10 미니 워크스테이션에서 Qwen4-35B-A3B의 디코드 속도 비교, RTX 5090 데스크톱 카드는 참고용, 아래 표 기준](../images/p15_platforms.png)

간단히 정리하면:
- 미니 워크스테이션 중 가장 빠른 것: Ryzen AI Max+ 395에서 DFlash2 드래프트를 쓴 AMD의 HIP EP 스택, 109.5 tok/s(씽킹(thinking) 끄면 101.3).
- llama.cpp와 MTP 기준으로는 Unsloth의 실행에서 GB10이 앞섭니다(84.9 tok/s). GPUwerk의 GB10 실행(68.0)과 저희 Ryzen 실행(68.3)은 거의 비슷합니다.
- 드래프트 없이는 llama.cpp를 쓴 GB10(62.8)과 Ryzen의 HIP EP(63.8)가 거의 비슷합니다. Ryzen에서 llama.cpp는 37.15~42.22를 냈고(저희 실행은 40.5).
- RTX 5090 데스크톱 카드는 GB10의 llama.cpp 최고 기록보다 약 2.6배 빠르게 디코드하지만(224.0 대 84.9, 둘 다 Unsloth 실행에서 MTP 적용), 메모리는 32GB뿐입니다. 두 미니 제품은 모두 128GB입니다.
- 행마다 엔진, 드래프트, 양자화가 다르며, 모든 수치에는 출처 표기(공식, Unsloth, 커뮤니티, 직접 측정)를 그대로 붙였습니다.

**llama.cpp 디코드, 요청 1개 기준** (4비트급 양자화)

| 머신, llama.cpp 빌드, 양자화 | 디코드 tok/s, 드래프트 없음 / MTP 적용 |
|---|---|
| NVIDIA RTX Spark 128GB (GB10), 메인라인, UD-Q4_K_XL | 62.8 / 84.9 (Unsloth, 양자화 배포자, [Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4)) |
| NVIDIA GB10 (ASUS Ascent GX10), b13171, Q4_K_M | MTP만: 68.0 (커뮤니티, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26) |
| AMD Ryzen AI Max+ 395 128GB, v1.2.0 ROCm 7.14, UD-Q4_K_M | 40.5 / 68.3 (직접 측정, 아래 참고) |
| AMD Ryzen AI Max+ 395, Vulkan | 42.22 / 57.04 (공식, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| AMD Ryzen AI Max+ 395, ROCm | 37.15 / 48.56 (공식, 같은 AMD 페이지) |
| AMD Strix Halo (`gfx1151`), ROCm 7.2.1, UD-IQ4_NL | 44.8 / 62.9; 4K에서 MTP 적용 시 최고 65.2 (커뮤니티, [AkitaOnRails](https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/), 12/4/26) |
| NVIDIA RTX 5090 데스크톱 카드, 32GB, 메인라인, UD-Q4_K_XL | 174.9 / 224.0 (Unsloth, 같은 가이드; 참고용, 미니 워크스테이션 아님) |

- Unsloth의 실행: 메인라인 llama.cpp, 그리디(greedy), 씽킹(thinking) 끔, 코딩 프롬프트. MTP 열은 드래프트 토큰 1개 또는 3개 중 가장 좋은 값입니다. Unsloth의 표에는 AMD 행이 없습니다.
- RTX Spark는 DGX Spark와 같은 GB10 칩을 씁니다([NVIDIA 블로그](https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/); [DGX Spark 페이지](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD는 자사 llama.cpp 수치가 서로 다르게 구성된 시스템에서 측정됐다고 밝혔으므로, 하나의 기준선이 아니라 서로 다른 구성으로 봐야 합니다.
- AkitaOnRails는 칩 이름을 Strix Halo(`gfx1151`, Ryzen AI Max 계열)로만 밝혔습니다. 32K에서 47.2 tok/s, 101K에서 MTP 적용 시 33~35도 함께 보고했습니다.
- GPUwerk는 GB10에서 2비트 GSQ-RCO IQ2_S 양자화에 MTP를 적용해 105.3 tok/s도 기록했습니다. 이 페이지는 4비트급 양자화끼리 비교합니다.
- RTX 5090 메모리 한계: 카드에 GDDR7 32GB (공식, [NVIDIA](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/)).
  - 4비트 양자화(21~25GB, 아래 참고)는 들어가고, 컨텍스트용으로 7~11GB가 남습니다. Qwen4의 KV 캐시는 작은 편입니다(AkitaOnRails에 따르면 40개 레이어 중 30개가 선형 어텐션(linear attention)을 씁니다).
  - 5비트와 6비트 양자화(26~31GB)는 간신히 들어갑니다.
  - 8비트 양자화(41GB)는 카드에 들어가지 않습니다.

**미니 워크스테이션별 가장 빠른 엔진, 요청 1개 기준**

| 머신, 엔진 | 디코드 tok/s |
|---|---|
| AMD Ryzen AI Max+ 395, HIP EP INT4 (기본 / MTP / DFlash2) | 63.8 / 95.9 / 109.5 (공식, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| NVIDIA GB10, llama.cpp + MTP, UD-Q4_K_XL | 84.9 (Unsloth, 위 참고) |

- AMD의 109.5는 씽킹을 켠 상태에서 측정한 값입니다. Unsloth의 실행처럼 씽킹을 끄면 AMD는 101.3(DFlash2)을 제시합니다.
- HIP EP는 DFlash2 드래프트 모델을 쓰고, llama.cpp는 GGUF 안에 포함된 MTP 헤드를 씁니다.

**첫 토큰까지 걸린 시간, 약 32K 토큰 프롬프트 기준** (Ryzen AI Max+ 395)
- AMD HIP EP: 14.54초 (공식, 같은 AMD 페이지).
- llama.cpp ROCm / Vulkan: 39.34초 / 38.34초 (공식, 같은 AMD 페이지).
- 저희가 돌린 llama.cpp ROCm: 37.7~38.3초 (중앙값, 직접 측정, 아래 참고).
- 이 길이의 프롬프트에서는 GB10 수치가 없습니다.

Mac 속도는 저희가 Splash로 측정한 M5 Pro 실행(디코드 217 tok/s)을 포함해 [Mac 페이지](13-local-mac.md#8-mac에서-qwen4-35b-a3b)에 있습니다.

## 얼마나 들어가는지(메모리)

- NVIDIA GB10 (DGX Spark), 64GB(OEM 파트너 전용) 또는 128GB 통합 메모리(unified memory), 대역폭 273GB/s (공식, [NVIDIA](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD Ryzen AI Max+ 395, 최대 128GB, 대역폭 약 256GB/s
  - 공식 사양 기반 추정치입니다: 256비트 LPDDR5x-8000(공식 사양, [AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html); 대역폭 수치는 해당 사양에서 추정한 값입니다).
- 디코드 속도는 대체로 메모리 대역폭에 비례하므로, RAM 용량만큼이나 대역폭도 중요합니다.
- 양자화(quantization) 단계별 필요 메모리(Unsloth의 RAM+VRAM 표 기준, n-그램 임베딩 테이블인 "엔그램(engram)"은 SSD에 둔 상태; 전체 다운로드는 더 큽니다):
  - 1비트: 10~11GB
  - 2비트: 12~16GB
  - 3비트: 17~19GB
  - 4비트: 21~25GB
  - 5비트: 26~28GB
  - 6비트: 29~31GB
  - 8비트: 41GB
  - 출처: Unsloth, 양자화 배포자, [Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4).
- 128GB 미니 두 제품은 8비트를 포함한 모든 양자화를 긴 컨텍스트까지 여유 있게 담을 수 있지만, 32GB RTX 5090은 8비트 양자화를 담지 못합니다.

## NVIDIA에서 돌리는 법 (llama.cpp CUDA)

- CUDA 지원을 넣어 llama.cpp를 빌드하고, GB10 하드웨어에서는 `sm_121`을 타깃으로 하세요(아래 주의사항 참고). Unsloth 가이드의 권고대로 최신 master 빌드를 쓰세요(Qwen4 지원은 [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626)에서 들어왔고, 12/3/26 머지).
- 내 메모리 용량에 맞는 양자화 모델을 다운로드합니다. 예:

```bash
pip install -U huggingface_hub
hf download unsloth/Qwen4-35B-A3B-GGUF \
  --include "UD-Q4_K_XL/*" "mmproj-BF16.gguf" \
  --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

- 내장된 MTP 드래프트 헤드(draft head)를 써서 서버를 실행합니다:

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --jinja --port 8080
```

- `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU`를 함께 쓰면 n-그램 임베딩 테이블(엔그램)을 필요할 때마다 SSD에서 읽어들여 GPU 메모리와 RAM 밖에 둡니다. Unsloth 가이드와 같은 방식이며, 그 가이드의 메모리 표는 엔그램이 SSD에 남아 있다고 전제합니다.
- `--spec-type draft-mtp --spec-draft-n-max 2`는 모든 Unsloth GGUF에 포함된 MTP 헤드를 켭니다.
- `--jinja`는 모델의 채팅 템플릿(chat template)을 사용하며, 도구 호출(tool calls)에는 이게 필요합니다.
- MTP 가속 참고 자료: Unsloth의 [MTP 노트](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md) (Unsloth, 양자화 배포자, 12/7/26 MTP 업데이트, NVIDIA B200에서 측정):
  - `--spec-draft-n-max 2` 이상을 권장합니다.
  - 드래프트 토큰 3개 기준, 첫 번째 85%, 두 번째 68%, 세 번째 54%가 채택되어 1.51배 가속이 나왔습니다.
- GB10 커뮤니티 측정 결과(MTP 적용): 68.0 tok/s, llama.cpp b13171, Q4_K_M (커뮤니티, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26).

### GB10 빌드 주의사항

아키텍처가 `120a`/`1200`에서 멈추는(SASS는 `sm_120a`까지, PTX는 `compute_90`까지만 있고 `1210` 타깃도 `compute_120` PTX도 없는) llama.cpp CUDA 빌드는 모든 ggml-cuda 커널을 Hopper(`compute_90`) PTX로 조용히 JIT 컴파일해서 실행합니다. 대신 `sm_121`(`CMAKE_CUDA_ARCHITECTURES`에 `1210` 포함)을 타깃으로 빌드하세요([ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651), 12/18/26 기준 열려 있는 이슈).

## AMD에서 돌리는 법 (llama.cpp ROCm 또는 Vulkan)

- Ryzen AI Max+ 395 내장 GPU(`gfx1151`)용으로 llama.cpp를 빌드합니다:

```bash
cmake -B build-hip -DGGML_HIP=ON -DGPU_TARGETS=gfx1151 -DCMAKE_BUILD_TYPE=Release
cmake --build build-hip -j
```

- NVIDIA 단계와 같은 방식으로 양자화 모델을 다운로드하세요. 아래 서버 명령은 저희가 측정한 파일인 `UD-Q4_K_M`을 사용합니다(`--include "UD-Q4_K_M/*"`로 다운로드).
- 서버를 매 실행마다 새로, 슬롯 1개로 실행합니다:

```bash
llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja \
  --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

- MTP 드래프트 헤드(GGUF 안에 포함됨)를 쓰려면 `--spec-type draft-mtp --spec-draft-n-max 2`를 추가하세요.
- ROCm 빌드는 Vulkan 빌드로 바꿔도 됩니다(`cmake -B build-vk -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release` 다음 `cmake --build build-vk -j`). 둘 다 위 AMD 공식 수치에서 다뤄집니다.
- `gfx1151`에서는 저희 서버 로그에 K/V 행에 대한 통합 플래시 어텐션(fused flash attention)이 지원되지 않아 비활성화됐다는 경고가 떴습니다(아래 결과 참고).
- 동시 요청 4개는 저희 머신에서 측정하지 못했습니다. `-np 4 --kv-unified`로 첫 시도를 했는데 멈춰서, 일부 요청이 몇 분 동안 1 tok/s 근처에 머물러 중단했습니다.
- 서드파티(third-party)인 gfx1151 전용 llama.cpp 포크(업스트림 llama.cpp 위에 패치를 얹은 것, MIT 라이선스)는 같은 머신에서 기본 디코드 42~44 tok/s를 보고했습니다. 순정 llama.cpp의 32~35 tok/s보다 높고, 긴 컨텍스트에서 프리필도 더 빠릅니다(커뮤니티, [lide4144/qwen4-gfx1151-engine](https://github.com/lide4144/qwen4-gfx1151-engine) README, ROCm 10.1 / HIP 7.16 기준 결과, 12/18/26 확인). 검증되지 않은 자체 보고 벤치마크 하나로 보시고, 업스트림 llama.cpp 수치로 받아들이지 마세요.

## 직접 측정: Ryzen AI Max+ 395 128GB, llama.cpp ROCm

12/17/26 측정. 원본 파일:

- 셋업, 빌드, 서버 명령: [ryzen-ai-max-395-128gb-setup.txt](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-setup.txt).
- MTP 실행:
  - 요청 로그: [ryzen-ai-max-395-128gb-rocm-mtp.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.json).
  - 출력된 표: [ryzen-ai-max-395-128gb-rocm-mtp.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.log).
  - 서버 로그: [ryzen-ai-max-395-128gb-rocm-mtp.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.server.log).
- 기본(Plain) 실행:
  - 요청 로그: [ryzen-ai-max-395-128gb-rocm-plain.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.json).
  - 출력된 표: [ryzen-ai-max-395-128gb-rocm-plain.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.log).
  - 서버 로그: [ryzen-ai-max-395-128gb-rocm-plain.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.server.log).
- `llama-bench` 표: [ryzen-ai-max-395-128gb-llama-bench.md](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md).
- 각 `.log` 파일의 1번째 줄("Same Mac, ...")은 `speed.py`의 고정 배너로, 그대로 유지했습니다.

### 셋업

| 항목 | 값 |
|---|---|
| 머신 | AMD Ryzen AI Max+ 395, Radeon 8060S (`gfx1151`), 128GB; 시작 시 보고된 VRAM 63,214 MiB(셋업 파일에 기록됨) |
| OS | Ubuntu 24.04.5, ROCm 7.14.0 |
| 엔진 | llama.cpp v1.2.0 (`7b923e6`), `gfx1151`용 HIP 빌드 |
| 모델 | `unsloth/Qwen4-35B-A3B-GGUF`, `UD-Q4_K_M`, 리비전 `3260a77d` |
| 서버 | `llama-server -m Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20`; MTP 실행 시 `--spec-type draft-mtp --spec-draft-n-max 2` 추가 |
| 클라이언트 | Splash의 [speed.py](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py), 리비전 dc47951, 동시성(concurrency) 1 |
| 프롬프트 | 짧은 코딩 프롬프트 16개, 출력 최대 1,024토큰, 그리디(greedy), 씽킹(thinking) 끔(클라이언트가 온도 0으로 전송); 33K 토큰 프롬프트, 출력 128토큰짜리 콜드(cold) 요청 3회, 각각 이어서 같은 프롬프트 재실행 |
| 조건 | 다른 사용자도 로그인해 있는 공유 리눅스 머신(실행 전 로드 평균 약 4~9); GPU 프로세스는 실행 중 로깅하지 않음 |

### 결과

아래 `speed.py` 표에서 디코드는 요청들의 평균 ± 표준오차이고, 첫 토큰까지 걸린 시간(time to first token)과 프리필(prefill)은 요청들의 중앙값입니다. `llama-bench` 표는 llama.cpp 자체가 3회 반복을 요약한 값입니다.

**짧은 코딩 프롬프트, 한 번에 하나씩**

| 실행 | 디코드 tok/s |
|---|---|
| MTP 드래프트 | 68.3 ± 0.7 |
| 드래프트 없음 | 40.5 ± 0.2 |
| 첫 토큰까지 걸린 시간 (실행 중앙값) | 292~320 ms |

**33K 토큰 프롬프트**

| 측정 항목 | 드래프트 없음 / MTP 드래프트 |
|---|---|
| 프리필 | 880 / 865 tok/s |
| 첫 토큰까지 걸린 시간 | 37.7 / 38.3초 |
| 그 이후 디코드 | 33.4 ± 0.7 / 54.7 ± 1.3 tok/s |
| 같은 프롬프트 재실행 (프리픽스 캐시) | 첫 토큰까지 86 / 91 ms; 디코드 32.9 / 54.2 tok/s |

- 콜드 MTP 요청 3회 중 1회는 멈췄습니다(첫 토큰까지 325초, 프리필 102 tok/s). 공유 머신의 부하 때문으로 보입니다. 위 중앙값은 거의 변하지 않지만(38.3초와 865 tok/s, 이 요청을 빼면 38.2초와 869), 평균을 썼다면 크게 왜곡됐을 것입니다.

**llama.cpp 자체 `llama-bench`** (드래프트 없음, 3회 반복, `-fa 1`)

| 테스트 | tok/s |
|---|---|
| 512토큰 프리필, 빈 컨텍스트 | 1,210 ± 63 |
| 128토큰 디코드, 빈 컨텍스트 | 40.8 ± 1.6 |
| 4K 이후 512토큰 프리필 | 1,157 ± 25 |
| 4K 이후 128토큰 디코드 | 39.7 ± 0.7 |
| 32K 이후 512토큰 프리필 | 751 ± 12 |
| 32K 이후 128토큰 디코드 | 33.8 ± 0.8 |

- MTP 드래프트의 채택률은 86%였고(전체 실행에서 드래프트 토큰 5,851개 중 5,038개 채택), 기본 디코드 대비 1.7배였습니다.
- `llama-bench`와 `speed.py`는 서로 맞습니다. 짧은 컨텍스트에서 기본 약 40 tok/s, 32K에서 약 33~34 tok/s입니다.
- 서버 로그에는 이 장치에서 K/V 행에 대한 통합 플래시 어텐션(fused flash attention)이 지원되지 않아 비활성화됐다는 경고가 있었습니다(레이어 3, MTP 실행에서는 레이어 40도 포함; "usually due to missing support", 보통 지원이 빠져 있어서 생깁니다). 이 빌드에서 긴 프롬프트의 프리필이 느려지는 원인일 수 있습니다.
- AMD 자체의 llama.cpp ROCm 수치(공식)와 비교하면:
  - 기본 디코드: 여기서는 40.5, AMD는 37.15.
  - 약 32K에서 첫 토큰까지 걸린 시간: 여기서는 37.7~38.3초, AMD는 39.34초.
  - MTP 적용 시: 여기서는 68.3, AMD의 48.56보다 높습니다. 드래프트 설정과 프롬프트가 두 실행 사이에 다를 수 있습니다.

### 직접 돌려보기

```bash
git clone --depth 1 https://github.com/incoai/splash /tmp/splash-src   # speed.py
python3 /tmp/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 \
  --concurrency 1 --nonce my-box --out my-box.json
```

위 셋업에 맞춰 먼저 `llama-server`를 실행하세요(드래프트 실행이면 MTP 플래그를 추가하세요).

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지입니다. 직접 열어서 확인했습니다:

1. <https://unsloth.ai/docs/models/qwen4>
2. <https://gpuwerk.com/docs/benchmarks/>
3. <https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html>
4. <https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/>
5. <https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/>
6. <https://www.nvidia.com/en-us/products/workstations/dgx-spark/>
7. <https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/>
8. <https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html>
9. <https://github.com/ggml-org/llama.cpp/pull/33626>
10. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md>
11. <https://github.com/ggml-org/llama.cpp/issues/34651>
12. <https://github.com/lide4144/qwen4-gfx1151-engine>
13. <https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py>

---

[🏠 홈](../README.md) · [◀ 내 도구에서 로컬 모델(local model) 사용하기](14-local-tools.md) · [개인정보 보호(privacy): 내 데이터를 믿고 맡겨도 될까요? ▶](16-privacy.md)

<sub>최종 업데이트 12/18/26. 공개 출처만 사용했습니다.</sub>

[🏠 首页](../README.md) · [◀ 在自己的电脑上运行模型](10-run-locally.md) · [在 AMD 上运行模型（Radeon、Ryzen AI） ▶](12-local-amd.md)

# 🟩 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）

本指南介绍如何在自己的 NVIDIA GPU 上运行免费、开放权重（open weights）的大语言模型，涵盖 Windows 11 或 Linux（Ubuntu 24.04），使用 Ollama、LM Studio、llama.cpp 和 vLLM，以及 NVIDIA DGX Spark（GB10）。

> 🧭 本文属于[在自己的电脑上运行模型](10-run-locally.md)系列。同系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度对比：AMD 与 NVIDIA 迷你主机](15-qwen4-on-pcs.md)

最后核对：12/18/26。以下版本和数字均为该日期的最新情况，依赖具体版本前请先重新核对发布页面。

> 📑 **本页内容：** [1. 检查你的 GPU 和显存，并选择合适大小的模型](#1-检查你的-gpu-和显存并选择合适大小的模型) · [2. 安装并验证 NVIDIA 驱动](#2-安装并验证-nvidia-驱动) · [3. 推理引擎](#3-推理引擎) · [4. NVIDIA DGX Spark / GB10](#4-nvidia-dgx-spark--gb10) · [5. 需要注意的设置](#5-需要注意的设置) · [6. 故障排查](#6-故障排查) · [7. 我该买哪种硬件？](#7-我该买哪种硬件)

## 1. 检查你的 GPU 和显存，并选择合适大小的模型

**Windows**：打开任务管理器（Ctrl+Shift+Esc） > 性能（Performance）标签页 > GPU。"专用 GPU 内存（Dedicated GPU memory）"就是你的显存（[Microsoft DirectX 博客：任务管理器中的 GPU](https://devblogs.microsoft.com/directx/gpus-in-the-task-manager/)）。

**Linux 或 WSL2**，在已安装 NVIDIA 驱动的前提下：
```
nvidia-smi
```
该命令会显示 GPU 名称、驱动版本，以及总显存 / 已用显存。

### 大致估算规则

- 模型的下载体积（以及大致的显存需求）随参数量和量化（quantization）精度变化。Ollama 的模型库页面列出了其默认量化精度下的实际体积：
  - Llama 3.1（[ollama.com/library/llama3.1](https://ollama.com/library/llama3.1)）：
    - 8B：4.9 GB
    - 70B：43 GB
    - 405B：243 GB
  - Qwen3（[ollama.com/library/qwen3](https://ollama.com/library/qwen3)）：
    - 8B：5.2 GB
    - 14B：9.3 GB
    - 30B（MoE）：19 GB
    - 32B：20 GB
    - 235B：142 GB
  - gpt-oss（[ollama.com/library/gpt-oss](https://ollama.com/library/gpt-oss)）：
    - 20B：14 GB
    - 120B：65 GB
- 除了权重本身，你还需要为 KV 缓存（随上下文窗口长度增长）以及操作系统/驱动开销预留余量。
  - Ollama 的默认上下文窗口（context window）长度随显存变化：低于 24 GiB 时为 4K，24 GiB 到 48 GiB 之间为 32K，48 GiB 及以上为 256K（[Ollama 上下文长度文档](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)）。
- 量化：LM Studio 的文档指出，位数更低的量化（例如 Q3_K_S）体积更小，但会牺牲一些质量，建议在机器条件允许的情况下选择 4-bit 或更高精度（[LM Studio：下载 LLM](https://lmstudio.ai/docs/app/basics/download-model)）。

### 按显存大小划分的实际起点（基于上述数字）

| 显存 | 通常能跑的模型 |
|---|---|
| 8 GB | 4-bit 的 7-8B 模型（Llama 3.1 8B 为 4.9 GB，Qwen3 8B 为 5.2 GB） |
| 12 GB | 4-bit 的 8-14B 模型（Qwen3 14B 为 9.3 GB），短到中等长度上下文 |
| 16 GB | 轻松跑 14B，或 gpt-oss 20B（14 GB）加上适度的上下文 |
| 24 GB | 最多约 32B 稠密模型（Qwen3 32B 为 20 GB）或 30B MoE 模型（19 GB） |
| 32 GB | 更长上下文的 32B 稠密模型，或 2-bit 的 70B 量化版本（Llama 3.1 70B 的 q2_K 版本在 [Ollama](https://ollama.com/library/llama3.1/tags) 上为 26 GB），上下文较短 |
| 128 GB（DGX Spark，GB10 统一内存） | 根据 NVIDIA 的说法，可微调（fine-tuning）最多 70B 参数的模型，推理最多 200B 参数的模型（[DGX Spark 产品页](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)） |

这些只是起点，不是保证。要为 KV 缓存留出显存余量，先做一次测试运行确认,如果遇到内存不足（out-of-memory）错误，就降低量化精度或缩短上下文长度。

![上述每个模型下载体积的柱状图（Llama 3.1、Qwen3、gpt-oss），对数坐标，并标出 8、12、16、24、32 和 128 GB 显存分档的虚线](../images/p11_vram_fit.png)

## 2. 安装并验证 NVIDIA 驱动

### Windows 11
- 安装 NVIDIA app，它会提供 GeForce Game Ready 和 NVIDIA Studio 驱动（[NVIDIA app](https://www.nvidia.com/en-us/software/nvidia-app/)），或从 [nvidia.com/drivers](https://www.nvidia.com/drivers/) 下载驱动。
- 最低驱动版本要求：
  - Windows 上的 Ollama：需要 NVIDIA 驱动 551.61 或更新版本（[Ollama Windows 文档](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)）。
  - 任何基于 CUDA 13.x 构建的软件（例如 llama.cpp 的 CUDA 13.5 构建版）：需要驱动 580 或更新版本（[CUDA Toolkit 发行说明](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)）。
- 安装完成后，打开 PowerShell 并运行：
```
nvidia-smi
```
确认它能列出你的 GPU 和驱动版本。

### Linux（Ubuntu 24.04）
Ubuntu 的文档建议使用 `ubuntu-drivers` 工具，尤其是在启用了 Secure Boot 的情况下，因为它默认只安装预构建的已签名驱动；来自其他来源的驱动可能会覆盖它们并破坏 Secure Boot（[Ubuntu Server：NVIDIA 驱动安装](https://ubuntu.com/server/docs/how-to/graphics/install-nvidia-drivers/)）：
```
sudo apt update && sudo apt upgrade
sudo reboot
```
重启后，安装驱动并再次重启：
```
sudo ubuntu-drivers list
sudo ubuntu-drivers install
sudo reboot
```
- 对于服务器或纯计算用途的机器，改用 `sudo ubuntu-drivers list --gpgpu` 以及 `-server` 驱动包（同一 Ubuntu 页面）。

重启后，验证：
```
nvidia-smi
```

### 驱动版本与 CUDA 版本
- CUDA 13.x 应用需要驱动 580 或更新版本；CUDA 12.x 应用需要 525 或更新版本（[CUDA Toolkit 发行说明](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)）。
- vLLM v0.35.0 的 wheel 包是基于 CUDA 13.2 构建的，因此 vLLM 需要驱动 580 或更新版本（[vLLM v0.35.0 发布说明](https://github.com/vllm-project/vllm/releases/tag/v0.35.0)）。

### 每个引擎是否都需要 CUDA Toolkit？

- **Ollama**：不需要。你只需要 GPU 驱动；Windows 版下载包已包含 NVIDIA GPU 库，Linux 文档中的 CUDA 安装步骤被标记为可选（[Ollama Windows 文档](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)；[Ollama Linux 文档](https://github.com/ollama/ollama/blob/main/docs/linux.mdx)）。
- **LM Studio**：不需要。它会自己下载和管理推理运行时（`lms runtime ls` 可列出这些运行时）（[LM Studio：lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)）。
- **llama.cpp**：只有自己从源码构建时才需要。
  - 预构建的 CUDA 压缩包都配有对应的 `cudart-llama-*` 运行时包（[llama.cpp 发布页](https://github.com/ggml-org/llama.cpp/releases)）。
  - 使用 `-DGGML_CUDA=ON` 构建需要 CUDA Toolkit（[llama.cpp 构建文档](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)）。
- **vLLM**：不需要单独的工具包；该 wheel 包已包含预编译的 CUDA 二进制文件。但仍需要足够新、支持 CUDA 13.2 的驱动（见上文）。

## 3. 推理引擎

该选哪个引擎，取决于下面的设置和控制权衡：

```mermaid
flowchart TD
  A["想要最简单的设置，<br/>自动 GPU 卸载？"] -->|"是"| B["Ollama<br/>（不需要 CUDA Toolkit）"]
  A -->|"否，想要图形界面"| C["LM Studio<br/>（自行下载和管理<br/>运行时）"]
  A -->|"否，想要完全控制<br/>构建参数和卸载"| D["llama.cpp<br/>（预构建 CUDA 压缩包，<br/>或用 CUDA Toolkit 自行构建）"]
  A -->|"Linux，更大的 GPU，需要<br/>兼容 OpenAI 的服务器"| E["vLLM<br/>（仅限 Linux，计算能力<br/>7.5 或更高）"]
```

### Ollama

截至 12/18/26 的当前稳定版本：v0.40.24，发布于 12/17/26（[Ollama 发布页](https://github.com/ollama/ollama/releases)）。以 `-rc` 结尾的标签（例如 v0.40.24-rc1）是预发布版本。

**安装**

Windows 11（PowerShell，来自 [ollama.com/download/windows](https://ollama.com/download/windows)）：
```
irm https://ollama.com/install.ps1 | iex
```
或运行 `OllamaSetup.exe`，它会安装到你的账户下，无需管理员权限（[Ollama Windows 文档](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)）。

Linux：
```
curl -fsSL https://ollama.com/install.sh | sh
```
（[Ollama Linux 文档](https://github.com/ollama/ollama/blob/main/docs/linux.mdx)）

**首次运行**
```
ollama run llama3.1
```
这会下载模型（如果本地尚未存在）并启动一个聊天提示符。

**确认是否使用了 GPU**

在另一个终端，在模型已加载的情况下运行：
```
ollama ps
```
`PROCESSOR` 列显示 GPU/CPU 分配比例，例如 `100% GPU`；`CONTEXT` 列显示已分配的上下文长度（[Ollama 上下文长度文档](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)）。

**关键环境变量**（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）：
- `OLLAMA_CONTEXT_LENGTH`：覆盖默认的上下文窗口长度
  - 默认值取决于显存大小（见第 1 节）；常见问题文档仍写的是 4096，但更新的上下文长度页面给出了基于显存的表格。
- `OLLAMA_FLASH_ATTENTION`：当后端和设备支持时，Ollama 已经会自动使用 Flash Attention
  - `1` 强制开启，`0` 禁用。
- `OLLAMA_KV_CACHE_TYPE`：在启用 Flash Attention 时，对 K/V 缓存做量化以降低内存占用
  - `f16`：默认值，精度和内存占用都最高
  - `q8_0`：内存占用约为 `f16` 的 1/2，精度损失非常小（如果不用 `f16`，推荐使用这个）
  - `q4_0`：内存占用约为 1/4，精度损失中等偏小，在长上下文下更明显

如何设置这些变量（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）：
- Windows：从任务栏退出 Ollama，打开设置，搜索"环境变量"，选择"编辑账户的环境变量（Edit environment variables for your account）"，添加这些变量，然后重新启动 Ollama。
- Linux（安装脚本会把 Ollama 作为 systemd 服务运行）：运行 `sudo systemctl edit ollama.service`，在 `[Service]` 下添加：
```
[Service]
Environment="OLLAMA_CONTEXT_LENGTH=8192"
Environment="OLLAMA_KV_CACHE_TYPE=q8_0"
```
  然后：
```
sudo systemctl daemon-reload
sudo systemctl restart ollama
```

### LM Studio

**安装**：从 [lmstudio.ai/download](https://lmstudio.ai/download) 下载（[LM Studio 系统要求](https://lmstudio.ai/docs/app/system-requirements)）。
- Windows：x64 需要支持 AVX2 的 CPU；建议 16 GB 以上内存和 4 GB 以上专用显存。
- Linux：以 AppImage 形式发布；需要 Ubuntu 20.04 或更新版本，不过 LM Studio 表示高于 22 的版本"未经充分测试（not well tested）"。

**首次运行**：打开 LM Studio，使用 Discover 标签页（Ctrl+2）搜索模型（例如"qwen"），下载一个 GGUF 版本。如果机器条件允许，选择 4-bit 或更高精度选项（[LM Studio：下载 LLM](https://lmstudio.ai/docs/app/basics/download-model)）。

**通过 CLI 设置 GPU 卸载（offload）和上下文长度**：
```
lms load <model_key> --gpu max --context-length 8192
```
- `--gpu` 取值为 `0`-`1`（卸载比例）、`off` 或 `max`；不指定时 LM Studio 会自动选择
- `--context-length` 设置以 token 计的上下文窗口长度
- `--ttl` 在模型空闲 N 秒后将其卸载
（[LM Studio CLI：lms load](https://lmstudio.ai/docs/cli/local-models/load)）

**确认是否使用了 GPU**：
- `lms load --estimate-only <model_key>` 会在加载前打印预计的 GPU 内存占用（[LM Studio CLI：lms load](https://lmstudio.ai/docs/cli/local-models/load)）。
- `lms runtime ls` 列出已安装的运行时，`lms runtime select` 切换当前使用的运行时（[LM Studio：lms runtime](https://lmstudio.ai/docs/cli/runtime/runtime)）。
- 在聊天过程中运行 `nvidia-smi` 可以看到显存占用上升。

### llama.cpp

截至 12/17/26 的发布情况（[llama.cpp 发布页](https://github.com/ggml-org/llama.cpp/releases)）：
- 最新稳定版：v1.2.0，发布于 12/16/26。其发布页只有说明文字，二进制文件在对应的构建标签 [b13368](https://github.com/ggml-org/llama.cpp/releases/tag/b13368) 上。
- `b#####` 标签是滚动构建版本，标记为预发布版本，每天发布多次（截至 12/17/26 最新的是 b13435）。

**Windows：预构建二进制文件**：从 b13368 构建版本（或更新的 `b#####` 标签），下载以下两个文件到同一文件夹并解压：
- `llama-b13368-bin-win-cuda-13.5-x64.zip` 加上 `cudart-llama-bin-win-cuda-13.5-x64.zip`（驱动 580+），或
- `llama-b13368-bin-win-cuda-12.4-x64.zip` 加上 `cudart-llama-bin-win-cuda-12.4-x64.zip`，适用于较旧的驱动。

llama.cpp 官方文档中提到的其他 Windows 安装方式（[README](https://github.com/ggml-org/llama.cpp/blob/master/README.md)；[安装文档](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)）：
- `winget install llama.cpp`
- `irm https://llama.app/install.ps1 | iex`；该脚本只有在检测到已安装 CUDA Toolkit 时才会启用 CUDA，否则会提示你去安装。

**Linux**：同一发布页上还提供预构建的 `llama-b13368-bin-ubuntu-cuda-12.8-x64.tar.gz` 和 `-cuda-13.5-x64` 版本。若要从源码构建并启用 CUDA，先从 NVIDIA 的网络仓库安装构建工具和 CUDA Toolkit（[Linux 版 CUDA 安装指南](https://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html)）：
```
sudo apt install -y git cmake build-essential libssl-dev
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
sudo apt update
sudo apt install -y cuda-toolkit
export PATH=/usr/local/cuda/bin:$PATH
```
然后构建（[llama.cpp 构建文档](https://github.com/ggml-org/llama.cpp/blob/master/docs/build.md)）：
```
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
cmake -B build -DGGML_CUDA=ON
cmake --build build --config Release -j
```
- 默认情况下这会针对本机所在的 GPU 构建；添加 `-DGGML_NATIVE=OFF` 可以构建覆盖所有 CUDA GPU 的版本，或使用 `-DCMAKE_CUDA_ARCHITECTURES="86;89"` 这样的写法来指定具体架构（同一构建文档）。

**运行服务器**。Windows PowerShell，在你解压的文件夹中：
```
.\llama-server.exe -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
Linux，在 `llama.cpp` 源码文件夹中：
```
./build/bin/llama-server -hf ggml-org/gemma-3-1b-it-GGUF -ngl 99 -c 8192 -fa auto
```
（[llama.cpp 服务器文档](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）
- `-hf` 从 Hugging Face 仓库下载 GGUF 文件（默认量化精度 Q4_K_M）
- `-ngl`（`--gpu-layers`）设置有多少层放入显存：可以是具体数字、`auto`（默认）或 `all`
- `-c` 设置以 token 计的上下文长度（默认 `0`，即使用模型自身的数值）
- `-fa`（`--flash-attn`）取值为 `on`、`off` 或 `auto`（默认 `auto`）
- Jinja 聊天模板引擎默认开启，因此不需要 `--jinja`
- 服务器默认监听 `http://127.0.0.1:9931`（不是 8080）；打开该 URL 即可使用内置聊天应用

**确认是否使用了 GPU**：启动日志会列出 CUDA 设备以及卸载了多少层；在请求过程中运行 `nvidia-smi` 可以看到显存占用和利用率上升。

### vLLM（Linux，适合更大的 GPU）

截至 12/17/26 的当前版本：v0.35.0，发布于 12/8/26（[vLLM 发布页](https://github.com/vllm-project/vllm/releases)）。
- 其 PyPI wheel 包和默认 Docker 镜像从 CUDA 13.0 升级到了 CUDA 13.2（[v0.35.0 发布说明](https://github.com/vllm-project/vllm/releases/tag/v0.35.0)）。
- v0.32.0 是最后一个提供 CUDA 12.9 wheel 包的版本；之后的版本需要支持 CUDA 13 的驱动（[vLLM GPU 安装文档](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)）。

**要求**（[vLLM GPU 安装文档](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/)）：
- Linux，Python 3.11 到 3.14
- 计算能力（compute capability）7.5 或更高的 GPU（例如 T4、RTX 20 系列及更新、A100、L4、H100、B200）
- 不原生支持 Windows；需使用 WSL2

**安装**（同一文档和发布说明）。如果你还没有 `uv`，先安装它（[uv 安装文档](https://docs.astral.sh/uv/getting-started/installation/)）：
```
curl -LsSf https://astral.sh/uv/install.sh | sh
```
然后打开一个新的 shell 并运行：
```
uv venv --python 3.12 --seed --managed-python
source .venv/bin/activate
uv pip install vllm --torch-backend=auto
vllm download-kernels
```
- 或者直接用 pip：`pip install vllm`（v0.35.0 的 PyPI wheel 包面向 CUDA 13.2），然后执行 `vllm download-kernels`。
- `vllm download-kernels` 用于获取预编译的 FlashInfer 内核；如果没有这些内核，vLLM 会在启动时编译内核，这可能会多花几分钟时间，在 Blackwell 架构上尤其明显。

**启动一个模型服务**：
```
vllm serve Qwen/Qwen2.5-1.5B-Instruct
```
这会在 `http://localhost:8000` 启动一个兼容 OpenAI 的 API 服务器（[vLLM 快速开始](https://docs.vllm.ai/en/latest/getting_started/quickstart/)）。

### 可选：在 Windows 上使用 WSL2 和 Docker

**带 CUDA 的 WSL2**（[WSL 上的 CUDA 用户指南](https://docs.nvidia.com/cuda/wsl-user-guide/index.html)）：
- 只安装 Windows 版的 NVIDIA 驱动；NVIDIA 表示不要在 WSL 内部安装任何 Linux 显示驱动。
- 然后，以"以管理员身份运行（Run as administrator）"打开 PowerShell（[Microsoft：安装 WSL](https://learn.microsoft.com/en-us/windows/wsl/install)），安装完成后重启 Windows：
```
wsl.exe --install
wsl.exe --update
```
- 如果你需要在 WSL 内部使用 CUDA Toolkit，请从 NVIDIA 对应发行版的仓库安装 `cuda-toolkit` 包（旧的 WSL-Ubuntu 仓库已弃用，最高只支持到 CUDA 13.3）。

**配合 NVIDIA Container Toolkit 使用 Docker**（Ubuntu，包括 WSL2 内的 Ubuntu）（[NVIDIA Container Toolkit 安装指南](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html)）：
- 先按照 Docker 的 Ubuntu 指南安装 Docker Engine（该指南将 Ubuntu 24.04 列为受支持系统）（[Docker：在 Ubuntu 上安装 Docker Engine](https://docs.docker.com/engine/install/ubuntu/)）。
- 然后添加该工具包，并让 Docker 使用它：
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
- NVIDIA 的指南固定了一个具体版本号（截至 12/17/26 为 1.20.3-1）；上面不指定版本的安装方式会取最新版本。

运行 llama.cpp 的服务器容器并启用 GPU 访问，改编自 [llama.cpp 服务器文档](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)（将 `/path/to/models` 和 `model.gguf` 替换为你自己的文件夹和文件名）：
```
docker run -p 8080:8080 -v /path/to/models:/models --gpus all ghcr.io/ggml-org/llama.cpp:server-cuda -m /models/model.gguf -c 8192 --host 0.0.0.0 --port 8080 --n-gpu-layers 99
```

## 4. NVIDIA DGX Spark / GB10

它是什么（[NVIDIA DGX Spark 产品页](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)）：
- 基于 GB10 Grace Blackwell 超级芯片（Superchip）打造的紧凑型桌面 AI 系统
- 最多 20 核的 Grace CPU，最高可达 1 petaFLOP 的 FP4 AI 算力
- 128 GB 一致性统一内存（64 GB 配置仅通过 OEM 合作伙伴渠道销售）
- NVIDIA 给出的数字：单台 128 GB 设备可微调最多 70B 参数的模型，推理最多 200B 参数的模型（64 GB 配置下最多 100B）；最多可通过 ConnectX 网络连接四台设备
- 出厂预装 DGX OS，即 NVIDIA 基于 Ubuntu 的 Linux 发行版
- GB10 的计算能力为 12.1，在 Ollama 的受支持列表中（[Ollama GPU 文档](https://github.com/ollama/ollama/blob/main/docs/gpu.mdx)）

NVIDIA 在 [build.nvidia.com/spark](https://build.nvidia.com/spark) 发布了逐步操作手册（playbook），包括：
- "Open WebUI and Ollama"（[操作手册](https://build.nvidia.com/spark/open-webui)）
- "Serve LLMs with vLLM on One Device"（[操作手册](https://build.nvidia.com/spark/vllm)）
- "Serve LLMs with LM Studio" 以及一份 llama.cpp 操作手册（[操作手册](https://build.nvidia.com/spark/llama-cpp)）

**在 GB10 上使用 llama.cpp：需要自行为 `sm_121` 构建。** NVIDIA 的 llama.cpp 操作手册会针对 GB10 的架构从源码构建（[NVIDIA dgx-spark-playbooks：llama.cpp README](https://github.com/NVIDIA/dgx-spark-playbooks/blob/main/nvidia/llama-cpp/README.md)）：
```
sudo apt update
sudo apt install -y git clang cmake libcurl4-openssl-dev libssl-dev
git clone https://github.com/ggml-org/llama.cpp ~/llama.cpp
cd ~/llama.cpp
cmake -B build -DGGML_NATIVE=ON -DGGML_CUDA=ON -DGGML_CURL=ON -DGGML_RPC=ON -DCMAKE_CUDA_ARCHITECTURES=121a-real
cmake --build build --config Release --target llama-server -j
```
- 构建大约需要 5-10 分钟；`llama-server` 会生成在 `build/bin/` 目录下。
- 如果 CMake 报告"CUDA not found"，运行 `export PATH=/usr/local/cuda/bin:$PATH`，然后从一个干净的构建目录重新运行（同一操作手册）。

**来自一个已提交的 llama.cpp issue 的提醒（提交于 12/14/26）**（[ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651)）：
- 如果某次构建的 `CMAKE_CUDA_ARCHITECTURES` 只到 `1200`/`120a`（不含 `1210`），每次 GB10 进程启动时都会静默地为每个 CUDA 内核即时（JIT）编译 Hopper 架构的 `compute_90` PTX 代码。
- 这会使 GB10 专属的代码路径失效,且没有明确的报错提示。
- 报告者通过三种方式确认了这一点：
  - `llama-server -lv 4` 记录的已编译架构列表中没有 `1210`
  - `cuobjdump` 显示没有 `sm_121` 代码
  - 设置 `CUDA_DISABLE_PTX_JIT=1` 会导致运行直接中止
- 在一个 35B-A3B Q4_K_M 模型上，他们观察到 113 秒的冷启动预热时间和约 29-31 tok/s 的解码速度,他们认为这远低于原生 `sm_121` 架构应有的速度。
- 结论：在 GB10 上，应将 `CMAKE_CUDA_ARCHITECTURES` 设置为包含 GB10（按操作手册写 `121a-real`，或按其故障排查表写 `121`），并用 `llama-server -lv 4` 检查实际编译的架构。

```mermaid
flowchart TD
  A["为 GB10 构建 llama.cpp<br/>（-DCMAKE_CUDA_ARCHITECTURES=121a-real）"] --> B["检查：llama-server -lv 4"]
  B --> C{"已编译架构<br/>是否包含 1210？"}
  C -->|"是"| D["原生 sm_121 路径，<br/>速度正常"]
  C -->|"否，止步于 1200/120a"| E["静默地即时（JIT）编译<br/>compute_90 PTX<br/>（远低于预期速度）"]
  E --> F["用包含 GB10 的架构列表<br/>重新构建<br/>（121a-real 或 121）"]
```

## 5. 需要注意的设置

- **GPU 卸载（offload）/ 层数**：有多少层放在显存里，多少层放在系统内存里。
  - llama.cpp：`-ngl`（默认 `auto`）（[llama.cpp 服务器文档](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）
  - LM Studio：`--gpu` 比例、`max` 或 `off`（[LM Studio CLI](https://lmstudio.ai/docs/cli/local-models/load)）
  - Ollama：自动处理；在 `ollama ps` 的 `PROCESSOR` 列查看结果
- **上下文长度与显存的关系**：上下文越长，KV 缓存越大。Ollama 基于显存的默认值（低于 24 GiB 为 4K，24 到 48 GiB 为 32K，48 GiB 及以上为 256K）是一个合理的参考（[Ollama 上下文长度文档](https://github.com/ollama/ollama/blob/main/docs/context-length.mdx)）。
- **Flash attention**：随着上下文增长，能降低内存占用。
  - Ollama：`OLLAMA_FLASH_ATTENTION`（支持时自动启用）（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）
  - llama.cpp：`-fa`（默认 `auto`）
  - LM Studio：`flashAttention` 加载设置项（[LM Studio SDK：加载配置](https://github.com/lmstudio-ai/docs/blob/main/1_python/_7_api-reference/llm-load-model-config.md)）
- **KV 缓存量化**：以少量精度换取更小的 KV 缓存,从而能容纳更长的上下文。
  - Ollama：`OLLAMA_KV_CACHE_TYPE`（`f16`/`q8_0`/`q4_0`）
  - llama.cpp：`-ctk`/`--cache-type-k` 和 `-ctv`/`--cache-type-v`（例如 `q8_0`；默认 `f16`）
- **多 GPU**：llama.cpp 的 `-sm`/`--split-mode` 取值为 `none`（单个 GPU）、`layer`（默认）、`row` 或 `tensor`（实验性）（[llama.cpp 服务器文档](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。

## 6. 故障排查

- **模型退回到 CPU / 显示 0% GPU**：
  - 检查 `nvidia-smi` 是否能看到这块显卡。
  - Ollama：查看 `ollama ps` 的 `PROCESSOR` 列。
  - LM Studio：用 `lms runtime ls` 查看已安装的运行时，用 `lms runtime select` 切换。
  - llama.cpp：检查启动日志里是否有 CUDA 设备,而不只是 CPU；确认你下载的是 `cuda` 版本以及对应的 `cudart` 包。
- **内存不足**：
  - 使用更小的量化精度（例如从 Q8 换成 Q4）。
  - 缩短上下文（`-c`、`--context-length`、`OLLAMA_CONTEXT_LENGTH`）。
  - 减少 GPU 卸载层数（`-ngl`、`--gpu 0.5`）。
  - 对 KV 缓存做量化（`OLLAMA_KV_CACHE_TYPE=q8_0`，或 llama.cpp 的 `-ctk q8_0 -ctv q8_0`）。
- **在受支持的 GPU 上生成速度仍然很慢**：
  - 确认模型已完全卸载到 GPU（`-ngl all`、`--gpu max`、`ollama ps` 中显示 `100% GPU`）。
  - 确认 flash attention 已开启（`-fa on`、`OLLAMA_FLASH_ATTENTION=1`）。
  - vLLM：每次安装或升级后都运行 `vllm download-kernels`。
- **驱动版本过旧**：
  - CUDA 13.x 构建版本（vLLM v0.35.0、llama.cpp 的 `cuda-13.5` 压缩包）需要驱动 580+；Windows 上的 Ollama 需要 551.61+（[CUDA Toolkit 发行说明](https://docs.nvidia.com/cuda/cuda-toolkit-release-notes/index.html)；[Ollama Windows 文档](https://github.com/ollama/ollama/blob/main/docs/windows.mdx)）。
  - 用 `nvidia-smi` 检查你的驱动版本；在较旧的驱动上,改用 llama.cpp 的 `cuda-12.4` Windows 压缩包或 vLLM 0.32.0（CUDA 12.9）。
- **GB10 / DGX Spark 静默变慢**：参见第 4 节中的 `sm_121` 注意事项；用 `llama-server -lv 4` 检查已编译的架构，或用 `121a-real` 重新构建。

## 7. 我该买哪种硬件？

核对于 12/18/26。价格每周都在变（仅 2026 年的内存短缺就让大多数 128 GB 系统涨价 50% 到 100%），购买前请重新核对每个价格。

- **[NVIDIA DGX Spark](https://www.nvidia.com/en-us/products/workstations/dgx-spark/) 及其 OEM 同款（同样的 GB10 芯片，128 GB，273 GB/s）**
  - NVIDIA Founders Edition 128 GB/4 TB：约 $6,950（发布时为 $3,999）。
  - 搭载同款芯片的 OEM 整机：[联想 ThinkStation PGX](https://www.bhphotovideo.com/c/product/1927563-REG/lenovo_30kl0002us_thinkstation_pgx_small_form.html) 约 $5,859 起（目前已知的最低报价）；[华硕 Ascent GX10](https://www.spheron.network/blog/dgx-spark-alternatives-dell-asus-hp-lenovo-gb10-compared-2026/) $5,999（1 TB）；搭载 GB10 的 Dell Pro Precision 约 $8,103；HP ZGX Nano G1n $7,699；MSI EdgeXpert $7,999。
  - 预填充（prefill）速度快（最高 1 PFLOP FP4），但解码受带宽限制：[gpt-oss-120b 约 50 到 59 tok/s，稠密模型 Llama 3.1 70B 在 4-bit 下仅约 4.4 到 6 tok/s](https://github.com/ggml-org/llama.cpp/discussions/16578)。
  - 适合用于 CUDA 开发、微调（fine-tuning），或为将来要跑在 NVIDIA 服务器上的代码做原型；如果你主要是和大型稠密模型聊天，可以跳过它。
- **[NVIDIA RTX PRO 6000 Blackwell](https://www.nvidia.com/en-us/products/workstations/professional-desktop-gpus/rtx-pro-6000/) 工作站整机（96 GB）**
  - 1,792 GB/s，24,064 个 CUDA 核心；发布价 $8,565，[截至 12/13/26 市场价约 $15,000 到 $16,399](https://www.thundercompute.com/blog/nvidia-rtx-pro-6000-pricing)（不含其余整机部件）。
  - [gpt-oss-120b 约 182 tok/s，Llama 70B 约 28 tok/s](https://www.hardware-corner.net/gpu-ranking-local-llm/)；可将 gpt-oss-120b 完全放入显存运行。如果速度和桌面端微调最重要，这是单 GPU 方案中的最佳选择。
- **NVIDIA RTX 5090 桌面整机（32 GB，1,792 GB/s）**：对于能放进 32 GB 显存的模型（最多约 30B 稠密模型或 30B 级别的 MoE 模型），这是速度最快的选择。更大的模型会溢出到系统内存；[gpt-oss-120b 的结果在 25 到 112 tok/s 之间](https://www.hardware-corner.net/rtx-5090-llm-benchmarks/)，具体取决于卸载（offload）设置。
- **NVIDIA 笔记本电脑（显存上限 24 GB）**
  - [RTX 5090 笔记本电脑 GPU](https://llmconfigurator.com/en/gpu/rtx-5090-laptop)：在 7B Q4 模型上约 157 tok/s（约为桌面版显卡的一半）；一篇评测中显示在电池供电下解码速度下降 40% 到 50%；70B 级别的模型需要大量卸载。
  - [RTX PRO 5000 Blackwell 笔记本电脑 GPU](https://www.notebookcheck.net/Nvidia-RTX-PRO-5000-Blackwell-Generation-Laptop-Benchmarks-and-Specs.996483.0.html)（24 GB ECC，896 GB/s）：搭载于联想 ThinkPad P16 Gen 3、HP ZBook Fury G1i、Dell Pro Max 16 Plus；Dell 机型起价 $4,190。
  - [NVIDIA N1X "RTX Spark" 笔记本电脑](https://www.tomshardware.com/laptops/nvidia-rtx-spark-devices-are-now-officially-on-sale-secure-the-surface-laptop-ultra-or-other-rtx-spark-laptops-here-starting-at-usd2-599-where-to-buy-pricing-and-availability-revealed-on-several-models)（GB10 级别的 Arm 芯片，Windows on Arm）：自 10/16/26 起开售，起价 $2,599（例如 Surface Laptop Ultra）；目前尚无独立的 LLM 基准测试。
- **[NVIDIA DGX Station](https://www.tomshardware.com/desktops/nvidias-gb300-powered-dgx-station-desktop-tower-listed-for-nearly-usd100-000-online-enterprise-ai-powerhouse-now-available-to-buy-for-mere-mortals-with-lots-of-cash)（GB300 Grace Blackwell Ultra，748 GB 一致性内存）**：NVIDIA 没有公布官方售价；OEM 整机（Supermicro、华硕、Bizon、HP ZGX Fury G1n、Dell）价格约 $99,000 到 $160,000。面向团队，而非个人。
- **预算指南**：约 $6,000 到 $7,000 可以买到 DGX Spark 或 OEM 的 GB10 整机，适合必须使用 CUDA 的工作；RTX PRO 6000 工作站是仍能放在桌下的最快单机方案；需要长提示词的智能体编程（agentic coding）更适合 DGX Spark 较快的预填充速度,同时为最难的任务保留一个云端模型。

## 📚 来源

本节引用的每个公开页面，均已逐一打开核对：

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

[🏠 首页](../README.md) · [◀ 在自己的电脑上运行模型](10-run-locally.md) · [在 AMD 上运行模型（Radeon、Ryzen AI） ▶](12-local-amd.md)

<sub>最后更新 12/18/26。仅使用公开来源。</sub>

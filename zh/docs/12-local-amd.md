[🏠 首页](../README.md) · [◀ 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](11-local-nvidia.md) · [在 Mac（Apple silicon）上运行模型 ▶](13-local-mac.md)

# 🟥 在 AMD（Radeon、Ryzen AI）上运行模型

涵盖 Radeon 桌面 GPU、带统一内存（unified memory）的 Ryzen AI Max+（Strix Halo）迷你主机和笔记本，以及 Ryzen AI 300 系列笔记本。支持 Windows 11 和 Linux（Ubuntu 24.04）。内容核对至 12/18/26。

> 🧭 本页属于[在自己的电脑上运行模型](10-run-locally.md)系列。同一节：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度实测：AMD 对比 NVIDIA 迷你主机](15-qwen4-on-pcs.md)

- 许可说明：本页提到的引擎（llama.cpp、Ollama、Lemonade Server、vLLM、ROCm）均为开源。
  - 例外：LM Studio 桌面应用可以免费下载，但遵循其自己的[应用条款](https://lmstudio.ai/app-terms)；Adrenalin 显卡驱动是厂商软件。

> 📑 **本页内容：** [1. 确认你的硬件和内存](#1-确认你的硬件和内存) · [2. Windows 11 设置](#2-windows-11-设置) · [3. Linux（Ubuntu 24.04）：安装 ROCm](#3-linuxubuntu-2404安装-rocm) · [4. Linux 上的引擎](#4-linux-上的引擎) · [5. Ryzen AI Max+（Strix Halo，gfx1151）专项说明](#5-ryzen-ai-maxstrix-halogfx1151专项说明) · [6. 关键设置与故障排查](#6-关键设置与故障排查) · [7. 该买什么硬件？](#7-该买什么硬件)

## 1. 确认你的硬件和内存

![柱状图：对比 GPU 和 APU 内存（RX 7900 XTX、RX 9070、Ryzen AI Max+ 395）与 4 位量化下大致能运行的模型大小](../images/p12_amd_memory.png)

第 1 步：先确认你有什么 GPU，以及它能用多少内存。

- Radeon 独立显卡（RX 7000 / RX 9000 系列）：显存（VRAM）是固定的，焊死在显卡上。
  - RX 7900 XTX：24 GB GDDR6，带宽最高 960 GB/s。[AMD 产品页](https://www.amd.com/en/products/graphics/desktops/radeon/7000-series/amd-radeon-rx-7900xtx.html)
  - RX 9070：16 GB GDDR6，带宽最高 640 GB/s，256 位接口。[AMD 产品页](https://www.amd.com/en/products/graphics/desktops/radeon/9000-series/amd-radeon-rx-9070.html)
- Ryzen AI Max+ 395（"Strix Halo"）：没有独立的显存芯片，与 CPU 共享系统 LPDDR5x 内存。
  - 官方规格：256 位 LPDDR5x，最大 128 GB 内存，LPDDR5x-8000，集成 Radeon 8060S（40 个图形核心）。[AMD 产品页](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)
  - GPU 能用多少这部分内存，取决于固件/驱动设置（Windows：第 2 节第 5 步）或 Linux 内核限制（第 5 节）。
- Ryzen AI 300 系列笔记本（非 Max+，例如 Ryzen AI 9 HX 375）：集成的 Radeon 显卡更小（Radeon 890M/880M/860M/840M），共享内存模式相同。

第 2 步：查看系统当前报告的信息（Linux）。

- 用厂商工具 `amd-smi` 查看显存和内存使用情况：
  ```
  amd-smi static --vram
  amd-smi monitor --vram-usage
  amd-smi process
  ```
  - `amd-smi process` 会列出每个 GPU 进程的 GTT（共享内存）和显存使用情况。[ROCm amd-smi 文档](https://rocm.docs.amd.com/projects/amdsmi/en/latest/how-to/amdsmi-cli-tool.html)
- 确认 ROCm 能检测到设备：`rocminfo`（见第 3 节）。
- 在 Strix Halo 上，ROCm RDNA3.5 优化页面解释了内存划分方式：
  - 没有独立的显存池，内存通过 GART/GTT 映射。
  - GTT 是 PyTorch 等 AI/计算工作负载使用的内存池。
  - 默认情况下 GTT 上限约为系统总内存的 50%。[ROCm RDNA3.5 系统优化](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

第 3 步：粗略的容量估算指南。

- 量化（quantization）会降低模型权重的精度，从而缩小模型体积；llama.cpp 的量化文档指出，这可能会以困惑度（perplexity）或 KL 散度衡量的方式损失一些准确性。[llama.cpp quantize README](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/tools/quantize/README.md)
- 经验估算（不是官方数据表）：
  - 8 位权重：每个参数约 1 字节；4 位：约半字节，再加上上下文（KV 缓存）需要的额外空间。
  - 4 位量化的 7-8B 模型大约需要 5-6 GB 空闲内存，所以 8 GB 以上的显卡会比较轻松。
  - 4 位量化的 70B 模型大约需要 40 GB 以上，因此需要多块 GPU，或者像 128 GB 的 Strix Halo 主机那样的大容量统一内存设备。
- Ollama 会根据可用显存自动选择默认上下文长度（context length），更长的上下文需要在权重之外占用更多内存：[Ollama 上下文长度文档](https://docs.ollama.com/context-length)
  - 显存低于 24 GiB：4k 上下文。
  - 24-48 GiB：32k 上下文。
  - 48 GiB 以上：256k 上下文。

![柱状图：Ollama 默认上下文长度（4k、32k、256k）按可用显存档位划分](../images/p12_amd_context.png)

## 2. Windows 11 设置

### 第 1 步：安装 AMD 显卡驱动

1. 从 AMD 驱动与支持页面下载适用于你显卡的 AMD Software: Adrenalin Edition。[AMD 驱动与支持](https://www.amd.com/en/support/download/drivers.html)
2. 运行下载的文件，点击"Yes"解压，让安装程序检查兼容性，然后选择 Accept & Express Install（或 Custom Install）。[AMD 安装说明（更新于 2/9/26）](https://www.amd.com/en/resources/support-articles/faqs/RSX2-INSTALL.html)
   - 支持 Windows 11 21H2 及更高版本，以及 Windows 10 64 位 1809 及更高版本。
3. 提示重启时请重启。

### 第 2 步：LM Studio

1. 从 lmstudio.ai 下载 LM Studio 并正常安装。截至 12/17/26 的最新版本为 0.4.31。[LM Studio 更新日志](https://lmstudio.ai/changelog/lmstudio)
2. Windows 系统要求：[LM Studio 系统要求](https://lmstudio.ai/docs/app/system-requirements)
   - 支持 AVX2 的 x64 CPU（必需），或 ARM（Snapdragon X Elite）。
   - 建议 16 GB 以上内存；建议至少 4 GB 专用显存。
3. 引擎（"runtimes"）：LM Studio 内置了 Vulkan 和 ROCm 两种变体的 llama.cpp 引擎。
   - Vulkan llama.cpp 引擎：在 0.3.32 更新说明（11/19/25）中提到。[LM Studio 0.3.32](https://lmstudio.ai/blog/lmstudio-v0.3.32)
   - ROCm 运行时：0.4.27（10/29/26）新增了 Radeon 8065S 检测，以适配 ROCm 运行时。[LM Studio 更新日志](https://lmstudio.ai/changelog/lmstudio)
   - 自 0.4.29（11/25/26）起，可以在 Load 设置中按模型覆盖引擎和版本。
   - 可以在应用内用 Ctrl+Shift+R 管理运行时，也可以用命令行 `lms runtime ls`、`lms runtime get`、`lms runtime select`、`lms runtime remove`、`lms runtime update`。[LM Studio 运行时 CLI 文档](https://lmstudio.ai/docs/cli/runtime/runtime)
4. 加载模型时，设置 GPU offload 把层放到 GPU 上运行。

### 第 3 步：Windows 上的 Ollama

1. 安装：在 PowerShell 中运行 `irm https://ollama.com/install.ps1 | iex`，或从 ollama.com 下载 OllamaSetup.exe。[Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
   - 截至 12/18/26 的最新稳定版为 v0.40.24（12/17/26）。[Ollama releases](https://github.com/ollama/ollama/releases)
2. 在 Windows 上，Ollama 需要支持 AMD ROCm v7 / HIP7 的驱动堆栈，其 Windows ROCm 支持列表比 Linux 短：[Ollama GPU 文档](https://docs.ollama.com/gpu)
   - Radeon RX：7900 XTX、7900 XT、7900 GRE、7800 XT、7700 XT、7600 XT、7600。
   - Radeon PRO：W7900、W7800、W7700、W7600、W7500。
   - RX 9000 系列和 Ryzen AI Max+ 395 只出现在 Linux ROCm 表格中。
3. 同一份文档提到，Windows 和 Linux 上还可以通过 Vulkan 获得额外的 GPU 支持（默认启用），大多数 Windows 显卡驱动都包含 Vulkan。这是 Windows ROCm 列表中缺失的 Radeon 显卡的替代路径。

### 第 4 步：Lemonade Server（开源）

1. Lemonade 是一个本地 AI 服务器，可在你自己的 GPU 和 NPU 上运行聊天、编程、语音和图像模型。[Lemonade GitHub README](https://github.com/lemonade-sdk/lemonade)
2. 截至 12/17/26 的最新稳定版为 v2026.51.5（12/16/26）；`candidate-*` 标签是预发布版。[Lemonade releases](https://github.com/lemonade-sdk/lemonade/releases)
3. 在 Windows 上用 [Lemonade MSI 安装程序](https://github.com/lemonade-sdk/lemonade/releases/latest/download/lemonade.msi) 安装。也提供 Linux、macOS、Docker 和源码安装方式。
4. llama.cpp 模型的后端（Windows 和 Linux）：
   - `vulkan`：x86_64 CPU、AMD 集成显卡、AMD 独立显卡。
   - `rocm`：ROCm 支持的 AMD 显卡。
   - `npu`：XDNA2 NPU，适用于支持的模型。
5. 它在 `http://localhost:13305/v1` 提供 OpenAI 兼容的 API，所以任何 OpenAI 客户端库都可以指向它；还提供 Anthropic 兼容和 Ollama 兼容的 API。

### 第 5 步：Windows 上的 Ryzen AI Max+：Variable Graphics Memory

- 来源：[AMD VGM / VRAM / AI 模型大小 FAQ，7/29/25](https://www.amd.com/en/blogs/2025/faqs-amd-variable-graphics-memory-vram-ai-model-sizes-quantization-mcp-more.html)（较旧的页面，仅为保留该设置本身而引用）。
- Variable Graphics Memory（VGM）是 Ryzen AI 300 系列及更新型号的 BIOS 级功能，可以把部分系统内存转为专用显存。
- 设置方法：右键点击桌面，打开 AMD Software: Adrenalin Edition，进入 Performance > Tuning，在下拉菜单中选择 Variable Graphics Memory。需要重启才能生效。
- 同一页面给出的示例：
  - 128 GB 系统默认分配 512 MB 专用显存。
  - 将 VGM 设为 96 GB 后，集成 GPU 总共最多可寻址 112 GB 显存。
- 该页面推荐的设置：普通用户选 Default，游戏玩家选 Medium，高级用户选 High，AI 爱好者选 Custom（75%）。
- 分配给 VGM 的内存将不再能被 CPU 作为系统内存使用。

## 3. Linux（Ubuntu 24.04）：安装 ROCm

截至 12/17/26，当前 ROCm 版本为 10.2.0，发布于 11/18/26。[ROCm 发布历史](https://rocm.docs.amd.com/en/latest/release/versions.html)

开始之前（独立 Radeon 显卡）：按安装指南的提示，在 BIOS 中启用 "Above 4G Decoding"。如果已安装 ROCm 7.2.4 或更旧版本，请先卸载。[ROCm 安装指南](https://rocm.docs.amd.com/en/latest/install/rocm.html)

方案 A，快速开始（Quick start）：引导式交互安装程序。
```
curl -fsSLO https://stable.repo.amd.com/rocm/core/linux-installers/rocm-installer-10.2.0-6.run && bash rocm-installer-10.2.0-6.run
```

方案 B，amdgpu-install（仅限 Radeon 和 Ryzen）。第 1 步：注册软件包仓库。
```
sudo apt update
wget https://repo.radeon.com/amdgpu-install/31.70.1/ubuntu/noble/amdgpu-install_31.70.1.317001-1_all.deb
sudo apt install ./amdgpu-install_31.70.1.317001-1_all.deb
```

第 2 步：安装 ROCm。
- Radeon 独立显卡（安装 ROCm、图形和 amdgpu 驱动软件包）：
  ```
  sudo amdgpu-install --usecase=rocm,graphics --gfxversion=auto
  ```
- Ryzen APU，包括 Strix Halo（使用 Ubuntu 自带的内核驱动，因此跳过 AMD GPU 驱动）：
  ```
  sudo amdgpu-install --usecase=rocm --gfxversion=auto --no-dkms
  ```
- 安装完成后重启。

第 3 步（仅限 Ryzen APU）：内核。
- 安装指南说明，Ryzen APU（gfx1150、gfx1151、gfx1152、gfx1153、gfx1103）在 Ubuntu 24.04 上需要 OEM 内核 6.14 或更新版本：
  ```
  sudo apt update && sudo apt install linux-oem-24.04d
  ```
  安装后请重启。
- 兼容性列表中，Radeon 显卡和 Ryzen APU 都列出了带 HWE 7.0 内核的 Ubuntu 24.04.5；用 `uname -r` 检查你的内核版本。

第 4 步：让你的用户无需 root 权限即可访问 GPU。
```
sudo usermod -a -G render,video $LOGNAME
```
重启以生效。[ROCm 安装指南](https://rocm.docs.amd.com/en/latest/install/rocm.html)

第 5 步：验证安装。
```
rocminfo
amd-smi version
```
- `rocminfo` 会列出 ROCm 检测到的 AMD 显卡。
- `amd-smi version` 确认 AMD SMI 工具已安装。[ROCm 安装指南](https://rocm.docs.amd.com/en/latest/install/rocm.html)

### 支持的 gfx 目标

根据截至 12/17/26 的官方 ROCm 兼容性矩阵（示例，非完整列表）：[ROCm 兼容性矩阵](https://rocm.docs.amd.com/en/latest/compatibility/compatibility-matrix.html)

| 硬件 | gfx 目标 |
|---|---|
| RX 7900 XTX / XT / GRE，PRO W7900/W7800（RDNA3） | gfx1100 |
| RX 7800 XT / 7700 XT / 7700，PRO W7700 | gfx1101 |
| RX 7600 | gfx1102 |
| RX 9070 / 9070 XT / 9070 GRE，AI PRO R9700（RDNA4） | gfx1201 |
| RX 9060 XT / 9060 / 9050（RDNA4） | gfx1200 |
| Ryzen AI Max+ 395 / PRO 395，Ryzen AI Max 390/385，Max PRO 385/380（Strix Halo，RDNA 3.5） | gfx1151 |
| Ryzen AI 9 HX 370/375，Ryzen AI 9 365（Radeon 890M/880M） | gfx1150 |
| Instinct MI300X/MI300A/MI325X | gfx942 |

矩阵中支持的 Ubuntu 版本：
- Radeon 显卡：26.04.1、24.04.5（HWE 7.0 内核）、22.04.5（HWE 6.8 内核）。
- Ryzen APU：26.04.1、24.04.5（HWE 7.0 内核），使用内置内核驱动。

### HSA_OVERRIDE_GFX_VERSION

- 截至 12/17/26，ROCm 环境变量参考文档中未列出该变量。[ROCm 环境变量参考](https://rocm.docs.amd.com/en/latest/reference/environment-variables/index.html)
- 下游项目将其记录为一种变通方案，用于 ROCm 未正式支持的显卡，做法是让 ROCm 指向一个相近的受支持目标：
  - llama.cpp 构建文档："如果你的 GPU 没有被正式支持，可以把环境变量 `HSA_OVERRIDE_GFX_VERSION` 设为一个相近 GPU 的值，例如 RDNA2 上的 10.3.0……或 RDNA3 上的 11.0.0。"文档还指出该变量在 Windows 上不受支持。[llama.cpp 构建文档](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)
  - Ollama 的 GPU 文档（Linux）：例如 `HSA_OVERRIDE_GFX_VERSION="10.3.0"`；如果有多块 gfx 版本不同的 GPU，则用 `HSA_OVERRIDE_GFX_VERSION_0=10.3.0` 和 `HSA_OVERRIDE_GFX_VERSION_1=11.0.0`。[Ollama GPU 文档](https://docs.ollama.com/gpu)
- 只有在你的具体型号未出现在矩阵中时才需要使用它；受支持的显卡不需要。

## 4. Linux 上的引擎

```mermaid
flowchart TD
    A["你的 GPU 在 ROCm 兼容性矩阵中吗？（第 3 节）"] -->|"是"| B["使用 ROCm：Ollama、llama.cpp HIP 构建，或 vLLM ROCm"]
    A -->|"否"| C["改用 Vulkan：llama.cpp Vulkan 构建，或默认启用 Vulkan 的 Ollama"]
    B -->|"运行缓慢或不稳定"| C
    C -->|"显卡接近某个受支持型号"| D["尝试 HSA_OVERRIDE_GFX_VERSION（第 3 节），Windows 上不支持"]
```

### Ollama（ROCm）

1. 安装：
   ```
   curl -fsSL https://ollama.com/install.sh | sh
   ```
   [Ollama README](https://raw.githubusercontent.com/ollama/ollama/main/README.md)
2. Ollama 的文档说明，在 Linux 上它需要 AMD ROCm v7 驱动，可以用 `amdgpu-install` 工具安装或升级（第 3 节）。[Ollama GPU 文档](https://docs.ollama.com/gpu)
3. Linux ROCm 支持列表比 Windows 长：
   - Radeon RX 9000 系列（9070 XT 到 9060）、RX 7000 系列、多款 RX 6000 显卡。
   - Radeon AI PRO R9700 和 R9600D。
   - Ryzen AI Max+ 395、Max 390、Max 385，以及 Ryzen AI 9 HX 475/470/375/370、AI 9 465/365。
   - Instinct MI100 到 MI350X。
4. 其他 AMD 显卡可以使用默认启用的 Vulkan 后端；在 Linux 上可能需要先安装 Vulkan 驱动软件包。如果 Vulkan GPU 出现问题，可以设置 `OLLAMA_VULKAN=0` 关闭它。

### llama.cpp：获取源码

```
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp
```

### llama.cpp（HIP / ROCm 构建）

```
HIPCXX="$(hipconfig -l)/clang" HIP_PATH="$(hipconfig -R)" \
  cmake -S . -B build -DGGML_HIP=ON -DGPU_TARGETS=gfx1100 -DCMAKE_BUILD_TYPE=Release \
  && cmake --build build --config Release -- -j 16
```
- `GPU_TARGETS` 是可选的；不设置时，构建会覆盖当前系统中的所有 GPU。
- 把 `gfx1100` 替换为第 3 节表格中你的显卡对应的目标（例如 Strix Halo 用 `gfx1151`）。[llama.cpp 构建文档](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### llama.cpp（Vulkan 构建）

```
sudo apt-get install libvulkan-dev python3
cmake -B build -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release
cmake --build build
```
测试：
```
./build/bin/llama-cli -m "PATH_TO_MODEL" -p "Hi you how are you" -ngl 99
```
- 对大多数模型来说，`-ngl 99` 应该能把所有层都卸载到 GPU 上。
- Vulkan 构建会从源码编译 Shaderc，因此需要 CMake 3.22.1 或更新版本和 Python 3。[llama.cpp 构建文档](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

### 预编译的 llama.cpp 二进制文件

- 截至 12/17/26 的最新稳定版为 v1.2.0（12/16/26）。其发布说明指向 b13368 这个每日构建（nightly build）获取二进制文件。[llama.cpp releases](https://github.com/ggml-org/llama.cpp/releases)
- `bNNNNN` 标签（12/17/26 时为 b13435）是滚动预发布版，每天会构建多次。
- 每次构建都会提供 Linux 和 Windows 的 AMD 二进制文件，例如 b13368：
  - `llama-b13368-bin-ubuntu-rocm-10.0-x64.tar.gz`
  - `llama-b13368-bin-ubuntu-vulkan-x64.tar.gz`
  - `llama-b13368-bin-win-rocm-10.0-x64.zip`
  - `llama-b13368-bin-win-vulkan-x64.zip`

### llama-server 参数

`llama-server` 的关键参数：[llama.cpp server 文档](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)

| 参数 | 作用 |
|---|---|
| `-ngl`, `--gpu-layers` | 存放在显存中的最大层数：一个数字、`auto` 或 `all`（默认 `auto`） |
| `-c`, `--ctx-size` | 提示词上下文大小（默认 0 = 取自模型） |
| `-fa`, `--flash-attn [on\|off\|auto]` | Flash Attention 使用情况，默认 `auto` |
| `--jinja` / `--no-jinja` | jinja 聊天模板引擎，默认启用 |
| `-hf`, `--hf-repo <user>/<model>[:quant]` | 从 Hugging Face 仓库下载并运行，例如 `-hf ggml-org/GLM-4.7-Flash-GGUF:Q4_K_M` |

### Ubuntu 24.04 上的 Lemonade Server

```
sudo add-apt-repository ppa:lemonade-team/stable
sudo apt install lemonade-server
```
- 也提供 snap 安装方式：`sudo snap install lemonade-server`。
- Web 界面地址为 `http://localhost:13305`。[Lemonade Ubuntu 安装说明](https://github.com/lemonade-sdk/lemonade/blob/main/docs/guide/install/ubuntu.md)

### ROCm 上的 vLLM

1. 支持的 GPU，引用自文档："MI200s（gfx90a）、MI300（gfx942）、MI350（gfx950）、Radeon RX 7900 系列（gfx1100/1101）、Radeon RX 9000 系列（gfx1200/1201）、Ryzen AI MAX / AI 300 系列（gfx1151/1150）"。[vLLM ROCm 安装文档](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)
   - 需要 ROCm 6.3 及以上；MI350 需要 ROCm 7.0+；Ryzen AI MAX / AI 300 需要 ROCm 7.0.2+。
2. 官方 Docker 镜像：Docker Hub 上的 `vllm/vllm-openai-rocm`。
   - `:latest` 是基于 ROCm 10.1 构建的稳定版；`:nightly` 是预览构建版。
   - `latest-rocm72` / `nightly-rocm72` 是更早的 ROCm 7.2 构建版本，已不再更新。
   - 较旧的 `rocm/vllm` 和 `rocm/vllm-dev` 镜像已被弃用，由这个镜像取代。
   - 拉取 ROCm 10.1 镜像需要 Docker 23 或更新版本。
3. 运行示例：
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
   [vLLM ROCm 安装文档](https://docs.vllm.ai/en/latest/getting_started/installation/gpu/?device=rocm)

## 5. Ryzen AI Max+（Strix Halo，gfx1151）专项说明

目标：让 GPU 能用上 128 GB 统一内存系统中的大部分内存，以运行大型本地模型。第 1、2 步来源：[ROCm RDNA3.5 系统优化](https://rocm.docs.amd.com/en/latest/reference/system-optimization/rdna3-5.html)

```mermaid
flowchart TD
    A["第 1 步：BIOS，把固定显存保留量设得小一些（例如 0.5 GB）"] --> B["第 2 步：用 amd-ttm --set 调高 Linux TTM/GTT 上限"]
    B --> C["第 3 步：用 -DGPU_TARGETS=gfx1151 构建 llama.cpp，或使用 Vulkan 构建"]
    C --> D["第 4 步：Ollama 会自动检测 gfx1151；同时配合应用第 2 步"]
```

第 1 步：BIOS/UEFI，把固定显存保留量设得小一些。
- ROCm 文档建议在 BIOS 中设置较小的专用显存保留（例如 0.5 GB），而用更大的共享（TTM/GTT）上限代替（第 2 步）。
- 不同厂商的固件菜单对这个设置的叫法不同：VRAM、Carve-out、GART、Dedicated GPU memory 或 Firmware-reserved GPU memory。
- 给出的理由：由于内存在物理上是共享的，固件保留对大多数工作负载帮助不大，却会永久减少系统可用内存。

第 2 步：Linux，调高共享 GPU 内存（TTM page）上限。
- 这个限制是内核 TTM 页面上限，位于 `/sys/module/ttm/parameters/pages_limit`，单位是页，不是 GB。
- 厂商提供的工具 `amd-ttm` 可以用 GB 为单位设置：
  ```
  sudo apt install pipx
  pipx ensurepath
  pipx install amd-debug-tools
  amd-ttm              # 显示当前限制
  amd-ttm --set 100    # 例如 100 GB
  ```
  - 它会写入 `/etc/modprobe.d/ttm.conf`；需要重启才能生效。`amd-ttm --clear` 可以移除该设置。
- Linux 内核文档将较旧的 `amdgpu.gttsize` 模块参数标记为"已弃用，未来将被移除"；请改用 TTM 限制。[Linux 内核 amdgpu 模块参数](https://docs.kernel.org/gpu/amdgpu/module-parameters.html)

第 3 步：Strix Halo 上的 llama.cpp。
- 用 `-DGPU_TARGETS=gfx1151` 构建 HIP 后端（第 4 节），或使用 Vulkan 构建。
- llama.cpp 的 HIP 文档：在 Linux 上，`GGML_CUDA_ENABLE_UNIFIED_MEMORY=1` 让 CPU 和集成 GPU 共享主内存；这会降低独立显卡的性能，但能让集成显卡正常工作。[llama.cpp 构建文档](https://raw.githubusercontent.com/ggml-org/llama.cpp/master/docs/build.md)

第 4 步：Strix Halo 上的 Ollama。
- Ollama 的 Linux ROCm 表格列出了 Ryzen AI Max+ 395、Max 390 和 Max 385，其 LLVM 目标表格把 Ryzen AI Max+ 395 对应到 gfx1151。[Ollama GPU 文档](https://docs.ollama.com/gpu)
- 该文档没有针对 Strix Halo 的内存调优说明（没有 GTT/TTM 容量设置），因此需要同时应用第 2 步的方法配合 Ollama 使用。

## 6. 关键设置与故障排查

- 回退到 CPU / "未检测到 GPU"：
  - 检查你的显卡是否在兼容性矩阵中（第 3 节），或在对应引擎自己的支持列表中（Ollama 的 Windows 列表比 Linux 短，见第 2、4 节）。
  - 确认你的用户已加入 `render` 和 `video` 组（第 3 节第 4 步），并且之后重启过。
  - 确认 ROCm 能检测到设备：`rocminfo` 应该列出你的 GPU。
- 加载或生成过程中内存不足（OOM）：
  - 降低 `-ngl`（减少放到 GPU 上的层数），或用 `-c` 缩小上下文大小。
  - 使用更小的量化（例如从 Q8 改为 Q4），参考第 1 节的容量估算说明。
  - 在 Strix Halo 上，如果模型本应能装进统一内存，但 GPU 可见的内存池太小，可以调高 TTM/GTT 上限（第 5 节第 2 步）。
- ROCm 相关工具报"不支持的 GPU"错误：
  - 如果你的显卡不在矩阵中，但和某个受支持型号接近，可以考虑使用 `HSA_OVERRIDE_GFX_VERSION`（第 3 节）。这是一种下游变通方案，并未出现在 ROCm 环境变量参考文档中，llama.cpp 的文档也说明它在 Windows 上不受支持。
  - 否则可以改用 Vulkan 后端：llama.cpp 有 Vulkan 构建版本，Ollama 也把 Vulkan 记录为其额外的 AMD GPU 支持路径。
- Vulkan 与 ROCm 的对比：
  - 为本指南查阅的文档都没有说明哪个后端总是更快。
  - llama.cpp、LM Studio、Ollama 和 Lemonade Server 都同时提供这两种后端，如果某一种在你的显卡上运行缓慢或不稳定，可以试试另一种。

## 7. 该买什么硬件？

核对至 12/18/26。价格每周都在变（2026 年的内存短缺让大多数 128 GB 系统涨价 50% 到 100%），购买前请重新核对价格。

- **AMD Ryzen AI Max+ 395（"Strix Halo"）迷你主机**
  - 16 个 Zen 5 核心，Radeon 8060S 集成显卡（40 个图形核心），50 TOPS NPU，最大 128 GB LPDDR5X-8000，规格带宽 256 GB/s（实测约 215 GB/s）（[DataHardware，AMD AI Max 395 explained](https://datahardware.ai/blog/amd-ai-max-395-explained)）。
  - 128 GB 版本（2026 年末，发布价 $1,499 到 $1,999）：[Framework Desktop](https://frame.work/desktop) $3,449、[GMKtec EVO-X2](https://www.gmktec.com/) $3,499.99、Minisforum MS-S1 Max $3,799，HP Z2 Mini G1a（商用，带 ECC）也在售（[compute-market，Strix Halo mini PC local AI 2026](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)）。
  - 后续型号：Ryzen AI Max+ PRO 495（"Gorgon Halo"）把内存提高到 192 GB，主要是容量升级。GMKtec EVO-X5 192 GB 标价 $7,099。
  - 性能：gpt-oss-120b 约 31 到 34 tok/s，Qwen3-30B-A3B 约 72 到 75 tok/s，稠密（dense）70B 约 5 tok/s（[compute-market](https://www.compute-market.com/blog/strix-halo-mini-pc-local-ai-2026)）。
  - 如果你想要一台带 128 GB 统一内存、支持 x86 Linux/Windows 的主机，并且不需要 CUDA，这是个合适选择。128 GB 的 Mac Studio M5 Max 贵约 $1,600，但带宽是它的 2.4 倍（见 [Mac](13-local-mac.md)）。
- **AMD Strix Halo 笔记本**（Windows 或 Linux，最大 128 到 192 GB）
  - **HP ZBook Ultra G1a 14 英寸**（Ryzen AI Max+ PRO 395，最大 128 GB，BIOS 中最多可分配 112 GB 给 GPU）：Phoronix 12/3/26 的 Linux 复测称它"老得很优雅"（aged incredibly well），摄像头现在开箱即可用（[Phoronix](https://www.phoronix.com/review/hp-zbook-ultra-g1a-2026)；[Wccftech 评测](https://wccftech.com/review/hp-zbook-ultra-g1a-ryzen-ai-max-395-laptop-review-top-strix-halo-vs-top-panther-lake/)）。价格波动很大：旗舰款标价 $18,706，Cyber Week 期间 $5,898。
  - **HP ZBook Ultra G3a 16 英寸**（Ryzen AI Max+ PRO 495，最大 192 GB，持续功耗 100 W，最多可分配 160 GB 给 GPU）：发布时定价从 $7,999（128 GB/1 TB）到 $16,611（192 GB/2 TB），HP 后来把一台 192 GB/1 TB 的机型卖到 $6,379（[TechRadar 促销](https://www.techradar.com/pro/i-have-just-spotted-the-first-gorgon-halo-laptop-deal-and-hps-zbook-ultra-g3a-with-192gb-of-memory-is-under-half-price-at-usd6-379)；[TechRadar 发布报道](https://www.techradar.com/pro/hp-debuts-usd7-449-ryzen-ai-max-pro-495-laptop-zbook-ultra-g3a-has-192gb-ram-512gb-ssd-and-can-handle-up-to-300b-parameters)）。目前只有先行评测，还没有完整评测；HP 已宣布 14 英寸版 G3a，预计 2027 年 2 月在 HP.com 上架（12/9/26 公布）（[Ubergizmo](https://www.ubergizmo.com/2026/12/hp-ai-workstations-zbook-ultra-g3a-14-z2-mini-g3a/)）。
  - **ASUS ROG Flow Z13**（13.4 英寸平板，最大 128 GB）：128 GB 版本约 $2,700 到 $3,300，Windows 下最多可分配 96 GB 给 GPU（[ASUS ROG 指南](https://rog.asus.com/articles/guides/how-to-adjust-the-rog-flow-z13s-vram-allocation/)）。
  - 性能（Ryzen AI Max+ 395）：gpt-oss-120b 约 30 到 40 tok/s，Qwen3-30B-A3B 约 72 到 75 tok/s，稠密 70B 约 5 到 7 tok/s（[Framework 社区](https://community.frame.work/t/amd-strix-halo-ryzen-ai-max-395-gpu-llm-performance-tests/72521)、[HotHardware](https://hothardware.com/reviews/hp-zbook-ultra-g1a-128gb-review)）。用 Vulkan 的 llama.cpp 是简单的默认选择（LM Studio 内部就用它），ROCm 在长提示词上更快。
  - 优点：x86、对 Linux 友好、笔记本中内存最大（G3a 上 192 GB）。缺点：带宽约为 MacBook Pro M5 Max 的 40%，持续高负载下噪音更大。
- **商用 / Ubuntu 笔记本**：日常使用的 AMD 商用笔记本选型考虑的是噪音、便携性和 Ubuntu 支持，不是为了跑大型本地模型，所以本地 LLM 应该放在工作站或上面提到的迷你主机/笔记本上，而不是这些机型上。
  - [Lenovo ThinkPad T14s Gen 7 AMD](https://www.lenovo.com/)：同级别最轻的 ThinkPad（1.19 kg），实测噪音最低，Notebookcheck 测试中 Wi-Fi 续航约 17.5 小时。
  - [HP ZBook Ultra G1a 14 英寸](https://www.hp.com/)：16 个完整 Zen 5 核心加 40 核图形单元的 GPU，机身 1.57 到 1.60 kg，通过 Ubuntu 认证；Wi-Fi 续航约 10.5 小时，持续高负载下噪音较大。后续型号 ZBook Ultra G3a 14 英寸预计 2027 年 2 月在 HP.com 上架。
  - [Lenovo ThinkPad P14s Gen 7 AMD](https://www.lenovo.com/)，搭载 Ryzen AI 9 HX PRO 470：双风扇，75 Wh 电池，Lenovo 列出支持 Ubuntu 和 RHEL。
  - [HP EliteBook X G2a](https://www.hp.com/)：最轻约 1.11 kg，最高配置 Ryzen AI 9 HX PRO 470；负载下噪音较大，目前未发现 Ubuntu 认证。
  - 仅限当前代产品：AMD Ryzen AI PRO 400（"Gorgon Point"）和 Ryzen AI Max PRO；上一代型号不在这份选购清单之内。

## 📚 来源

本节引用的每一个公开页面，均已打开核对：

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

[🏠 首页](../README.md) · [◀ 在 NVIDIA GPU 上运行模型（Windows、Linux、DGX Spark）](11-local-nvidia.md) · [在 Mac（Apple silicon）上运行模型 ▶](13-local-mac.md)

<sub>最后更新 12/18/26。仅使用公开来源。</sub>

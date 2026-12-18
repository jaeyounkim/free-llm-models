[🏠 首页](../README.md) · [◀ 在你自己的工具里使用本地模型](14-local-tools.md) · [隐私：我的数据能放心交给它吗？▶](16-privacy.md)

# 📊 Qwen4-35B-A3B 在 AMD 和 NVIDIA 迷你工作站上的表现

在两款 128GB 迷你工作站上运行 Qwen4-35B-A3B 模型：NVIDIA GB10 机型（DGX Spark、RTX Spark 以及合作伙伴机型，如 ASUS Ascent GX10）或 AMD Ryzen AI Max+ 395 迷你 PC，附公开数据和我们自己测得的数据。RTX 5090 台式显卡仅作参考列出；Mac 的数据、内存档位和设置步骤在 Mac 页面的 [Qwen4-35B-A3B on a Mac](13-local-mac.md#8-在-mac-上跑-qwen4-35b-a3b) 小节。

> 🧭 本页属于[在自己的电脑上运行模型](10-run-locally.md)系列。同系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度：AMD vs NVIDIA 迷你机](15-qwen4-on-pcs.md)

Checked 12/18/26.

> 📑 **本页内容：** [AMD vs NVIDIA 迷你工作站：速度对比](#amd-vs-nvidia-迷你工作站速度对比) · [装得下吗（内存）](#装得下吗内存) · [如何在 NVIDIA 上运行（llama.cpp CUDA）](#如何在-nvidia-上运行llamacpp-cuda) · [如何在 AMD 上运行（llama.cpp ROCm 或 Vulkan）](#如何在-amd-上运行llamacpp-rocm-或-vulkan) · [我们的实测：Ryzen AI Max+ 395 128GB，llama.cpp ROCm](#我们的实测ryzen-ai-max-395-128gbllamacpp-rocm)

## AMD vs NVIDIA 迷你工作站：速度对比

![根据下方表格绘制的 Qwen4-35B-A3B 在 AMD Ryzen AI Max+ 395 和 NVIDIA GB10 迷你工作站上的解码速度，RTX 5090 台式显卡仅作参考](../images/p15_platforms.png)

简短结论：
- 迷你工作站中最快的：AMD 的 HIP EP 技术栈，在 Ryzen AI Max+ 395 上搭配 DFlash2 draft，109.5 tok/s（关闭思考为 101.3）。
- 用 llama.cpp 和 MTP 时，GB10 在 Unsloth 的测试中领先（84.9 tok/s）；GPUwerk 的 GB10 测试（68.0）和我们的 Ryzen 测试（68.3）基本持平。
- 不带 draft 时，用 llama.cpp 的 GB10（62.8）和 Ryzen 的 HIP EP（63.8）基本持平；Ryzen 上的 llama.cpp 为 37.15 到 42.22（我们的测试为 40.5）。
- RTX 5090 台式显卡的解码速度约为 GB10 最佳 llama.cpp 测试的 2.6 倍（224.0 对 84.9，两者都是 Unsloth 测试中带 MTP 的结果），但只有 32GB 内存，而两款迷你机都有 128GB。
- 各行所用的引擎、draft 和量化（quantization）不同；每个数字都保留了来源标签（官方、Unsloth、社区或我们的实测）。

**llama.cpp 解码，单个请求**（4-bit 级别量化）

| 机器、llama.cpp 构建版本、量化 | 解码 tok/s，不带 draft / 带 MTP |
|---|---|
| NVIDIA RTX Spark 128GB (GB10), 主线版本, UD-Q4_K_XL | 62.8 / 84.9（Unsloth，量化发布方，[Unsloth Qwen4 指南](https://unsloth.ai/docs/models/qwen4)） |
| NVIDIA GB10 (ASUS Ascent GX10), b13171, Q4_K_M | 仅带 MTP：68.0（社区，[GPUwerk](https://gpuwerk.com/docs/benchmarks/)，12/13/26） |
| AMD Ryzen AI Max+ 395 128GB, v1.2.0 ROCm 7.14, UD-Q4_K_M | 40.5 / 68.3（我们的实测，见下文） |
| AMD Ryzen AI Max+ 395, Vulkan | 42.22 / 57.04（官方，[AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)） |
| AMD Ryzen AI Max+ 395, ROCm | 37.15 / 48.56（官方，同一张 AMD 页面） |
| AMD Strix Halo (`gfx1151`), ROCm 7.2.1, UD-IQ4_NL | 44.8 / 62.9；4K 时带 MTP 峰值 65.2（社区，[AkitaOnRails](https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/)，12/4/26） |
| NVIDIA RTX 5090 台式显卡, 32GB, 主线版本, UD-Q4_K_XL | 174.9 / 224.0（Unsloth，同一指南；仅作参考，不是迷你工作站） |

- Unsloth 的测试：主线 llama.cpp，贪婪解码，关闭思考，编程提示词；MTP 这一列取的是 1 个或 3 个 draft token 中最好的结果。其表格里没有 AMD 这一行。
- RTX Spark 用的是和 DGX Spark 相同的 GB10 芯片（[NVIDIA 博客](https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/)；[DGX Spark 页面](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)）。
- AMD 自己说明，它的 llama.cpp 数据行是在不同配置的系统上测得的，所以请把它们当作不同的配置，而不是同一个基准。
- AkitaOnRails 只把芯片称为 Strix Halo（`gfx1151`，Ryzen AI Max 系列）；它还报告了 32K 时 47.2 tok/s，101K 带 MTP 时 33 到 35 tok/s。
- GPUwerk 还列出了 GB10 用 2-bit 的 GSQ-RCO IQ2_S 量化加 MTP 时达到 105.3 tok/s；本页比较的是 4-bit 级别的量化。
- RTX 5090 的内存上限：显卡上 32GB 的 GDDR7（官方，[NVIDIA](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/)）。
  - 4-bit 量化（21 到 25GB，见下文）装得下，还剩 7 到 11GB 留给上下文；Qwen4 的 KV 缓存很小（按 AkitaOnRails 的说法，40 层中有 30 层用的是线性注意力）。
  - 5-bit 和 6-bit 量化（26 到 31GB）勉强装得下。
  - 8-bit 量化（41GB）在这张显卡上装不下。

**每款迷你工作站上最快的引擎，单个请求**

| 机器、引擎 | 解码 tok/s |
|---|---|
| AMD Ryzen AI Max+ 395, HIP EP INT4（不带 draft / MTP / DFlash2） | 63.8 / 95.9 / 109.5（官方，[AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)） |
| NVIDIA GB10, llama.cpp + MTP, UD-Q4_K_XL | 84.9（Unsloth，见上文） |

- AMD 的 109.5 是在开启思考时测得的；关闭思考时（和 Unsloth 的测试一致），AMD 给出的是 101.3（DFlash2）。
- HIP EP 用的是 DFlash2 draft 模型；llama.cpp 用的是 GGUF 内置的 MTP head。

**首字延迟（time to first token），约 32K token 的提示词**（Ryzen AI Max+ 395）
- AMD HIP EP：14.54 秒（官方，同一张 AMD 页面）。
- llama.cpp ROCm / Vulkan：39.34 / 38.34 秒（官方，同一张 AMD 页面）。
- 我们的 llama.cpp ROCm 实测：37.7 到 38.3 秒（中位数，我们的实测，见下文）。
- 本页在这个提示词长度下没有 GB10 的数字。

Mac 的速度，包括我们用 Splash 在 M5 Pro 上的实测（解码 217 tok/s），在 [Mac 页面](13-local-mac.md#8-在-mac-上跑-qwen4-35b-a3b)。

## 装得下吗（内存）

- NVIDIA GB10（DGX Spark），64GB（仅限 OEM 合作伙伴机型）或 128GB 统一内存，带宽 273GB/s（官方数据，[NVIDIA](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)）。
- AMD Ryzen AI Max+ 395，最高 128GB，带宽约 256GB/s
  - 根据官方规格估算：256-bit LPDDR5x-8000（官方规格，[AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)；带宽数字是基于该规格的估算）。
- 解码速度大致与内存带宽成正比，所以一台机器的带宽和它的内存大小同样重要。
- 不同量化（quantization）所需内存（Unsloth 的内存 + 显存表格，n-gram embedding 表，即 "engram"，留在 SSD 上；完整下载会更大）：
  - 1-bit：10 到 11GB
  - 2-bit：12 到 16GB
  - 3-bit：17 到 19GB
  - 4-bit：21 到 25GB
  - 5-bit：26 到 28GB
  - 6-bit：29 到 31GB
  - 8-bit：41GB
  - 来源：Unsloth，量化发布方，[Unsloth Qwen4 指南](https://unsloth.ai/docs/models/qwen4)。
- 两款 128GB 迷你机都能装下每一档量化，包括 8-bit，还留有长上下文的空间；32GB 的 RTX 5090 装不下 8-bit 量化。

## 如何在 NVIDIA 上运行（llama.cpp CUDA）

- 构建带 CUDA 支持的 llama.cpp，在 GB10 硬件上以 `sm_121` 为目标（见下方的注意事项）；按 Unsloth 指南的建议使用当前的 master 构建版本（Qwen4 支持是在 [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626) 中加入的，已于 12/3/26 合并）。
- 下载一个适合你内存大小的量化版本，例如：

```bash
pip install -U huggingface_hub
hf download unsloth/Qwen4-35B-A3B-GGUF \
  --include "UD-Q4_K_XL/*" "mmproj-BF16.gguf" \
  --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

- 用内置的 MTP draft head 启动服务器：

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

- `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU` 一起使用，会按需从 SSD 读取 n-gram embedding 表（engram），让它既不占 GPU 显存也不占内存，和 Unsloth 指南里的做法一致，其内存表格就是假设 engram 留在 SSD 上算出来的。
- `--spec-type draft-mtp --spec-draft-n-max 2` 会打开每个 Unsloth GGUF 都自带的 MTP head。
- `--jinja` 使用模型自带的聊天模板（chat template），工具调用（tool calls）需要它。
- MTP 加速效果参考：Unsloth 的 [MTP 说明](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md)（Unsloth，量化发布方，12/7/26 的 MTP 更新，在 NVIDIA B200 上测得）：
  - 他们建议 `--spec-draft-n-max 2` 或更高。
  - 在 3 个 draft token 的设置下，第一个、第二个、第三个 draft token 被接受的比例分别为 85%、68%、54%，带来 1.51 倍加速。
- GB10 社区实测带 MTP：68.0 tok/s，llama.cpp b13171，Q4_K_M（社区，[GPUwerk](https://gpuwerk.com/docs/benchmarks/)，12/13/26）。

### GB10 构建注意事项

如果 llama.cpp 的 CUDA 构建架构只到 `120a`/`1200`（即 `sm_120a` 的 SASS，PTX 只到 `compute_90`，没有 `1210` 目标，也没有 `compute_120` 的 PTX），每个 ggml-cuda 内核都会悄悄以 Hopper（`compute_90`）的 JIT 编译 PTX 运行，不会报错。请改为针对 `sm_121` 构建（`CMAKE_CUDA_ARCHITECTURES` 中包含 `1210`）（[ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651)，截至 12/18/26 仍未关闭）。

## 如何在 AMD 上运行（llama.cpp ROCm 或 Vulkan）

- 为 Ryzen AI Max+ 395 的核显（`gfx1151`）构建 llama.cpp：

```bash
cmake -B build-hip -DGGML_HIP=ON -DGPU_TARGETS=gfx1151 -DCMAKE_BUILD_TYPE=Release
cmake --build build-hip -j
```

- 下载量化版本的方式和上面 NVIDIA 步骤一样；下面的服务器命令用的是 `UD-Q4_K_M`，也就是我们实测用的文件（下载时用 `--include "UD-Q4_K_M/*"`）。
- 启动服务器，每次实测都重新启动，只用一个 slot：

```bash
llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja \
  --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

- 加上 `--spec-type draft-mtp --spec-draft-n-max 2` 可以用 MTP draft head（已内置在 GGUF 里）。
- ROCm 构建也可以换成 Vulkan 构建（`cmake -B build-vk -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release`，然后 `cmake --build build-vk -j`）；上面 AMD 官方公布的数字两种都覆盖到了。
- 在 `gfx1151` 上，我们的服务器日志提示，K/V 行上的 fused flash attention 不受支持，已被禁用（见下方的结果）。
- 我们的机器没有测过同时 4 个请求的情况：第一次尝试用 `-np 4 --kv-unified` 时卡住了，部分请求降到接近 1 tok/s 长达数分钟，于是中止了测试。
- 一个针对 gfx1151 的第三方 llama.cpp fork（在上游 llama.cpp 基础上打补丁，MIT 许可）报告在同一台机器上，纯解码达到 42 到 44 tok/s，而未修改的 llama.cpp 为 32 到 35 tok/s，长上下文下的 prefill 也更快（社区，[lide4144/qwen4-gfx1151-engine](https://github.com/lide4144/qwen4-gfx1151-engine) README，在 ROCm 10.1 / HIP 7.16 上测得的参考结果，12/18/26 核对）；请把它当作未经验证的自报基准，不是上游 llama.cpp 的数字。

## 我们的实测：Ryzen AI Max+ 395 128GB，llama.cpp ROCm

测于 12/17/26。原始文件：

- 环境搭建、构建和服务器命令：[ryzen-ai-max-395-128gb-setup.txt](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-setup.txt)。
- MTP 测试：
  - 请求日志：[ryzen-ai-max-395-128gb-rocm-mtp.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.json)。
  - 打印出的表格：[ryzen-ai-max-395-128gb-rocm-mtp.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.log)。
  - 服务器日志：[ryzen-ai-max-395-128gb-rocm-mtp.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.server.log)。
- 不带 draft 的测试：
  - 请求日志：[ryzen-ai-max-395-128gb-rocm-plain.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.json)。
  - 打印出的表格：[ryzen-ai-max-395-128gb-rocm-plain.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.log)。
  - 服务器日志：[ryzen-ai-max-395-128gb-rocm-plain.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.server.log)。
- `llama-bench` 表格：[ryzen-ai-max-395-128gb-llama-bench.md](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md)。
- 每份 `.log` 的第 1 行（"Same Mac, ..."）是 `speed.py` 固定输出的横幅，原样保留。

### 测试环境

| 项目 | 值 |
|---|---|
| 机器 | AMD Ryzen AI Max+ 395，Radeon 8060S（`gfx1151`），128GB；启动时报告的显存为 63,214 MiB（记录在环境搭建文件中） |
| 操作系统 | Ubuntu 24.04.5，ROCm 7.14.0 |
| 引擎 | llama.cpp v1.2.0（`7b923e6`），针对 `gfx1151` 的 HIP 构建 |
| 模型 | `unsloth/Qwen4-35B-A3B-GGUF`，`UD-Q4_K_M`，版本 `3260a77d` |
| 服务器 | `llama-server -m Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20`；MTP 测试另加 `--spec-type draft-mtp --spec-draft-n-max 2` |
| 客户端 | Splash 的 [speed.py](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py)，版本 dc47951，并发数 1 |
| 提示词 | 16 条简短的编程提示词，最多输出 1,024 个 token，贪婪解码，关闭思考（客户端把 temperature 设为 0）；一条 33K token 的提示词，3 次冷请求、每次输出 128 个 token，每次之后再跑一遍同一条提示词 |
| 条件 | 一台有其他用户同时登录的共享 Linux 机器（测试前负载均值约 4 到 9）；测试期间没有记录 GPU 进程情况 |

### 结果

下面 `speed.py` 的表格中，解码（decode）是各请求的均值 ± 标准误；首字延迟和 prefill 是各请求的中位数。`llama-bench` 表格是 llama.cpp 自己对 3 次重复测试的汇总。

**简短编程提示词，逐条单独请求**

| 测试 | 解码 tok/s |
|---|---|
| MTP draft | 68.3 ± 0.7 |
| 不带 draft | 40.5 ± 0.2 |
| 首字延迟（各次运行的中位数） | 292 到 320 ms |

**33K token 提示词**

| 指标 | 不带 draft / MTP draft |
|---|---|
| Prefill | 880 / 865 tok/s |
| 首字延迟 | 37.7 / 38.3 秒 |
| 之后的解码速度 | 33.4 ± 0.7 / 54.7 ± 1.3 tok/s |
| 再次提交同一条提示词（前缀缓存） | 首字延迟 86 / 91 ms；解码 32.9 / 54.2 tok/s |

- 3 次冷 MTP 请求中有 1 次卡顿（325 秒才到首字，prefill 只有 102 tok/s），很可能是共享机器上的负载所致；上面的中位数几乎没变（38.3 秒和 865 tok/s，去掉这次为 38.2 秒和 869），但如果用均值就会被严重拉偏。

**llama.cpp 自带的 `llama-bench`**（不带 draft，3 次重复，`-fa 1`）

| 测试项 | tok/s |
|---|---|
| 空上下文，prefill 512 个 token | 1,210 ± 63 |
| 空上下文，解码 128 个 token | 40.8 ± 1.6 |
| 4K 之后，prefill 512 个 token | 1,157 ± 25 |
| 4K 之后，解码 128 个 token | 39.7 ± 0.7 |
| 32K 之后，prefill 512 个 token | 751 ± 12 |
| 32K 之后，解码 128 个 token | 33.8 ± 0.8 |

- MTP draft 的接受率为 86%（整次测试中 5,851 个 draft token 里有 5,038 个被接受），带来 1.7 倍于不带 draft 的解码速度。
- `llama-bench` 和 `speed.py` 的结果一致：短上下文时不带 draft 约 40 tok/s，32K 时约 33 到 34 tok/s。
- 服务器日志提示，这台设备上 K/V 行的 fused flash attention 不受支持（第 3 层，以及 MTP 测试里的第 40 层），已被禁用（"usually due to missing support"，通常是因为缺少支持）。这可能拖慢这个构建版本下长提示词的 prefill 速度。
- 和 AMD 官方的 llama.cpp ROCm 数据行相比（官方）：
  - 不带 draft 的解码：这里是 40.5，AMD 是 37.15。
  - 约 32K 时的首字延迟：这里是 37.7 到 38.3 秒，AMD 是 39.34 秒。
  - 带 MTP：这里是 68.3，高于 AMD 的 48.56；两次测试的 draft 设置和提示词可能不同。

### 自己动手跑一遍

```bash
git clone --depth 1 https://github.com/incoai/splash /tmp/splash-src   # speed.py
python3 /tmp/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 \
  --concurrency 1 --nonce my-box --out my-box.json
```

先按上面的环境启动 `llama-server`（跑 draft 测试时加上 MTP 相关参数）。

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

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

[🏠 首页](../README.md) · [◀ 在你自己的工具里使用本地模型](14-local-tools.md) · [隐私：我的数据能放心交给它吗？▶](16-privacy.md)

<sub>最后更新 12/18/26。仅使用公开来源。</sub>

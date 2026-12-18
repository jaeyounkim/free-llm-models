[🏠 首页](../README.md) · [◀ 在 AMD 硬件上运行模型（Radeon、Ryzen AI）](12-local-amd.md) · [在你的工具里使用本地模型 ▶](14-local-tools.md)

# 🍎 在 Mac（Apple 芯片）上运行模型

面向新手的指南，教你在自己的 Mac 上运行开放权重（open weights）语言模型，不需要云账号，也不按 token 付费。内容包括检查你的硬件、安装推理引擎、设置内存限制，以及让服务器保持私密。

> 🧭 本页属于[在自己的电脑上运行模型](10-run-locally.md)系列。同系列：[NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [连接你的工具](14-local-tools.md) · [Qwen4 速度：AMD 对比 NVIDIA 迷你主机](15-qwen4-on-pcs.md)

核对于 12/17/26。版本和价格变化很快，使用前请重新核对来源链接里的数字。

> 📑 **本页内容：** [1. 检查你的芯片、内存和 macOS 版本](#1-检查你的芯片内存和-macos-版本) · [2. 安装 Homebrew](#2-安装-homebrew) · [3. 选择一个引擎](#3-选择一个引擎) · [4. 适用于所有引擎的设置](#4-适用于所有引擎的设置) · [5. 提供兼容 OpenAI 的接口，保持绑定在 127.0.0.1](#5-提供兼容-openai-的接口保持绑定在-127001) · [6. 故障排查](#6-故障排查) · [7. Thunderbolt 5：让一个模型跨多台 Mac 运行](#7-thunderbolt-5让一个模型跨多台-mac-运行) · [8. 在 Mac 上跑 Qwen4-35B-A3B](#8-在-mac-上跑-qwen4-35b-a3b) · [9. 该买哪款 Mac？](#9-该买哪款-mac)

## 1. 检查你的芯片、内存和 macOS 版本

苹果菜单 > 系统设置 > 通用 > 关于本机，可以看到你的芯片、内存和 macOS 版本（[Apple 支持，查看 Mac 的关于本机设置](https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac)）。

或者把下面这些粘贴到终端里（参考 [sysctl](https://ss64.com/mac/sysctl.html) 和 [sw_vers](https://ss64.com/mac/sw_vers.html)）：

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                        # free disk (Avail column)
```

### 按统一内存（unified memory）划分的选型指南（社区）

![按下方选型表给出的、各模型所需的统一内存，紧张够用与舒适够用两种情形](../images/p13_sizing.png)

Apple 芯片 Mac 使用 CPU 和 GPU 共享的统一内存（unified memory），所以你的总内存就是模型大小的实际上限：macOS 的压缩和交换（swap）或许能让一个勉强够用的模型启动，但它们代替不了足够的内存（[AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)）。一份社区整理的选型指南（并非 Apple 或引擎官方来源）给出了大致档位（[AI on Mac，统一内存需要多少](https://ai-on-mac.com/articles/unified-memory-mac-en/)，最后复核于 11/3/26）：

| 统一内存 | 大致能跑什么（社区） |
|---|---|
| 16GB | Q4/Q5 量化（quantization）的 7B-8B 模型，短到中等上下文 |
| 24-32GB | Q4 量化的 12B-32B：综合体验最好的起步档位 |
| 48-64GB | 大多数 32B 负载；64GB 跑 70B Q4 需要针对具体模型核实 |
| 96-128GB+ | 更高精度的 70B、Q4 的 100B-120B、长上下文 |

同一篇文章还给出了针对具体模型的规划估算值（是计算出来的，不是实测）（[同一来源](https://ai-on-mac.com/articles/unified-memory-mac-en/)）：

- "紧张（Tight）"指 8K 上下文，给 macOS 和少量其他应用留约 5GB。
- "舒适（Comfortable）"指 32K 上下文，给应用预留 8GB，且内存占用最高不超过 85%。

| 模型（Q4 权重） | 紧张够用 / 舒适够用 |
|---|---|
| Qwen 3.5 9B（5.1GB） | 16GB / 24GB |
| Gemma 4 12B（6.8GB） | 16GB / 24GB |
| gpt-oss 20B MoE（11.9GB） | 24GB / 32GB |
| Qwen 3.8 27B（15.4GB） | 24GB / 36GB |
| Gemma 4 31B（17.5GB） | 32GB / 48GB |
| Qwen 3.6 35B-A3B MoE（19.9GB） | 32GB / 48GB |
| Llama 3.1 70B（39.9GB） | 64GB / 96GB |

经验法则（社区，依据同一来源的定义）：

- 按量化后的文件大小，加上你所用上下文长度需要的 KV 缓存来预算内存。
- 然后再留出约 5GB（紧张）到 8GB（舒适）给 macOS 和你的其他应用。

## 2. 安装 Homebrew

下面大多数引擎都通过 Homebrew 安装。如果 `brew --version` 已经能用，可以跳过这一步。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- 直接从 [Homebrew 官网](https://brew.sh)复制这条命令粘贴到终端（Cmd+Space，输入 `Terminal`，回车）。
- 它会要求输入你的 Mac 密码，并可能安装 Apple 的 Command Line Tools（[install.sh](https://github.com/Homebrew/install/blob/HEAD/install.sh)）。
- 装完后会打印 "Next steps"。按它显示的内容执行；在 zsh 下大致是这样：

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

在安装或排查其他问题之前，先让 Homebrew 保持最新：

```bash
brew update && brew upgrade
```

## 3. 选择一个引擎

截至 12/17/26 的当前稳定版本：

| 引擎 | 最新版本 |
|---|---|
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24（12/17/26） |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31（12/9/26） |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0（12/16/26）；每日的 `b*` 构建是预发布版 |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | v0.32.2（10/15/26，之后没有更新版本） |
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2（12/14/26） |
| [oMLX](https://github.com/jundot/omlx/releases) | v0.8.6rc2（12/13/26，候选发布版）；v0.8.5 是最新的正式版本号 |

不确定该选哪个？见本节末尾的[哪个引擎最快？](#哪个引擎最快)。

### Ollama

上手最简单：一个二进制文件、一个模型库、一个兼容 OpenAI 的服务器（[OpenAI 兼容性文档](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)）。

```bash
brew install ollama
ollama serve
```

保持这个窗口开着，然后在第二个终端窗口里（Cmd+N）：

```bash
ollama run qwen3.8
```

- 从 [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0) 起，在 Apple 芯片上，MLX 运行时支持的模型架构会自动用 MLX 运行。发布说明把这个特性称为 "Models run on MLX on Apple Silicon by default（模型默认在 Apple 芯片上用 MLX 运行）"。
- v0.40.23（12/14/26）让 Qwen4、Qwen3.8 Flash Next、Qwen 3.6 和 Qwen 3.5 在 Apple 芯片上跑得更快，详见其[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.23)。
- v0.40.24（12/17/26）修复了在 Apple 芯片上加载带草稿模型（draft model）的 Qwen4 时的崩溃问题，并改进了 macOS 上的内存跟踪，详见其[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.24)。
- 默认绑定地址是 `127.0.0.1:11434`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。用 `OLLAMA_HOST` 环境变量可以更改；除非你需要局域网访问，否则不要改动它。
- 用 `OLLAMA_CONTEXT_LENGTH` 设置上下文窗口（context window），例如 `OLLAMA_CONTEXT_LENGTH=8192 ollama serve`（[同一常见问题文档](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
- 模型存放在 `~/.ollama/models`；设置 `OLLAMA_MODELS` 可以换到别的文件夹（[同一常见问题文档](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。

### LM Studio

一个带模型浏览器、内置兼容 OpenAI 服务器的桌面应用（[LM Studio 开发者文档](https://lmstudio.ai/docs/developer/openai-compat)）。LM Studio 官方说它"with MLX and llama.cpp under the hood（底层用的是 MLX 和 llama.cpp）"（[lmstudio.ai](https://lmstudio.ai)）。

- 从 [lmstudio.ai](https://lmstudio.ai) 下载，像安装普通 Mac 应用一样安装。
- 首次运行：在应用内搜索里选一个模型，选择 MLX 或 GGUF（llama.cpp）版本构建，然后下载。
- 本地服务器默认只绑定 localhost。打开 "Serve on Local Network（在局域网提供服务）"会把绑定地址改成非 localhost；LM Studio 官方文档建议开启这个选项时同时打开身份验证（[Serve on network 文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)）。
- 它的独立智能体（agent）应用 LM Studio Bionic（1.1.5 或更新版本）也能运行 Splash 模型。LM Studio 说明，在 Bionic 里运行 Splash 需要 M3 或更新的 Mac、macOS 26.4 或更高版本，以及至少 36GB 统一内存（建议 48GB 以上）（[LM Studio 博客，Splash engine](https://lmstudio.ai/blog/splash-engine)）。

### llama.cpp（通过 Homebrew）

参考性的 C/C++ 引擎。Homebrew 为 macOS 15（Sequoia）及更新版本提供了预编译的 Apple 芯片 bottle 包（[formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)）。

```bash
brew install llama.cpp
llama-server --version
```

- 当前 Homebrew 配方（formula）版本：1.2.0（[formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)）。
- 用一个已下载的 GGUF 文件启动服务器：

```bash
llama-server --model /path/to/model.gguf --jinja
```

- `llama-server` 现在默认端口是 **9931**；旧版本默认是 8080（[旧版 server README](https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md)）。默认绑定地址是 `127.0.0.1`（[当前版 server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。如果要对照旧教程，传 `--port 8080`。
- `--jinja` 启用 Jinja 聊天模板引擎，工具调用（tool use）需要它；当前版本已经默认启用，所以加不加这个参数都无妨（[同一 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
- 按其自身的功能列表，它实现了兼容 OpenAI 的聊天补全（chat completions）、responses 和嵌入（embeddings）接口，外加兼容 Anthropic Messages 格式的聊天补全（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
- 用 `--api-key`、`--api-key-file` 或 `LLAMA_API_KEY` 环境变量设置 API 密钥（API key）（[同一 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。

### mlx-lm

一个用于在 Apple 芯片上运行和微调（fine-tuning）大语言模型的 Python 包，基于 MLX（[mlx-lm README](https://github.com/ml-explore/mlx-lm)），MLX 是 Apple 机器学习研究团队的数组框架（[MLX README](https://github.com/ml-explore/mlx)）。

最简单的安装方式是通过 Homebrew 配方（目前是 0.32.2，[formulae.brew.sh](https://formulae.brew.sh/formula/mlx-lm)）：

```bash
brew install mlx-lm
```

或者在虚拟环境里用 pip 安装。Homebrew 自带的 Python 被标记为外部管理（externally managed），直接在里面 `pip install` 会失败（[Homebrew，Language Runtimes and Packages](https://docs.brew.sh/Language-Runtimes-and-Packages)）：

```bash
brew install python
python3 -m venv ~/.venvs/mlx
source ~/.venvs/mlx/bin/activate
python -m pip install -U mlx-lm
```

首次运行并提供服务：

```bash
mlx_lm.server --model mlx-community/Mistral-7B-Instruct-v0.3-4bit
```

- 这会在 "`localhost` 的端口 `8080`" 启动一个文本生成服务器（[mlx-lm SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）；如果模型还没缓存过，首次运行会从 Hugging Face 下载。
- mlx-lm 官方文档把这个服务器称为"not recommended for production as it only implements basic security checks（不建议用于生产环境，因为它只实现了基本的安全检查）"（[同一文档](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）。请让它保持在 localhost 上运行。
- `--kv-bits`、`--kv-group-size` 和 `--quantized-kv-start`（默认 5000）会对 KV 缓存做量化（quantization），在长上下文时省内存（[同一文档](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)）。
  - 设置了 `--kv-bits` 后，服务器会逐个处理请求（不做批处理）。
- 当前版本：v0.32.2（[mlx-lm 发布页](https://github.com/ml-explore/mlx-lm/releases)）。

### Splash

一个面向 Apple 芯片的新推理引擎，带自动内存规划和内置聊天页面（[Splash README](https://github.com/incoai/splash)）。

- 需要 Apple M3 或更新的芯片，以及 macOS 26.4 或更新版本（[Splash README](https://github.com/incoai/splash)）。

```bash
brew install incoai/tap/splash
splash serve --model mlx-community/Qwen3.8-27B-4bit
```

- 默认监听地址是 `127.0.0.1:8000`。除非你自己设置，否则不需要 API 密钥（见第 5 节）（[Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)）。
- 当前版本：1.8.2（[Splash 发布页](https://github.com/incoai/splash/releases)）。

### oMLX

一个基于 MLX 的服务器，带菜单栏应用；需要 macOS 15.0 或更新版本、Python 3.11 到 3.13，以及 Apple 芯片（[oMLX README](https://github.com/jundot/omlx)）。

```bash
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx          # add --with-custom-kernel if you have the full Xcode app installed
```

- 最新打标签的构建是 v0.8.6rc2（12/13/26），是候选发布版；最新的正式（非候选）版本号是 v0.8.5（[oMLX 发布页](https://github.com/jundot/omlx/releases)）。

### 哪个引擎最快？

```mermaid
flowchart TD
  A["Mac 搭载 M3 或更新芯片<br/>且 macOS 26.4+？"] -->|"是"| B["使用 Splash<br/>（在我们的测试和大多数<br/>已发表对比中最快）"]
  A -->|"否"| C["使用 Ollama<br/>（在 Apple 芯片上自动用 MLX，<br/>排第二快，无需调优）"]
  B -.->|"例外情况，一项社区测试：<br/>Qwen3.6-35B 在 Mac mini M6 上"| D["LM Studio 里的 MLX 在散文任务上更快，<br/>Kapitsa 整体表现更快"]
  C -->|"想要更多控制，<br/>且不介意加参数"| E["llama.cpp，打开 MTP 标志<br/>（解码速度约快 1.7 倍）"]
  F["mlx-lm 0.32.2"] -.->|"今天<br/>无法加载这个模型"| G["暂时避免使用"]
```

简短回答，针对搭载 M3 或更新芯片的 Mac：
- **Splash** 在我们自己的测试中最快，在大多数纳入了它的已发表对比中也是最快，常常领先很多。
  - 例外情况：在一项 Mac mini M6 测试中，LM Studio 里的 MLX 在 35B 模型的散文任务上赢了它，而 Kapitsa 在那个模型上整体表现超过了它（见下文）。
  - 它需要 M3 或更新的芯片，以及 macOS 26.4 或更高版本（[Splash README](https://github.com/incoai/splash)）。
- **Ollama** 在我们的测试中排第二，且没有做任何调优：自 v0.40.0 起，它会在 Apple 芯片上自动用 MLX 运行受支持的模型（[v0.40.0 发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.0)）。
- **llama.cpp** 在我们的测试中最慢；打开 MTP（多 token 预测，multi-token prediction）后，单请求解码速度快了约 1.7 倍（同时发四个请求时约快 1.3 倍）。
- **mlx-lm** 0.32.2（其最新版本）在我们的测试中无法加载 Qwen4（`Model type qwen4_moe not supported`）。

把每一个数字都当作只代表一台机器、一个模型、一天的结果；使用前请先确认该引擎的当前版本。

#### 我们自己的测试：Qwen4-35B-A3B，M5 Pro，12/18/26

![我们自己在 M5 Pro 上实测的各引擎解码 tok/s、同时发四个请求的总 tok/s，以及提示读取耗时](../images/p13_engine_speed.png)

测试环境（第一方实测）：
- Apple M5 Pro，20 核 GPU，64GB 内存，macOS 27.2.1，接电源，无交换（swap）。
- 一次只跑一个引擎，每次都用全新的服务器，所有引擎用同一个客户端：Splash 仓库里的 `speed.py`（[speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py)）。
  - 短用例：16 条编程提示，贪心（greedy）解码，关闭思考（thinking），输出最多 1024 token。
  - 长用例：一条约 33,170 token 的提示（不同引擎的计数方式略有差异），然后重复发送同一条提示以测试提示缓存（prompt caching）。
- Splash 和 llama.cpp 用的是同一个 GGUF 文件，Unsloth 的 UD-Q4_K_M（[Unsloth GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)）。
- Ollama 用的是它自己的 `qwen4:35b-a3b` 模型（[Ollama library](https://ollama.com/library/qwen4)）；其服务器日志显示它跑在 Ollama 的 MLX 引擎上（[Ollama server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)）。

单请求解码速度（每秒 token 数，数值越大越好）：

| 引擎 | 解码 tok/s |
|---|---|
| Splash 1.8.2 | 217 |
| Ollama 0.40.23 | 150 |
| llama.cpp 1.2.0（开 MTP） | 85 |
| llama.cpp 1.2.0 | 51 |
| mlx-lm 0.32.2 | 无法加载模型 |

同时发四个请求（总每秒 token 数）：

| 引擎 | 总 tok/s |
|---|---|
| Splash | 356 |
| Ollama | 241 |
| llama.cpp（开 MTP） | 134 |
| llama.cpp | 103 |

读取一条约 33,170 token 的提示（首个 token 耗时，数值越小越好）：

| 引擎 | 首次读取 / 重复同一提示 |
|---|---|
| Splash | 12.5 秒 / 0.04 秒 |
| Ollama | 14.9 秒 / 14.8 秒（未观察到复用） |
| llama.cpp（开 MTP） | 35.0 秒 / 0.05 秒 |
| llama.cpp | 33.3 秒 / 0.05 秒 |

需要注意的地方：
- Splash 和 Ollama 默认每步会起草多个 token（推测解码，speculative decoding）；llama.cpp 只有打开 MTP 标志时才会这样做。
  - Ollama 的服务器日志显示它加载了一个 DFlash2 草稿模型（draft model）；Splash 的日志显示每步最多起草 8 个 token。
- Ollama 跑的是它自己的模型构建版本，而不是其他引擎用的 GGUF 文件，所以这一行比较的是"引擎加模型格式"的组合。
- 当天 Homebrew 版本的 Ollama 是 0.40.23；GitHub 上已经有 v0.40.24。
- 未测试：oMLX（其 Homebrew 安装建议使用需要完整 Xcode 应用的自定义内核构建）和 LM Studio（一个同时运行 llama.cpp 和 MLX 引擎的桌面应用）。
- 原始结果：[setup](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-setup.txt)、[script](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-engine_bench.sh)。
  - mlx-lm 失败详情：[server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.server.log)、[run details](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.meta.txt)。
  - 打印出的表格：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.log)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.log)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.log)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.log)。
  - 每一次请求：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.json)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.json)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.json)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.json)。
  - 服务器日志：[Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.server.log)、[Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)、[llama.cpp（开 MTP）](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.server.log)、[llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.server.log)。

#### 已发表的对比

**Splash 官方自己的数据**（[Splash performance doc](https://github.com/incoai/splash/blob/main/docs/performance.md)，厂商发布）：
- Qwen3.6-35B-A3B 解码：在 M5 Pro（20 核 GPU）上 Splash 175 tok/s，在 M3 Max（40 核 GPU）上 209 tok/s，而 llama.cpp 分别是 69 和 66。
- Qwen3.8-27B 解码：Splash 74 和 92，llama.cpp 16 和 17（开 MTP 时 27 和 20）。
- 发布博文，M5 Pro 48GB：Splash 在 35B 模型上解码 210 tok/s，oMLX 为 126，Ollama 为 75（[Inco AI 博客，9/17/26](https://inco.ai/blog/splash/)）。
- 更新的版本：在 M5 Pro 64GB 上 Qwen4 解码最高达 246 tok/s（[Splash 1.7.6](https://github.com/incoai/splash/releases/tag/1.7.6)），在 36GB 的 M5 Max 上达到 256 tok/s（[Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1)）。

**独立测试：Splash 对比 Ollama 对比 mlx-lm**（[tudalex.com，10/8/26](https://tudalex.com/blog/splash-vs-ollama-vs-mlx/)）：
- M4 Max（40 核 GPU）128GB，Qwen 3.8 27B 4-bit；Splash 1.0.2、Ollama 0.34.3、mlx-lm 0.31.3。
- 写代码：Splash 122 tok/s，Ollama 65，mlx-lm 29。
- 散文：Splash 64，Ollama 53，mlx-lm 29。

**独立测试：oMLX 对比 llama.cpp**（[Halfpenny Mac](https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark)）：
- M4 Pro 24GB，Qwen3.8-27B：oMLX 生成速度 15.8 tok/s，llama.cpp 为 10.4；提示读取速度大致相当（96.6 对 96.1）。
- 重复的提示在 oMLX 的缓存下 4.0 秒返回，冷启动则需要 18.4 秒。

**独立测试：Ollama、LM Studio 和 mlx-lm 在基础款 M4 上的表现**（[computingforgeeks，更新于 12/7/26](https://computingforgeeks.com/ollama-lm-studio-mlx-mac/)）：
- 一台搭载 M4 和 24GB 内存的 AWS EC2 Mac，Qwen3.5-9B，生成 tok/s：
  - Ollama 默认（MLX 开 MTP）：约 27。
  - mlx-lm 0.32.2：约 21。
  - LM Studio：MLX 下约 20，llama.cpp 下约 17。
  - Ollama 用 GGUF 模型：约 17。

**社区测试：Mac mini M6 32GB**（[HDZucht benchmarks](https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks)，借助 AI 助手撰写）：
- Qwen3.6-35B-A3B：LM Studio 里的 MLX 63 到 69 tok/s；Splash 在散文上 52 到 70，在代码上 136。
- Qwen3.8-27B：LM Studio 里的 GGUF 约 11 到 12 tok/s；Splash 在散文上 15 到 20。
- 10/22/26 的更新加入了 Kapitsa（Nace AI），它在 35B 模型上超过了 Splash：散文 69 到 84 tok/s，代码 160。

## 4. 适用于所有引擎的设置

### GPU 常驻内存（wired memory）上限

macOS 限制了 GPU 能常驻占用的内存量。如果一个模型相对你的内存偏大但仍然能装下，提高这个上限往往能让它跑得更快（[mlx-lm README](https://github.com/ml-explore/mlx-lm)）：

```bash
sudo sysctl iogpu.wired_limit_mb=114688
```

- 把 `114688` 换成一个比模型大小（MB）大，但比 Mac 总内存小的数值（[mlx-lm README](https://github.com/ml-explore/mlx-lm)）。
- 示例针对的是 128GB 的 Mac：114688MB 即 112GB，把剩下的留给 macOS 和其他应用。
- 每次重启都会重置，用 `sudo sysctl iogpu.wired_limit_mb=0` 可以恢复默认值（社区来源：[ModelPiper](https://modelpiper.com/blog/iogpu-wired-limit-mb-mac)、[Peddals Blog](https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/)）。重启后要重新执行这条命令。
- Splash 启动时会自行规划内存预算，最多用 Mac 内存的十分之九（[Splash 服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)）。
  - 提高常驻内存上限也会提高这个预算所依据的 GPU 建议值。
  - 只有显式设置 `--max-memory` 才能超过十分之九的上限。

### 上下文长度与内存

上下文窗口越长，除了模型权重本身，KV 缓存需要的内存也越多。在第 1 节的表格里，"舒适"一列假设的是 32K 上下文，"紧张"一列是 8K（[AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)）。如果你调高上下文长度，留意活动监视器（Activity Monitor）里的内存压力（Memory Pressure），如果变黄或变红就调回去（详见故障排查）。

### 模型存放位置和磁盘空间

Hugging Face 的下载内容（mlx-lm、Splash 和 `hf download` 都会用到）缓存在 `HF_HUB_CACHE` 指向的位置，默认是 `$HF_HOME/hub`；`HF_HOME` 本身默认是 `~/.cache/huggingface`，里面也存放你的访问令牌（access token）（[Hugging Face Hub 环境变量文档](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)）。Ollama 把自己的模型存在 `~/.ollama/models`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。

要把 Hugging Face 模型存到外接硬盘而不是内置 SSD：

```bash
export HF_HUB_CACHE="/Volumes/MyDisk/huggingface/hub"
```

- 把 `MyDisk` 换成 `ls /Volumes` 列出的某一项。
- `export` 只对当前这个终端窗口有效；要持久生效，把这行加到 `~/.zprofile` 里。
- 要迁移已有缓存，请移动整个 `hub` 文件夹，不要只移动部分文件。
  - 每个 `snapshots` 文件夹里的文件都是指向模型 `blobs` 文件夹的符号链接（symlink）（[Hugging Face，管理你的缓存](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)）。
  - 只复制 snapshot 文件夹会留下失效的链接。

## 5. 提供兼容 OpenAI 的接口，保持绑定在 127.0.0.1

上面所有引擎默认都绑定回环地址（loopback address），意味着只有同一台 Mac 上的程序能访问它们：

| 引擎 | 默认地址及身份验证 |
|---|---|
| Ollama | `127.0.0.1:11434`（[常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。不需要密钥；`OLLAMA_HOST` 可更改绑定地址 |
| llama-server | `127.0.0.1:9931`（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。默认不需要密钥；用 `--api-key` / `--api-key-file` / `LLAMA_API_KEY` 可要求密钥 |
| LM Studio | 仅限 localhost，除非打开了 "Serve on Local Network"（[文档](https://lmstudio.ai/docs/developer/core/server/serve-on-network)）。默认不开启身份验证；开启后需要 API 令牌（[身份验证文档](https://lmstudio.ai/docs/developer/core/authentication)） |
| mlx_lm.server | `127.0.0.1:8080`，完全没有 API 密钥选项（[server.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py)）；其官方文档称它"not recommended for production（不建议用于生产环境）"（[SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)） |
| Splash | `127.0.0.1:8000`（[服务器文档](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)）。除非设置 `--api-key` 或 `SPLASH_API_KEY`，否则不需要密钥 |
| oMLX | `127.0.0.1:8000`（[oMLX CLI](https://github.com/jundot/omlx/blob/main/omlx/cli.py)）。`--api-key` 可设置密钥；oMLX 在没有密钥的情况下会拒绝非回环地址的绑定（[README](https://github.com/jundot/omlx)） |

实用建议：

- 除非你确实需要让另一台设备访问，否则把每个服务器都留在 `127.0.0.1` 上。
- Splash 和 oMLX 默认都用 8000 端口，所以一次只运行其中一个，或者给其中一个指定不同的 `--port`。
- 要从网络里的另一台 Mac 或设备使用这个服务器，优先用 SSH 隧道而不是直接开放端口（[ssh `-L`](https://man.openbsd.org/ssh)）：
  - 运行服务器的那台 Mac 需要打开远程登录（Remote Login）（[Apple 支持](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac)）。

```bash
ssh -L 8000:127.0.0.1:8000 my-mac.local
```

把 `my-mac.local` 换成服务器那台 Mac 的主机名。

然后让远程客户端访问 `http://127.0.0.1:8000`，就像服务器在它本地一样。

- 如果必须直接绑定到网络，请选用带密钥选项的引擎（llama-server、LM Studio、Splash、oMLX），并先设置好密钥。没有密钥选项的引擎（mlx_lm.server）只能留在 localhost 上。
- 把任何兼容 OpenAI 的客户端（Python 的 `openai` 包、各种聊天应用（chat app））指向该引擎的基础 URL（base URL）。
  - Ollama：`http://localhost:11434/v1/`，任意 API 密钥字符串即可，Ollama 会忽略它（[OpenAI 兼容性文档](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)）。
  - llama-server：`http://localhost:9931/v1`（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
  - 只要引擎本身不强制校验，任意非空字符串都能当 API 密钥用。

## 6. 故障排查

**内存压力或交换（swapping）：**
- 打开活动监视器（Activity Monitor）> 内存，观察内存压力（Memory Pressure）图表（[Apple 支持，检查你的 Mac 是否需要更多内存](https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac)）。
  - Apple 的说法：绿色表示你的 Mac 正在高效使用内存，黄色表示可能最终需要更多内存，红色表示需要更多内存。
  - 模型运行期间，黄色或红色通常意味着模型加上下文再加 macOS 已经超出了统一内存的承载范围（一般性指导）。
- 按顺序尝试这些办法：关闭其他占内存的应用；换一个更小或量化程度更高的模型；降低上下文长度；如果你调高过 `iogpu.wired_limit_mb`，把它调低几 GB。

**生成速度慢：**
- 把"解码（decode）"速度（模型写输出时的每秒 token 数）和"预填充（prefill）"速度（模型读取你输入时的速度）分开看。输入很长时，瓶颈往往在预填充而不是解码（一般性指导）。
- 检查模型是不是真的跑在 GPU 上而不是系统内存里：`ollama ps` 的 PROCESSOR 列会显示 `100% GPU`、`100% CPU`，或者两者的混合比例（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
- 确认你用的是当前版本的引擎，例如 Ollama v0.40.23 就让多个 Qwen 模型在 Apple 芯片上跑得更快（[发布说明](https://github.com/ollama/ollama/releases/tag/v0.40.23)）。

**服务器启动不了，或端口已被占用：**
- 查一下该引擎实际默认用的端口（见第 5 节的表格）。
  - 旧教程假定 llama-server 以前的默认端口是 8080；现在的默认端口是 9931（[server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)）。
  - Splash 和 oMLX 都用 8000。
- 选一个空闲端口，并更新你客户端的基础 URL：
  - llama-server、mlx_lm.server、Splash、oMLX：加上 `--port 8001`。
  - Ollama：`OLLAMA_HOST=127.0.0.1:8001 ollama serve`（[Ollama 常见问题](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)）。
  - LM Studio：在服务器设置里更改 Server Port（服务器端口）（[文档](https://lmstudio.ai/docs/developer/core/server/settings)）。

**磁盘空间被占满：**
- 模型文件会积累在 Hugging Face 缓存和 `~/.ollama/models` 里（见第 4 节）。
  - 用 `du -sh ~/.cache/huggingface ~/.ollama/models` 查看大小。
  - 删除不用的模型，或者用 `HF_HUB_CACHE` 和 `OLLAMA_MODELS` 把缓存移到外接硬盘上。

**风扇噪音大或 Mac 发烫：**
- 先找出到底是什么在占用资源：打开活动监视器（Activity Monitor），点击 CPU，再选择 Window > CPU History（CPU 使用历史）查看最近的活动情况（[Apple 支持，查看 CPU 活动](https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac)）。
  - 模型在生成文本时会让芯片保持繁忙，所以运行期间有一些风扇噪音是正常的（一般性指导）。
  - 一个你没主动启动、却长时间占满一整个核心（100%）甚至更多的进程，是一个单独的后台问题，和模型无关；重启或更新那个应用即可（一般性指导）。
- 响声不一定来自风扇。如果你在用远程桌面，远程会话的声音也可能通过你 Mac 的扬声器播放出来。
  - 在 Windows App 里，你可以针对每台远程 PC 分别选择声音播放位置：在这台电脑上、在远程 PC 上，还是从不播放（[Microsoft Learn，Windows App 中的音频重定向](https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams)）。

**模型下载让 VPN 或网络安全客户端一直很忙：**
- 检查或转发你流量的客户端会对每一个字节都做处理，所以一次很快的多文件模型下载可能会让它们一直忙到下载结束（一般性指导）。
- 用 `hf download <repo> --max-workers 2` 减少下载并发数；默认值是 8（[hf CLI 参考文档](https://huggingface.co/docs/huggingface_hub/package_reference/cli)）。
- 让下载先完成再启动模型，这样两种负载就不会叠加在一起（一般性指导）。

**减少对你其他 Apple 设备的后台流量：**
- 隔空接力（Handoff）在附近开着蓝牙和 Wi-Fi、且共用同一个 Apple 账号的设备之间生效。在 macOS Ventura 13 或更新版本上关闭它：打开系统设置 > 通用 > AirDrop 与隔空接力（AirDrop & Continuity，或 AirDrop & Handoff）（[Apple 支持，隔空接力](https://support.apple.com/en-us/102426)）。
- 如果你不在这台 Mac 上用它们，可以在"信息"里的 设置 > iMessage 退出 iMessage 登录（[Apple 支持，设置"信息"](https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac)），并在 FaceTime 里的 FaceTime > 设置 > 通用 退出 FaceTime 登录（[Apple 支持，FaceTime 退出登录](https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac)）。
  - 退出 FaceTime 登录后，在重新登录之前，这台 Mac 都无法拨打或接听 FaceTime 通话。

## 7. Thunderbolt 5：让一个模型跨多台 Mac 运行

核对于 12/18/26。

- macOS 26.2 加入了通过 Thunderbolt 5 实现的 RDMA。[MLX 的分布式后端（JACCL）](https://ml-explore.github.io/mlx/build/html/usage/distributed.html)用它把一个模型拆分到多台 Mac 上运行，这样即使模型大到单台 Mac 的内存装不下，也仍然能跑起来。
- 前提条件：组里的每台 Mac 都需要有 Thunderbolt 5 接口，并且每台 Mac 都要先启用一次 RDMA。
  - 在 macOS 恢复模式（Recovery）里启用：在那里打开终端，运行 `rdma_ctl enable`，然后重启。这一步无法远程完成，即使用 `sudo` 也不行，因为它发生在正常系统加载之前。
  - 用 `ibv_devices` 确认启用成功。
- 这是 MLX 的功能，不属于 Splash、Ollama 或 llama.cpp；要把模型分摊到整个集群，需要用 `mlx-lm` 的分布式启动方式。

## 8. 在 Mac 上跑 Qwen4-35B-A3B

核对于 12/18/26。Qwen4-35B-A3B 是一个混合专家（mixture-of-experts）模型，在统一内存上跑得不错，因为每个 token 只会激活其中一部分权重。另见[Qwen4-35B-A3B：AMD 对比 NVIDIA 迷你工作站](15-qwen4-on-pcs.md)，了解同一模型在非 Mac 硬件上的表现。

### 内存档位

这个模型是 [`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)（连同其 PLE 表、视觉投影器和草稿模型，下载大小约 37GB），用 [Splash](https://github.com/incoai/splash) 1.8.2 或更新版本提供服务，需要 M3 或更新的芯片，以及 macOS 26.4 或更新版本。Splash 唯一的内存旋钮 `--max-memory` 按档位设置：

- **24GB**（MacBook Air/Pro，M3+）：`--max-memory 16G --max-context 128K`。速度慢：模型大部分内容要从 SSD 流式读取。换成更小的量化版本，比如 `UD-IQ2_M` 或 `UD-IQ4_XS`（Unsloth 官方针对 24GB Mac 的推荐版本），速度会更快。
- **32GB**：`--max-memory 24G --max-context 200K`。大约 77% 的路由专家（routed experts）和 KV 能装进这个预算。
- **48GB**（M4 Pro/Max）：`--max-memory 34G --max-context 512K`。社区报告（Splash 1.8.0，M5 Pro 48GB）显示单请求解码速度约 150 tok/s。
- **64GB**（M4/M5 Max，Mac Studio）：`--max-memory 34G --max-context 1M`，并自动开启 DFlash2 推测解码（speculative-decoding）草稿模型。
- **128GB**（M4/M5 Max，Mac Studio）：内存不再是瓶颈；`--max-memory 64G --max-context 1M` 是速度最快的默认设置，也可以换成更大的 llama.cpp 量化版本（UD-Q6_K/UD-Q8_K_XL），在长时间智能体工作中换取一点精度提升。
- 每个档位都需要大约 70GB 的空闲磁盘空间，用来存放模型文件以及溢出到 SSD 的 KV 缓存。

### 设置步骤（概览）

1. 检查芯片/内存/macOS/磁盘空间（`sysctl -n machdep.cpu.brand_string`、`sw_vers -productVersion`、`df -h ~`）；Splash 需要 M3 或更新的芯片、macOS 26.4 或更新版本、至少 24GB 内存，以及大约 70GB 空闲磁盘。
2. 如果还没安装 [Homebrew](https://brew.sh)，先安装它，然后运行 `brew install incoai/tap/splash`。
3. 按你所在内存档位的设置（见上文）启动服务器，这同时也会在各档位之间统一设置采样参数、推理强度（reasoning effort）和空闲释放行为。
4. 冒烟测试兼容 OpenAI/Anthropic 的接口，然后接入一个编程智能体（Splash 内置了 Claude Code、Codex、OpenCode 等的一键启动脚本）。
5. 在 M1 或 M2 Mac 上，或 macOS 低于 26.4 时，Splash 跑不了；请改用 llama.cpp（见下文"备选引擎"）。

### 备选引擎

M5 Max 128GB 上各引擎的解码速度（公开数据，由于设置不同，不完全可比）：llama.cpp 约 91 到 118.5 tok/s（开启 MTP 推测解码时），MLX（`mlx-lm`）约 69 到 75 tok/s，Ollama 约 90 tok/s（M5 Max 64GB），LM Studio 约 98.5 tok/s，oMLX 约 127 到 178 tok/s（40 核 M5 Max）。[LiteRT-LM](https://ai.google.dev/edge/litert) 提供了针对 16GB 和 24GB Mac 的构建版本，低于 Splash 推荐的 24GB 门槛。

### 故障排查要点

- **推荐的 Splash 版本：1.8.2 或更新**（默认 INT8 KV 缓存）。`--kv-format nvfp4` 选项在 150k 到 426k token 的长智能体会话中可能会卡死循环，请保持默认的 INT8。
- 在某些 Splash 版本上，上下文超过约 200k token 后解码速度会明显变慢；据报告 1.8.2 修复了这个问题。
- 在长时间、大量使用工具的智能体对话中，模型有时会把自己的规划文字泄漏到回答里；这在多个 Splash 版本上都有报告，但尚未确认是 Splash 特有的问题。
- 模型有时在调用工具后不会结束自己的回合，而且在部分 llama.cpp 构建版本上，带多个参数的工具调用有时会得到空参数。

### 硬件建议

针对这个模型实测速度最快的是搭载 M5 Ultra 的 Mac Studio，其次是任何搭载 M5 Max 芯片、64GB 或更大内存的 Mac（解码速度更多取决于内存带宽而非内存大小）。搭载 M5 Pro、48GB 或 64GB 的 Mac，在没有 Max 级别芯片的情况下也能提供不错的速度。运行 Splash 的最低要求：M3 或更新芯片、macOS 26.4 或更新版本、24GB 内存（速度慢，因为模型要从 SSD 流式读取）；M1 和 M2 Mac 完全无法运行 Splash。

### 基准测试数据

本指南实测了一台 Apple M5 Pro、64GB 内存、Splash 1.8.2（开启 DFlash2 草稿，INT8 KV 缓存）：在简短编程提示上解码速度约 201 到 218 tok/s，在一条 33K token 的提示上首个 token 耗时 12.89 到 12.96 秒（预填充 2,560 到 2,574 tok/s）。原始请求日志、打印出的表格和一份参考用的 Hermes 智能体配置都在 [`benchmarks/qwen4-35b-a3b/`](../benchmarks/qwen4-35b-a3b/)（文件名前缀为 `m5pro-64gb-`）。另见 [AMD 对比 NVIDIA 迷你工作站对比](15-qwen4-on-pcs.md)，了解同一模型在其他硬件上的表现。

## 9. 该买哪款 Mac？

核对于 12/18/26。价格每周都在变，购买前请重新核对当前价格。

- **[Mac Studio](https://www.apple.com/mac-studio/) M5 Max 或 M5 Ultra**，适合聊天和大模型的最佳全能工作站
  - M5 Max：18 核 CPU，最多 40 核 GPU，最多 128GB 统一内存，带宽 460 到 614 GB/s。起价 $2,499；128GB 配置需要 40 核 GPU，起价 $5,099。
  - M5 Ultra：36 核 CPU，最多 80 核 GPU，最多 512GB，带宽 1.2 TB/s。起价 $5,499；512GB/16TB 配置约 $29,799。
  - 在统一内存机型中，每美元能换来的内存带宽最高，因此 token 生成速度也最快，没有 CUDA，所以只能用 MLX、llama.cpp、Ollama 或 LM Studio。
  - 128GB 配置能跑 gpt-oss-120b 和大约 200B 参数级别的 MoE 模型；512GB 配置能以 4-bit 跑 DeepSeek 级别（约 670B 参数）的模型。
- **[MacBook Pro](https://www.apple.com/macbook-pro/) 16 英寸 M5 Max**，兼顾速度与续航、适合运行大模型的最佳笔记本电脑
  - 最多 128GB 内存，带宽 614 GB/s；第三方评测实测 Wi-Fi 续航约 18.5 小时。
  - 14 英寸和 16 英寸两款都有；对持续高负载工作来说，16 英寸是更好的选择（散热器更大，风扇更安静）。
- **相比其他平台的取舍**：没有 CUDA（需要改用 MLX/llama.cpp/Ollama/LM Studio，而不是 NVIDIA 技术栈），而且在处理很长文档时的提示处理（prefill）速度比 NVIDIA GPU 或 DGX Spark 慢；对比可参见 NVIDIA 篇的[该买哪款硬件？](11-local-nvidia.md#7-该买哪款硬件)以及 AMD 篇的 [12-local-amd.md](12-local-amd.md#7-该买哪款硬件)。

---

## 📚 来源

本节引用的每个公开页面，均已打开并核对：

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

[🏠 首页](../README.md) · [◀ 在 AMD 硬件上运行模型（Radeon、Ryzen AI）](12-local-amd.md) · [在你的工具里使用本地模型 ▶](14-local-tools.md)

<sub>最后更新 12/18/26。仅使用公开来源。</sub>

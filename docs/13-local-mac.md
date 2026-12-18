[🏠 Home](../README.md) · [◀ Run models on AMD (Radeon, Ryzen AI)](12-local-amd.md) · [Use your local model from your tools ▶](14-local-tools.md)

# 🍎 Run models on a Mac (Apple silicon)

A beginner-friendly guide to running open-weight language models on your own Mac, with no cloud account and no per-token bill. Covers checking your hardware, installing an engine, setting memory limits, and keeping the server private.

> 🧭 Part of [run models on your own computer](10-run-locally.md). Same section: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [connect your tools](14-local-tools.md) · [Qwen4 speed: AMD vs NVIDIA minis](15-qwen4-on-pcs.md)

Checked 12/17/26. Versions and prices change fast; re-check the linked source before you rely on a number.

> 📑 **On this page:** [1. Check your chip, memory, and macOS version](#1-check-your-chip-memory-and-macos-version) · [2. Install Homebrew](#2-install-homebrew) · [3. Pick an engine](#3-pick-an-engine) · [4. Settings that apply across engines](#4-settings-that-apply-across-engines) · [5. Serving an OpenAI-compatible endpoint, kept on 127.0.0.1](#5-serving-an-openai-compatible-endpoint-kept-on-127001) · [6. Troubleshooting](#6-troubleshooting) · [7. Thunderbolt 5: one model across several Macs](#7-thunderbolt-5-one-model-across-several-macs) · [8. Qwen4-35B-A3B on a Mac](#8-qwen4-35b-a3b-on-a-mac) · [9. Which Mac should I buy?](#9-which-mac-should-i-buy)

## 1. Check your chip, memory, and macOS version

Apple menu > System Settings > General > About shows your chip, memory and macOS version ([Apple Support, View About settings on Mac](https://support.apple.com/guide/mac-help/view-about-settings-mchlea7173f3/mac)).

Or paste these into Terminal ([sysctl](https://ss64.com/mac/sysctl.html) and [sw_vers](https://ss64.com/mac/sw_vers.html) references):

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                        # free disk (Avail column)
```

### Sizing guide by unified memory (community)

![Unified memory needed by model, tight fit vs. comfortable fit, from the sizing table below](../images/p13_sizing.png)

Apple Silicon Macs use unified memory shared between CPU and GPU, so your total RAM is the practical ceiling on model size: macOS compression and swap can let a marginal model launch, but they are not a replacement for enough memory ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). A community sizing guide (not an official Apple or engine source) puts the general tiers as ([AI on Mac, How much unified memory](https://ai-on-mac.com/articles/unified-memory-mac-en/), last reviewed 11/3/26):

| Unified memory | What fits (community) |
|---|---|
| 16GB | 7B-8B models at Q4/Q5, short to moderate context |
| 24-32GB | 12B-32B at Q4: the best all-round starting tier |
| 48-64GB | Many 32B workloads; 70B Q4 on 64GB needs model-specific checks |
| 96-128GB+ | 70B at higher precision, 100B-120B Q4, long context |

The same article gives planning estimates (calculated, not measured) for specific models ([same source](https://ai-on-mac.com/articles/unified-memory-mac-en/)):

- "Tight" means 8K context with about 5GB left for macOS and a few apps.
- "Comfortable" means 32K context with an 8GB app reserve and at most 85% memory use.

| Model (Q4 weights) | Tight fit / comfortable fit |
|---|---|
| Qwen 3.5 9B (5.1GB) | 16GB / 24GB |
| Gemma 4 12B (6.8GB) | 16GB / 24GB |
| gpt-oss 20B MoE (11.9GB) | 24GB / 32GB |
| Qwen 3.8 27B (15.4GB) | 24GB / 36GB |
| Gemma 4 31B (17.5GB) | 32GB / 48GB |
| Qwen 3.6 35B-A3B MoE (19.9GB) | 32GB / 48GB |
| Llama 3.1 70B (39.9GB) | 64GB / 96GB |

Rule of thumb (community, from the same source's definitions):

- Budget the quantized file size plus its KV cache for your context length.
- Then leave about 5GB (tight) to 8GB (comfortable) for macOS and your other apps.

## 2. Install Homebrew

Most engines below install through Homebrew. If `brew --version` already works, skip this.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- Paste this straight from the [Homebrew homepage](https://brew.sh) into Terminal (Cmd+Space, type `Terminal`, Return).
- It asks for your Mac password and may install Apple's Command Line Tools ([install.sh](https://github.com/Homebrew/install/blob/HEAD/install.sh)).
- When it finishes, it prints "Next steps". Run the lines it shows; in zsh they look like this:

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

Keep Homebrew current before you install or troubleshoot anything else:

```bash
brew update && brew upgrade
```

## 3. Pick an engine

Current stable versions as of 12/17/26:

| Engine | Latest version |
|---|---|
| [Ollama](https://github.com/ollama/ollama/releases) | v0.40.24 (12/17/26) |
| [LM Studio](https://lmstudio.ai/changelog/lmstudio) | 0.4.31 (12/9/26) |
| [llama.cpp](https://github.com/ggml-org/llama.cpp/releases) | v1.2.0 (12/16/26); the daily `b*` builds are prereleases |
| [mlx-lm](https://github.com/ml-explore/mlx-lm/releases) | v0.32.2 (10/15/26, no newer release) |
| [Splash](https://github.com/incoai/splash/releases) | 1.8.2 (12/14/26) |
| [oMLX](https://github.com/jundot/omlx/releases) | v0.8.6rc2 (12/13/26, release candidate); v0.8.5 is the latest non-rc tag |

Not sure which to pick? See [Which engine is fastest?](#which-engine-is-fastest) at the end of this section.

### Ollama

Simplest to start with: one binary, a model library, an OpenAI-compatible server ([OpenAI compatibility docs](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).

```bash
brew install ollama
ollama serve
```

Leave that window open, then in a second Terminal window (Cmd+N):

```bash
ollama run qwen3.8
```

- Since [v0.40.0](https://github.com/ollama/ollama/releases/tag/v0.40.0), on Apple Silicon, model architectures that the MLX runtime supports run on MLX automatically. The release notes title this "Models run on MLX on Apple Silicon by default."
- v0.40.23 (12/14/26) made Qwen4, Qwen3.8 Flash Next, Qwen 3.6 and Qwen 3.5 faster on Apple silicon, per its [release notes](https://github.com/ollama/ollama/releases/tag/v0.40.23).
- v0.40.24 (12/17/26) fixed a crash loading Qwen4 with a draft model on Apple silicon and improved memory tracking on macOS, per its [release notes](https://github.com/ollama/ollama/releases/tag/v0.40.24).
- Default bind address is `127.0.0.1:11434` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). Change it with the `OLLAMA_HOST` environment variable; leave it alone unless you need LAN access.
- Set the context window with `OLLAMA_CONTEXT_LENGTH`, e.g. `OLLAMA_CONTEXT_LENGTH=8192 ollama serve` ([same FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- Models are stored in `~/.ollama/models`; set `OLLAMA_MODELS` to use another folder ([same FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

### LM Studio

A desktop app with a model browser and a built-in OpenAI-compatible server ([LM Studio developer docs](https://lmstudio.ai/docs/developer/openai-compat)). LM Studio says it runs "with MLX and llama.cpp under the hood" ([lmstudio.ai](https://lmstudio.ai)).

- Download from [lmstudio.ai](https://lmstudio.ai); install like any Mac app.
- First run: pick a model from the in-app search, choose an MLX or GGUF (llama.cpp) build, and download it.
- The local server binds to localhost by default. Enabling "Serve on Local Network" switches the bind to a non-localhost address; LM Studio's own docs recommend turning on authentication if you do that ([Serve on network docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network)).
- Its separate agent app, LM Studio Bionic (1.1.5 or newer), can also run Splash models. LM Studio states Splash in Bionic needs an M3 or newer Mac, macOS 26.4 or later, and at least 36GB of unified memory (48GB or more recommended) ([LM Studio blog, Splash engine](https://lmstudio.ai/blog/splash-engine)).

### llama.cpp (via Homebrew)

The reference C/C++ engine. Homebrew ships prebuilt Apple Silicon bottles for macOS 15 (Sequoia) and newer ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).

```bash
brew install llama.cpp
llama-server --version
```

- Current Homebrew formula version: 1.2.0 ([formulae.brew.sh](https://formulae.brew.sh/formula/llama.cpp)).
- Start a server with a downloaded GGUF file:

```bash
llama-server --model /path/to/model.gguf --jinja
```

- `llama-server`'s default port is now **9931**; older builds defaulted to 8080 ([older server README](https://github.com/ggml-org/llama.cpp/blob/b6000/tools/server/README.md)). The default bind address is `127.0.0.1` ([current server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). Pass `--port 8080` if you need to match an older tutorial.
- `--jinja` uses the Jinja chat-template engine, which tool use needs; current builds already enable it by default, so passing it is harmless ([same README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- It implements OpenAI-compatible chat completions, responses, and embeddings routes, plus Anthropic Messages-compatible chat completions, per its own feature list ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
- Set an API key with `--api-key`, `--api-key-file`, or the `LLAMA_API_KEY` environment variable ([same README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).

### mlx-lm

A Python package for running and fine-tuning LLMs on Apple silicon with MLX ([mlx-lm README](https://github.com/ml-explore/mlx-lm)), the array framework from Apple machine learning research ([MLX README](https://github.com/ml-explore/mlx)).

Easiest install, as a Homebrew formula (currently 0.32.2, [formulae.brew.sh](https://formulae.brew.sh/formula/mlx-lm)):

```bash
brew install mlx-lm
```

Or with pip inside a virtual environment. Homebrew's Python is marked externally managed, so a plain `pip install` into it fails ([Homebrew, Language Runtimes and Packages](https://docs.brew.sh/Language-Runtimes-and-Packages)):

```bash
brew install python
python3 -m venv ~/.venvs/mlx
source ~/.venvs/mlx/bin/activate
python -m pip install -U mlx-lm
```

First run and serving:

```bash
mlx_lm.server --model mlx-community/Mistral-7B-Instruct-v0.3-4bit
```

- This starts a text-generation server "on port `8080` of the `localhost`" ([mlx-lm SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)); the model downloads from Hugging Face on first run if not already cached.
- mlx-lm's own docs call this server "not recommended for production as it only implements basic security checks" ([same doc](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)). Keep it on localhost.
- `--kv-bits`, `--kv-group-size`, and `--quantized-kv-start` (default 5000) quantize the KV cache to save memory on long contexts ([same doc](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)).
  - With `--kv-bits` set, the server handles requests one at a time (no batching).
- Current release: v0.32.2 ([mlx-lm releases](https://github.com/ml-explore/mlx-lm/releases)).

### Splash

A newer inference engine for Apple silicon, with automatic memory planning and a built-in chat page ([Splash README](https://github.com/incoai/splash)).

- Needs an Apple M3 or newer chip and macOS 26.4 or newer ([Splash README](https://github.com/incoai/splash)).

```bash
brew install incoai/tap/splash
splash serve --model mlx-community/Qwen3.8-27B-4bit
```

- Default listener is `127.0.0.1:8000`. No API key is required unless you set one (see section 5) ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)).
- Current version: 1.8.2 ([Splash releases](https://github.com/incoai/splash/releases)).

### oMLX

An MLX-based server with a menu bar app; needs macOS 15.0 or newer, Python 3.11 to 3.13 and Apple Silicon ([oMLX README](https://github.com/jundot/omlx)).

```bash
brew tap jundot/omlx https://github.com/jundot/omlx
brew install jundot/omlx/omlx          # add --with-custom-kernel if you have the full Xcode app installed
```

- The newest tagged build is v0.8.6rc2 (12/13/26), a release candidate; the latest non-release-candidate tag is v0.8.5 ([oMLX releases](https://github.com/jundot/omlx/releases)).

### Which engine is fastest?

```mermaid
flowchart TD
  A["Mac with M3 or newer chip<br/>and macOS 26.4+?"] -->|"Yes"| B["Use Splash<br/>(fastest in our run and most<br/>published comparisons)"]
  A -->|"No"| C["Use Ollama<br/>(auto MLX on Apple silicon,<br/>second fastest, no tuning)"]
  B -.->|"Exception, one community test:<br/>Qwen3.6-35B on a Mac mini M6"| D["MLX in LM Studio was faster on prose,<br/>Kapitsa was faster overall"]
  C -->|"Want more control,<br/>comfortable with flags"| E["llama.cpp, with the MTP flag<br/>(about 1.7x faster decode)"]
  F["mlx-lm 0.32.2"] -.->|"could not load<br/>this model today"| G["avoid for now"]
```

Short answer, for a Mac with an M3 or newer chip:
- **Splash** was fastest in our run and in most published comparisons that included it, often by a wide margin.
  - Exceptions: in a Mac mini M6 test, MLX in LM Studio beat it on prose with the 35B model, and Kapitsa beat it on that model overall (see below).
  - It needs an M3 or newer chip and macOS 26.4 or newer ([Splash README](https://github.com/incoai/splash)).
- **Ollama** came second in our run, with no tuning: since v0.40.0 it runs supported models on MLX automatically on Apple silicon ([v0.40.0 release notes](https://github.com/ollama/ollama/releases/tag/v0.40.0)).
- **llama.cpp** was the slowest in our run; turning on MTP (multi-token prediction) made one-request decode about 1.7× faster (about 1.3× with four requests at once).
- **mlx-lm** 0.32.2, its newest release, could not load Qwen4 in our run (`Model type qwen4_moe not supported`).

Treat every number as one machine, one model and one day; check the engine's current version before you rely on it.

#### Our own run: Qwen4-35B-A3B on an M5 Pro, 12/18/26

![Engine decode tok/s, four-request total tok/s, and prompt-read time from our own M5 Pro run](../images/p13_engine_speed.png)

Setup (first-party measurement):
- Apple M5 Pro with a 20-core GPU and 64GB, macOS 27.2.1, on AC power, no swap.
- One engine at a time, fresh server each, the same client for all: `speed.py` from the Splash repo ([speed.py](https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py)).
  - Short case: 16 coding prompts, greedy, thinking off, up to 1024 output tokens.
  - Long case: one prompt of about 33,170 tokens (engines count it slightly differently), then the same prompt again to test prompt caching.
- Splash and llama.cpp used the same GGUF, Unsloth's UD-Q4_K_M ([Unsloth GGUF](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF)).
- Ollama used its own `qwen4:35b-a3b` model ([Ollama library](https://ollama.com/library/qwen4)); its server log shows it running on Ollama's MLX engine ([Ollama server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log)).

Decode speed, one request at a time (tokens per second, higher is better):

| Engine | Decode tok/s |
|---|---|
| Splash 1.8.2 | 217 |
| Ollama 0.40.23 | 150 |
| llama.cpp 1.2.0 with MTP | 85 |
| llama.cpp 1.2.0 | 51 |
| mlx-lm 0.32.2 | could not load the model |

Four requests at once (total tokens per second):

| Engine | Total tok/s |
|---|---|
| Splash | 356 |
| Ollama | 241 |
| llama.cpp with MTP | 134 |
| llama.cpp | 103 |

Reading a prompt of about 33,170 tokens (time to first token, lower is better):

| Engine | First read / same prompt again |
|---|---|
| Splash | 12.5 s / 0.04 s |
| Ollama | 14.9 s / 14.8 s (no reuse seen) |
| llama.cpp with MTP | 35.0 s / 0.05 s |
| llama.cpp | 33.3 s / 0.05 s |

What to keep in mind:
- Splash and Ollama draft several tokens per step by default (speculative decoding); llama.cpp does so only with the MTP flag.
  - Ollama's server log shows it loading a DFlash2 draft model; Splash's log reports up to 8 tokens per step.
- Ollama ran its own model build, not the GGUF file the others used, so its row compares engine plus model format.
- Ollama 0.40.23 was the Homebrew version that day; v0.40.24 was already on GitHub.
- Not run: oMLX (its Homebrew install suggests a custom kernel build that needs the full Xcode app) and LM Studio (a desktop app that runs llama.cpp and MLX engines).
- Raw results: [setup](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-setup.txt), [script](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-engine_bench.sh).
  - mlx-lm failure: [server log](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.server.log), [run details](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-mlxlm.meta.txt).
  - Printed tables: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.log).
  - Every request: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.json), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.json), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.json), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.json).
  - Server logs: [Splash](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-splash.server.log), [Ollama](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-ollama.server.log), [llama.cpp with MTP](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp-mtp.server.log), [llama.cpp](../benchmarks/qwen4-35b-a3b/m5-pro-64gb-llamacpp.server.log).

#### Published comparisons

**Splash's own numbers** ([Splash performance doc](https://github.com/incoai/splash/blob/main/docs/performance.md), vendor-published):
- Qwen3.6-35B-A3B decode: Splash 175 tok/s on an M5 Pro (20-core GPU) and 209 on an M3 Max (40-core GPU), vs llama.cpp 69 and 66.
- Qwen3.8-27B decode: Splash 74 and 92, vs llama.cpp 16 and 17 (27 and 20 with MTP).
- Launch post, M5 Pro 48GB: Splash decoded 210 tok/s on the 35B model vs 126 for oMLX and 75 for Ollama ([Inco AI blog, 9/17/26](https://inco.ai/blog/splash/)).
- Newer releases: up to 246 tok/s decode for Qwen4 on an M5 Pro 64GB ([Splash 1.7.6](https://github.com/incoai/splash/releases/tag/1.7.6)), and 256 tok/s on a 36GB M5 Max ([Splash 1.8.1](https://github.com/incoai/splash/releases/tag/1.8.1)).

**Independent: Splash vs Ollama vs mlx-lm** ([tudalex.com, 10/8/26](https://tudalex.com/blog/splash-vs-ollama-vs-mlx/)):
- M4 Max (40-core GPU) 128GB, Qwen 3.8 27B 4-bit; Splash 1.0.2, Ollama 0.34.3, mlx-lm 0.31.3.
- Writing code: Splash 122 tok/s, Ollama 65, mlx-lm 29.
- Prose: Splash 64, Ollama 53, mlx-lm 29.

**Independent: oMLX vs llama.cpp** ([Halfpenny Mac](https://halfpennymac.com/omlx-vs-llamacpp-qwen38-27b-mac-benchmark)):
- M4 Pro 24GB, Qwen3.8-27B: oMLX generated 15.8 tok/s vs 10.4 for llama.cpp; prompt reading was about equal (96.6 vs 96.1).
- A repeated prompt came back in 4.0 s on oMLX's cache vs 18.4 s cold.

**Independent: Ollama, LM Studio and mlx-lm on a base M4** ([computingforgeeks, updated 12/7/26](https://computingforgeeks.com/ollama-lm-studio-mlx-mac/)):
- An AWS EC2 Mac with an M4 and 24GB, Qwen3.5-9B, generation tok/s:
  - Ollama default (MLX with MTP): about 27.
  - mlx-lm 0.32.2: about 21.
  - LM Studio: about 20 with MLX, about 17 with llama.cpp.
  - Ollama with a GGUF model: about 17.

**Community: Mac mini M6 32GB** ([HDZucht benchmarks](https://github.com/HDZucht/Mac-Mini-M6-LLM-benchmarks), written with an AI assistant):
- Qwen3.6-35B-A3B: MLX in LM Studio 63 to 69 tok/s; Splash 52 to 70 on prose, 136 on code.
- Qwen3.8-27B: GGUF in LM Studio about 11 to 12 tok/s; Splash 15 to 20 on prose.
- A 10/22/26 update adds Kapitsa (Nace AI), which beat Splash on the 35B model: 69 to 84 tok/s on prose and 160 on code.

## 4. Settings that apply across engines

### GPU wired memory limit

macOS caps how much memory the GPU may keep wired. If a model is large relative to your RAM but still fits, raising the cap can often speed it up ([mlx-lm README](https://github.com/ml-explore/mlx-lm)):

```bash
sudo sysctl iogpu.wired_limit_mb=114688
```

- Replace `114688` with a value larger than the model's size in megabytes but smaller than the Mac's total memory ([mlx-lm README](https://github.com/ml-explore/mlx-lm)).
- The example is for a 128GB Mac: 114688MB is 112GB, leaving the rest for macOS and other apps.
- Resets on every reboot, and `sudo sysctl iogpu.wired_limit_mb=0` restores the default (community: [ModelPiper](https://modelpiper.com/blog/iogpu-wired-limit-mb-mac), [Peddals Blog](https://blog.peddals.com/en/fine-tune-vram-size-of-mac-for-llm/)). Re-run the command after restarting.
- Splash plans its own memory budget at startup, at most nine tenths of the Mac's memory ([Splash server docs](https://github.com/incoai/splash/blob/main/docs/server.md#memory-and-context)).
  - A raised wired limit raises the GPU recommendation that budget follows.
  - Only an explicit `--max-memory` goes past the nine-tenths cap.

### Context length vs. memory

Longer context windows need more memory for the KV cache, on top of the model weights themselves. In the section 1 table, the "comfortable" column assumes a 32K context and the "tight" column 8K ([AI on Mac](https://ai-on-mac.com/articles/unified-memory-mac-en/)). If you raise context length, watch Activity Monitor's Memory Pressure (see Troubleshooting) and back off if it turns yellow or red.

### Model storage location and disk space

Hugging Face downloads (used by mlx-lm, Splash, and `hf download`) are cached under `HF_HUB_CACHE`, which defaults to `$HF_HOME/hub`; `HF_HOME` itself defaults to `~/.cache/huggingface` and also holds your access token ([Hugging Face Hub environment variables](https://huggingface.co/docs/huggingface_hub/package_reference/environment_variables)). Ollama keeps its own models in `~/.ollama/models` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).

To keep Hugging Face models on an external disk instead of your internal SSD:

```bash
export HF_HUB_CACHE="/Volumes/MyDisk/huggingface/hub"
```

- Replace `MyDisk` with an entry from `ls /Volumes`.
- `export` lasts only for that Terminal window; add the line to `~/.zprofile` to keep it.
- To move an existing cache, move the whole `hub` folder, not individual files.
  - Files in each `snapshots` folder are symlinks into the model's `blobs` folder ([Hugging Face, manage your cache](https://huggingface.co/docs/huggingface_hub/guides/manage-cache)).
  - Copying only a snapshot folder leaves broken links.

## 5. Serving an OpenAI-compatible endpoint, kept on 127.0.0.1

All the engines above default to the loopback address, meaning only programs on the same Mac can reach them:

| Engine | Default address, and auth |
|---|---|
| Ollama | `127.0.0.1:11434` ([FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)). No key; `OLLAMA_HOST` changes the bind address |
| llama-server | `127.0.0.1:9931` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)). No key by default; `--api-key` / `--api-key-file` / `LLAMA_API_KEY` to require one |
| LM Studio | Localhost only, unless "Serve on Local Network" is turned on ([docs](https://lmstudio.ai/docs/developer/core/server/serve-on-network)). Auth off by default; turning it on requires API tokens ([authentication docs](https://lmstudio.ai/docs/developer/core/authentication)) |
| mlx_lm.server | `127.0.0.1:8080`, no API-key option at all ([server.py](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/server.py)); its own docs call it "not recommended for production" ([SERVER.md](https://github.com/ml-explore/mlx-lm/blob/main/mlx_lm/SERVER.md)) |
| Splash | `127.0.0.1:8000` ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md#network-and-authentication)). No key unless you set `--api-key` or `SPLASH_API_KEY` |
| oMLX | `127.0.0.1:8000` ([oMLX CLI](https://github.com/jundot/omlx/blob/main/omlx/cli.py)). `--api-key` sets a key; oMLX refuses a non-loopback bind without one ([README](https://github.com/jundot/omlx)) |

Practical advice:

- Leave every server on `127.0.0.1` unless you specifically need another device to reach it.
- Splash and oMLX both default to port 8000, so run only one of them at a time or give one a different `--port`.
- To use the server from another Mac or machine on your network, prefer an SSH tunnel over opening the port ([ssh `-L`](https://man.openbsd.org/ssh)):
  - The Mac running the server needs Remote Login turned on ([Apple Support](https://support.apple.com/guide/mac-help/allow-a-remote-computer-to-access-your-mac-mchlp1066/mac)).

```bash
ssh -L 8000:127.0.0.1:8000 my-mac.local
```

Replace `my-mac.local` with the server Mac's hostname.

Then point the remote client at `http://127.0.0.1:8000` as if the server were local to it.

- If you must bind to the network directly, use an engine with a key option (llama-server, LM Studio, Splash, oMLX) and set a key first. Keep engines without a key option (mlx_lm.server) on localhost only.
- Point any OpenAI-compatible client (Python's `openai` package, various chat UIs) at the engine's base URL.
  - Ollama: `http://localhost:11434/v1/`, any API key string, which Ollama ignores ([OpenAI compatibility docs](https://github.com/ollama/ollama/blob/main/docs/api/openai-compatibility.mdx)).
  - llama-server: `http://localhost:9931/v1` ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Any non-empty string works as the API key unless the engine enforces one.

## 6. Troubleshooting

**Memory pressure or swapping:**
- Open Activity Monitor > Memory and watch the Memory Pressure graph ([Apple Support, check if your Mac needs more RAM](https://support.apple.com/guide/activity-monitor/check-if-your-mac-needs-more-ram-actmntr34865/mac)).
  - Apple: green means your Mac is using its RAM efficiently, yellow that it might eventually need more RAM, red that it needs more RAM.
  - While a model is running, yellow or red usually means the model plus its context plus macOS no longer fit in unified memory (general guidance).
- Fixes, in order: close other memory-heavy apps; pick a smaller or more aggressively quantized model; lower the context length; if you raised `iogpu.wired_limit_mb`, lower it back down a few GB.

**Slow generation:**
- Separate "decode" speed (tokens per second while the model writes) from "prefill" speed (while it reads your input). A long input is often limited by prefill, not decode (general guidance).
- Check whether the model is actually on the GPU rather than in system memory: the PROCESSOR column of `ollama ps` shows `100% GPU`, `100% CPU`, or a split ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
- Make sure you're on the current engine version; for example, Ollama v0.40.23 made several Qwen models faster on Apple silicon ([release notes](https://github.com/ollama/ollama/releases/tag/v0.40.23)).

**Server won't start, or port already in use:**
- Check which port the engine actually defaults to (see the table in section 5).
  - Older tutorials assume llama-server's former default of 8080; the current default is 9931 ([server README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)).
  - Splash and oMLX both use 8000.
- Pick a free port and update your client's base URL to match:
  - llama-server, mlx_lm.server, Splash, oMLX: add `--port 8001`.
  - Ollama: `OLLAMA_HOST=127.0.0.1:8001 ollama serve` ([Ollama FAQ](https://github.com/ollama/ollama/blob/main/docs/faq.mdx)).
  - LM Studio: change Server Port in its server settings ([docs](https://lmstudio.ai/docs/developer/core/server/settings)).

**Disk filling up:**
- Model files accumulate in the Hugging Face cache and in `~/.ollama/models` (see section 4).
  - Check sizes with `du -sh ~/.cache/huggingface ~/.ollama/models`.
  - Delete unused models, or move the caches to an external disk with `HF_HUB_CACHE` and `OLLAMA_MODELS`.

**Fans loud or the Mac running hot:**
- Find what is busy first: open Activity Monitor, click CPU, and choose Window > CPU History to see recent activity ([Apple Support, view CPU activity](https://support.apple.com/guide/activity-monitor/view-cpu-activity-actmntr43452/mac)).
  - A model that is generating text keeps the chip busy, so some fan noise while it runs is normal (general guidance).
  - A process you did not start that holds a full core (100%) or more for hours is a separate background problem, not the model; restart or update that app (general guidance).
- A loud sound is not always the fan. If you use a remote desktop, sound from the remote session can play through your Mac's speakers.
  - In Windows App you choose, per remote PC, whether to play sound on this computer, on the remote PC, or never ([Microsoft Learn, redirect audio in Windows App](https://learn.microsoft.com/en-us/windows-app/device-audio-folder-redirection-teams)).

**A model download keeps a VPN or network security client busy:**
- Clients that inspect or tunnel your traffic do work for every byte, so a fast multi-file model download can keep them busy until it ends (general guidance).
- Use fewer download workers with `hf download <repo> --max-workers 2`; the default is 8 ([hf CLI reference](https://huggingface.co/docs/huggingface_hub/package_reference/cli)).
- Let the download finish before you start the model, so the two loads do not stack (general guidance).

**Less background traffic to your other Apple devices:**
- Handoff works between nearby devices that have Bluetooth and Wi-Fi on and share one Apple Account. To turn it off on macOS Ventura 13 or later, open System Settings > General > AirDrop & Continuity (or AirDrop & Handoff) ([Apple Support, Handoff](https://support.apple.com/en-us/102426)).
- If you do not use them on this Mac, sign out of iMessage in Messages > Settings > iMessage ([Apple Support, set up Messages](https://support.apple.com/guide/messages/set-up-messages-ichte16154fb/mac)) and of FaceTime in FaceTime > Settings > General ([Apple Support, FaceTime sign out](https://support.apple.com/guide/facetime/sign-in-to-or-out-of-facetime-on-mac-fctme7243ba3/mac)).
  - After you sign out of FaceTime, you cannot make or receive calls on this Mac until you sign in again.

## 7. Thunderbolt 5: one model across several Macs

Checked 12/18/26.

- macOS 26.2 added RDMA over Thunderbolt 5. [MLX's distributed backend (JACCL)](https://ml-explore.github.io/mlx/build/html/usage/distributed.html) uses it to split one model across several Macs, so a model too large for any single Mac's memory can still run.
- Requirements: every Mac in the group needs a Thunderbolt 5 port, and RDMA must be turned on once per Mac.
  - Enable it in macOS Recovery: open Terminal there and run `rdma_ctl enable`, then reboot. This cannot be done remotely, even with `sudo`, since it runs before the normal OS loads.
  - Confirm it took with `ibv_devices`.
- This is an MLX feature, not a Splash, Ollama or llama.cpp one; use `mlx-lm`'s distributed launch to spread a model across the cluster.

## 8. Qwen4-35B-A3B on a Mac

Checked 12/18/26. Qwen4-35B-A3B is a mixture-of-experts model that runs well on unified memory because each token only activates a fraction of its weights. See also [Qwen4-35B-A3B: AMD vs NVIDIA mini workstations](15-qwen4-on-pcs.md) for the same model on non-Mac hardware.

### Memory tiers

The model is [`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF) (about 37GB to download with its PLE table, vision projector and draft model), served with [Splash](https://github.com/incoai/splash) 1.8.2 or newer on an M3 chip or newer with macOS 26.4 or newer. Splash's one memory knob, `--max-memory`, is set per tier:

- **24GB** (MacBook Air/Pro, M3+): `--max-memory 16G --max-context 128K`. Slow: most of the model streams from the SSD. A smaller quant such as `UD-IQ2_M` or `UD-IQ4_XS` (Unsloth's own recommendation for 24GB Macs) runs faster.
- **32GB**: `--max-memory 24G --max-context 200K`. About 77% of the routed experts and KV fit in that budget.
- **48GB** (M4 Pro/Max): `--max-memory 34G --max-context 512K`. Community reports (Splash 1.8.0, M5 Pro 48GB) put single-request decode around 150 tok/s.
- **64GB** (M4/M5 Max, Mac Studio): `--max-memory 34G --max-context 1M`, with the DFlash2 speculative-decoding draft on automatically.
- **128GB** (M4/M5 Max, Mac Studio): memory stops being the limit; `--max-memory 64G --max-context 1M` is the fast default, or switch to a larger llama.cpp quant (UD-Q6_K/UD-Q8_K_XL) for a small accuracy gain on long agent work.
- Every tier needs roughly 70GB of free disk for the model files plus SSD KV cache overflow.

### Setup (high level)

1. Check chip/RAM/macOS/disk (`sysctl -n machdep.cpu.brand_string`, `sw_vers -productVersion`, `df -h ~`); Splash needs an M3 chip or newer and macOS 26.4 or newer, 24GB RAM minimum, about 70GB free disk.
2. Install [Homebrew](https://brew.sh) if you don't already have it, then `brew install incoai/tap/splash`.
3. Start the server at your memory tier's settings (above), which also sets sampling, reasoning effort and idle-release behavior consistently across tiers.
4. Smoke-test the OpenAI/Anthropic-compatible endpoint, then connect a coding agent (Splash ships one-command launchers for Claude Code, Codex, OpenCode and others).
5. On an M1 or M2 Mac, or macOS older than 26.4, Splash will not run; use llama.cpp instead (see Alternatives below).

### Alternative engines

Decode speed on an M5 Max 128GB, by engine (public numbers, not fully comparable since settings differ): llama.cpp about 91 to 118.5 tok/s (with MTP speculative decoding), MLX (`mlx-lm`) about 69 to 75 tok/s, Ollama about 90 tok/s (M5 Max 64GB), LM Studio about 98.5 tok/s, oMLX about 127 to 178 tok/s (40-core M5 Max). [LiteRT-LM](https://ai.google.dev/edge/litert) has builds sized for 16GB and 24GB Macs, below Splash's 24GB recommendation.

### Troubleshooting highlights

- **Recommended Splash version: 1.8.2 or newer** (default INT8 KV cache). The `--kv-format nvfp4` option can loop in long agent sessions at 150k to 426k tokens; stay on the INT8 default.
- Decode can slow sharply past about 200k tokens of context on some Splash versions; 1.8.2 reportedly fixes this.
- In long, tool-heavy agent chats the model can leak its own planning text into answers; reported across several Splash versions, not confirmed as Splash-specific.
- The model sometimes does not end its turn after a tool call, and tool calls with several parameters can get empty arguments on some llama.cpp builds.

### Hardware recommendation

Fastest measured for this model: a Mac Studio with M5 Ultra, then any Mac with an M5 Max chip, 64GB or more (decode speed scales with memory bandwidth more than with memory size). A Mac with an M5 Pro, 48GB or 64GB, gives strong speed without a Max-tier chip. Minimum to run Splash at all: M3 or newer, macOS 26.4 or newer, 24GB (slow, since the model streams from the SSD); M1 and M2 Macs cannot run Splash at all.

### Benchmark data

This repo measured an Apple M5 Pro, 64GB, Splash 1.8.2 (DFlash2 draft on, INT8 KV cache): about 201 to 218 tok/s decode on short coding prompts, and 12.89 to 12.96s time to first token (2,560 to 2,574 tok/s prefill) on a 33K-token prompt. Raw request logs, printed tables and a reference Hermes agent config are in [`benchmarks/qwen4-35b-a3b/`](../benchmarks/qwen4-35b-a3b/) (files prefixed `m5pro-64gb-`). See also the [AMD vs NVIDIA mini workstation comparison](15-qwen4-on-pcs.md) for the same model on other hardware.

## 9. Which Mac should I buy?

Checked 12/18/26. Prices move weekly, so re-check the current price before you buy.

- **[Mac Studio](https://www.apple.com/mac-studio/) M5 Max or M5 Ultra**, best all-round workstation for chat and big models
  - M5 Max: 18-core CPU, up to 40-core GPU, up to 128GB unified memory, 460 to 614 GB/s. From $2,499; 128GB needs the 40-core GPU and starts at $5,099.
  - M5 Ultra: 36-core CPU, up to 80-core GPU, up to 512GB, 1.2 TB/s. From $5,499; 512GB/16TB about $29,799.
  - Highest memory bandwidth per dollar among unified-memory boxes, so the fastest token generation; no CUDA, so MLX, llama.cpp, Ollama or LM Studio only.
  - 128GB runs gpt-oss-120b and roughly 200B-parameter MoE models; 512GB runs DeepSeek-class (about 670B parameter) models at 4-bit.
- **[MacBook Pro](https://www.apple.com/macbook-pro/) 16" M5 Max**, best laptop for big models with speed and battery life
  - Up to 128GB, 614 GB/s; measured around 18.5 hours Wi-Fi battery life in third-party review testing.
  - 14" and 16" both ship; the 16" is the better pick for sustained workloads (bigger cooler, quieter fans).
- **Trade-offs versus other platforms**: no CUDA (use MLX/llama.cpp/Ollama/LM Studio instead of the NVIDIA stack), and prompt processing (prefill) on very long documents is slower than on NVIDIA GPUs or the DGX Spark; see [Which hardware should I buy?](11-local-nvidia.md#7-which-hardware-should-i-buy) on the NVIDIA page and [12-local-amd.md](12-local-amd.md#7-which-hardware-should-i-buy) on the AMD page for comparison.

---

## 📚 Sources

Every public page this section cites, opened and checked:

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

<sub>Last updated 12/18/26. Public sources only.</sub>

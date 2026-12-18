[🏠 首页](../README.md) · [◀ 免费编程智能体（coding agent）和 IDE](04-coding-tools.md) · [免费模型 API ▶](06-free-apis.md)

# <img src="../images/logos/opencode.png" width="28" height="28" alt=""> OpenCode 免费模型

[OpenCode](https://opencode.ai/docs/) 是一个终端编程智能体（coding agent）。它提供一批轮换的免费模型，仅限一段时间内可用。本页针对每个模型回答两个问题：**能用多少**，以及**是否会保留或训练你的代码**。

![OpenCode 免费模型：免费额度和你的数据会怎样](../images/opencode_models.png)

> 📑 **本页内容：** [⏱️ 免费额度有多少](#%EF%B8%8F-免费额度有多少) · [🔐 哪些能保护你的数据](#-哪些能保护你的数据) · [📋 所有免费模型](#-所有免费模型) · [▶️ 3 步开始](#%EF%B8%8F-3-步开始)

## ⏱️ 免费额度有多少

- **没有公布具体数字。**
  - [OpenCode 的模型列表](https://opencode.ai/docs/console/models/)对其免费模型没有说明每天请求数（requests per day）或每天 token 数（tokens per day）的限制。
  - 每个模型都是"限时免费"，随时可能被下架或变为付费，没有固定日期。
- **部分模型有自己的每日上限。**
  - 当 OpenCode 标注某模型有每日请求限制时，具体数字同样未公布。
- **实用提示：** 如果某个免费模型不再响应或消失了，
  - 输入 `/models`，
  - 再选一个标记为 Free 的模型。

## 🔐 哪些能保护你的数据

```mermaid
flowchart LR
  P(["Your prompt and code"]) --> O["OpenCode Console<br/>hosted in the US and EU"]
  O --> G["✅ Most models<br/>zero retention, no training"]
  O --> X["❌ Listed exceptions<br/>data may be kept and used<br/>to improve the model"]
```

- ✅ **可放心用于自己的代码**
  - 模型提供商（provider）不保留任何数据，也不用于训练。
- ❌ **涉及隐私内容请避免使用**
  - OpenCode 列为例外的模型。
  - 在免费期间，你的提示词可能会被保留并用于改进模型。
- ❔ **未说明**
  - OpenCode 的隐私列表没有提到该模型：请按"可能被使用"处理。

## 📋 所有免费模型

**本列表共 12 个：**

- ✅ [DeepSeek V4.1 Flash 1214 Free](#deepseek-v41-flash-1214-free-)：由 DeepSeek 提供
- ✅ [MiMo-V2.6-Flash Free](#mimo-v26-flash-free-)：由小米（Xiaomi）提供
- ✅ [Hy4 flash Free](#hy4-flash-free-)：OpenCode 页面未披露提供商（未找到相关厂商网站）
- ✅ [SubQ Savant 1.4 Free](#subq-savant-14-free-)：OpenCode 页面未披露提供商（未找到相关厂商网站）
- ✅ [Muse Ember 1.1 Free](#muse-ember-11-free-)：OpenCode 页面未披露提供商
- ✅ [Jev 1.13 Free](#jev-113-free-)：由 TypeSafe AI 提供
- ❌ [Big Pickle](#big-pickle-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"；未找到相关厂商页面）
- ❌ [Tidepool Alpha Free](#tidepool-alpha-free-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）
- ❌ [Iceman Free](#iceman-free-)：未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）
- ❌ [Flint 1.1 Free](#flint-11-free-)：OpenCode 页面未披露提供商（未找到相关厂商网站）
- ❌ [Nemotron 3.5 Lightning Free](#nemotron-35-lightning-free-)：由 NVIDIA 提供
- ❌ [Nemotron 3.5 Super VL Free](#nemotron-35-super-vl-free-)：由 NVIDIA 提供

### [DeepSeek V4.1 Flash 1214 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 [DeepSeek](https://www.deepseek.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费，OpenCode 未公布具体的请求数 / token 数上限。
  - 👍 适合：编程和长程智能体（long-horizon agent）/ 计算机使用（computer-use）任务（并行工具调用、更快完成任务），依据 DeepSeek 自己的发布说明
  - 📏 上下文：OpenCode 未就免费端点说明具体数值。DeepSeek 自己的新闻页面（api-docs.deepseek.com）将 V4.1-Flash-1214 描述为一个智能体化（agentic）、长程（long-horizon）模型，但该页面未给出上下文窗口（context window）的具体数字。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，provider 的政策）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://api-docs.deepseek.com/news/news261214/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [MiMo-V2.6-Flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>由小米（Xiaomi）提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用，团队正在收集反馈期间开放。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：全模态、高智能、低成本的推理模型，小米称其在专业工作流中的高频调用和大规模任务上达到最佳平衡
  - 📏 上下文：小米自己的 MiMo-V2.6-Flash 产品页面标注上下文窗口（Context Window）为 1M token，最大输出（Max Output）128K token（这是小米的通用 API 页面，并未确认这就是 OpenCode 免费层的数字）
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，Console 默认政策；未被列入隐私例外名单）
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://mimo.mi.com/models/en-US/mimo-v2.6-flash) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Hy4 flash Free](https://opencode.ai/docs/console/models/) ✅

<sub>OpenCode 页面未披露提供商（未找到相关厂商网站）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，provider 的政策）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [SubQ Savant 1.4 Free](https://opencode.ai/docs/console/models/) ✅

<sub>OpenCode 页面未披露提供商（未找到相关厂商网站）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费，有自己的每天请求数上限（OpenCode 未公布具体数字）
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不用于训练，但请求会被保留，provider 可能会审查以发现滥用行为（未说明保留时长）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Muse Ember 1.1 Free](https://opencode.ai/docs/console/models/) ✅

<sub>OpenCode 页面未披露提供商</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。仅特定地区可用。未公布具体数字上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：仅特定地区可用（未说明具体地区）
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：保留 30 天
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Jev 1.13 Free](https://opencode.ai/docs/console/models/) ✅

<sub>由 TypeSafe AI 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用。未公布具体数字上限。付费版 Jev 1.13 的输入价格为每 1M token $0.042，输出标注为 Free。
  - 👍 适合：快速的结构化决策，而非文本生成：它针对某个状态回答是非题、多选题和打分题。根据 OpenCode 文档，通过 Console API 密钥在 System One 端点调用
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ✅ 政策称免费层数据不用于训练
  - 数据保留情况：不保留（零保留，Console 默认政策；未被列入隐私例外名单）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Big Pickle](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"；未找到相关厂商页面）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体的请求数 / token 数上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：免费期间收集的数据可能被用于改进模型（未说明时长）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Tidepool Alpha Free](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：在免费期间，收集的数据会被保留并用于改进模型（未说明时长）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Iceman Free](https://opencode.ai/docs/console/models/) ❌

<sub>未披露提供商（OpenCode 称其为"隐身模型（stealth model）"）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：在免费期间，收集的数据会被保留并用于改进模型（未说明时长）
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Flint 1.1 Free](https://opencode.ai/docs/console/models/) ❌

<sub>OpenCode 页面未披露提供商（未找到相关厂商网站）</sub>

- 🎁 **免费：** 在 OpenCode 上限时免费。未公布具体数字上限。
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：保留 30 天；免费期间，收集的数据可能被用于改进模型
- 📎 **来源：** [模型列表](https://opencode.ai/docs/console/models/) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Lightning Free](https://opencode.ai/docs/console/models/) ❌

<sub>由 [NVIDIA](https://www.nvidia.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用（NVIDIA 免费端点，仅限试用）。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：长时间运行的自主智能体、子智能体（sub-agent）工作负载部署，以及智能体化工作流（也支持编程语言），依据 NVIDIA 自己的模型卡
  - 📏 上下文：最高 1M token，依据 NVIDIA 针对 nemotron-3.5-lightning-30b-a3b 的模型卡
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：仅限试用，请勿提交个人或机密数据；使用情况会被记录以用于安全和改进 NVIDIA 产品；用于改进目的的会话日志数据不会关联到你的身份或持久性标识符
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard) · [隐私来源](https://opencode.ai/docs/console/models/)

### [Nemotron 3.5 Super VL Free](https://opencode.ai/docs/console/models/) ❌

<sub>由 [NVIDIA](https://www.nvidia.com/) 提供</sub>

- 🎁 **免费：** 在 OpenCode 上限时可用（NVIDIA 免费端点，仅限试用）。未公布 OpenCode 专属的具体数字上限。
  - 👍 适合：高效部署文本和视觉语言（vision-language）智能体（可接受文本、图像和视频），依据 NVIDIA 自己的模型卡
  - 📏 上下文：最高 1M token，依据 NVIDIA 针对 nemotron-3.5-super-vl-120b-a12b 的模型卡
  - ⏳ 免费截止：限时免费，未公布结束日期
  - 🌍 地区：未说明
- 🛡️ **隐私：** ❌ 免费层数据可能被用于训练
  - 数据保留情况：仅限试用，请勿提交个人或机密数据；使用情况会被记录以用于安全和改进 NVIDIA 产品；用于改进目的的会话日志数据不会关联到你的身份或持久性标识符
- 📎 **来源：** [模型列表 1](https://opencode.ai/docs/console/models/) · [模型列表 2](https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard) · [隐私来源](https://opencode.ai/docs/console/models/)

## ▶️ 3 步开始

1. **安装**
   - `curl -fsSL https://opencode.ai/v2/install | bash`
   - 其他安装方式：见 [OpenCode README](https://github.com/anomalyco/opencode)
2. **运行** 在项目文件夹中执行 `opencode`。
3. **选择模型：** 输入 `/models`，选择一个标记为 ✅ Free 的模型（[模型列表](https://opencode.ai/docs/console/models/)）。

- 💳 **已经在为 Copilot 或其他提供商付费？**
  - 可以在同一个 `/models` 列表中连接它：参见 [搭配付费工具使用](09-with-paid-tools.md)。

## 📚 来源

本节引用的每个公开页面，均已打开并核实：

1. <https://opencode.ai/docs/>
2. <https://opencode.ai/docs/console/models/>
3. <https://www.deepseek.com/>
4. <https://api-docs.deepseek.com/news/news261214/>
5. <https://mimo.mi.com/models/en-US/mimo-v2.6-flash>
6. <https://www.nvidia.com/>
7. <https://build.nvidia.com/nvidia/nemotron-3.5-lightning-30b-a3b/modelcard>
8. <https://build.nvidia.com/nvidia/nemotron-3.5-super-vl-120b-a12b/modelcard>
9. <https://github.com/anomalyco/opencode>

---

[🏠 首页](../README.md) · [◀ 免费编程智能体（coding agent）和 IDE](04-coding-tools.md) · [免费模型 API ▶](06-free-apis.md)

<sub>最后更新 12/18/26。仅限公开来源。</sub>

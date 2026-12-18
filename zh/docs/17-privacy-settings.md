[🏠 首页](../README.md) · [◀ 隐私：我的数据安全吗？](16-privacy.md) · [免费模型好用吗？ ▶](18-rankings.md)

# 🔧 隐私设置：关闭训练

一步步教你如何关闭免费服务对你聊天记录的训练使用，以及那些本来就不训练的服务还能进一步加强的设置。

> 📑 **本页内容：** [🧭 开始前须知](#-开始前须知) · [🟡 默认训练，需手动关闭](#-默认训练需手动关闭) · [✅ 已经不训练：进一步加强的设置](#-已经不训练进一步加强的设置)

## 🧭 开始前须知

- **菜单名称**均摘自各提供商（provider）的帮助页面，于 12/18/26 核对。
  - 这些菜单经常变动：如果找不到对应项，请查看来源链接。
- **🟡 服务：**下面的步骤可以关闭训练。
- **✅ 服务：**本来就不训练；下面的步骤可以进一步加强。
- **❌ 服务：**没有开关。请改用 ✅ 或 🔒 选项（[标记含义见此](16-privacy.md)）。

## 🟡 默认训练，需手动关闭

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub](https://github.com/)：[GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)

- ⚙️ **默认情况：**自 4/24/26 起，Copilot Free 的交互内容可能被用于 AI 模型训练，除非你手动关闭。
- 🪜 **操作步骤：**
  1. 点击右上角头像，选择 Copilot settings（Copilot 设置）。
  2. 找到 "Allow GitHub to use my data for AI model training"。
  3. 把下拉菜单设为 Disabled（已禁用）。
- ⚠️ **仍然适用：**你的代码仍会被处理以运行该服务。之前设置的关闭选项会被保留。
- 📎 **来源：**[帮助页面 1](https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies) · [帮助页面 2](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/)：Google Antigravity（IDE/CLI），个人 Google 账号

- ⚙️ **默认情况：**你的交互内容会被用于改进 Google 产品和模型，也可能由人工审核；文档未说明个人账号下该开关的默认状态。
- 🪜 **操作步骤：**
  1. 打开 Settings（设置），进入 Account（账户）部分。
  2. 关闭 "Enable Telemetry"（启用遥测）。
  3. 在 CLI 中：打开 "AI credits and feedback"（AI 额度与反馈），关闭 Enable Telemetry。
- ⚠️ **仍然适用：**Google 仍会使用你的数据来运行服务、处理反馈并保障 Antigravity 的安全。部分第三方模型需要开启遥测，且会保留数据 30 天。
- 📎 **来源：**[帮助页面 1](https://antigravity.google/docs/settings/) · [帮助页面 2](https://antigravity.google/terms/)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [AWS](https://aws.amazon.com/)：Amazon Q Developer 免费套餐（free tier）

- ⚙️ **默认情况：**在 Free Tier（免费套餐）下，Amazon Q 会收集你的内容用于改进服务，除非你手动关闭。
- 🪜 **操作步骤：**
  1. VS Code：Settings（设置）> 搜索 "Amazon Q: Share Content" > 取消勾选（如果使用工作区，也要在 Workspace 标签页中取消）。
  2. JetBrains：Settings（设置）> Tools（工具）> AWS > Amazon Q > Data sharing（数据共享）> 取消勾选 "Share Amazon Q content with AWS"。
  3. Eclipse：Settings（设置）> Amazon Q > 取消勾选 "Share Amazon Q content with AWS" > 点击 Apply（应用）。
  4. Visual Studio：Tools（工具）> Options（选项）> AWS Toolkit > Amazon Q > 将 "Share Amazon Q Content with AWS" 设为 False。
- ⚠️ **仍然适用：**此设置是按 IDE 分别生效的，所以每个 IDE 都要单独设置。遥测（telemetry）是另一项独立设置。
- 📎 **来源：**[帮助页面](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Kiro](https://kiro.dev/)：Kiro（免费套餐）

- ⚙️ **默认情况：**对免费套餐用户，遥测和内容收集默认开启。
- 🪜 **操作步骤：**
  1. 打开 Settings（设置），选择 User（用户）子标签页。
  2. 进入 Application（应用）> Telemetry and Content（遥测与内容）。
  3. 取消勾选 "Data Sharing and Prompt Logging: Content Collection for Service Improvement"。
  4. 可选：同时取消勾选 "Data Sharing and Prompt Logging: Usage Analytics And Performance Metrics"。
- ⚠️ **仍然适用：**免费套餐的输入内容仍可能被保留最长 60 天，用于滥用检测。部分第三方模型会保留流量 30 天，被标记的流量可能会经人工审核。
- 📎 **来源：**[帮助页面](https://kiro.dev/docs/privacy-and-security/data-protection/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com)：Grok Build（原 Cursor），免费方案

- ⚙️ **默认情况：**如果 Privacy Mode（隐私模式）关闭，代码数据可能被存储并用于训练；只有团队版和企业版默认开启该模式。
- 🪜 **操作步骤：**
  1. 打开 Grok Build Settings（设置）（Cmd+Shift+J 或 Ctrl+Shift+J）。
  2. 进入 General（通用）。
  3. 打开 Privacy Mode（隐私模式）。
- ⚠️ **仍然适用：**即使开启 Privacy Mode，风险分类器仍可能存储被标记的数据。
- 📎 **来源：**[帮助页面 1](https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy) · [帮助页面 2](https://cursor.com/data-use) · [帮助页面 3](https://cursor.com/security)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com)：ChatGPT Free 中的 Codex

- ⚙️ **默认情况：**Codex 使用你的 ChatGPT 数据控制设置，Free 账号默认开启数据共享。
- 🪜 **操作步骤：**
  1. 在网页版 ChatGPT 中，打开个人资料菜单 > Settings（设置）> Data controls（数据控制）。
  2. 关闭 "Improve the model for everyone"。
- ⚠️ **仍然适用：**与 ChatGPT 的限制相同：你点赞或点踩的反馈仍可能被用于训练。
- 📎 **来源：**[帮助页面](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com)：[ChatGPT Free](https://openai.com/chatgpt/pricing)

- ⚙️ **默认情况：**在 ChatGPT Free 上，用于模型训练的数据共享默认开启。
- 🪜 **操作步骤：**
  1. 网页版：个人资料菜单 > Settings（设置）> Data controls（数据控制）。
  2. 关闭 "Improve the model for everyone"。
  3. iOS/Android：侧边栏 > 个人资料图标 > Settings（设置）> Data controls（数据控制）。
  4. 未登录状态：在 Settings 中修改，设置会保存在该浏览器中。
- ⚠️ **仍然适用：**点赞或点踩反馈会使整段对话都可用于训练。已保存的对话不会被删除，临时对话（Temporary Chats）最长保留 30 天。
- 📎 **来源：**[帮助页面](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> [Anthropic](https://www.anthropic.com/)：[Claude Free](https://claude.com/pricing)

- ⚙️ **默认情况：**你在注册时或弹窗中可以选择你的对话是否用于训练 Claude。
- 🪜 **操作步骤：**
  1. 打开 Settings（设置）> Privacy（隐私）。
  2. 在 "Help Improve our AI models" 下，关闭该开关。
- ⚠️ **仍然适用：**被标记为涉及安全问题的对话仍可能用于信任与安全（trust and safety）工作，并保留最长 2 年。你发送的反馈会保留 5 年，可能被用于训练。
- 📎 **来源：**[帮助页面 1](https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings) · [帮助页面 2](https://www.anthropic.com/news/updates-to-our-consumer-terms)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/)：[Gemini app Free](https://gemini.google.com/)

- ⚙️ **默认情况：**如果你年满 18 岁，Gemini History（Gemini 历史记录）默认开启。
- 🪜 **操作步骤：**
  1. 在 gemini.google.com 上，打开 Settings（设置）> Gemini History（Gemini 历史记录）。
  2. 点击 On（开启），然后选择 Turn off（关闭，或关闭并删除历史记录）。
- ⚠️ **仍然适用：**对话仍会保留约 2 个月，Google 会使用对话内容来回复和保护用户，包括人工审核。经人工审核的对话最长保留 3 年。
- 📎 **来源：**[帮助页面 1](https://support.google.com/gemini/answer/13278892) · [帮助页面 2](https://support.google.com/gemini/answer/13594961)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com)：[Grok Free](https://grok.com/)

- ⚙️ **默认情况：**除非你手动关闭，Grok 可能会使用你的内容进行训练。
- 🪜 **操作步骤：**
  1. Grok.com：Settings（设置）> Data（数据）> 关闭 "Improve the Model"。
  2. 移动应用：Settings（设置）> Data Controls（数据控制）> 关闭 "Improve the model"。
  3. 或使用 Private Chat（隐私对话，右上角幽灵图标）进行单次对话。
- ⚠️ **仍然适用：**关闭选项只对新对话生效。你发送的反馈仍可能被使用，授权员工也可能审核对话。
- 📎 **来源：**[帮助页面](https://spacexsi.com/legal/faq)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek](https://www.deepseek.com/)：DeepSeek Chat

- ⚙️ **默认情况：**除非你手动关闭，去标识化（de-identified）后的输入和输出可能被用于改进服务。
- 🪜 **操作步骤：**
  1. 在 DeepSeek 设置中，关闭 "Improve the model for everyone"。
  2. 或发邮件至 privacy@deepseek.com，行使你的训练退出权利。
- ⚠️ **仍然适用：**对话仍存储在中国境内，只要你的账号存在就会一直保留。
- 📎 **来源：**[帮助页面 1](https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html) · [帮助页面 2](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Moonshot AI](https://www.moonshot.ai/)：Kimi（kimi.com）

- ⚙️ **默认情况：**Kimi 可能使用去标识化后的对话进行模型训练，应用内没有开关。
- 🪜 **操作步骤：**
  1. 发邮件至客服 support@moonshot.cn，要求退出模型训练。
  2. 完成身份验证；退出请求会在 1-5 个工作日内登记生效。
- ⚠️ **仍然适用：**退出选项仅针对整个账号生效，不能按对话或按文件单独设置。一旦登记生效，过去和未来的对话都会被排除在训练之外。
- 📎 **来源：**[帮助页面](https://www.kimi.com/en/help/others/data-usage)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral AI](https://mistral.ai/)：Mistral Vibe（原 Le Chat）免费方案

- ⚙️ **默认情况：**Vibe 用户默认不会被排除在训练之外。
- 🪜 **操作步骤：**
  1. 打开 Admin panel（管理面板），在 Manage（管理）部分选择 Vibe。
  2. 在 Privacy（隐私）下，关闭 "Allow your interactions to be used to train our models"。
  3. 移动端：Settings（设置）> Data & Account Controls（数据与账户控制）> 取消勾选 "Enable data sharing"。
  4. API：Admin panel（管理面板）> Privacy（隐私）> 关闭 "Anonymous improvement data" 开关。
- ⚠️ **仍然适用：**Vibe 和 API 的开关是各自独立的，关闭其中一个不会关闭另一个。
- 📎 **来源：**[帮助页面](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> Perplexity：Perplexity Free

- ⚙️ **默认情况：**对于 Free 用户，AI Data Retention（AI 数据保留）默认开启。
- 🪜 **操作步骤：**
  1. 打开 Settings（设置），进入 Preferences（偏好设置）页面。
  2. 在 Artificial Intelligence（人工智能）下，找到 AI data retention 开关。
  3. 关闭它。
- ⚠️ **仍然适用：**只有关闭之后的数据才受影响，之前的训练数据无法删除。数据仍可能因服务运营、法律合规和产品改进而被处理。
- 📎 **来源：**[帮助页面](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api)：Z.ai Chat（消费者服务，GLM 模型）

- ⚙️ **默认情况：**Z.ai 可能使用去标识化后的对话和文件来改进产品和训练模型。
- 🪜 **操作步骤：**
  1. 在 Z.ai 设置中退出（政策未指明具体设置项名称）。
  2. 或发邮件至 user_feedback@z.ai 退出。
- ⚠️ **仍然适用：**退出不会影响你对服务的使用。政策未说明以往数据是否会被删除。
- 📎 **来源：**[帮助页面](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/)：OpenRouter 免费模型

- ⚙️ **默认情况：**数据收集默认设为 "allow"（允许），所以免费模型可能被路由到会存储甚至训练数据的提供商（provider）。
- 🪜 **操作步骤：**
  1. 打开 Privacy settings（隐私设置）（openrouter.ai/settings/privacy）；免费模型和付费模型分别设置。
  2. 关闭可能训练你数据的提供商。
  3. 或在单次请求中添加 provider.data_collection: "deny"。
- ⚠️ **仍然适用：**许多免费模型只由会训练数据的提供商提供，所以关闭后这些模型可能无法使用。政策不明的提供商会被当作存储并训练数据处理。
- 📎 **来源：**[帮助页面 1](https://openrouter.ai/docs/guides/routing/provider-selection) · [帮助页面 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [Vercel](https://vercel.com/)：AI Gateway 免费套餐（零定价模型）

- ⚙️ **默认情况：**Gateway（路由平台）默认不会按是否训练提示词来筛选提供商。
- 🪜 **操作步骤：**
  1. 在每个请求的 providerOptions.gateway 中添加 disallowPromptTraining: true。
  2. 免费套餐下使用此项不需额外付费。
- ⚠️ **仍然适用：**团队级别的限制和 ZDR（零数据保留）需要付费方案或购买额度。短期的提供商提示词缓存不算作数据保留。
- 📎 **来源：**[帮助页面](https://vercel.com/docs/ai-gateway/security-and-compliance/zdr)

## ✅ 已经不训练：进一步加强的设置

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/)：OpenCode Zen（控制台）

- ⚙️ **默认情况：**大多数模型采用零数据保留（zero data retention）且不用于训练，但部分免费模型是例外。
- 🪜 **操作步骤：**
  1. 在选择免费模型前，先查看 Zen 模型页面的 Privacy（隐私）列表。
  2. 如果不希望数据被保留或使用，请避开 Big Pickle、Tidepool Alpha Free、Iceman Free、Flint 1.1 Free、Muse Ember 1.1 Free、SubQ Savant 1.4 Free、Nemotron 3.5 Lightning Free 和 Nemotron 3.5 Super VL Free。
  3. 如需隐藏免费模型，在服务器上设置 OPENCODE_DISABLE_FREE_MODELS=1，或运行：opencode service set env OPENCODE_DISABLE_FREE_MODELS 1
- ⚠️ **仍然适用：**上述例外模型可能保留数据（例如 30 天）或用它来改进模型。付费的零保留模型仍需经过模型提供商处理。
- 📎 **来源：**[帮助页面 1](https://opencode.ai/docs/console/models/) · [帮助页面 2](https://opencode.ai/docs/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/)：JetBrains AI / Junie（IDE 数据共享）

- ⚙️ **默认情况：**只有非商业许可证默认开启详细的代码相关数据收集；其他许可证默认关闭。
- 🪜 **操作步骤：**
  1. 在 IDE 中，打开 Settings（设置）/ Appearance & Behavior（外观与行为）/ System Settings（系统设置）/ Data Sharing（数据共享）。
  2. 清除 "Send detailed code-related data"。
  3. 在每台机器的每个 IDE 中重复此操作。
- ⚠️ **仍然适用：**此设置是按 IDE 和按机器分别生效的。开启后，数据可能用于训练 JetBrains 的模型，比如 Mellum。
- 📎 **来源：**[帮助页面](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/)：Microsoft Copilot（免费应用）

- ⚙️ **默认情况：**新版 Copilot 应用（copilot.com 以及更新后的应用，自 8/18/26 起）不会使用你的对话或文件来训练基础模型。
- 🪜 **操作步骤：**
  1. 使用 copilot.com，或将 Copilot 应用更新到新版本。
  2. 可选：在 Settings（设置）> Personalization（个性化）中，关闭 "Saved memories"（已保存记忆，Manage（管理）> Delete all memories（删除所有记忆））和 "Allow ads personalization"（允许广告个性化）。
  3. 对于尚未更新的旧版应用：在 Copilot 的隐私设置中退出对你的对话和语音活动的模型训练。
- ⚠️ **仍然适用：**在你删除之前，对话仍会保存在你的活动历史记录中。旧版应用在被排除的国家和账户类型之外默认开启训练。
- 📎 **来源：**[帮助页面 1](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history) · [帮助页面 2](https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls) · [帮助页面 3](https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/)：Duck.ai

- ⚙️ **默认情况：**最近的对话只保存在你的设备上，DuckDuckGo 会移除你的 IP 地址；模型提供商（provider）同意不进行训练。
- 🪜 **操作步骤：**
  1. 随时可在 Duck.ai 设置中关闭对话历史记录。
  2. 如需删除已保存的对话，请使用 Duck.ai 内部的 Fire Button（一键清除按钮）（浏览器本身的 Fire Button 默认不会清除这些对话）。
  3. 如果不想同步对话，请保持 Sync & Backup（同步与备份）关闭。
- ⚠️ **仍然适用：**你主动分享的反馈会被存储并审核。对话在法律要求或打击恶意使用时可能会被保留。
- 📎 **来源：**[帮助页面 1](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy) · [帮助页面 2](https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/)：[GroqCloud API](https://console.groq.com/docs/overview)

- ⚙️ **默认情况：**Groq 默认不保留你的提示词（prompt），但出于排查问题或滥用检测的需要，日志可能保留最长 30 天。
- 🪜 **操作步骤：**
  1. 在 GroqCloud 设置中打开 Data Controls（数据控制）（console.groq.com/settings/data-controls）。
  2. 启用 Zero Data Retention（零数据保留），可按全部功能或单个功能开启。
- ⚠️ **仍然适用：**批处理文件会保留 30 天，微调（fine-tuning）数据会一直保留，直到你删除为止。
- 📎 **来源：**[帮助页面](https://console.groq.com/docs/your-data)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai)：Cerebras Inference（免费试用及付费版）

- ⚙️ **默认情况：**Cerebras 不会保留你的输入和输出内容，因此无需任何设置。
- 🪜 **操作步骤：**
  1. 无需操作：推理的输入和输出都不会被保留。
- ⚠️ **仍然适用：**账户和账单数据仍会根据隐私政策被收集。
- 📎 **来源：**[帮助页面 1](https://www.cerebras.ai/privacy-policy) · [帮助页面 2](https://www.cerebras.ai/cloud)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/)：Scaleway Generative APIs

- ⚙️ **默认情况：**默认采用零数据保留，你的数据不会用于训练。
- 🪜 **操作步骤：**
  1. 提示词和响应内容无需任何操作。
  2. 如果不希望滥用或错误请求被存储，请使用 Dedicated Deployments（专用部署）。
  3. 如需数据相关请求，可使用账户的隐私板块或发邮件至 privacy@scaleway.com。
- ⚠️ **仍然适用：**匿名化的使用元数据（metadata）最长保留 6 个月，且缓存无法关闭。在 Serverless（无服务器）模式下，滥用或错误请求可能保留最长两周。
- 📎 **来源：**[帮助页面](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api)：Z.ai API 平台（商业/API 服务）

- ⚙️ **默认情况：**API 内容不用于训练，除非涉及滥用检测、安全问题，或是你主动提交的反馈。
- 🪜 **操作步骤：**
  1. API 无需任何操作。
  2. 在 ZCode 中，Optimization Program（优化计划）默认关闭；如需退出，请前往 Settings（设置）- General（通用）并关闭 Optimization Program。
- ⚠️ **仍然适用：**内容仍可能用于滥用和安全检测，以及你主动提交的反馈或问题排查。
- 📎 **来源：**[帮助页面 1](https://docs.z.ai/legal-agreement/privacy-policy) · [帮助页面 2](https://zcode.z.ai/en/privacy)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/)：Model Studio（新加坡地区，API）

- ⚙️ **默认情况：**提示词和响应最长保留 30 天，未经你的许可不会用于训练。
- 🪜 **操作步骤：**
  1. 企业客户可向客户经理申请 Zero Data Retention（零数据保留）。
  2. ZDR 按工作空间（workspace）单独设置。
- ⚠️ **仍然适用：**ZDR 仍会保留 24 小时的加密缓存，不覆盖第三方模型或有状态功能，也不会关闭内容安全审核。如法律或安全要求，数据可能被保留更长时间。
- 📎 **来源：**[帮助页面](https://www.alibabacloud.com/help/en/model-studio/data-retention-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/)：OpenRouter（全部模型）

- ⚙️ **默认情况：**除非你开启日志记录，否则 OpenRouter 本身不会存储你的提示词；ZDR 路由默认关闭。
- 🪜 **操作步骤：**
  1. 打开 Privacy settings（隐私设置）（openrouter.ai/settings/privacy）。
  2. 按全局或按模型分组（Anthropic、OpenAI、Google、SpaceXSI、其他所有模型）开启 Zero Data Retention（零数据保留）。
  3. 对于 Google 和其他所有模型，请选择 "ZDR only"（仅限 ZDR），而不是 "Allow Safety Retention"（允许安全保留）。
  4. 或在单次请求中添加 zdr: true。
- ⚠️ **仍然适用：**ZDR 不覆盖插件或工具，例如网页搜索。自助注册的账户默认允许 Safety Retention（安全保留）。
- 📎 **来源：**[帮助页面 1](https://openrouter.ai/docs/guides/features/zdr) · [帮助页面 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/)：Workers AI

- ⚙️ **默认情况：**Workers AI 不会用你的数据训练，标准推理也不保留数据，但 AI Gateway 的日志默认开启。
- 🪜 **操作步骤：**
  1. 在控制面板中，进入你的网关的 AI Gateway > Settings（设置）。
  2. 将 Logs（日志）设置改为关闭。
  3. 或在每个请求中附带 cf-aig-collect-log: false 头部。
- ⚠️ **仍然适用：**有状态功能（R2、KV、Gateway 缓存、批处理）会存储数据。Unified Billing（统一账单）请求总是会被记录日志（仅元数据）。
- 📎 **来源：**[帮助页面 1](https://developers.cloudflare.com/workers-ai/platform/data-usage/) · [帮助页面 2](https://developers.cloudflare.com/ai-gateway/observability/logging/)

## 📚 来源

本节所引用的每个公开页面，均已逐一打开核对：

1. <https://github.com/>
2. <https://docs.github.com/en/copilot/get-started/plans>
3. <https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies>
4. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
5. <https://www.google.com/>
6. <https://antigravity.google/docs/settings/>
7. <https://antigravity.google/terms/>
8. <https://aws.amazon.com/>
9. <https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html>
10. <https://kiro.dev/>
11. <https://kiro.dev/docs/privacy-and-security/data-protection/>
12. <https://spacexsi.com>
13. <https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy>
14. <https://cursor.com/data-use>
15. <https://cursor.com/security>
16. <https://openai.com>
17. <https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt>
18. <https://openai.com/chatgpt/pricing>
19. <https://www.anthropic.com/>
20. <https://claude.com/pricing>
21. <https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings>
22. <https://www.anthropic.com/news/updates-to-our-consumer-terms>
23. <https://gemini.google.com/>
24. <https://support.google.com/gemini/answer/13278892>
25. <https://support.google.com/gemini/answer/13594961>
26. <https://grok.com/>
27. <https://spacexsi.com/legal/faq>
28. <https://www.deepseek.com/>
29. <https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html>
30. <https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html>
31. <https://www.moonshot.ai/>
32. <https://www.kimi.com/en/help/others/data-usage>
33. <https://mistral.ai/>
34. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
35. <https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity>
36. <https://z.ai/model-api>
37. <https://docs.z.ai/legal-agreement/privacy-policy>
38. <https://openrouter.ai/>
39. <https://openrouter.ai/docs/guides/routing/provider-selection>
40. <https://openrouter.ai/docs/guides/privacy/provider-logging>
41. <https://vercel.com/>
42. <https://vercel.com/docs/ai-gateway/security-and-compliance/zdr>
43. <https://opencode.ai/>
44. <https://opencode.ai/docs/console/models/>
45. <https://opencode.ai/docs/models/>
46. <https://www.jetbrains.com/>
47. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
48. <https://www.microsoft.com/>
49. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history>
50. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls>
51. <https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot>
52. <https://duckduckgo.com/>
53. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
54. <https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats>
55. <https://groq.com/>
56. <https://console.groq.com/docs/overview>
57. <https://console.groq.com/docs/your-data>
58. <https://www.cerebras.ai>
59. <https://www.cerebras.ai/privacy-policy>
60. <https://www.cerebras.ai/cloud>
61. <https://www.scaleway.com/>
62. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
63. <https://zcode.z.ai/en/privacy>
64. <https://www.alibabacloud.com/>
65. <https://www.alibabacloud.com/help/en/model-studio/data-retention-policy>
66. <https://openrouter.ai/docs/guides/features/zdr>
67. <https://www.cloudflare.com/>
68. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
69. <https://developers.cloudflare.com/ai-gateway/observability/logging/>

---

[🏠 首页](../README.md) · [◀ 隐私：我的数据安全吗？](16-privacy.md) · [免费模型好用吗？ ▶](18-rankings.md)

<sub>最后更新 12/18/26。仅引用公开来源。</sub>

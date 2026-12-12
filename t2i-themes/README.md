# 可同步的文转图主题

每个子目录是一套主题，插件会自动发现。每套手机阅读版共用一幅新绘的横幅，短回复使用紧凑页头。群分析使用相同的角色插画与主题色，单独排版统计、活跃时段和各节内容。四套 AI 主题只显示品牌名称。页脚的模型名来自当前回复。

开场旁白紧接横幅，按内容自动换行。七套主题分别以风纹、胶带、星轨、海浪、书页花饰、水晶切面和行星轨道衔接正文。普通聊天和群分析保持各自的版式。

| 主题 ID | 显示名称 | 样图 |
|---|---|---|
| `genshin` | 原神 · 派蒙 | [聊天卡](genshin/preview.png) · [旁白](genshin/aside.webp) · [群分析](genshin/report.webp) |
| `zzz` | 绝区零 · 伊埃斯 | [聊天卡](zzz/preview.png) · [旁白](zzz/aside.webp) · [群分析](zzz/report.webp) |
| `starrail` | 崩坏：星穹铁道 · 帕姆 | [聊天卡](starrail/preview.png) · [旁白](starrail/aside.webp) · [群分析](starrail/report.webp) |
| `deepseek-maid` | DeepSeek | [聊天卡](deepseek-maid/preview.png) · [旁白](deepseek-maid/aside.webp) · [群分析](deepseek-maid/report.webp) |
| `claude-lady` | Claude | [聊天卡](claude-lady/preview.png) · [旁白](claude-lady/aside.webp) · [群分析](claude-lady/report.webp) |
| `gpt-dragon` | GPT | [聊天卡](gpt-dragon/preview.png) · [旁白](gpt-dragon/aside.webp) · [群分析](gpt-dragon/report.webp) |
| `gemini-cat` | Gemini | [聊天卡](gemini-cat/preview.png) · [旁白](gemini-cat/aside.webp) · [群分析](gemini-cat/report.webp) |
| `codex` | Amadeus / Codex 经典 | [聊天卡](codex/preview.png) |
| `miku` | 初音未来 | [聊天卡](miku/preview.png) |
| `rio` | 蔚蓝档案 / 调月莉音 | [聊天卡](rio/preview.png) |

## 管理员使用

在「图片与主题」插件中开启 Git 主题同步，默认读取本仓库 `main` 分支的 `t2i-themes` 目录。使用 `/t2i sync` 同步，`/t2i list` 列出主题，`/t2i use starrail` 切换当前会话，`/t2i global use deepseek-maid` 切换全局。切换主题不会改变人格或模型。

插件校验 Git 数据和每套主题的试渲染结果，再替换本地缓存。管理员可用 `/t2i rollback` 回到上一份缓存。聊天期间不需要从 GitHub 下载素材。

手机阅读版适配当前 astrbot-t2i-lite 服务的 Markdown 与结构化群分析输出。更新服务时建议同时检查聊天和群分析样图。保留自定义名称或自定义头像会使用弹性页头，恢复主题默认值后可见全景插画。

[主题编写说明](../docs/T2I_THEME_AUTHORING.md) · [插画来源](ASSETS.md)

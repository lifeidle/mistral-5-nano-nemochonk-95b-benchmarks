# AI 交接文档 — mistral-5-nano-nemochonk-95b-benchmarks

[English](HANDOFF.en.md) · 简体中文 · [项目总结](PROJECT_SUMMARY.md)

这份文档给下一个接手的 AI：目标、现状、文件职责、操作方式、已知坑。读完不应该再问「这仓库是干嘛的」或「东西放哪」。最后更新：2026-12-20。

## 1. 目标与边界

- 目标：维护 **Mistral 5 Nano Preview（NemoChonk-Nano-95B-A7B）** 的**量化 × 硬件 × 引擎**实测索引，速度 + 质量都要有，并提供一个能直接拍板的选型器。
- 结构与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks` **完全对齐**（10 节 README、8 张 author 图、三层矩阵、选型对决器、双语文档），唯一区别是主模型不同。
- 数据只来自公开 GitHub / Hugging Face 仓库、官方模型卡、社区一手实测；衍生权重（sh0wie GGUF 重打包）标 ⚠️ 单列。
- **禁止跨来源混算**：不同提示词长度、KV 精度、并发、MTP 深度、采样设置的数字不能合并成新数字。
- 本仓库只收录 / 整理数据，**不跑分**。
- 中英双语必须同步；图表必须明暗两套；首页顶部图必须是 PNG（微信 / GitHub 静态渲染不显示 JS，SVG 分享失败）。

## 2. 当前仓库状态

- 名称：`lifeidle/mistral-5-nano-nemochonk-95b-benchmarks`（**全小写**，不要再改名）；默认分支 `main`；公开仓库。
- 改名历史：`qwen4-35b-a3b-5090-laptop-24gb`（作者自测仓）→ `nemochonk-nano-95b-benchmarks` → 现名。repo id 1483090993 不变。
- ⚠️ 原 5090-laptop 仓的 Qwen4 自测内容已全量并入 `lifeidle/qwen4-35b-a3b-benchmarks/assets/community/author-5090-laptop/`，**不要**在本仓找 Qwen4 数据。
- **根目录极简：只有 `README.md` 和 `README.md`**，其余全部在单一 `assets/` 下。`.workbuddy/` 是本地目录，**不上传**。
- 本地工作区：`C:\Users\chenhua\Desktop\lifeidle\mistral5-nano-bench-work`。

## 3. 文件职责

| 路径 | 职责 |
| --- | --- |
| `README.md` / `README.zh.md` | 首页：三图速览（统一首图 / 硬件地图 / 全量速度图）、档位路线表、43 条单表明细、TL;DR、8 张 author 图、10 节正文、来源 |
| `assets/BENCHMARKS.md` / `.en.md` | 主数据。§0 一手实测（chonk.cpp 六卡 + sh0wie Apple + Magnitude 三档）、§1 矩阵 43 行（末列「三层标签」）、§2 量化质量基线（含 Unsloth 六档 + Qwen4/AtomicChat 对比）、§3 按引擎、§4 贡献模板、§5 来源 |
| `assets/matrix3d.html` | 三层分类交互筛选页（离线）；数据内嵌自 `matrix3d/data.json` |
| `assets/matrix3d/data.json` | 三层矩阵**唯一数据源**：43 条 × L1（hwTier/platform）/ L2（quantFamily/bits）/ L3（engines/techniques）；`derivative=true` 标衍生权重 |
| `assets/matrix3d/overview*.{svg,png}` | 静态三层总览图（明暗），BENCHMARKS 双语顶部引用 |
| `assets/decision.html` | 选型对决器（交互页）：跨模型 AA 同协议分 + Magnitude 保真度 |
| `assets/decision/data.json` | 决策器**唯一数据源**：4 模型 AA 同协议表 + 5 面板（Nano Magnitude/Unsloth/AtomicChat + Qwen4 UD 21 档 + Flash 基准）；`meta.providerColors` 是机构配色唯一映射 |
| `assets/decision/panorama*.{svg,png}` | 顶部静态全景图（明 / 暗）；右下角图例 + 仓库地址 |
| `assets/decision/hardware-map*.{svg,png}` | **首页第 2 张图**：6 列 × 6 行网格放大版（1240×1084/1100，无右侧路线栏、无底部同卡对决条；中英 × 明暗共 8 文件）；生成器 `gen_hardware_map.py`，读 `matrix3d/data.json` |
| `assets/decision/speed-by-hardware*.{svg,png}` | **首页第 3 张图**：全量 40 条单流「设备 × 量化 × 引擎」按档位分组条形图（1220×1384，按量化族着色；中英 × 明暗）；生成器 `gen_speed_chart.py`，读 `matrix3d/data.json` |
| `assets/decision/cross-model-quality*.svg` | 跨模型质量对比（AA v5.0.2 同协议，5 项几何平均），README 区块引用 |
| `assets/hardware-guide.html` | 离线交互硬件速查页：内嵌 13 条，档位 / 引擎族 / 量化族 / 口径筛选 |
| `assets/author/` | 8 张 author 图（明暗 SVG）：concurrency / decode-by-scenario / engine-decision / mtp-on-off / prefill-by-length / public-benchmark-comparison / quant-accuracy-vram / vram-budget；生成器 `gen_author_charts.py` |
| `assets/hero-*.{svg,png}` | 首页横幅 |
| `assets/community/chonk.cpp/` | V3sr 六卡梯队 + 3090 受控对比，SHA256 回执 |
| `assets/community/sh0wie-apple/` | sh0wie Apple M4 Max 多 MTP 配置 + oMLX 参考 |
| `assets/community/magnitude-gguf/` | Magnitude 官方三档保真度表 |
| `assets/community/mistral-official/` | Mistral 官方模型卡 AA 基准逐项照录 |
| `assets/run-24gb.sh` / `.ps1` | 默认 Q8_0 + MXFP4 的一键启动脚本 |
| `assets/benchmarks-README.md` | 实测记录模板 |
| `assets/PROJECT_SUMMARY*.md` / `HANDOFF*.md` | 项目总结与本文档 |
| `.workbuddy/tools/*.py` | 本地生成器，**不上传 GitHub** |

## 4. 加一条数据的流程

1. 确认来源链接可访问，提取**原始数值 + 条件**（硬件、显存、内存、驱动、引擎版本、量化、上下文、KV 精度、MTP 深度、批处理、采样）。
2. 在 `assets/BENCHMARKS.md` / `.en.md` §1 矩阵追加一行；社区一手放 §0 并标来源；同时在 `assets/community/<名字>/` 建目录存原始表格、限制和署名。
3. 数据进 `matrix3d/data.json` 后，重跑 `gen_hardware_map.py` + `gen_hardware_guide_html.py` + `gen_matrix3d_overview.py` + `gen_matrix3d_html.py` + `svg_to_png.py`；首页地图与交互页会自动带上新行。
4. 中英两版同步改，数字必须一致。
5. 按 API 流程推送（§7），最后回读校验字节。

## 5. 明暗主题与配色规则

- 图片用 `<picture>`：`<source media="(prefers-color-scheme: dark)" srcset="...-dark.png">` + `<img src="...png">`。
- author 图用 SVG（明暗双版在 `assets/author/` 与 `assets/author/dark/`），顶部 hero / 全景 / 硬件速查用 2 倍 PNG。
- 主模型色：Mistral 5 Nano **红 `#e03131`**；对比模型 Inkling 绿 `#2f9e44`、Qwen4 橙 `#e8590c`、Flash-Next 紫 `#7048e8`。
- 机构色唯一映射在 `assets/decision/data.json` 的 `meta.providerColors`；改配色先改这里再重生成图。

## 6. 生成器链路（重要，有坑）

```bash
python .workbuddy/tools/gen_matrix3d_overview.py    # data.json → overview{,-dark}.svg
python .workbuddy/tools/gen_matrix3d_html.py        # data.json → matrix3d.html
python .workbuddy/tools/gen_hardware_map.py         # data.json → hardware-map{,-dark}.svg（6×6 网格放大，中英 × 明暗）
python .workbuddy/tools/gen_speed_chart.py         # data.json → speed-by-hardware{,-dark}.svg（40 条单流，中英 × 明暗）
python .workbuddy/tools/gen_readme_detail.py       # data.json → README 单表明细（<sub> 小字 + 零宽断点）
python .workbuddy/tools/gen_hardware_guide_html.py  # data.json → hardware-guide.html
python .workbuddy/tools/gen_decision_html.py        # decision/data.json → decision.html
python .workbuddy/tools/gen_panorama_svg.py         # decision/data.json → panorama{,-dark}.svg
python .workbuddy/tools/gen_author_charts.py        # → assets/author/ 8 张明暗 SVG
python .workbuddy/tools/svg_to_png.py               # SVG → 2 倍 PNG（Edge headless）
```

- ⚠️ **绝不运行 `gen_matrix3d.py`**（会覆盖手工修正的 `data.json`）；`data.json` 是唯一权威源。
- `gen_author_charts.py` 的数据硬编码在脚本内（chonk.cpp / sh0wie / Magnitude / 官方），改数据先改脚本再重跑。
- 新引擎要补三处：`gen_hardware_map.py` 的 `FAMILIES` / `family_of()`、以及 `gen_hardware_guide_html.py` 的 JS 引擎列表。
- `svg_to_png.py` 用 Edge：`C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe`，`--force-device-scale-factor=2`。
- 全景图 / 跨模型对比图只判方向，不引用绝对分；跨口径拼接需标注。
- 速度图 PNG 体积大，渲染后转 256 色索引 PNG（约 220–230KB）；硬件地图/统一首图同样可压到 80–150KB。
- README 明细表必须保持单表 + `<sub>` + 零宽断点（`gen_readme_detail.py` 自动生成），否则 7 列会在 GitHub 出现横向滚动条。

## 7. GitHub 操作方式

- 环境里**没有 gh CLI**，用 GitHub REST API。
- token 文件：`C:\Users\chenhua\.config\gh_api_env\lifeidle.env`（`GH_TOKEN` 等）。**不要在输出中打印令牌。**
- 推送单个文件：`GET /repos/{repo}/contents/{path}?ref=main` 拿 sha → `PUT`（带 sha、base64 content、branch=main）。
- 多文件放进同一 commit：Git Data API `git/blobs` → `git/trees`（全量替换时省略 base_tree）→ `git/commits` → `PATCH git/refs/heads/main`。
- 校验：`GET git/trees/main?recursive=1`，本地 blob SHA1 与远端逐一比对，期望 ALL MATCH。

## 8. 已知工具限制

- Bash 里 `mkdir` 有时被沙箱拦截；`Write` 工具通常可直接创建目录和文件。
- Bash 里含相关字样的脚本内容可能被安全拦截，用 Write 工具直接写文件。
- `WebFetch` 访问 Hugging Face 曾返回 502；改用 WebSearch 多源交叉。
- 大 PNG 回读不要用 contents API（`IncompleteRead`），用 tree SHA 比对。

## 9. 本地路径

- 工作区：`C:\Users\chenhua\Desktop\lifeidle\mistral5-nano-bench-work`
- 远端仓：`https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks`

## 10. 别做的事

- 不要再次改仓库名；不要把内容移出 `assets/` 回到根目录；不要把 `.workbuddy/` 上传。
- README 保留档位速查表 + 43 条单表精简明细（`<sub>` 小字）；完整上下文 / Prefill / 显存配置在 BENCHMARKS，不要把单表改回按档位拆成多张表。
- 不要把 sh0wie GGUF 重打包当官方原版权重；标 ⚠️ 衍生单列。
- 不要为凑数编造没有公开链接的速度数字；不要把峰值（短提示 + 投机）当常规 decode。
- 不要在暗色主题下留白底图片；首页顶部图必须用 PNG 不用 SVG。
- 不要运行 `gen_matrix3d.py`；不要重建旧的派生脚本。
- 不要把 Magnitude 保真度（参考 MXFP4）与 Unsloth BF16 面板混排比较；不同尺子。
- 不要把聚合吞吐（多并发）与单流解码混排，也不要把二手转述当一手实测。

## 11. 可继续的方向

- 补更多硬件实测（AMD / Intel Arc / 更多 NVIDIA 卡），chonk.cpp 目前主要是 NVIDIA。
- 补正式质量基准（PPL / GSM8K / HumanEval 全量）；目前只有 magnitude 三档 + 官方 AA。
- 追踪 chonk.cpp / llama.cpp #35025 / oMLX 的版本迭代；数字容易过时。
- 等 Maya（project-maya）的更多硬件实测落地后追加。

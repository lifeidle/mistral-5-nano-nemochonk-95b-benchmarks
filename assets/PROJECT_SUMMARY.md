# Mistral 5 Nano Benchmarks — 项目总结

[English](PROJECT_SUMMARY.en.md) · 简体中文 · [AI 交接文档](HANDOFF.md)

> 一句话：把公开实测、社区一手和官方基准的 Mistral 5 Nano（NemoChonk-Nano-95B-A7B）数据，按「量化档 × 硬件 × 引擎」整理成能直接查的表，再用一个选型对决器回答「选哪个模型 / 量化档」。
> 结构与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks` 完全对齐，唯一区别是主模型不同。

仓库：<https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks> · 默认分支 `main` · Mistral 5 Ecosystem Open-Weight License

## 为什么做这个仓库

Mistral 5 Nano Preview（NemoChonk-Nano-95B-A7B-Preview）于 2026-12-17 由 Mistral AI × NVIDIA 发布：95.2B 总参 / 6.7B 激活 MoE（40 层：32 Gated DeltaProduct 线性 + 8 Sparse MQA，512 路由专家 top-10），原生 1M 上下文，官方 AA 智能指数 35.7（高于 Qwen4-35B 24.7）。发布后社区涌现 chonk.cpp（六卡梯队 + SHA256 回执）、sh0wie Apple GGUF 矩阵、Magnitude 三档保真度等一手数据，散落在 GitHub / HF / 模型卡里，口径不一、难以横向比较。

本仓库只做**数据整理、索引和选型工具**，不跑分、不跨来源混算。每个数字保留原始条件（提示词长度、KV 精度、上下文、MTP 深度、引擎版本）和来源链接；衍生权重标 ⚠️ 单列。

## 现在有什么

| 内容 | 数量 / 说明 |
| --- | --- |
| 硬件实测矩阵 | **20 条**：chonk.cpp 六卡梯队（3060/A4000/3090/4090/5090/A6000/PRO 6000）+ 3090 受控对比、sh0wie Apple M4 Max 多配置、Magnitude 三档 + Unsloth 六档保真度、Pondhouse Strix Halo/RTX 4080、ox-ox M3 Max、sh0wie Q4 MLX、NInfer-All、官方 AA 基准 |
| 三层分类矩阵 | 每条实测打三个标签（L1 硬件/显存 × L2 量化 × L3 引擎驱动技术）；离线交互筛选页 `matrix3d.html` + 静态总览图 + `matrix3d/data.json`（唯一数据源） |
| 一手实测 | chonk.cpp 六卡梯队带 SHA256 回执；sh0wie Apple 多 MTP 配置 + oMLX 参考；Magnitude 官方保真度表 |
| 量化档位 | MXFP4（58.5GB 无损参考）/ IQ3_XXS（41GB）/ IQ2_XXS（29.7GB）/ Q8_0 trunk + MXFP4 experts（chonk.cpp） |
| 引擎 | chonk.cpp、llama.cpp（ggml #35025 + adaptive-mtp.patch）、oMLX、MLX、Magnitude、Mistral vLLM fork |
| 选型对决器 | `assets/decision.html`：4 模型 AA 同协议分 + 5 面板量化曲线（Nano Magnitude/Unsloth + Qwen4 UD 21 档 + AtomicChat 短提示 + Flash 基准），双口径、24GB 竖线、原始数据表 |
| 顶部静态图 | hero、全景图（体积 × 估算质量）、硬件速查地图；8 张 author 图（明暗），2 倍 PNG + SVG，右下角带仓库地址 |
| 文档 | 根目录只有 `README.md` / `README.en.md`；其余全部在 `assets/`：双语 BENCHMARKS、项目总结、AI 交接文档、启动脚本、实测模板 |

## 关键结论

1. **24GB 消费卡首选 chonk.cpp Q8_0 + MXFP4 + MTP-2**：RTX 3090 108.2 / 4090 112.2 tok/s，同权重 stock llama.cpp 只有 37.2（2.45×）。
2. **引擎差异可达 2.5 倍**：3090 受控对比 stock 37.2 → chonk v1.1 91.3 tok/s，PPL 仅 +0.17%。
3. **Apple 单流选 oMLX safetensors**：M4 Max 128GB Q8-trunk 68.27 tok/s（peak 77.14），比 llama.cpp GGUF 快 ~19%。
4. **MTP 深度 3 是 Apple 甜点**：mtp0 41.09 → mtp3 57.49（+40%）；8 lane 聚合 100.35。
5. **96GB 全驻留是速度天花板**：RTX PRO 6000 Max-Q chonk.cpp 266.3 tok/s 单流、637.4 8 用户聚合，质量 LCB v6 89.1% / GPQA-D 82.3%。
6. **量化保真度**：Magnitude MXFP4 无损 / IQ3_XXS Top-1 95.04%（41GB）/ IQ2_XXS 91.10%（29.7GB）；参考是原生 MXFP4 非 BF16。
7. **跨模型拍板**：官方 AA 同尺子基准，Nano 35.7 高于 Inkling 2 Small 30.7 / Flash-Next 28.2 / Qwen4-35B 24.7，方向性估算非实测绝对分。
8. **License 注意**：Mistral 5 Ecosystem Open-Weight License，非 Apache，年营收 >$1B 需单独授权。

## 文件地图

- `README.md` / `README.en.md`：首页入口，10 节结构，顶部 hero + 全景 + 硬件速查地图，8 张 author 图，TL;DR、24GB 选档、FAQ、changelog、来源。
- `assets/BENCHMARKS.md` / `.en.md`：完整数据，§0 一手实测、§1 13 行矩阵（三层标签列）、§2 质量基线、§3 按引擎、§4 模板、§5 来源。
- `assets/matrix3d.html` + `assets/matrix3d/data.json`：三层分类交互筛选页及唯一数据源（13 条 × L1/L2/L3）。
- `assets/hardware-guide.html`：离线交互式硬件速查页，内嵌 13 条数据。
- `assets/decision.html` + `assets/decision/data.json`：选型对决器及唯一数据源。
- `assets/decision/panorama*.{svg,png}`、`hardware-map*.{svg,png}`、`cross-model-quality*.svg`：静态图。
- `assets/author/`：8 张 author 图（明暗 SVG）；`assets/hero-*.{svg,png}`：首页横幅。
- `assets/community/chonk.cpp/`、`sh0wie-apple/`、`magnitude-gguf/`、`mistral-official/`：一手数据逐项照录与 caveat。
- `assets/run-24gb.sh` / `.ps1`：一键启动脚本；`assets/benchmarks-README.md`：实测记录模板。
- `.workbuddy/tools/`：本地生成器，**不上传 GitHub**。

## 数据来源

[V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp)、[sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF)、[Magnitude 官方 GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)、[Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)。完整逐条链接见 BENCHMARKS 第 5 节和 README 第 10 节。

## 状态与下一步

- 当前状态：数据、图表、决策器、双语文档均已同步到 2026-12-19；根目录极简，结构与姊妹仓完全对齐。
- 待补：更多硬件实测（AMD / Intel Arc / 更多 NVIDIA 卡）；正式质量基准（PPL / GSM8K / HumanEval 全量）；Maya 多硬件实测落地后追加。
- 注意：引擎迭代很快；跨来源数字不可混算；峰值（短提示 + 投机解码）≠ 常规 decode；聚合吞吐 ≠ 单流。本仓库只收录数据，不负责跑分。

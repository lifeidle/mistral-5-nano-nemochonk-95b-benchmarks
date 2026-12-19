# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) 实测矩阵：量化 × 硬件 × 引擎

[English](BENCHMARKS.en.md) · 简体中文 · 返回 [README](../README.md)

> 口径：所有数字均来自公开的 GitHub / Hugging Face 仓库、官方模型卡或社区一手实测，按来源原样记录，**不跨来源混算**。tok/s 越大越好；质量列保留原报告的准确率 / KLD / Top-1 / 一致性口径。
> 不同来源的提示词长度、KV 精度、思考档位、批处理大小都可能不同，比较时请看「条件」列。
> 想按硬件档位 / 引擎 / 量化筛选并点图看全部 13 条 → [交互式硬件速查](hardware-guide.html)；首页静态图见 [硬件速查地图](decision/hardware-map.png)。

> 每条实测同时打三个标签：**L1 硬件/显存 × L2 量化版本 × L3 引擎驱动技术**。静态总览（各标签覆盖条数）如下；按任意维度组合筛选请用 [离线交互矩阵](matrix3d.html)。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="matrix3d/overview-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="matrix3d/overview.png">
  <img src="matrix3d/overview.png" alt="三层分类总览：硬件/显存 × 量化 × 引擎技术">
</picture>

## 0. 社区一手实测：chonk.cpp / sh0wie / Magnitude

> 本仓一手数据来源：[V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp)（六卡梯队 + 3090 受控对比，SHA256 回执）、[sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF)（Apple M4 Max 多配置）、[Magnitude 官方](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)（三档保真度）、[Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)（AA 基准）。

**chonk.cpp 六卡梯队（Q8_0 trunk + MXFP4 experts + MTP-2，4K diverse / hot code / 8-user aggregate）**

| GPU | Diverse 4K | Hot code | 8 users (agg) | Prefill | 显存 |
|---|---:|---:|---:|---:|---:|
| RTX 3060 12GB | 18.3 | 19.2 | 23.5 | 389 | — |
| RTX A4000 16GB | 54.4 | 64.3 | 75.5 | 1,185 | — |
| RTX 3090 24GB | 108.2 | 119.3 | 130.6 | 1,661 | 21.88 GiB |
| RTX 4090 24GB | 112.2 | 134.3 | 167.6 | 2,187 | — |
| RTX 5090 32GB | 122.0 | 171.4 | 143.3 | 1,883 | — |
| RTX A6000 48GB | 132.1 | 127.3 | 145.1 | 2,044 | — |
| RTX PRO 6000 96GB | 266.3 | 260.8 cold | 637.4 | — | 55.4 GiB |

**3090 受控对比（stock llama.cpp 80ca635e → chonk v1 → v1.1，3 轮中位，同权重）**

| 场景 | stock | v1.1 | 提升 |
|---|---:|---:|---:|
| 4K decode | 37.2 | 91.3 | 2.45× |
| 16K decode | 34.8 | 79.4 | 2.28× |
| 32K decode | 35.1 | 79.3 | 2.26× |
| 4K prefill | 764 | 1,532.8 | 3.61× |
| 16K prefill | 864.9 | 1,638.5 | 4.18× |

质量：PPL +0.17% / KLD 0.00211 / top-1 98.1%；SHA256 回执 `rtx3090_v2_release_matrix_receipt.json`。96GB 全驻留质量 LiveCodeBench v6 89.1%（156/175）/ GPQA-D 82.3%（163/198）。

**sh0wie Apple M4 Max 128GB（Q8_0 + MXFP4，32K，1 lane 解码 tok/s）**

| 配置 | decode | 峰值 / 备注 |
|---|---:|---|
| mtp0 | 41.09 | 基线 |
| mtp1 | 46.39 | — |
| mtp3 | 57.49 | agentic 代码 69.76（peak 71.30） |
| adaptive-mtp 4 lane | 63.16 | 27.28/lane |
| adaptive-mtp 8 lane | 100.35 纯 decode | 12.54/lane |
| oMLX Q8-trunk safetensors | 68.27 | peak 77.14；BF16 49.27 |

活动权重 9.61→5.53 GB（−42.5%）；Q8_0 greedy 16 探针 BF16 11/16 vs Q8 9/16（给思考预算 6/16→12/16）。

**Magnitude 官方三档保真度（参考原生 MXFP4）**

| 量化 | 体积 | Forward KL | Top-1 | EAR |
|---|---:|---:|---:|---:|
| MXFP4 | 58.5 GB | 0 | 100% | 100% |
| IQ3_XXS | 41.0 GB | 0.0318 | 95.04% | 95.51% |
| IQ2_XXS | 29.7 GB | 0.1061 | 91.10% | 91.76% |

## 1. 矩阵总览（13 条）

| # | 硬件 | 引擎 | 量化 | 上下文 | Decode tok/s | Prefill | 质量/备注 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | RTX 3060 12GB + 64GB RAM | chonk.cpp v1.2（专家缓存+PCIe预取+MTP-2） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 18.3 多样4K / 19.2 热代码；8 用户 23.5 | 389 prefill | SHA256 回执；12GB 卡 8K 上下文 | 21.88 GiB 峰值（3090） | L1:12GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 2 | RTX A4000 16GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 16K/128 | 54.4 多样4K / 64.3 热代码；8 用户 75.5 | 1,185 prefill | SHA256 回执 | 16GB 卡 + 64GB RAM | L1:16GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 3 | RTX 3090 24GB + Ryzen 9 9950X3D + 64GB DDR5 | chonk.cpp v1.2（Q8_0-MXFP4 + Q3Kout-Q2Kexp drafter） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 108.2 多样4K / 119.3 热代码 / 121.2 重复4K；8 用户 130.6 | 1,661 prefill | 对照：stock 37.2 → chonk v1.1 91.3（2.45× decode / 3.61× prefill）；PPL +0.17% / KLD 0.00211 / top-1 98.1% | 21.88 GiB 峰值 | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 4 | RTX 4090 24GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 112.2 多样4K / 134.3 热代码 / 150.7 重复4K；8 用户 167.6 | 2,187 prefill | SHA256 回执 | 24GB 卡 + 64GB RAM | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 5 | RTX 5090 32GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 122.0 多样4K / 171.4 热代码 / 170.8 重复4K；8 用户 143.3 | 1,883 prefill | SHA256 回执 | 32GB 卡 + 64GB RAM | L1:32GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 6 | RTX A6000 48GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 132.1 多样4K / 127.3 热代码；8 用户 145.1 | 2,044 prefill | SHA256 回执 | 48GB 卡 + 64GB RAM | L1:48GB+·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 7 | RTX PRO 6000 Max-Q 96GB（全驻留） | chonk.cpp v1.2（100% VRAM 驻留） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/256 | 266.3 热代码（260.8 cold）；8 用户 637.4（79.7/u） | — | 质量：LiveCodeBench v6 89.1%（156/175）、GPQA-D 82.3%（163/198） | 55.4 GiB 峰值 | L1:96GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 8 | RTX 3090 24GB（Windows 11，同机受控） | stock llama.cpp 80ca635e vs chonk v1 / v1.1 | Q8_0-MXFP4 + MTP-2 | 4K/16K/32K，128 输出，3 轮中位 | 4K：37.2 → 90.2 → 91.3（2.45×）；16K：34.8 → 72.4 → 79.4（2.28×）；32K：35.1 → 67.6 → 79.3（2.26×） | 4K：764 → 424 → 1,532.8（3.61×）；16K：864.9 → 392 | SHA256 回执 rtx3090_v2_release_matrix_receipt.json | 21,390 MiB | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 9 | Apple M4 Max 128GB（546 GB/s） | llama.cpp（ggml #35025 @374b0e3，draft-mtp） | Q8_0 trunk + 原生 MXFP4 experts + MTP（51.39 GiB） | 32K，4×32K slots，temp 0，4 探针 | 1 lane：41.09（mtp0）/ 46.39（mtp1）/ 57.49（mtp3）；agentic 代码 69.76（peak 71.30） | — | 活动权重 9.61→5.53 GB（−42.5%）；Q8_0 greedy 16 探针 BF16 11/16 vs Q8 9/16（给思考预算后 6/16→12/16） | 54.76–56.55 GiB | L1:统一内存·Apple / L2:Q8_0·8-bit / L3:llama.cpp | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 10 | Apple M4 Max 128GB（adaptive-mtp.patch） | llama.cpp + adaptive-mtp.patch（22 行 patch） | Q8_0 trunk + MXFP4 + MTP，并发自适应深度 | 4×32K / 8×16K slots | 4 lane 63.16（per-lane 27.28）/ 纯 decode 87.75；8 lane 纯 decode 100.35（per-lane 12.54） | — | 1 lane 仍保持 mtp3（57.39），并发自动降深度避免专家扇出饱和 | 56.36–56.48 GiB | L1:统一内存·Apple / L2:Q8_0·8-bit / L3:llama.cpp | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 11 | Apple M4 Max 128GB（oMLX 参考） | oMLX + MLX（上游 safetensors，1 slot） | BF16 / Q8-trunk safetensors + MTP3 | 1 slot | BF16 49.27 / Q8-trunk 68.27（peak 77.14） | — | 单流比 llama.cpp GGUF 快 ~19%；mtp4 掉到 58.84；vision projector 另配 3.34GB | 54.41–58.79 GiB | L1:统一内存·Apple / L2:其他·FP / L3:oMLX·MLX | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 12 | Magnitude 三档（跨设备） | Magnitude（内置 MTP drafter + Pixtral vision） | MXFP4 58.5GB / IQ3_XXS 41.0GB / IQ2_XXS 29.7GB | 24,325 assistant-token 位置 / 34 held-out prompts | — | — | 保真度：MXFP4 KL 0 / Top-1 100% / EAR 100%；IQ3_XXS KL 0.0318 / 95.04% / 95.51%；IQ2_XXS KL 0.1061 / 91.10% / 91.76% | 29.7–58.5 GB | L1:多卡·NVIDIA / L2:MXFP4·4-bit / L3:Magnitude | [https://huggingface.co/magnitu](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) |
| 13 | 官方基准（AA Intelligence Index v5.0.2） | Mistral 官方 vLLM fork | BF16 原权重（MXFP4 精度） | Max 推理强度 | — | — | 智能指数 35.7（vs Inkling2Small 30.7 / Qwen4-35B 24.7 / Flash-Next 28.2）；AutomationBench 70.2；Terminal-Bench 4.1 32.8；Cyber 6 | 1× H100 / H200 | L1:多卡·NVIDIA / L2:MXFP4·4-bit / L3:vLLM | [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) |

## 2. 量化质量基线

官方 AA 智能指数 v5.0.2（Max 推理强度）：Mistral 5 Nano **35.7** / Inkling 2 Small 30.7 / Qwen3.8-Flash-Next 28.2 / Qwen4-35B-A3B 24.7。AutomationBench 70.2 / Terminal-Bench 4.1 32.8 / Cyber 64.4 / Coding Agent 31.1。⚠️ 跨评测集方向性估算，不是本地吞吐。

## 3. 按引擎细分

- **chonk.cpp**（V3sr patched llama.cpp）：专家缓存 + PCIe 预取 + MTP-2，六卡梯队带 SHA256 回执；24GB 卡 108+ tok/s，96GB 全驻留 266.3。
- **llama.cpp**（ggml #35025）：Apple 原生 MXFP4 + draft-mtp，mtp0→mtp3 41→57；adaptive-mtp.patch 并发 8 lane 100.35。
- **oMLX + MLX**：Apple safetensors 路线，Q8-trunk 68.27，单流比 GGUF 快 ~19%。
- **Magnitude**：三档保真度表（Top-1 / Forward KL），非速度；参考原生 MXFP4。
- **Mistral vLLM fork**：官方 AA 基准（H100/H200），非本地吞吐。

## 4. 贡献模板

见 [`benchmarks-README.md`](benchmarks-README.md)：同机同配置追加一行，记录硬件/显存/内存/驱动/引擎 build/量化/上下文/MTP/显存峰值/prefill/decode/命令；聚合吞吐与单流分开。

## 5. 来源

- [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)
- [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp) · [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) · [Magnitude 官方 GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)
- 逐项照录与 caveat：`community/chonk.cpp/` · `community/sh0wie-apple/` · `community/magnitude-gguf/` · `community/mistral-official/`

> 数据核对：2026-12-19。⚠️ 峰值（短提示 + 投机解码）不等于常规解码；聚合吞吐不与单流混排。

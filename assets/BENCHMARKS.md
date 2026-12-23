# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) 实测矩阵：量化 × 硬件 × 引擎

[English](BENCHMARKS.en.md) · 简体中文 · 返回 [中文 README](../README.zh.md) · [English](../README.md)

> 口径：所有数字均来自公开的 GitHub / Hugging Face 仓库、官方模型卡或社区一手实测，按来源原样记录，**不跨来源混算**。tok/s 越大越好；质量列保留原报告的准确率 / KLD / Top-1 / 一致性口径。
> 不同来源的提示词长度、KV 精度、思考档位、批处理大小都可能不同，比较时请看「条件」列。
> 想按硬件档位 / 引擎 / 量化筛选并点图看全部 19 条 → [交互式硬件速查](hardware-guide.html)；首页静态图见 [硬件速查地图](decision/hardware-map.png)。

> 每条实测同时打三个标签：**L1 硬件/显存 × L2 量化版本 × L3 引擎驱动技术**。静态总览（各标签覆盖条数）如下；按任意维度组合筛选请用 [离线交互矩阵](matrix3d.html)。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="matrix3d/overview-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="matrix3d/overview.png">
  <img src="matrix3d/overview.png" alt="三层分类总览：硬件/显存 × 量化 × 引擎技术">
</picture>

## 0. 社区一手实测：chonk.cpp / sh0wie / Magnitude

> 本仓一手数据来源：[V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp)（六卡梯队 + 3090 受控对比，SHA256 回执）、[sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF)（Apple M4 Max 多配置）、[Magnitude 官方](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)（三档保真度）、[Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)（AA 基准）。

**chonk.cpp 六卡梯队（Q8_0 trunk + MXFP4 experts + MTP-2，4K diverse / hot code / repeated 4K）**

| GPU | Diverse 4K | Hot code | Repeated 4K | Prefill | 显存 |
|---|---:|---:|---:|---:|---:|
| RTX 3060 12GB | 18.3 | 19.2 | 21.0 | 389 | — |
| RTX A4000 16GB | 54.4 | 64.3 | 67.1 | 1,185 | — |
| RTX 3090 24GB | 108.2 | 119.3 | 121.2 | 1,661 | 21.88 GiB |
| RTX 4090 24GB | 112.2 | 134.3 | 150.7 | 2,187 | — |
| RTX 5090 32GB | 122.0 | 171.4 | 170.8 | 1,883 | — |
| RTX A6000 48GB | 132.1 | 127.3 | 136.0 | 2,044 | — |
| RTX PRO 6000 96GB | 266.3 | 260.8 cold | — | — | 55.4 GiB |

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

## 1. 矩阵总览（62 条）

| # | 硬件 | 引擎 | 量化 | 上下文 | Decode tok/s | Prefill | 质量/备注 | 显存 | 三层标签 | 来源 |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | RTX 3060 12GB + 64GB RAM | chonk.cpp v1.2（专家缓存+PCIe预取+MTP-2） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 18.3 多样4K / 19.2 热代码 / 21.0 重复4K | 389 prefill | SHA256 回执；12GB 卡 8K 上下文 | 21.88 GiB 峰值（3090） | L1:12GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 2 | RTX A4000 16GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 16K/128 | 54.4 多样4K / 64.3 热代码 / 67.1 重复4K | 1,185 prefill | SHA256 回执 | 16GB 卡 + 64GB RAM | L1:16GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 3 | RTX 3090 24GB + Ryzen 9 9950X3D + 64GB DDR5 | chonk.cpp v1.2（Q8_0-MXFP4 + Q3Kout-Q2Kexp drafter） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 108.2 多样4K / 119.3 热代码 / 121.2 重复4K | 1,661 prefill | 对照：stock 37.2 → chonk v1.1 91.3（2.45× decode / 3.61× prefill）；PPL +0.17% / KLD 0.00211 / top-1 98.1% | 21.88 GiB 峰值 | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 4 | RTX 4090 24GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 112.2 多样4K / 134.3 热代码 / 150.7 重复4K | 2,187 prefill | SHA256 回执 | 24GB 卡 + 64GB RAM | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 5 | RTX 5090 32GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 122.0 多样4K / 171.4 热代码 / 170.8 重复4K | 1,883 prefill | SHA256 回执 | 32GB 卡 + 64GB RAM | L1:32GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 6 | RTX A6000 48GB + 64GB RAM | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/128 | 132.1 多样4K / 127.3 热代码 | 2,044 prefill | SHA256 回执 | 48GB 卡 + 64GB RAM | L1:48GB+·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 7 | RTX PRO 6000 Max-Q 96GB（全驻留） | chonk.cpp v1.2（100% VRAM 驻留） | Q8_0 trunk + MXFP4 experts + MTP-2 | 4K/256 | 266.3 热代码（260.8 cold） | — | 质量：LiveCodeBench v6 89.1%（156/175）、GPQA-D 82.3%（163/198） | 55.4 GiB 峰值 | L1:96GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 8 | RTX 3090 24GB（Windows 11，同机受控） | stock llama.cpp 80ca635e vs chonk v1 / v1.1 | Q8_0-MXFP4 + MTP-2 | 4K/16K/32K，128 输出，3 轮中位 | 4K：37.2 → 90.2 → 91.3（2.45×）；16K：34.8 → 72.4 → 79.4（2.28×）；32K：35.1 → 67.6 → 79.3（2.26×） | 4K：764 → 424 → 1,532.8（3.61×）；16K：864.9 → 392 | SHA256 回执 rtx3090_v2_release_matrix_receipt.json | 21,390 MiB | L1:24GB·NVIDIA / L2:Q8_0·8-bit / L3:chonk.cpp·llama.cpp | [https://github.com/V3sr/chonk.](https://github.com/V3sr/chonk.cpp) |
| 9 | Apple M4 Max 128GB（546 GB/s） | llama.cpp（ggml #35025 @374b0e3，draft-mtp） | Q8_0 trunk + 原生 MXFP4 experts + MTP（51.39 GiB） | 32K，4×32K slots，temp 0，4 探针 | 1 lane：41.09（mtp0）/ 46.39（mtp1）/ 57.49（mtp3）；agentic 代码 69.76（peak 71.30） | — | 活动权重 9.61→5.53 GB（−42.5%）；Q8_0 greedy 16 探针 BF16 11/16 vs Q8 9/16（给思考预算后 6/16→12/16） | 54.76–56.55 GiB | L1:统一内存·Apple / L2:Q8_0·8-bit / L3:llama.cpp | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 10 | Apple M4 Max 128GB（adaptive-mtp.patch） | llama.cpp + adaptive-mtp.patch（22 行 patch） | Q8_0 trunk + MXFP4 + MTP，并发自适应深度 | 4×32K / 8×16K slots | 4 lane 63.16（per-lane 27.28）/ 纯 decode 87.75；8 lane 纯 decode 100.35（per-lane 12.54） | — | 1 lane 仍保持 mtp3（57.39），并发自动降深度避免专家扇出饱和 | 56.36–56.48 GiB | L1:统一内存·Apple / L2:Q8_0·8-bit / L3:llama.cpp | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 11 | Apple M4 Max 128GB（oMLX 参考） | oMLX + MLX（上游 safetensors，1 slot） | BF16 / Q8-trunk safetensors + MTP3 | 1 slot | BF16 49.27 / Q8-trunk 68.27（peak 77.14） | — | 单流比 llama.cpp GGUF 快 ~19%；mtp4 掉到 58.84；vision projector 另配 3.34GB | 54.41–58.79 GiB | L1:统一内存·Apple / L2:其他·FP / L3:oMLX·MLX | [https://huggingface.co/sh0wie/](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 12 | Magnitude 三档（跨设备） | Magnitude（内置 MTP drafter + Pixtral vision） | MXFP4 58.5GB / IQ3_XXS 41.0GB / IQ2_XXS 29.7GB | 24,325 assistant-token 位置 / 34 held-out prompts | — | — | 保真度：MXFP4 KL 0 / Top-1 100% / EAR 100%；IQ3_XXS KL 0.0318 / 95.04% / 95.51%；IQ2_XXS KL 0.1061 / 91.10% / 91.76% | 29.7–58.5 GB | L1:多卡·NVIDIA / L2:MXFP4·4-bit / L3:Magnitude | [https://huggingface.co/magnitu](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) |
| 13 | 官方基准（AA Intelligence Index v5.0.2） | Mistral 官方 vLLM fork | BF16 原权重（MXFP4 精度） | Max 推理强度 | — | — | 智能指数 35.7（vs Inkling2Small 30.7 / Qwen4-35B 24.7 / Flash-Next 28.2）；AutomationBench 70.2；Terminal-Bench 4.1 32.8；Cyber 6 | 1× H100 / H200 | L1:多卡·NVIDIA / L2:MXFP4·4-bit / L3:vLLM | [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) |
| 14 | RTX 5090 32GB（Unsloth Desktop） | Unsloth Desktop（llama.cpp） | UD-Q4_K_XL（53.38GB，保留原生 MXFP4 experts） | 32K | 172 tok/s（Unsloth Desktop 官方） | — | UD-Q4_K_XL 逐档：Top-1 98.28% / KLD 0.0016；UD-Q8_K_XL 无损参考 | 53.38GB GGUF | L1:32GB·NVIDIA / L2:UD-Q·4-bit / L3:Unsloth Desktop | [Unsloth 官方指南](https://unsloth.ai/docs/models/nemochonk) |
| 15 | AMD Strix Halo 128GB（Ryzen AI Max+ 395，Radeon 8060S iGPU，Vulkan） | llama.cpp PR #35025 @ea376968（Vulkan，100% GPU 驻留） | ox-ox BF16-MXFP4-MTP（59.90GB，专家原生 MXFP4，trunk BF16） | 16K；上下文深度 0/2K/4K/8K 无减速 | 20.18 tok/s（tg128）；MTP2 22.15（256 greedy）；上下文深度 19.19–20.31 平稳 | 336.59 @512 / 324.88 @2048 / 370.92 @4096 | 6/6 企业测试通过（CWE 审计/TCO/并行工具/长上下文 8529tok/视觉发票/拒绝）；IQ2_XXS 仅 2/4 通过且在 CWE 上死循环 | 55.78 GiB GGUF 全驻留 iGPU；KV 5 K | L1:统一内存·AMD / L2:MXFP4·4-bit / L3:llama.cpp | [Pondhouse Data 一手实测（Andrea](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark) |
| 16 | AMD Strix Halo 128GB（Vulkan） | llama.cpp PR #35025 @ea376968（Vulkan，100% GPU） | AtomicChat IQ2_XXS（28.95GB，2.0625bpw，text-only，无 MTP） | 2048（该 build 测试上限） | 37.03 tok/s（tg128）；CPU-only 16.59 | 572.43 @512 / 582.52 @2048 | ⚠ 2-bit 极限量化：CWE 审计/TCO 计算死循环失败；仅简单工具调用与拒绝可用；比 native MXFP4 快 24% 但质量差 | 26.96 GiB | ⚠衍生 · L1:统一内存·AMD / L2:IQ2_XXS·2-bit / L3:llama.cpp | [Pondhouse Data 一手实测（12-17/](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark) |
| 17 | RTX 4080 16GB + Ryzen 9 5900X + 62GB DDR4（桌面负载仅 ~7.6GB VRAM/32GB RAM 空闲） | llama.cpp PR #35025 @ea376968（Vulkan，-ot exps=CPU 混合卸载） | AtomicChat IQ2_XXS（28.95GB，2.0625bpw） | 2048 | 29.87 tok/s（tg128）；CPU-only 5.85（hybrid 5.1×） | 356.43 @512 / 357.64 @2048 | ⚠ 2-bit；native MXFP4 装不下（55.78GiB > 32GB 空闲）；CWE 审计死循环；-ncmoe 28 失败因 MoE 层散布到 blk.37，-ot exps=CPU 才匹配全部 | 5,761 MiB VRAM（专家在 RAM） | ⚠衍生 · L1:16GB·NVIDIA / L2:IQ2_XXS·2-bit / L3:llama.cpp | [Pondhouse Data 一手实测（12-17/](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark) |
| 18 | Apple M3 Max 128GB（ox-ox GGUF，未量化 MXFP4  experts） | llama.cpp master（#35028） | ox-ox BF16-MXFP4（58.0GB，专家 bit-exact 原生 MXFP4，trunk BF16） | 16K | 28 tok/s；+MTP(draft n-max 1) 34–35 tok/s | — | 社区转换（非量化，专家原样搬移）；测试到 10,846 tokens；trunk 的 qscale_weight 是 FP8 网格非反量化因子，误乘会输出乱码 | 58.0GB（2 分片）+ mmproj 3.4GB | L1:统一内存·Apple / L2:MXFP4·4-bit / L3:llama.cpp | [ox-ox HF 模型卡社区实测](https://huggingface.co/ox-ox/NemoChonk-Nano-95B-A7B-Preview-GGUF) |
| 19 | Apple M4 Max 128GB（546 GB/s） | MLX / oMLX（MTP 3，1 stream） | sh0wie Q4-trunk + 原生 MXFP4 experts + MTP（MLX，48.96 GiB） | 确定性 coding probes，temp 0 | 81.44 tok/s 中位（peak 96.23，mtp3） | — | 同探针：BF16 safetensors 49.27 med / Q8 MLX 68.27 / Q6 MLX 76.8–79.0；coding canary 4/5 | 48.96 GiB build，peak MLX 52.0– | L1:统一内存·Apple / L2:Q4_K·4-bit / L3:MLX·oMLX | [sh0wie HF 一手](https://getrigbase.com/builds/showie-m4-max-128gb-mistral-5-nano-mlx-llamacpp) |
| 20 | AMD Strix Halo 128GB（Ryzen AI MAX+ 395 / Radeon 8060S gfx1151，128GB 统一内存） | Gufo + GGML ROCm 10.2 HIP fusions（自建 GGML 图，MTP depth-3 GDP rollback） | MXFP4 experts + Q8_0 dense + MTP-3（~53.4GB） | 30.6k/125（long_context）；3.2k retrieval | 41.4 tok/s @30.6k；49.1 @3.2k retrieval；26.4 无MTP；19.8 Vulkan BF16 baseline | 596.8 tok/s（Q8+MTP3）；592.6 无MTP；326.4 Vulkan BF16 | MTP accept 61.4%（long_context）/74.1%（retrieval）；多场景 arithmetic 46.1 / code 36.6 / tools 28.0 / vision 43.6–45.3 | 128GB 统一内存，全驻留 | L1:统一内存·AMD / L2:Q8_0·8-bit / L3:Gufo·MTP·专家缓存 | [github.com](https://github.com/boomskats/gufochonk) |
| 21 | RTX PRO 6000 Blackwell Server Edition 96GB（全驻留） | llama.cpp 0e66caddc（CUDA SM120），llama-bench -p 512 -n 128 -r 3 | Heretic 衍生多档：BF16-MXFP4 / MXFP4_MOE / Q3_K_M / IQ3_XXS / IQ2_M / IQ2_XXS / IQ1_S | tg128（512 in / 128 out） | 109.5 BF16-MXFP4 / 143.7 MXFP4_MOE / 168.4 Q3_K_M / 173.5 IQ3_XXS / 174.5 IQ2_M / 184.5 IQ2_XXS / 192.3 IQ1_S tok/s | — | 衍生去审查权重，保真度基准是 Heretic BF16-MXFP4（非官方原版权重）：KLD 0.0413–2.0754；same top-1 91.8%–43.8%；PPL 7.1005–50.28（WikiText-2 20×512） | 22.33–59.90GB 各档 | ⚠️衍生 · L1:96GB·NVIDIA / L2:MXFP4·4-bit / L3:llama.cpp·MTP | [huggingface.co](https://huggingface.co/synthetic0x/NemoChonk-Nano-95B-A7B-Heretic-GGUF) |
| 22 | AMD Gorgon Halo + RX 7900 XTX 混合 / Gorgon Halo UMA / RX 7900 XTX 单卡 | Project Maya v1.2.25（HIP / SYCL / CUDA 多后端） | Maya-M IQ3_S routed experts + Q8_0 dense + MTP（45.9GB） | 2K prompt | 78.3 plain / 100.2 MTP（Halo+XTX）；30.6/44.6（Halo UMA）；54.1/71.0（XTX 单卡）tok/s | 1311 / 624 / 1430 cold–1211 warm tok/s @2K | Maya-M vs Maya-L KLD 0.0197，same top-1 95.0%（80 held-out / 121K tokens）；Maya-L 为原版权重 bit-for-bit | 45.9GB（42.8GiB）2 shards | L1:统一内存·AMD / L2:IQ3_S·3-bit / L3:Maya·MTP | [github.com](https://github.com/mw00/project-maya/releases/tag/v1.2.25) |
| 23 | NVIDIA H200（llama.cpp，-ngl 99 -fa on -fit off） | llama.cpp（MODEL_ARCH.NEMOCHONK） | GSQ-RCO 混合精度：IQ3_XXS / IQ2_M / IQ2_XS / IQ2_XXS | WikiText-2 80×512 / Mistral v15 chat 40×512 | —（该仓只发布精度，未发布速度） | — | vs BF16+MXFP4：IQ3_XXS 40.567GB/3.41bpw KL 0.0542 top1 92.06%；IQ2_M 37.031GB KL 0.0788 90.31%；IQ2_XS 32.437GB KL 0.1175 88.34%；IQ2_XXS 28.207GB KL 0.1653 85.60%；answers 7/7 sanity 5/5 | 28.2–40.6GB | L1:96GB·NVIDIA / L2:IQ3_XXS·3-bit / L3:llama.cpp | [huggingface.co](https://huggingface.co/Xylolabs/NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-GGUF) |
| 24 | 2× NVIDIA DGX Spark GB10（256GB 统一内存，TP2 over RoCEv2） | chonkengine-serve TP2（C++/CUDA，双机 dual-rail RoCEv2） | 官方 MXFP4 experts + MXFP8 GDP/head + FP8 KV + adaptive MTP | 1,048,576 | 89.4 tok/s pure decode B=1（87.2 wall）；B=4 186.5；B=8 260.0；无MTP 72.69 | 2646 tok/s @41K（cold，exact needle recall） | MTP accept 53.9%（2.08 tok/round）；精度在 4× RTX PRO 6000：174 任务 99.43% / 80 任务 100%，PPL 4.5535，KL 0.0245，top1 93.65%，DSA 12/12 视觉 12/12 | 256GB 统一（每 rank 约 29GiB 空闲） | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:chonkengine·vLLM·MTP·TP2·KV量化 | [github.com](https://github.com/totally-tim/chonkengine-dual-sparks) |
| 25 | 1× NVIDIA DGX Spark GB10（128GB 统一内存，sm_121） | vLLM（Mistral NemoChonk fork，sm_121 优化内核） | 官方 MXFP4 checkpoint（59GiB）+ FP8 draft head + MTP2 | 262,144 | 41.2 tok/s 单流（tuned 默认）/ 94.8 四流；34.5 weighted；stock fork MTP3 26.6/67.1 | 2984 tok/s @32K | drafts 对照未改动的 BF16 head 验证；agent 35.1 weighted / 31.3 Dutch prose；CUTLASS/GEMM 仅改舍入 | 77GiB of 121.6GiB（weights 59 + KV 16 + runtime） | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:vLLM·MTP | [github.com](https://github.com/dedene/NemoChonk-Nano-95B-A7B-DGX-Spark) |
| 26 | 1× NVIDIA DGX Spark GB10（128GB 统一内存，sm_121） | vLLM（Mistral fork + sojufx sm_121 patches，FlashInfer NVFP4/b12x） | NVFP4 experts + mixed NVFP4/FP8 trunk + FP8 head + MTP1 + 2-bit head screen | 1,048,576 | 59.9 code / 60.7 prose tok/s 单用户（默认）；139.4/134.6 四用户；FP8 trunk BF16 head MTP1 36.4/35.8 | — | PPL 4.3037 / KL 0.0659（mixed NVFP4/FP8 vs BF16）；FP8/FP8 KL 0.0290；488 题评测 486/488 | 约 59GiB weights，KV 6.1M tokens @MEMORY=0.80 | ⚠️衍生 · L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:vLLM·MTP·2-bit head screen | [github.com](https://github.com/sojufx/Mistral5-NemoChonk-Nano-NVFP4-DGX-Spark) |
| 27 | 1× NVIDIA DGX Spark GB10（128GB 统一内存，Grace 20-core） | vLLM（Mistral NemoChonk fork 16916ca8 + benjaminpetit SM12x patch） | 官方 MXFP4 checkpoint + MTP3（59.74GiB loaded） | 单流散文 / 4 流 | 19.18 / 19.34 tok/s 单流（2 trials）；4 流 60.63 aggregate（per-stream 15.61–17.39） | 2499 tok/s @8K；measured TTFT 439.83ms warm / 839.88ms cold | coding sh50-coding12-v1：11/12 tasks，79/86 tests；5 个权重文件与 HF SHA-256 逐一核对 | 59.74GiB weights，13–14GiB host 空闲 | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:vLLM·MTP | [doesitrunlocal.com](https://doesitrunlocal.com/models/mistralai-nemochonk-nano-95b-a7b-preview/) |
| 28 | RTX 3090 24GB + 32GB DDR4 + NVMe SSD | NInfer-all fork（schlambos，无 speculative decoding，FileReadPool 专家流式） | MXFP4 官方 artifact + 混合 6/8-bit dense + Q6 head + FP8 KV | 256K max | 76.87 tok/s avg（前版 69.70）；held-out 72.83；215K context 73.3 | — | PPL 4.99853（strict gate ≤5.015）；NVMe reads 9.69GiB（前版 18.04）；未删任何激活专家 | 24GB VRAM + 32GB DDR4；GPU expert cache 5664 slots | L1:24GB·NVIDIA / L2:MXFP4·4-bit / L3:NInfer-all·SSD流式·专家缓存 | [github.com](https://github.com/schlambos/ninfer-nemochonk-3090) |
| 29 | RTX PRO 6000 Blackwell Workstation 96GB（600W） | NInfer-all 2026-12-18.7（ninfer-serve） | 官方 MXFP4（NInfer v4 artifact，52.4GiB 全驻留） | 65,536 | GPU 专家 190.8（4K）/ 182.4（64K）；MTP2 273.5 / 251.1；RAM 专家 163.3 / 158.3，MTP 218.5 / 234.5 tok/s | 9850 tok/s @4K / 12900 @64K（GPU）；8800 / 10100（RAM） | 每答复与前版 byte-for-byte 一致（仅改 chat template）；18 项 structured output 全通过 | GPU 全驻留 ~52.4GiB；RAM 模式 GPU 6.25GiB + pinned 44.6GiB | L1:96GB·NVIDIA / L2:MXFP4·4-bit / L3:NInfer-all·MTP·专家缓存 | [huggingface.co](https://huggingface.co/WaveCut/NemoChonk-Nano-95B-A7B-Preview-MXFP4-NInfer-all) |
| 30 | NVIDIA RTX PRO 6000 Blackwell Workstation 96GB（SM120） | vLLM（vllm-nemochonk fork + Wave J SM120 补丁 + DeepGEMM h=8） | 原生 MXFP4/MXFP8 权重 + FP8 DSA KV | 589,824（512K + 64K headroom；10.09×512K KV） | c=1 low 343.7 / high 298.6 / max 324.7 tok/s | 14,493 @16K / 19,371 @47K / 21,701 @96K / 19,021 @179K / 15,839 @424K；14,432 @544K | Wave J 96-seq 动态 MTP 2→1；c=1 为有效吞吐；gpu_memory_utilization=0.99 | 96GB（KV 池 5,288,971 tokens） | L1:96GB·NVIDIA / L2:MXFP4·4-bit / L3:vLLM·自适应MTP·KV量化 | [github.com](https://github.com/SSHdotCodes/mistral-5-nano-sm120) |
| 31 | NVIDIA RTX 5090 Laptop 24GB @175W + 96GB DDR5（Olares One） | Basalt v0.10.0+ 定制（v3 + mx_vhead + 9 PR） | 原生 MXFP4 无损 + INT8 KV + mx_vhead | 1M（Elastic 1M） | chat 170.2 / structured 263.9 / prose 159.9 tok/s（同二进制 A/B） | 6,799 @16K / 7,041 @64K | 100% lossless 原生 MXFP4；structured MTP 接受率 86.2%；v3 较 v2 +5–7% | 24GB VRAM | L1:24GB·NVIDIA / L2:MXFP4·4-bit / L3:Basalt·MTP·KV量化 | [github.com](https://github.com/batschu/Mistral-5-Nano-95B-A7B-RTX5090M-Basalt) |
| 32 | 2× NVIDIA Tesla V100 32GB（PG500-216，sm_70，TP=2） | nemochonk-volta（Volta sm_70 专用引擎，TP=2） | 原生 MXFP4 权重 + depth-3 MTP | 最多 352K 实测；1M 需第 3 张 V100 放 KV/indexer | greedy MTP：~124 @512 / 89 @4K / 89 @16K；8K 118.7；server T=1.0 88.7–95.2 | 2,502 @pp512 / 2,988 @pp4096 / 2,498 @pp16384 | greedy parity 通过；截断不匹配；depth-3 MTP 验证结果一致 | 29.2 GiB/卡 @128K；30.7 GiB @256K | L1:48GB+·NVIDIA / L2:MXFP4·4-bit / L3:nemochonk-volta·MTP | [github.com](https://github.com/theMadCatter/NemoChonk-Volta) |
| 33 | AMD Radeon RX 9070 XT 16GB（gfx1201）+ Ryzen 7 9800X3D DDR5 | strata-nano（Strata HIP 定制分支，Batched ds4_iq dp4a） | IQ3_XXS 专家（GPU 常驻缓存）+ MTP | 262K | 44.2 coding / 50.3 warm @9.7k（llama.cpp HIP 基线 37.3） | 2,377.3 @9.7k / 1,938.6 @11.8k live HTTP | 较 llama.cpp HIP 预填 ~2.8×，decode +18–35%；C++ HIP 分支实测 | 16GB VRAM | L1:16GB·AMD / L2:IQ3_XXS·3-bit / L3:Strata·MTP·专家缓存 | [github.com](https://github.com/jordan01236/strata-nano) |
| 34 | IBM Power AC922（2× POWER9 + 6× Tesla V100-SXM2 16GB，TP=6） | Project Maya v1.2.32（maya-nemochonk，TP=6） | Unsloth UD-Q4_K_XL（MXFP4 专家 + Q8_0 dense）+ Q8_0 MTP | 262,144 | 无 spec 115.1；MTP auto 120.8–126.9 tok/s（one-shot 256/512）；HTTP prose 151.5 | — | UD-Q4_K_XL 官方 KLD 0.0016 / top-1 98.28%；1M context 支持 | 53.4GB UD 权重 + 3.53GB MTP + 3.34GB mmproj | L1:48GB+·NVIDIA / L2:UD-Q·4-bit / L3:Maya·MTP | [github.com](https://github.com/penink-WH/ac922-mistral5-nano-maya) |
| 35 | NVIDIA RTX PRO 6000 Blackwell 96GB GDDR7（600W） | Basalt（aktor-lab 分支，校准 EXL3 trunk/head overlay，MTP-3） | Basalt pack + 校准 EXL3 overlay（4.0 bpw trunk + MXFP8/6.0/4.0 bpw head） | 8K；89K needle / 128K | 4.0 trunk+MXFP8 head：MTP-3 c=1 287.3 / plain 219.5 / c=4 597.7；4.0+4.0 head：304.9 / 231.5 / 597.7 | 20,170 pp/s（0.41 s 首 token） | ⚠ 自定义 EXL3 overlay（非官方权重）；top-1 98.05%（MXFP8 head）/95.70%（4.0 head）；89K needle PASS；pass rate 36.6–39.8/s | 100% 驻留 96GB | ⚠️衍生 · L1:96GB·NVIDIA / L2:EXL3·混合 / L3:Basalt·MTP | [github.com](https://github.com/aktor-lab/NemoChonk-95B-Basalt) |
| 36 | NVIDIA DGX Spark GB10 128GB（sm_121a，100% UMA） | Basalt（aktor-lab 分支，校准 EXL3 overlay，MTP-3） | Basalt pack + 校准 EXL3 overlay（4.0 bpw trunk + 6.0 bpw head 推荐） | 8K；89K needle / 128K | MTP-3 c=1 81.6（4.0+4.0 最强 81.9）/ plain 56.4 / c=4 149.6 | 4,325 pp/s（1.89 s 首 token） | ⚠ 自定义 EXL3 overlay；top-1 98.05%（6.0 head）；89K needle PASS；pass rate 38.0/s | ~61.9GB pack + 2.3GB overlay | ⚠️衍生 · L1:统一内存·NVIDIA / L2:EXL3·混合 / L3:Basalt·MTP | [github.com](https://github.com/aktor-lab/NemoChonk-95B-Basalt) |
| 37 | Apple M5 Ultra 512GB（≥96GB 可用统一内存） | nemochonk-http（Move 37 R8，Metal 4.1 NAX，64 elastic slots） | 原生 BF16 + MXFP4（官方 checkpoint 自带 MTP，零 Xcode Metal 4.1） | 4K–16K prefill；1M 支持注释 | c1 T=0.6 HTTP 均值 149.41（中位 136.93 / 峰值 188.07）；c1 T=0.0 Q4 136.9；reasoning low/high/max 153.54 | 7,195.2 @4K / 7,180.8 @8K / 7,254.8 @16K HTTP | greedy parity 16/16、8/8 MTP、256/256 tree、c1 6/6、c4 4/4 全通过；100% bit-exact | ~56.5–57.9 GiB RSS（0 swap） | L1:统一内存·Apple / L2:MXFP4·4-bit / L3:nemochonk-metal·MTP | [github.com](https://github.com/dleonard00/nemochonk-metal) |
| 38 | AMD Radeon RX 7900 XTX 24GB + AVX-512 CPU + 96GB RAM（Windows 11） | Pyroclast（Rust 从零实现，无外部 crate） | MXFP4 experts + Q8_0 其余 | 4K–16K | 45 tok 153.8 / 4,097 tok 146.0 / 16,361 tok 133.8 tok/s | 231 @45 / 3,442 @4,097 / 3,734 @16,361 tok/s | 同机对比 Avalon-TP（llama.cpp 系）：解码约 1.5×、预填 2.1–3.4× | 24GB VRAM + 96GB RAM 分片 | L1:24GB·AMD / L2:MXFP4·4-bit / L3:Pyroclast | [github.com](https://github.com/AlienTekOrigin/Pyroclast) |
| 39 | AMD Strix Halo gfx1151 128GB（Crucible v0.50.0） | Crucible C++/HIP + Rust（MTP-5/3） | MXFP4 + Q4/Q5/Q6 混合 4.41 bpw（含视觉） | 1M | 1 流 78.2（T=0）/ 76.5（Normal T）；copy --lookup 7 155.9；8 流聚合 194.3 / 187.2（非单流） | 2,515 @16K cold | learned pack MXFP4+Q4/Q5/Q6 4.41bpw；多流为聚合 | 96–128GB 统一内存 | L1:统一内存·AMD / L2:MXFP4·混合 / L3:Crucible·MTP | [github.com](https://github.com/jaedync/crucible-strix-halo) |
| 40 | Apple M5 Max（TensorFold） | TensorFold（M5 Max） | NemoChonk Nano MXFP4 + drafter | 1M | 29→67 tok/s（带 drafter 2.3×）；prose 72.9→73.6 / Python 采样中位 82.8→92.2 / tool call 102.0→75.6 | 88→2,245 @ 读取提示（25×，58s） | 四并发总 74.0→78.4；关复用采样 Python 82.8→92.2；短测 | — | L1:统一内存·Apple / L2:MXFP4·4-bit / L3:TensorFold·MTP | [github.com](https://github.com/ajensenwaud/nemochonk-nano-m5) |
| 41 | Apple M5 Ultra（Metal 4.1 NAX，MXFP4 + MTP-3 + Pixtral 视觉） | Metal 4.1 NAX 引擎（commit 778434d913，coupled MTP） | MXFP4 + MTP-3 + Pixtral 视觉 | 1M（1,024,336 tokens） | spec 墙钟均值 230.3（plain 140.9，1.63×）；结构化峰值 308.3；代码 235.3 wall；1M 176.5；131K/524K 230.2/208.9 | — | 采样 T=1.0 234.0 code / 229.2 reason；MTP 2.28 tok/rnd；4/4 exact；1M 4/5 accept | — | L1:统一内存·Apple / L2:MXFP4·4-bit / L3:Metal 4.1·MTP | [github.com](https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra) |
| 42 | 2× AMD Radeon AI PRO R9700 32GB（gfx1201，TensorFold HIP） | TensorFold HIP（TP2） | MXFP4 + MTP（BetterBench 0.6.1） | 2K–16K prefill 基准 | BB 0.6.1 综合 decode 152.3（plain 102.7）；code 155.1 / chat 139.6；math 169.5 / JSON 174.9；ITL 1%-low 58.9 ms | 5,930.8 @2K / 6,227.4 @8K / 6,147.2 @16K | BetterBench 0.6.1：8 类×20 passes=160 runs，T=0.7；非投机对照 30–37%；TTFT 75.0 ms | 2×32GB VRAM | L1:48GB+·AMD / L2:MXFP4·4-bit / L3:TensorFold·MTP | [github.com](https://github.com/jayleaton/mistral5-nano-r9700-tensorfold) |
| 43 | NVIDIA DGX Spark GB10 128GB（Atlas 引擎，16 decode lanes） | Atlas（DGX Spark） | NemoChonk Nano（Atlas pack） | 1,048,576 | code 71.0 / prose 66.6 / structured 104.1 tok/s（基线 59.1/55.0/68.4） | 6,056 @8K / 6,181 @32K / 5,890 @64K；5,333 @131K / 4,208 @262K | 15/15 gates；RigMark C=4/C=8 166.3/240.6 聚合（非单流） | 128GB 统一内存 | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:Atlas·MTP | [github.com](https://github.com/Enntity/sparkchonk) |
| 44 | NVIDIA RTX 3090 24GB（SM86，Debian 原生） | Strata 0.2.35 ncx + DMTP5 | MXFP4 官方 + Compact.strata（hybrid 树干 Q4_H64 + Q6_B32）+ DMTP5 | 32K（ncx） | hybrid + DMTP5 冷 51.61 / 暖 185.93（128 tok/688ms）；无投机暖 70.07；官方 MXFP4 sm86 + MTP 暖 88.85 | 350.61–404.99 @256（sm86 暖） | OpenAI API 10/10 PASS（reasoning + vision）；专家命中 91.8–94.0%；greedy parity 一致 | 树干 2.76 GiB + 6,844 专家槽；VRAM 23,324 MiB | L1:24GB·NVIDIA / L2:MXFP4·混合 / L3:Strata·MTP·专家缓存 | [github.com](https://github.com/bgeneto/nemochonk-strata-3090) |
| 45 | 2× NVIDIA DGX Spark GB10（TP2 over RoCEv2） | chonkengine（双 Spark SM121，patch 1–8） | ⚠ OpenUncensored NemoChonk-Nano-95B-A7B-Uncensored（MSE 裁剪 NVFP4 GDP+Shared） | 1M | 默认 C1 140.8–141.4 stoch / 154.1–158.2 greedy；B=4 248 / B=8 344 / B=16 470 / B=32 652；无损树干 99.3 / 113.6 | 5,200–5,286 @4.4K（峰值 6,145 @34.7K） | GSM8K 49/50；157/174（90.2%）；6/6 byte-exact；默认含 MSE 裁剪非无损 | — | ⚠️衍生 · L1:统一内存·NVIDIA / L2:NVFP4·4-bit / L3:chonkengine·MTP·TP2 | [github.com](https://github.com/claidler/nemochonk-nano-95b-dgx-spark) |
| 46 | NVIDIA RTX 4070 SUPER 12GB（+64GB DDR5） | nemochonk-engine（自研 C++/CUDA，12-turn chat） | 官方 GGUF MXFP4_MOE（MXFP4 专家 + BF16 dense） | 262K | 12 轮 chat 67–86（均 77）；2/4 并发聚合 86–96 / 96–108；16K 后 53；29K + spec 73.5 | 1,500 @4K / 2,100 @16K / 1,300 @230K 位置 | 同 GGUF llama.cpp 20.5 tok/s 对照；预填约 5–7×；VRAM 11.7 GB | 11.7 GB VRAM | L1:12GB·NVIDIA / L2:MXFP4·4-bit / L3:nemochonk-engine·MTP·专家卸载 | [github.com](https://github.com/dseif0x/nemochonk-engine) |
| 47 | NVIDIA RTX 4090 24GB + 32GB DDR5 + Gen5 NVMe | chonk.cpp + 8G RAM L2 / io_uring / NVMe overlap | Q8_0-MXFP4 + MTP-2 draft（q8_0 KV，chonk.cpp v1.1 + 4 commits） | 16K | best 冷 106.9 / 暖 121.8；4K decode 78.9–87.9；low-ram 冷 107.1 / 暖 118.6 | 925 @4K（best） | WT2 PPL 6.7217（+0.046 vs stock）；1.6+ GiB VRAM 余量；~15.5 GiB RAM | 15.5 GiB RAM（L2 8G） | L1:24GB·NVIDIA / L2:Q8_0·混合 / L3:chonk.cpp·MTP·专家缓存·PCIe预取 | [github.com](https://github.com/mtanski/fast-local-nemochunk) |
| 48 | NVIDIA RTX 5090 32GB（+96GB RAM） | MN5（NInfer-all 运行时，CPU 专家 44.6 GiB pinned） | WaveCut NemoChonk-Nano-95B-A7B-Preview MXFP4（NInfer-all 转换） | 262,144 | 208.06（6×4096 补全，均 262K 新输入后；TTFT 均值 33.29 s） | —（262K 首 token 33.29 s） | CPython 工作负载 206.10（无 steering）/ 204.22（0.1）；原始权重保留 | 61.1 GB 权重；44.6 GiB pinned 专家 | L1:32GB·NVIDIA / L2:MXFP4·4-bit / L3:NInfer-all·专家卸载·KV量化 | [github.com](https://github.com/riccardi-samuele/MN5) |
| 49 | 2× NVIDIA RTX 2080 Ti 22GB（TU102，NVLink NV2，200W） | strata-nemochonk（Turing sm_75 NVLink TP2 + EP2） | MXFP4_MOE + DenseQ4KM GGUF（NemoChonk-Nano-95B-A7B-Preview-MXFP4-DenseQ4KM） | 1M（原生 1,048,576） | 112.33 @128K / 107.52 @256K / 93.99 @512K / 85.65 @1M | 3,654 @2K；NIAH 8K 2,794 / 32K 2,915 / 128K 2,058 | NIAH 3/3 exact；golden 4/4（cos 0.9999）；OmniEval v3 90.99 | 18.53 GiB/GPU 专家驻留（83.0%） | L1:48GB+·NVIDIA / L2:MXFP4·4-bit / L3:Strata·TP2·KV量化 | [github.com](https://github.com/Mokrn/strata-nemochonk) |
| 50 | NVIDIA DGX Spark GB10 128GB（单台，TensorFold 补丁） | TensorFold（单 Spark 补丁，MTP + 分页 KV） | NemoChonk Nano MXFP4（跳零激活专家） | 1M | 51.4 单流 → 4 流每流约 32 → C8 聚合 190.2 → C16 聚合 258.8；1.03M 后 39.1 | 4,746–5,554（1.5–2.3× 原版） | 32K 首 token 6 s / 128K 27 s / 508K 155 s / 1.03M 445 s | — | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:TensorFold·MTP·KV量化 | [github.com](https://github.com/Loke-60000/Mistral-5-NemoChonk-Nano-Single-DGX-Spark) |
| 51 | NVIDIA Tesla P100 16GB（sm_60，PCIe Gen3 x16） | Strata 自定义 sm_60 构建（MSVC + CUDA 12.8） | MXFP4 + 手写 sm_60 trunk（10.5 GiB VRAM 专家 + 32 GiB RAM SLRU） | — | 64 tok 暖 72.66 / 256 tok 66.37 / 512 tok 65.79；冷 42.96 | 413 @8K / 446 @16,368 | 官方 Strata 明确不支持 sm_60；missed experts 走 AVX2 CPU；Windows 11 | 10.5 GiB VRAM 专家 + 32 GiB RAM | L1:16GB·NVIDIA / L2:MXFP4·4-bit / L3:Strata·专家缓存·专家卸载 | [github.com](https://github.com/apple-t3a/strata-nano-p100) |
| 52 | NVIDIA RTX 3090 24GB（+32GB RAM，256K） | chonk.cpp / llama.cpp + MTP（bit-exact） | Q3_K GPTQ（45.7 GB GGUF；dense Q8_0 + routed experts Q3_K） | 256K | 短提示 124.6；8K 112–116；32K 96–106；128K 106.2；256K 89.1 | 2,790 @32K / 2,607 @64K / 1,077 @256K | KLD 0.036 vs BF16；Top-1 94%；59/60 功能题（官方 API 60/60）；24 GiB 硬 RAM cgroup 通过 | 24 GB GPU + 32 GB RAM；45.7 GB GGUF | L1:24GB·NVIDIA / L2:Q3_K_M·3-bit / L3:llama.cpp·MTP·专家卸载 | [github.com](https://github.com/OrtariaCore/NemoChonk-3090) |
| 53 | NVIDIA RTX PRO 6000 Blackwell 96GB | NInfer-all + E2/B2 CUDA Graph 补丁 | ⚠ OpenUncensored v2 WaveCut MXFP4（NInfer-all）+ 每槽独立 CUDA Graph | 1,048,576（双窗口） | B2 单流 327.64（12 请求均值；Python 338.18）；双并发 398.20 | 14,237 @32K / 14,407 @128K / 10,608 @1M | 1,000,207-token 提示 94.29 s 预填、95.78 s 完成；⚠ 去审查 v2 权重 | 96 GB 显存（1M 双窗口） | ⚠️衍生 · L1:96GB·NVIDIA / L2:MXFP4·4-bit / L3:NInfer-all·MTP·前缀缓存 | [github.com](https://github.com/kim-opensourcer/mistral-nano-cuda-graphs) |
| 54 | 2× NVIDIA Tesla P100 16GB（Pascal sm_60，Scream-NC） | Scream-NC（P100 原生 C++/CUDA，专家均衡 + AVX-512） | MXFP4（DP4A dense）+ Q8_0 dense 重打包；GitHub 另测 Heretic Q3_K_M（⚠ 去审查） | 256K | tg64 108.9（Strata phase-1 49.8，2.19×）；Heretic Q3_K_M 123.4；live smoke ~130 | pp128 276.6；Heretic 291 @32K | 107.94–111.91 tok/s 两次干净复测；7,047/14,848 专家槽双卡均衡；256K 上下文 | 7,047 / 14,848 专家槽（双卡 47.5%） | L1:48GB+·NVIDIA / L2:MXFP4·4-bit / L3:Scream-NC·专家缓存·TP2 | [github.com](https://github.com/blackttc55/scream-nc) |
| 55 | RX 7800 XT 16GB + RX 9060 XT 16GB（gfx1101+gfx1200，ROCm 10.2） | nemochonk-hip（自研 C++20/HIP，静态 HIP Graph） | MXFP4 专家 + FP8 indexer（非对称双卡 H1+H2 host MoE） | 128K（--ctx 131072） | 短上下文 39.5–40.95；6.1K–48K 深度 39.16–39.63（零深度漂移） | 211.9 @512 / 184.6 @6.1K | golden block0 cos=0.9999900；router 40/40；greedy 2/2 exact；0/64 不确定 | 双卡空闲 VRAM 416 / 257 MiB（0–1 MiB 泄漏） | L1:48GB+·AMD / L2:MXFP4·4-bit / L3:nemochonk-hip·专家卸载·PCIe预取 | [github.com](https://github.com/kisentech/nemochonk-hip) |
| 56 | Apple M1 Max 64GB（oMLX 0.8.6rc2+m1max） | oMLX M1 Max 定制分支（G13 Metal 内核 + Lightning MTP-3） | MXFP4（专家零 offload）+ Q8 trunk / 选择性 Q4 + MTP-3 | — | C20 配置 decode 中位 61.84（均值 64.38 / 峰 90.51）；lossless best 23.82；Q8 trunk 37.45 | 502.4 @4K / 513.7 @8K（C20；4K+4K warm 487.4） | 87 轮三路交错测试；C20 PPL 22.46；top-1 parity 100%；5/5 PASS | 64 GB 统一内存 | L1:统一内存·Apple / L2:MXFP4·4-bit / L3:oMLX·MTP·专家卸载 | [github.com](https://github.com/regismesquita/rdsm-omlx-chonk-m1max) |
| 57 | NVIDIA DGX Spark GB10 128GB（单台，W8-V3） | nano-spark-w8（自定义 CUDA 推测解码） | 官方 MXFP4 + W8-V3 推测解码（1M） | 1,048,576 | W8-V3 中位 51.78（W8 对照 45.92）；4 并发 109.36；TTFT 中位 298 ms | — | Top-1 与 stock 一致 97.45%（6,301 位）；全窗口检索 3/3 | — | L1:统一内存·NVIDIA / L2:MXFP4·4-bit / L3:nano-spark-w8·MTP | [github.com](https://github.com/art22s/mistral5-nano-dgx-spark-w8) |
| 58 | 2× Intel Arc Pro B65 24GB（Xe2） | NemoChonkXe2 / dual-b65 调优分支 | MXFP4 + 自适应投机（NemoChonkXe2 双卡调优） | — | 写作 206（30 答中位）/ 未调优提示 217；8K 预填 1.62 s（4,847） | 4,847 @8K | PPL +0.04%、top word 98%；硬编码任务 19/24（同卡 Qwen4 17/24）；27 GB/卡 + 2.1 GB RAM | 27 GB/卡 + 2.1 GB 主内存 | L1:48GB+·Intel / L2:MXFP4·4-bit / L3:NemoChonkXe2·MTP | [github.com](https://github.com/dzbodula/mistral-5-nano-dual-b65) |
| 59 | NVIDIA RTX 5070 12GB（Blackwell sm_120a，Rust + CUDA） | nemochonk-5070（自研 Rust/CUDA） | Siphon-5090 MXFP4 + 无损 MTP/PLD 树 + 3 层前缀缓存 | 128K（87K needle 实测） | V3 decode 84.5（7.5G RAM 62.2；动态 Top-K 95.5 coding / 130.8 JSON）；87K needle 11.9 s | 6,188–7,331 @128K；8,310 @87K（1.5G RAM） | 2/2 SAFE 门控；87,244-tok needle 命中；bit-exact，compute-sanitizer 0 错误 | 7.5 GiB RAM（128K）/ 14.9 GiB RAM 全量 | L1:12GB·NVIDIA / L2:MXFP4·4-bit / L3:nemochonk-5070·MTP·前缀缓存·专家卸载 | [github.com](https://github.com/IlyaasK/nemochonk-5070) |
| 60 | 4× NVIDIA Tesla P100 16GB（Volta sm_70，Strata SM60） | Strata SM60 自研引擎（4×P100，1M 主端口） | Unsloth UD-Q4_K_XL GGUF + Q8_0 MTP | 1M（主端口）/ 262K（3 worker） | Python 320 tok 68.3 / 散文 61.9 / JSON 69.3 / Rust 71.5；4 并发 58.9–61.1 each | 1,144 @15,858 tok（主冷预填） | 四卡 SM60 独立部署；主端口 1M + 3 个 262K worker 共享队列 | 4×16 GB HBM2 | L1:48GB+·NVIDIA / L2:UD-Q·4-bit / L3:Strata·MTP·TP2 | [github.com](https://github.com/dspevo-afk/nano-pascal) |
| 61 | Intel Core Ultra 7 纯 CPU 主机（无独显） | me（qe2 移植，纯 CPU 推理） | UD-Q4_K_XL + MTP（默认 q8s int8 dense 拷贝） | 4K–6.5K | chat greedy 20.9（llama.cpp 9.2，2.3×）；采样 19.8；无草稿 13.4 | 275 @4,096（llama.cpp 71.8，3.8×） | PPL 7.840（llama.cpp 7.817）；KL 0.0055；top-1 一致 95.9% | 系统内存 | L1:统一内存·Intel / L2:UD-Q·4-bit / L3:me·MTP | [github.com](https://github.com/haschka/me) |
| 62 | RTX 4080 Laptop 12GB + RTX 2080 Ti 22GB（Strata 0.2.36-B） | strata-nemochonk 0.1.88（PR #10138 + C1/C2/C4 + iqfix） | ⚠ Heretic IQ3_XXS GGUF（36.10 GiB）+ MTP | 512K / 716K / 1M | tg 41.11 @512K（pp 797.47）/ 37.96 @716K / 32.04 @1M；MTP 接受 56.4–56.8% | 797.47 @512K / 447.67 @716K / 322.82 @1M | 质量 4/4、3/3、3/3；VRAM 命中 91–94%；专家驻留 67–74%；⚠ 去审查衍生权重 | 11,018 / 21,066 MiB 峰值 | ⚠️衍生 · L1:多卡·NVIDIA / L2:IQ3_XXS·3-bit / L3:Strata·MTP·专家缓存 | [github.com](https://github.com/an94-code/nemochonk-95b-1m-repro) |

## 2. 量化质量基线

官方 AA 智能指数 v5.0.2（Max 推理强度）：Mistral 5 Nano **35.7** / Inkling 2 Small 30.7 / Qwen3.8-Flash-Next 28.2 / Qwen4-35B-A3B 24.7。AutomationBench 70.2 / Terminal-Bench 4.1 32.8 / Cyber 64.4 / Coding Agent 31.1。⚠️ 跨评测集方向性估算，不是本地吞吐。


### Unsloth Dynamic v3.1 官方逐档保真度（另一机构，10 任务域，vs lossless UD-Q8_K_XL）

| 量化 | 体积 | Avg Top-1 | Avg KLD | Code | Math | 多语言 | 32K | 128K |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| UD-IQ2_XXS | 26.76 GB | 81.84% | 0.2286 | 89.2% | 91.7% | 77.6% | 82.3% | 91.5% |
| UD-Q2_K_XL | 38.33 GB | 91.27% | 0.0512 | 94.6% | 96.5% | 89.4% | 90.9% | 95.3% |
| UD-IQ3_XXS | 41.40 GB | 92.19% | 0.0418 | 95.3% | 96.9% | 90.5% | 91.9% | 95.9% |
| UD-Q3_K_XL | 49.91 GB | 96.28% | 0.0081 | 98.0% | 98.5% | 95.4% | 95.9% | 98.1% |
| **UD-Q4_K_XL** | 53.38 GB | **98.28%** | 0.0016 | 99.0% | 99.2% | 98.0% | 98.0% | 99.0% |
| UD-Q8_K_XL | 58.02 GB | lossless | 0 | — | — | — | — | — |

⚠️ 参考是 UD-Q8_K_XL lossless（非 BF16），语料是 10 任务域；与 Magnitude 三档（vs 原生 MXFP4、24,325 assistant-token 位置）**不同尺子**，全景图里两条曲线只比形状。RTX 5090 上 UD-Q4_K_XL 实测 172 tok/s（Unsloth Desktop）。来源：[Unsloth 官方](https://unsloth.ai/docs/models/nemochonk)。


### 全景图上的对比模型量化指数

- **Qwen4-35B-A3B**：本仓全景图用 Mistral 官方 AA 同协议表的同侪位置（index **56.7**），叠加其本仓的 Unsloth UD **21 档**保真度（相对 Qwen4 BF16，94.0–100%），得到 Qwen4 的量化曲线（约 53–56 分，明显低于 Nano）。⚠️ Qwen4 在自己仓里的 index 是 93.3（Qwen 官方 11 项面板），两套尺子不同——本仓统一用 Mistral AA 表以便同图对比。
- **Flash-Next Unsloth UD**：10 档 Top-1（72.5GB/77.3% → 188.2GB/94.1%），体积含 51B Engram 表所以远大于另两模型；同侪位置用 Mistral AA 表 67.9，在全景图上是一条 72–188GB 的曲线。
- **AtomicChat GGUF**：7 档体积（IQ1_S 23.91GB → Q4_K_M 59.05GB），但**没有发布逐档 KLD/Top-1 保真度表**——只有短提示检查（IQ1_S 8/10、IQ2_XXS 5/5 等），发布方明确说"不代表通用准确率"。曾尝试把短提示通过率当保真度画在图上，但这会把 28.95GB 的 IQ2_XXS 顶到 92.7 分（等同无损），**是错误口径已撤回**——全景图不再包含 AtomicChat 质量点；仅保留体积档位文字说明。详见 `community/atomicchat/README.md`。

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

# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) 实测矩阵：量化 × 硬件 × 引擎

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![29 data rows](https://img.shields.io/badge/43-data%20rows-blue?style=flat-square) ![11 engines](https://img.shields.io/badge/20-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![14 quant families](https://img.shields.io/badge/15-quant%20families-green?style=flat-square)

[English](README.md) · 简体中文

## 三步选型：先选模型 → 再定引擎和量化 → 看实测

### ① 选模型：量化后还能跑多少分（三仓统一首图）

> 横轴 GGUF 体积（对数），纵轴**量化后推测跑分**＝满血分 × 该档保真度。实心圆是量化档、空心圈是满血基准，竖线是 24GB 单卡上限。**先看这张定模型**：谁能装进你的卡、量化后还剩多少分，一眼看清。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light.png">
  <img src="assets/unified/local-quant/unified-quant-light.png" alt="量化后推测跑分：GGUF 体积 × 满血分 × 逐档保真度">
</picture>

> 算法一句话：满血分取 AA v5.0.2 六项共同分项归一化后几何平均（最强=100），保真度取 Unsloth 官方逐档 Top-1（vs 各自 lossless/BF16），推测分＝两者相乘÷100。est 是方向性估算、不是实测跑分；逐项来源见 [data.json](assets/unified/local-quant/data.json)。离线两档对决 → [decision.html](assets/decision.html)。

### ② 定引擎和量化档：按你的显存对号入座

> 全部 **43 条实测**按**显存档位 × 引擎族**铺开，每格是条数与代表速度区间，颜色是引擎族，⚠ 特殊口径不进区间。**这张定引擎和量化档**；按档位 / 引擎 / 量化筛选 → [交互式硬件速查](assets/hardware-guide.html)。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="硬件速查地图：显存档位 × 引擎族 × 速度区间">
</picture>

### ③ 看懂每条实测（三层标签）

> 每条实测打三个标签：**L1 硬件/显存** × **L2 量化版本** × **L3 引擎驱动**。组合筛选 → [离线交互矩阵](assets/matrix3d.html)；逐条配置与来源 → [BENCHMARKS](assets/BENCHMARKS.md)。

**在线四维选型 → [量化选型矩阵 4D](https://models.specul.com/benchmark/matrix4d.html)**（跨口径拼接只判方向）。

**关键词 / Keywords:** Mistral 5 Nano benchmark, NemoChonk-Nano-95B-A7B benchmark, quantization matrix, speed and quality comparison, GGUF, MXFP4, Q8_0, chonk.cpp, llama.cpp, Magnitude, oMLX, MLX, M4 Max, RTX 3090, RTX 4090, RTX 5090, RTX PRO 6000, MTP, expert cache, PCIe prefetch, 95B-A7B MoE 量化 速度 对比.

> 本仓记录 Mistral 5 Nano 的「量化 × 硬件 × 引擎」公开实测，方法与姊妹仓 `lifeidle/qwen4-35b-a3b-benchmarks` 一致，仅主模型不同。完整逐条数据见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

### 三层分类：看懂每条实测

> 每条实测同时打三个标签：**L1 硬件/显存**（装得下什么、带宽多少）、**L2 量化版本**（质量损失与体积）、**L3 引擎驱动**（llama.cpp / chonk.cpp / oMLX / Magnitude + MTP / 专家缓存 / PCIe 预取等技术）。共 43 条、社区/一手 40 条、官方/机构 3 条；衍生权重（sh0wie GGUF 重打包）标 ⚠️ 并单列，不与官方原版权重混排。按任意维度组合筛选 → [离线交互矩阵](assets/matrix3d.html)（无需联网）；静态分类总览图、逐条配置与来源 → [BENCHMARKS](assets/BENCHMARKS.md)。

### 硬件速度速查

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map.png">
  <img src="assets/decision/hardware-map.png" alt="硬件速查地图：显存档位 × 引擎族 × 速度区间">
</picture>

> 上图把全部 **43 条实测**按 **显存档位 × 引擎族**铺开：每格是条数与代表速度区间，颜色是引擎族，⚠ 特殊口径不进区间。下方表格改用同一套档位重排；要看全部 43 条可按档位 / 引擎 / 量化筛选 → [交互式硬件速查](assets/hardware-guide.html)。

**先看这张：按档位选路线**

| 档位 | 首选路线 | 代表解码速度 | 关键限制 |
| --- | --- | --- | --- |
| **≤12GB** | chonk.cpp Q8_0 + MXFP4 experts + MTP-2 | 18.3 tok/s（RTX 3060） | 专家多数落内存；不如大显存卡顺畅 |
| **16GB** | chonk.cpp / llama.cpp Q8_0 + MTP3；oMLX safetensors | 54.4（A4000）/ 68.27（M4 Max oMLX） | oMLX 比 GGUF 单流快 ~19%；MTP3 是甜点 |
| **24GB** | chonk.cpp Q8_0 + MXFP4 + MTP-2 | 108.2（3090）/ 112.2（4090） tok/s | 同权重 stock llama.cpp 仅 37.2；缓存命中是关键 |
| **32GB+** | chonk.cpp MTP-2；本机专家全驻留 | 122（5090）/ 132（A6000 48GB） | 再往上加卡收益递减，PCIe 预取吃带宽 |
| **统一内存** | oMLX / llama.cpp draft-mtp；adaptive-mtp 并发 | 68.27 单流 / 100.35（8 lane 聚合） | 单流与并发聚合不可混排；PLE 表流式读盘 |
| **服务器 / 全驻留** | chonk.cpp RTX PRO 6000 96GB（100% VRAM） | **266.3** 单流 | 55.4 GiB 峰值；质量 LiveCodeBench v6 89.1% / GPQA-D 82.3% |

**完整明细（按档位分组，档位内按代表速度降序）**

| 档位 | 硬件 | 引擎 | 量化 | 解码 tok/s | 质量 / 条件 | 来源 |
| --- | --- | --- | --- | --- | --- | --- |
| 96GB | RTX PRO 6000 Max-Q（全驻留） | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | **266.3** 热代码（260.8 cold） | LiveCodeBench v6 89.1%（156/175）、GPQA-D 82.3%（163/198） | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 48GB+ | RTX A6000 48GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 132.1 多样4K / 127.3 热代码 | SHA256 回执 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 32GB | RTX 5090 32GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 122.0 多样4K / 171.4 热代码 | SHA256 回执 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 24GB | RTX 4090 24GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 112.2 多样4K / 134.3 热代码 | SHA256 回执 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 24GB | RTX 3090 24GB + 9950X3D | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 108.2 多样4K / 119.3 热代码 / 121.2 重复4K | stock 37.2 → 91.3（2.45×）；PPL +0.17% / KLD 0.00211 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 统一内存 | Mac M4 Max 128GB | oMLX + MLX | Q8-trunk safetensors + MTP3 | 68.27（peak 77.14）；BF16 49.27 | 单流比 llama.cpp GGUF 快 ~19%；mtp4 掉到 58.84 | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 统一内存 | Mac M4 Max 128GB | llama.cpp + adaptive-mtp.patch | Q8_0 + MXFP4 + MTP | 8 lane 纯 decode 100.35；4 lane 63.16 | 并发自适应深度，避免专家扇出饱和 | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 统一内存 | Mac M4 Max 128GB | llama.cpp #35025 | Q8_0 + MXFP4；mtp0/1/3 | 41.09 / 46.39 / 57.49；agentic 69.76 | mtp3 比 mtp0 +40%；活动权重 −42.5% | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 16GB | RTX A4000 16GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 54.4 多样4K / 64.3 热代码 / 67.1 重复4K | SHA256 回执 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 12GB | RTX 3060 12GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 18.3 多样4K / 19.2 热代码 / 21.0 重复4K | 专家多数落内存 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 多卡 / 质量 | Magnitude 三档（跨设备） | Magnitude | MXFP4 / IQ3_XXS / IQ2_XXS | —（质量表） | MXFP4 无损；IQ3_XXS Top-1 95.04%；IQ2_XXS 91.10% | [Magnitude 官方](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) |
| 官方基准 | H100 / H200 | Mistral vLLM fork | BF16（MXFP4 精度） | —（质量分） | AA 智能指数 35.7；AutomationBench 70.2；Terminal-Bench 32.8 | [Mistral 官方](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) |
| 96GB | NVIDIA RTX PRO 6000 Blackwell Workstation 96GB（SM120） | vLLM（vllm-nemochonk fork + Wave J SM120 补丁 + DeepGEMM h=8） | 原生 MXFP4/MXFP8 权重 + FP8 DSA KV | c=1 low 343.7 / high 298.6 / max 324.7 tok/s | Wave J 96-seq 动态 MTP 2→1；c=1 为有效吞吐；gpu_memory_utilization=0.99 | [SSHdotCodes GitHub 一手 README（2026-12-20）](https://github.com/SSHdotCodes/mistral-5-nano-sm120) |
| 24GB | NVIDIA RTX 5090 Laptop 24GB @175W + 96GB DDR5（Olares One） | Basalt v0.10.0+ 定制（v3 + mx_vhead + 9 PR） | 原生 MXFP4 无损 + INT8 KV + mx_vhead | chat 170.2 / structured 263.9 / prose 159.9 tok/s（同二进制 A/B） | 100% lossless 原生 MXFP4；structured MTP 接受率 86.2%；v3 较 v2 +5–7% | [batschu GitHub 一手 README（2026-12-20）](https://github.com/batschu/Mistral-5-Nano-95B-A7B-RTX5090M-Basalt) |
| 48GB+ | 2× NVIDIA Tesla V100 32GB（PG500-216，sm_70，TP=2） | nemochonk-volta（Volta sm_70 专用引擎，TP=2） | 原生 MXFP4 权重 + depth-3 MTP | greedy MTP：~124 @512 / 89 @4K / 89 @16K；8K 118.7；server T=1.0 88.7–95.2 | greedy parity 通过；截断不匹配；depth-3 MTP 验证结果一致 | [theMadCatter GitHub 一手 README（2026-12-20）](https://github.com/theMadCatter/NemoChonk-Volta) |
| 16GB | AMD Radeon RX 9070 XT 16GB（gfx1201）+ Ryzen 7 9800X3D DDR5 | strata-nano（Strata HIP 定制分支，Batched ds4_iq dp4a） | IQ3_XXS 专家（GPU 常驻缓存）+ MTP | 44.2 coding / 50.3 warm @9.7k（llama.cpp HIP 基线 37.3） | 较 llama.cpp HIP 预填 ~2.8×，decode +18–35%；C++ HIP 分支实测 | [jordan01236/strata-nano 一手 README（2026-12-20）](https://github.com/jordan01236/strata-nano) |
| 48GB+ | IBM Power AC922（2× POWER9 + 6× Tesla V100-SXM2 16GB，TP=6） | Project Maya v1.2.32（maya-nemochonk，TP=6） | Unsloth UD-Q4_K_XL（MXFP4 专家 + Q8_0 dense）+ Q8_0 MTP | 无 spec 115.1；MTP auto 120.8–126.9 tok/s（one-shot 256/512）；HTTP prose 151.5 | UD-Q4_K_XL 官方 KLD 0.0016 / top-1 98.28%；1M context 支持 | [penink-WH/ac922-mistral5-nano-maya 一手 README（2026-12-20）](https://github.com/penink-WH/ac922-mistral5-nano-maya) |
| 96GB | NVIDIA RTX PRO 6000 Blackwell 96GB GDDR7（600W） | Basalt（aktor-lab 分支，校准 EXL3 trunk/head overlay，MTP-3） | Basalt pack + 校准 EXL3 overlay（4.0 bpw trunk + MXFP8/6.0/4.0 bpw head） | 4.0 trunk+MXFP8 head：MTP-3 c=1 287.3 / plain 219.5 / c=4 597.7；4.0+4.0 head：304.9 / 231.5 / 597.7 | ⚠ 自定义 EXL3 overlay（非官方权重）；top-1 98.05%（MXFP8 head）/95.70%（4.0 head）；89K needle PASS；pass rate 36.6–39.8/s | [aktor-lab/NemoChonk-95B-Basalt 一手 README（2026-12-20）](https://github.com/aktor-lab/NemoChonk-95B-Basalt) |
| 统一内存 | NVIDIA DGX Spark GB10 128GB（sm_121a，100% UMA） | Basalt（aktor-lab 分支，校准 EXL3 overlay，MTP-3） | Basalt pack + 校准 EXL3 overlay（4.0 bpw trunk + 6.0 bpw head 推荐） | MTP-3 c=1 81.6（4.0+4.0 最强 81.9）/ plain 56.4 / c=4 149.6 | ⚠ 自定义 EXL3 overlay；top-1 98.05%（6.0 head）；89K needle PASS；pass rate 38.0/s | [aktor-lab/NemoChonk-95B-Basalt 一手 README（2026-12-20）](https://github.com/aktor-lab/NemoChonk-95B-Basalt) |
| 统一内存 | Apple M5 Ultra 512GB（≥96GB 可用统一内存） | nemochonk-http（Move 37 R8，Metal 4.1 NAX，64 elastic slots） | 原生 BF16 + MXFP4（官方 checkpoint 自带 MTP，零 Xcode Metal 4.1） | c1 T=0.6 HTTP 均值 149.41（中位 136.93 / 峰值 188.07）；c1 T=0.0 Q4 136.9；reasoning low/high/max 153.54 | greedy parity 16/16、8/8 MTP、256/256 tree、c1 6/6、c4 4/4 全通过；100% bit-exact | [dleonard00/nemochonk-metal 一手 README（2026-12-20）](https://github.com/dleonard00/nemochonk-metal) |
| 24GB | AMD Radeon RX 7900 XTX 24GB + AVX-512 CPU + 96GB RAM（Windows 11） | Pyroclast（Rust 从零实现，无外部 crate） | MXFP4 experts + Q8_0 其余 | 45 tok 153.8 / 4,097 tok 146.0 / 16,361 tok 133.8 tok/s | 同机对比 Avalon-TP（llama.cpp 系）：解码约 1.5×、预填 2.1–3.4× | [AlienTekOrigin/Pyroclast 一手 README（2026-12-20）](https://github.com/AlienTekOrigin/Pyroclast) |
| 统一内存 | AMD Strix Halo gfx1151 128GB（Crucible v0.50.0） | Crucible C++/HIP + Rust（MTP-5/3） | MXFP4 + Q4/Q5/Q6 混合 4.41 bpw（含视觉） | 1 流 78.2（T=0）/ 76.5（Normal T）；copy --lookup 7 155.9；8 流聚合 194.3 / 187.2（非单流） | learned pack MXFP4+Q4/Q5/Q6 4.41bpw；多流为聚合 | [jaedync/crucible-strix-halo 一手 README（2026-12-20）](https://github.com/jaedync/crucible-strix-halo) |
| 统一内存 | Apple M5 Max（TensorFold） | TensorFold（M5 Max） | NemoChonk Nano MXFP4 + drafter | 29→67 tok/s（带 drafter 2.3×）；prose 72.9→73.6 / Python 采样中位 82.8→92.2 / tool call 102.0→75.6 | 四并发总 74.0→78.4；关复用采样 Python 82.8→92.2；短测 | [ajensenwaud/nemochonk-nano-m5 一手 README（2026-12-19）](https://github.com/ajensenwaud/nemochonk-nano-m5) |
| 统一内存 | Apple M5 Ultra（Metal 4.1 NAX，MXFP4 + MTP-3 + Pixtral 视觉） | Metal 4.1 NAX 引擎（commit 778434d913，coupled MTP） | MXFP4 + MTP-3 + Pixtral 视觉 | spec 墙钟均值 230.3（plain 140.9，1.63×）；结构化峰值 308.3；代码 235.3 wall；1M 176.5；131K/524K 230.2/208.9 | 采样 T=1.0 234.0 code / 229.2 reason；MTP 2.28 tok/rnd；4/4 exact；1M 4/5 accept | [cantkow/nemochonk-nano-95b-mxfp4-m5-ultra 一手 README（2026-12-19）](https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra) |
| 48GB+ | 2× AMD Radeon AI PRO R9700 32GB（gfx1201，TensorFold HIP） | TensorFold HIP（TP2） | MXFP4 + MTP（BetterBench 0.6.1） | BB 0.6.1 综合 decode 152.3（plain 102.7）；code 155.1 / chat 139.6；math 169.5 / JSON 174.9；ITL 1%-low 58.9 ms | BetterBench 0.6.1：8 类×20 passes=160 runs，T=0.7；非投机对照 30–37%；TTFT 75.0 ms | [jayleaton/mistral5-nano-r9700-tensorfold 一手 README（2026-12-19）](https://github.com/jayleaton/mistral5-nano-r9700-tensorfold) |
| 统一内存 | NVIDIA DGX Spark GB10 128GB（Atlas 引擎，16 decode lanes） | Atlas（DGX Spark） | NemoChonk Nano（Atlas pack） | code 71.0 / prose 66.6 / structured 104.1 tok/s（基线 59.1/55.0/68.4） | 15/15 gates；RigMark C=4/C=8 166.3/240.6 聚合（非单流） | [Enntity/sparkchonk 一手 README（2026-12-19）](https://github.com/Enntity/sparkchonk) |

> 地图里的区间是代表值，不是同一基准；sh0wie 的并发聚合与官方质量分均标 ⚠ 且不进区间。各来源提示词 / KV 精度 / 并发 / 上下文不同，严格对比见 [BENCHMARKS](assets/BENCHMARKS.md)。

> 🤝 **社区实测**：chonk.cpp（V3sr）的六卡梯队带 SHA256 回执、sh0wie 的 Apple 矩阵、Magnitude 官方保真度表均已收录。**欢迎提 Issue / Pull 分享你的实测**，署名与原始数据会一起收录进这张表。

## TL;DR

- **24GB 选 chonk.cpp Q8_0 + MXFP4 + MTP-2**：RTX 3090 108.2 / 4090 112.2 tok/s，同权重 stock llama.cpp 只有 37.2——**专家缓存 + PCIe 预取带来 2.45×**。
- **引擎差异可达 2.5 倍**：同一张 3090 上 stock llama.cpp 37.2 → chonk.cpp v1.1 91.3 tok/s（[受控对比](assets/community/chonk.cpp/README.md)）。
- **Apple 单流选 oMLX safetensors**：M4 Max 128GB 上 Q8-trunk 68.27 tok/s（peak 77.14），比 llama.cpp GGUF 快 ~19%。
- **MTP 深度 3 是 Apple 甜点**：mtp0 41.09 → mtp3 57.49 tok/s（+40%）；并发时用 adaptive-mtp.patch 自动降深度，8 lane 纯 decode 100.35。
- **96GB 全驻留是速度天花板**：RTX PRO 6000 Max-Q 上 chonk.cpp 266.3 tok/s 单流，质量 LiveCodeBench v6 89.1%。
- **官方 AA 指数 35.7 领跑**：高于 Inkling 2 Small / Flash-Next / Qwen4-35B（[跨模型图](assets/decision/cross-model-quality.svg)）。
- **多机构量化保真度**：Magnitude 三档（vs 原生 MXFP4）+ **Unsloth UD 六档**（vs lossless，UD-Q4_K_XL 98.28% Top-1 / KLD 0.0016）——全景图上两条曲线共 9 个量化点。
- **Unsloth Desktop RTX 5090 172 tok/s**：UD-Q4_K_XL 53.38GB，保留原生 MXFP4 experts。
- **Strix Halo 128GB 全驻留**：ox-ox MXFP4 20.18 tok/s（MTP2 22.15），IQ2_XXS 37.03；上下文 0–8K 无减速，6/6 企业测试通过（[Pondhouse Data](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark)）。

**常见叫法 / Aliases**（便于搜索）：

| 写法 | 说明 |
| --- | --- |
| `NemoChonk-Nano-95B-A7B-Preview` | 官方 Hugging Face 仓库名 |
| `Mistral 5 Nano Preview` | 官方产品名（Mistral AI × NVIDIA） |
| `NemoChonk 95B` / `Nano 95B` | 简称 |
| `95B-A7B` | 参数写法：95.2B 总参 / 6.7B 激活 |

### 关键图表：作者与社区实测

各档精度代价见第 2 节；跨模型质量对比见上方全景图与 [选型对决器](assets/decision.html)。以下 8 张图与姊妹仓 `qwen4-35b-a3b-benchmarks` 的图表排布一致，数据全部来自本仓收录的 chonk.cpp / sh0wie / Magnitude / Mistral 官方一手来源。

**1) 并发吞吐 vs 单请求速度**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg">
  <img src="assets/author/concurrency.svg" alt="并发吞吐 vs 单请求速度">
</picture>

**2) 按场景解码速度**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg">
  <img src="assets/author/decode-by-scenario.svg" alt="按场景解码速度">
</picture>

**3) 引擎选择**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg">
  <img src="assets/author/engine-decision.svg" alt="引擎选择">
</picture>

**4) MTP 投机解码开关**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg">
  <img src="assets/author/mtp-on-off.svg" alt="MTP 投机解码开关">
</picture>

**5) 按长度预填充**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg">
  <img src="assets/author/prefill-by-length.svg" alt="按长度预填充">
</picture>

**6) 公开基准对比**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg">
  <img src="assets/author/public-benchmark-comparison.svg" alt="公开基准对比">
</picture>

**7) 量化精度 vs 显存**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg">
  <img src="assets/author/quant-accuracy-vram.svg" alt="量化精度 vs 显存">
</picture>

**8) 显存占用**

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg">
  <img src="assets/author/vram-budget.svg" alt="显存占用">
</picture>

> 模型：Mistral 5 Nano Preview（2026-12-17 开源，Mistral 5 Ecosystem Open-Weight License）
> 架构：95.2B 总参 / 6.7B 激活 MoE（40 层：32 Gated DeltaProduct 线性 + 8 Sparse MQA，512 路由专家 top-10），原生 1M 上下文，文本/图像
> 本仓库收集公开来源的实测：量化档位、硬件、引擎三维交叉下的速度与质量。完整数据与来源见 [BENCHMARKS.md](assets/BENCHMARKS.md)。

## 1. 先说 24GB 怎么选

chonk.cpp 的实战结论：**24GB 消费卡从 `Q8_0 trunk + MXFP4 experts + MTP-2` 开始**——同为这份权重，stock llama.cpp 只有 37.2 tok/s，chonk.cpp 靠专家缓存 + PCIe 预取干到 108.2（3090）。

| 用途 | 推荐量化 | 权重驻留 | 实测解码 | 精度 |
| --- | --- | ---: | ---: | --- |
| 24GB 默认主力 | **Q8_0 trunk + MXFP4 experts** | ~21.9 GB（3090） | 108.2 tok/s（MTP-2） | KLD 0.00211 vs stock；top-1 98.1% |
| Apple Silicon 单流 | oMLX Q8-trunk safetensors | 54–59 GiB（M4 Max 128GB） | 68.27 tok/s（peak 77.14） | greedy 16 探针 BF16 11/16 |
| 统一内存并发 | llama.cpp Q8_0 + adaptive-mtp | 56.4 GiB | 100.35（8 lane 聚合） | 并发自动降 MTP 深度 |
| 96GB 全驻留 | chonk.cpp Q8_0 + MXFP4 | 55.4 GiB | 266.3 tok/s | LiveCodeBench v6 89.1% / GPQA-D 82.3% |
| 极限压缩 | Magnitude IQ2_XXS | 29.7 GB | —（质量档） | Top-1 91.10%，KLD 0.1061 |
| 无损 | Magnitude MXFP4 | 58.5 GB | —（质量档） | Top-1 100%（参考基准） |

关键点：这张卡的瓶颈是**专家是否驻留**、**PCIe 预取是否开启**和 **MTP 深度**，不是下载体积。PLE / Engram 表可流式读盘，不占显存；MTP 头内置在 GGUF 里。

Magnitude 官方给的整机内存档位：IQ2_XXS 29.7 GB / IQ3_XXS 41.0 GB / MXFP4 58.5 GB（磁盘总体积，PLE 表可另置 SSD）。

### 硬件档位速查

| 显存 / 内存 | 可用量化 | 实测参考 | 说明 |
| --- | --- | --- | --- |
| 12GB + 64GB RAM | chonk.cpp Q8_0 + MXFP4 | 18.3 tok/s（RTX 3060） | 专家多数落内存 |
| 16GB | chonk.cpp / oMLX Q8_0 | 54.4（A4000）/ 68.27（M4 Max） | Apple 用 safetensors 更快 |
| 24GB | **chonk.cpp Q8_0 + MXFP4 + MTP-2** | 3090 108.2 / 4090 112.2 | 本仓库主力档位 |
| 32GB+ | chonk.cpp MTP-2 | 5090 122 / A6000 132 | 专家全驻留 |
| 96GB 全驻留 | chonk.cpp Q8_0 + MXFP4 | PRO 6000 266.3 | 速度天花板 |
| 64GB+ 统一内存 | oMLX / llama.cpp draft-mtp | M4 Max 68.27 单流 / 100.35 并发 | PLE 表流式读盘 |
| 质量参考 | Magnitude 三档 | Top-1 91.10–100% | 保真度表，非速度 |

## 2. Magnitude 官方 GGUF 保真度对照

协议：Forward KL 与 Top-1 一致率，参考对象是 **原生 MXFP4**（不是 BF16），语料 24,325 assistant-token 位置 / 34 held-out prompts（40 轮），带 MTP drafter + Pixtral vision。

| 量化 | 磁盘体积 | Forward KL ↓ | Top-1 ↑ | EAR ↑ |
| --- | ---: | ---: | ---: | ---: |
| MXFP4（lossless 参考） | 58.5 GB | 0 | 100% | 100% |
| IQ3_XXS | 41.0 GB | 0.0318 | 95.04% | 95.51% |
| IQ2_XXS | 29.7 GB | 0.1061 | 91.10% | 91.76% |

结论：**IQ3_XXS 是压缩甜点**——41 GB（比 MXFP4 省 30%）还有 95% Top-1；IQ2_XXS 再省 11 GB 但 KLD 翻 3 倍。注意此表参考是原生 MXFP4、语料是 assistant-token，与 Unsloth 的 BF16 / 300Q 面板**不同尺子，不可横比**。

### 更多量化图表

逐档保真度见 [Magnitude 官方](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)；原始表格照录见 [`assets/community/magnitude-gguf/README.md`](assets/community/magnitude-gguf/README.md)。

## 3. 速度：MTP 与专家缓存

**MTP 投机解码**（sh0wie，Apple M4 Max 128GB，Q8_0 + MXFP4，1 lane 解码 tok/s）：

| 设置 | decode tok/s | 备注 |
| --- | ---: | --- |
| mtp0（关闭） | 41.09 | 基线 |
| mtp1 | 46.39 | +12.9% |
| mtp3 | **57.49** | +40%；agentic 代码峰值 69.76 |

接受率随深度下降但总体仍正收益；并发时用 `adaptive-mtp.patch`（22 行 patch）自动降深度，避免专家扇出饱和：4 lane 63.16、8 lane 纯 decode 100.35。

**专家缓存 + PCIe 预取**（chonk.cpp，RTX 3090，同权重受控对比，3 轮中位）：

| 场景 | stock llama.cpp | chonk v1.1 | 提升 |
| --- | ---: | ---: | ---: |
| 4K decode | 37.2 | 91.3 | 2.45× |
| 16K decode | 34.8 | 79.4 | 2.28× |
| 4K prefill | 764 | 1,532.8 | 3.61× |
| 16K prefill | 864.9 | 1,638.5 | 4.18× |

质量代价仅 PPL +0.17% / KLD 0.00211 / top-1 98.1%（[SHA256 回执](assets/community/chonk.cpp/README.md)）。所有 GGUF 内置 MTP 头，不需要单独 sidecar；PLE / vision 表可流式读盘。

### 按你的硬件找方案（一手实测）

> 每行是一条**同机同配置**的实测路线：硬件 → 引擎 → 量化/精度 → 关键参数 → 结果。数字不可跨行直接比较，但可以按硬件对号入座后照参数复现；完整条件见 [BENCHMARKS 第 1 节](assets/BENCHMARKS.md#1-矩阵总览)。

| 你的硬件 | 引擎 | 量化 / 精度 | 关键参数与方法 | 实测结果 | 适用 |
| --- | --- | --- | --- | --- | --- |
| 12GB + 64GB RAM | chonk.cpp | Q8_0 + MXFP4 + MTP-2 | 专家缓存 + PCIe 预取 | 18.3 tok/s（3060） | 下限验证 |
| 16GB | chonk.cpp / oMLX | Q8_0 + MXFP4 | MTP-2 / safetensors | 54.4（A4000）/ 68.27（M4 Max） | 入门主力 |
| 24GB（3090/4090） | chonk.cpp | **Q8_0 + MXFP4 + MTP-2** | 专家缓存；--spec-draft-n-max 2 | 108.2 / 112.2 tok/s | 日常主力 |
| 32GB+ | chonk.cpp | Q8_0 + MXFP4 | 专家全驻留 + MTP-2 | 122（5090）/ 132（A6000） | 高质量 |
| 96GB 全驻留 | chonk.cpp | Q8_0 + MXFP4 | 100% VRAM 驻留 | 266.3 单流 | 极限速度 |
| 64GB+ Mac | oMLX / llama.cpp | Q8-trunk safetensors / Q8_0 GGUF | MTP3；adaptive-mtp 并发 | 68.27 单流 / 100.35 并发 | Mac 首选 |
| 质量验证 | Magnitude | IQ3_XXS / MXFP4 | Top-1 + Forward KL | 95.04% / 100% | 量化选型 |

**调参三条铁律**：① PLE / vision 表流式读盘或放内存，别占专家显存；② MTP 深度先用 3（Apple）或 2（NVIDIA），专家一溢出到 CPU 就降深度；③ 引擎分工：**chonk.cpp 负责专家缓存 + PCIe 预取提速，oMLX 负责 Apple 单流，llama.cpp adaptive-mtp 负责 Mac 并发。**

## 4. Engram / PLE 表可换档（mix & match）

Mistral 5 Nano 的 PLE / Engram 表与 vision projector 可独立放置：chonk.cpp 把专家留在 GPU、表放系统内存；sh0wie GGUF 用原生 MXFP4 专家把活动权重从 9.61 GB 压到 5.53 GB（−42.5%），PLE 表从 SSD 流式读取、内存只留 128 MB 缓存。换表能拿「精度换显存/内存」；不需要识图可用 `--no-mmproj`（省 ~3.34 GB）。

## 5. 其他格式

- **Magnitude GGUF**：三档 MXFP4 / IQ3_XXS / IQ2_XXS，内置 MTP drafter + Pixtral vision，官方逐档保真度表（见第 2 节）。
- **oMLX / MLX**：Apple Silicon 的 safetensors 路线，Q8-trunk BF16 混合，单流比 llama.cpp GGUF 快 ~19%；mtp4 反而掉速，mtp3 是甜点。
- **chonk.cpp**：V3sr 的 patched llama.cpp（专家缓存 + PCIe 预取 + MTP-2），不是上游；六卡梯队带 SHA256 回执，质量 PPL +0.17%。

## 6. 24GB 还能跑的其他量化来源

除上面的 chonk.cpp 路线，2026-12-19 又查到这些量化来源，按可靠度排序：

| 来源 | 档位 | 体积 | 可行性 | 备注 |
| --- | --- | --- | --- | --- |
| [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) | Q8_0 trunk + MXFP4 MTP | 51.39 GiB | Mac 128GB 统一内存可跑 | 重打包（⚠ 衍生），带 MTP 头；adaptive-mtp patch |
| [schlambos NInfer-All 3090](https://github.com/schlambos/ninfer-nemochonk-3090) | MXFP4 + 混合 6/8-bit dense | 24GB+32GB DDR4 | 3090 24GB 可跑 | 一手 fork，无投机解码 76.87 tok/s，PPL 4.99853，NVMe 流式 |
| [boomskats gufochonk](https://github.com/boomskats/gufochonk) | MXFP4 experts + Q8_0 dense + MTP-3 | ~53.4GB | Strix Halo 128GB 统一内存 | Gufo ROCm 10.2，41.4 tok/s @30.6k，retrieval 49.1 |
| [sojufx NVFP4 DGX Spark](https://github.com/sojufx/Mistral5-NemoChonk-Nano-NVFP4-DGX-Spark) | NVFP4 experts + mixed trunk + MTP1 | ~59GiB | DGX Spark GB10 128GB | 60.7 tok/s 单用户，重打包（⚠ 衍生），KL 0.0659 |
| [synthetic0x Heretic GGUF](https://huggingface.co/synthetic0x/NemoChonk-Nano-95B-A7B-Heretic-GGUF) | IQ1_S–MXFP4_MOE 多档 | 22.3–59.9GB | 96GB 全驻留 | 去审查权重（⚠ 衍生）；PRO 6000 上 109–192 tok/s，逐档 KLD |
| [Magnitude GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) | IQ2_XXS / IQ3_XXS / MXFP4 | 29.7–58.5 GB | IQ2_XXS 可在 32GB 跑 | 官方保真度表；无损参考是 MXFP4 非 BF16 |
| [chonk.cpp Q8_0-MXFP4](https://github.com/V3sr/chonk.cpp) | Q8_0 + MXFP4 | ~21.9 GiB 驻留（3090） | 24GB 主力 | patched 引擎，SHA256 回执；专家缓存是关键 |
| [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) | BF16 / MXFP4 原权重 | — | 服务端参考 | AA 指数 35.7；非本地吞吐 |

结论：
- 想“能跑且最快”：**chonk.cpp Q8_0 + MXFP4 + MTP-2**（24GB 消费卡 108+ tok/s）。
- 想“Mac 单流快”：**oMLX safetensors**（68.27）或 llama.cpp draft-mtp + adaptive patch。
- 想“量化质量有据”：**Magnitude IQ3_XXS**（41 GB / Top-1 95.04%）。
- 注意 License：Mistral 5 Ecosystem Open-Weight License，**非 Apache**，年营收 >$1B 需单独授权。

## 7. 启动示例（llama.cpp）

NemoChonk 支持进入 llama.cpp 主线自 [#35025](https://github.com/ggml-org/llama.cpp/pull/35025) 起，请编译支持原生 MXFP4 + draft-mtp 的 master。

```bash
# 思考模式（写代码 / Agent 推荐）
./llama.cpp/build/bin/llama-server \
  -hf sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF:Q8_0 \
  -ngl 999 -fa on --jinja -c 32768 \
  --load-mode mmap --lazy-mode on \
  --spec-type draft-mtp --spec-draft-n-max 3 \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0
```

```bash
# 非思考模式
./llama.cpp/build/bin/llama-server \
  -hf sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF:Q8_0 \
  -ngl 999 -fa on --jinja -c 32768 \
  --load-mode mmap --lazy-mode on \
  --reasoning off \
  --temp 0.7 --top-p 0.8 --top-k 20 --min-p 0.0
```

一键脚本：[`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1)，参数可用环境变量覆盖。实测请按 [`benchmarks/README.md`](assets/benchmarks-README.md) 的表格追加一行。

坑位提醒：
- 关思考要用顶层 `reasoning_effort` 或启动参数 `--reasoning off`，不要放进 `chat_template_kwargs`，会 500。
- 专家溢出到内存时把 `--spec-draft-n-max` 从 3 降到 1；Apple 并发用 adaptive-mtp.patch 自动降深度。
- PLE / vision 表可流式读盘；不需要识图可加 `--no-mmproj` 省 ~3.34 GB。
- chonk.cpp 是 patched 引擎，不是上游；六卡数据带 SHA256 回执，复现请按其 README。

## 8. 常见问题 / FAQ

**Q：Q8_0 和 MXFP4 experts 怎么配？**
A：chonk.cpp 的做法是 trunk 用 Q8_0、专家用 MXFP4、MTP  drafter 用 Q3Kout-Q2Kexp——24GB 卡约 21.9 GiB 驻留，108+ tok/s。

**Q：为什么 chonk.cpp 比 stock llama.cpp 快 2.45×？**
A：专家缓存（命中即不重算）+ PCIe 预取（提前搬专家权重）+ MTP-2 投机解码，同权重同机受控对比，SHA256 回执；not 换量化。

**Q：Apple 上 oMLX 和 llama.cpp 选哪个？**
A：单流选 oMLX safetensors（68.27 vs llama.cpp GGUF 57.49）；并发选 llama.cpp + adaptive-mtp.patch（8 lane 100.35 聚合）。

**Q：MTP 深度选多少？**
A：Apple mtp3 是甜点（+40%）；NVIDIA MTP-2；并发时自动降深度，专家溢出到 CPU 就降到 1。

**Q：Magnitude 的 MXFP4 “无损”是相对什么？**
A：相对**原生 MXFP4**（不是 BF16），语料是 24,325 assistant-token 位置；与 Unsloth 的 BF16 面板不同尺子，不可横比。

**Q：能用商业用途吗？**
A：Mistral 5 Ecosystem Open-Weight License，**非 Apache-2.0**；年营收 >$1B 需单独授权。商用前请核对官方许可。

## 9. 更新记录 / Changelog

- 2026-12-19：初版。仓由 `qwen4-35b-a3b-5090-laptop-24gb` 改名重建，13 条实测 / 8 引擎：chonk.cpp 六卡梯队 + 受控对比、sh0wie Apple M4 Max 多配置、Magnitude 三档保真度、官方 AA 基准。
- 2026-12-19：结构与姊妹仓 `qwen4-35b-a3b-benchmarks` 对齐——10 节 README、8 张 author 图（明暗）、4 个社区档案、启动脚本、实测模板、双语交接/项目总结；全景/硬件速查/速度/对决器齐全。
- 2026-12-19：扩充数据源——新增 7 条实测（14–20，Unsloth Desktop 5090 172 / Pondhouse Strix Halo+RTX 4080 / ox-ox M3 Max / sh0wie Q4 MLX 81.44 / NInfer-All 3090 69.7），矩阵 13→20 条、引擎 8→10；全景图加入 Unsloth UD 六档保真度（多机构量化，共 9 个量化点 + 2 个对比基准点）；首页全景图置顶、hero 后置，结构说明精简。
- 2026-12-19：全景图再加 Qwen4 UD 21 档量化曲线（同侪位置用 Mistral AA 表 56.7，与 Nano 92.7 同尺子）+ AtomicChat 短提示检查菱形（⚠ 非保真度）；新增 AtomicChat 社区档案。

## 10. 数据来源
- 姊妹基准仓：[qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [muse-glimmer-1.5-30b-benchmarks](https://github.com/lifeidle/muse-glimmer-1.5-30b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- 项目文档：[项目总结](assets/PROJECT_SUMMARY.md) · [AI 交接文档](assets/HANDOFF.md)
- [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)（AA 智能指数、规格、License）
- [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp)（六卡梯队 + 3090 受控对比，SHA256 回执）
- [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF)（Apple M4 Max 多 MTP 配置 + oMLX 参考）
- [Magnitude 官方 GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF)（三档 Top-1 / Forward KL 保真度表）
- 社区档案逐项照录与 caveat：`assets/community/chonk.cpp/` · `assets/community/sh0wie-apple/` · `assets/community/magnitude-gguf/` · `assets/community/mistral-official/` · `assets/community/github-2026-12-20/` · `assets/community/github-2026-12-20b/`

- 2026-12-19：**采集 GitHub/HF 用户实测**——新增 10 条一手仓库实测（20–29：boomskats gufochonk / synthetic0x Heretic / mw00 project-maya / Xylolabs GSQ-RCO / totally-tim chonkengine 双 Spark / dedene Spark / sojufx NVFP4 / Does It Run Local / schlambos NInfer 3090 / WaveCut NInfer PRO 6000），矩阵 19→29 条、引擎 7→11、量化族 7→14；单流与并发分列，衍生权重（Heretic / sojufx）标 ⚠️。

- 2026-12-20：新增 9 条社区一手实测（30–38）——RTX PRO 6000 96GB vLLM Wave J（low 343.7）、5090M 24GB Basalt v3（chat 170.2 / structured 263.9）、2×V100 32GB nemochonk-volta（MTP 124）、RX 9070 XT strata-nano（44.2/50.3）、AC922 6×V100 Maya（MTP 126.9）、PRO 6000 与 DGX Spark 的 Basalt 校准 EXL3 overlay（⚠ 衍生；287–305 / 81.6–81.9）、M5 Ultra Metal（149.41）、RX 7900 XTX Pyroclast（153.8）。矩阵 29→38 条；引擎 11→16；量化族 14→15。

- 2026-12-20（第五轮）：新增 5 条社区一手（39–43）——AMD Strix Halo Crucible 4.41bpw（1 流 78.2/76.5，copy 155.9，8 流聚合 194.3）、Apple M5 Max TensorFold（decode 29→67，2,245 prefill）、Apple M5 Ultra Metal 4.1（spec 均值 230.3，峰值 308.3，1M 176.5）、2×R9700 TensorFold HIP（BB decode 152.3，prefill 6,227）、DGX Spark Atlas（code 71.0 / structured 104.1，prefill 6,181）。矩阵 38→43；引擎 16→20。

> 数据核对时间：2026-12-20。引擎和量化档更新很快，引用数字请以链接原文为准。⚠️ 峰值（短提示 + 投机解码）不等于常规解码速度；聚合吞吐（多并发）不与单流混排。

- 2026-12-19：修正 AtomicChat 口径错误——短提示通过率当保真度会把 28.95GB IQ2_XXS 顶到 92.7 分（等同无损），已撤掉图中质量点；补入 Flash-Next Unsloth UD 10 档保真度曲线（72–188GB）；移除首页 hero 图。
- 2026-12-19：**数据核查**——删除无一手来源的 NInfer-All 3090 69.7（聚合站转述）、删除 chonk.cpp 六卡表无来源的「8 用户」数字（GitHub README 六卡表只有 4 列）、删除全景图编造的 Flash-Next「66GB 基准点」；记录 19 来源改 sh0wie HF 原始页。所有量化点已程序化比对官方源；index 已复算一致。矩阵 20→19 条、引擎 10→7。
- 2026-12-20：首页精简——撤下与首图口径重叠的「选型全景」静态图（Nano 专属 Magnitude + Unsloth UD 曲线，图像文件保留），首图「量化后能跑多少分」成为唯一跨模型对比图；原图旁的「为什么选 Nano」论证并入首图下方，`decision.html` 改为文字入口。与姐妹仓精简对齐。
- 2026-12-20：首页首图说明精简——通用模板说明/超长算法段/冗长「为什么选」三段压为「读图指南 + 算法一句话 + 一句为什么选」，保留结论与 decision.html 入口，风格对齐 muse 仓。
- 2026-12-20：新增交互式首图 `assets/unified/local-quant/interactive.html`（三仓共用一套、各自内嵌本仓数据）——视图①六模型量化对比，点本仓主模型圆点进视图②逐档逐机构保真度选档，可按机构/位宽/体积/保真度筛选、选档表可排序；不同机构只比相对满血保持率。首页首图区文字再精简，静态图降为离线兜底。

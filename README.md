# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) Benchmark Matrix: Quantization x Hardware x Engine

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![29 data rows](https://img.shields.io/badge/43-data%20rows-blue?style=flat-square) ![11 engines](https://img.shields.io/badge/20-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![14 quant families](https://img.shields.io/badge/15-quant%20families-green?style=flat-square)

English · [简体中文](README.zh.md)

## Three steps: pick a model -> choose engine & quant -> read the runs

### 1. Pick a model: estimated score after quantization (shared first image)

> X = GGUF size (log), Y = **estimated score after quantization** = full score x tier fidelity. Filled = quant tier, hollow = full-precision baseline, dashed = 24GB single-GPU ceiling. **Start here**: see what fits your card and how much score survives quantization.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark-en.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light-en.png">
  <img src="assets/unified/local-quant/unified-quant-light-en.png" alt="Estimated score after quantization: GGUF size x full score x fidelity">
</picture>

> One-line method: full score = geometric mean of 6 AA v5.0.2 sub-scores normalized per-item (best=100); fidelity = Unsloth official per-tier Top-1 (vs each lossless/BF16); estimate = product / 100. Directional, not measured. Sources in [data.json](assets/unified/local-quant/data.json). Offline per-tier duel: [decision.html](assets/decision.html).

### 2. Choose the engine & quant tier: match your VRAM

> All **43 runs** laid out by **VRAM tier x engine family**: each cell = record count + representative decode range, colour = engine family, ⚠ special methodology excluded from ranges. **This image picks the engine and quant tier**; filter by tier / engine / quant -> [interactive hardware guide](assets/hardware-guide.html).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map-en.png">
  <img src="assets/decision/hardware-map-en.png" alt="Hardware lookup map: VRAM tier x engine family x speed range">
</picture>

### 3. Read each run (three-layer taxonomy)

> Each run carries three tags: **L1 hardware/VRAM** (what fits, bandwidth) x **L2 quantization** (quality loss and size) x **L3 engine/driver** (llama.cpp / vLLM / MLX + MTP / DFlash2 / KV-cache techniques). Filter by any combination -> [offline matrix](assets/matrix3d.html); all per-run configs and sources -> [BENCHMARKS](assets/BENCHMARKS.md).

**Online 4D selection -> [Quantization Selection Matrix 4D](https://models.specul.com/benchmark/matrix4d.html)** (cross-protocol estimates are direction-only).

**Keywords:** Mistral 5 Nano benchmark, NemoChonk-Nano-95B-A7B benchmark, quantization matrix, speed and quality comparison, GGUF, MXFP4, Q8_0, chonk.cpp, llama.cpp, Magnitude, oMLX, MLX, M4 Max, RTX 3090, RTX 4090, RTX 5090, RTX PRO 6000, MTP, expert cache, PCIe prefetch, 95B-A7B MoE.

> Public "quant x hardware x engine" benchmarks for Mistral 5 Nano, using the same method as sister repo `lifeidle/qwen4-35b-a3b-benchmarks` — only the subject model differs. Full per-run data: [BENCHMARKS.md](assets/BENCHMARKS.md).

### Three-layer taxonomy: reading each run

> Each run carries three tags: **L1 hardware/VRAM** (what fits, bandwidth), **L2 quantization** (quality loss and size), **L3 engine/driver** (llama.cpp / chonk.cpp / oMLX / Magnitude + MTP / expert cache / PCIe prefetch). 43 runs, 40 community/first-hand, 3 official/institutional; derivative weights (sh0wie GGUF repack) marked ⚠️ and kept separate. Filter by any combination -> [offline matrix](assets/matrix3d.html); static overview and per-run configs -> [BENCHMARKS](assets/BENCHMARKS.md).

### Hardware speed lookup

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map-en.png">
  <img src="assets/decision/hardware-map-en.png" alt="Hardware lookup map: VRAM tier x engine family x speed range">
</picture>

> The map lays all **43 runs** out by VRAM tier x engine family: each cell shows count and representative speed range, colour is engine family, ⚠ special methodology excluded. The table below uses the same tiers; for all 29 runs filter by tier / engine / quant -> [interactive hardware guide](assets/hardware-guide.html).

**Start here: pick a route by tier**

| Tier | Preferred route | Representative decode | Key limit |
| --- | --- | --- | --- |
| **<=12GB** | chonk.cpp Q8_0 + MXFP4 experts + MTP-2 | 18.3 tok/s (RTX 3060) | Most experts spill to RAM |
| **16GB** | chonk.cpp / llama.cpp Q8_0 + MTP3; oMLX safetensors | 54.4 (A4000) / 68.27 (M4 Max oMLX) | oMLX ~19% faster than GGUF single-stream |
| **24GB** | chonk.cpp Q8_0 + MXFP4 + MTP-2 | 108.2 (3090) / 112.2 (4090) tok/s | Same weights stock llama.cpp only 37.2; cache hit matters |
| **32GB+** | chonk.cpp MTP-2; experts resident | 122 (5090) / 132 (A6000 48GB) | Diminishing returns; PCIe prefetch eats bandwidth |
| **Unified memory** | oMLX / llama.cpp draft-mtp; adaptive-mtp concurrency | 68.27 single / 100.35 (8-lane aggregate) | Single-stream and aggregate never mixed; PLE streamed from disk |
| **Server / full-resident** | chonk.cpp RTX PRO 6000 96GB (100% VRAM) | **266.3** single | 55.4 GiB peak; LCB v6 89.1% / GPQA-D 82.3% |

**Full detail (grouped by tier, descending by representative speed)**

| Tier | Hardware | Engine | Quant | Decode tok/s | Quality / conditions | Source |
| --- | --- | --- | --- | ---: | --- | --- |
| 96GB | RTX PRO 6000 Max-Q (full resident) | chonk.cpp v1.2 | Q8_0 trunk + MXFP4 experts + MTP-2 | **266.3** hot code (260.8 cold) | LCB v6 89.1% (156/175), GPQA-D 82.3% (163/198) | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 48GB+ | RTX A6000 48GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 132.1 diverse 4K / 127.3 hot | SHA256 receipt | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 32GB | RTX 5090 32GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 122.0 diverse 4K / 171.4 hot | SHA256 receipt | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 24GB | RTX 4090 24GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 112.2 diverse 4K / 134.3 hot | SHA256 receipt | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 24GB | RTX 3090 24GB + 9950X3D | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 108.2 diverse 4K / 119.3 hot / 121.2 repeat | stock 37.2 -> 91.3 (2.45x); PPL +0.17% / KLD 0.00211 | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| Unified | Mac M4 Max 128GB | oMLX + MLX | Q8-trunk safetensors + MTP3 | 68.27 (peak 77.14); BF16 49.27 | ~19% faster than llama.cpp GGUF; mtp4 drops to 58.84 | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| Unified | Mac M4 Max 128GB | llama.cpp + adaptive-mtp.patch | Q8_0 + MXFP4 + MTP | 8-lane 100.35 pure decode; 4-lane 63.16 | adaptive MTP depth avoids expert fan-out saturation | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| Unified | Mac M4 Max 128GB | llama.cpp #35025 | Q8_0 + MXFP4; mtp0/1/3 | 41.09 / 46.39 / 57.49; agentic 69.76 | mtp3 +40% over mtp0; active weights -42.5% | [sh0wie](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) |
| 16GB | RTX A4000 16GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 54.4 diverse 4K / 64.3 hot / 67.1 repeat | SHA256 receipt | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| 12GB | RTX 3060 12GB | chonk.cpp v1.2 | Q8_0 + MXFP4 + MTP-2 | 18.3 diverse 4K / 19.2 hot / 21.0 repeat | Most experts spill to RAM | [chonk.cpp](https://github.com/V3sr/chonk.cpp) |
| Multi / quality | Magnitude 3 tiers (cross-device) | Magnitude | MXFP4 / IQ3_XXS / IQ2_XXS | -- (quality table) | MXFP4 lossless; IQ3_XXS Top-1 95.04%; IQ2_XXS 91.10% | [Magnitude official](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) |
| Official | H100 / H200 | Mistral vLLM fork | BF16 (MXFP4 precision) | -- (quality) | AA index 35.7; AutomationBench 70.2; Terminal-Bench 32.8 | [Mistral official](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) |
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

> Ranges in the map are representative, not one benchmark; sh0wie aggregates and official quality scores are marked ⚠ and excluded. Sources differ in prompt / KV precision / concurrency / context; strict comparison in [BENCHMARKS](assets/BENCHMARKS.md).

> Community data: chonk.cpp (V3sr) six-GPU ladder with SHA256 receipts, sh0wie Apple matrix, Magnitude official fidelity table. **Open an Issue / PR to share your run** — credit and raw data will be included.

## TL;DR

- **24GB -> chonk.cpp Q8_0 + MXFP4 + MTP-2**: RTX 3090 108.2 / 4090 112.2 tok/s, same weights stock llama.cpp only 37.2 — **expert cache + PCIe prefetch = 2.45x**.
- **Engine gap up to 2.5x**: same 3090 stock llama.cpp 37.2 -> chonk.cpp v1.1 91.3 tok/s ([controlled comparison](assets/community/chonk.cpp/README.md)).
- **Apple single-stream -> oMLX safetensors**: M4 Max 128GB Q8-trunk 68.27 tok/s (peak 77.14), ~19% faster than llama.cpp GGUF.
- **MTP depth 3 is the Apple sweet spot**: mtp0 41.09 -> mtp3 57.49 tok/s (+40%); use adaptive-mtp.patch for concurrency, 8-lane 100.35.
- **96GB full-resident is the speed ceiling**: RTX PRO 6000 Max-Q chonk.cpp 266.3 tok/s single, LCB v6 89.1%.
- **Official AA index 35.7 leads**: above Inkling 2 Small / Flash-Next / Qwen4-35B ([cross-model chart](assets/decision/cross-model-quality-en.svg)).
- **Multi-provider quant fidelity**: Magnitude 3 tiers (vs native MXFP4) + **Unsloth UD 6 tiers** (vs lossless, UD-Q4_K_XL 98.28% Top-1 / KLD 0.0016) — two curves / 9 quant points on the panorama.
- **Unsloth Desktop RTX 5090 172 tok/s**: UD-Q4_K_XL 53.38GB, native MXFP4 experts kept.
- **Strix Halo 128GB full-resident**: ox-ox MXFP4 20.18 tok/s (MTP2 22.15), IQ2_XXS 37.03; flat 0–8K context, 6/6 enterprise tests passed ([Pondhouse Data](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark)).

**Aliases:**

| Form | Meaning |
| --- | --- |
| `NemoChonk-Nano-95B-A7B-Preview` | Official HF repo name |
| `Mistral 5 Nano Preview` | Official product name (Mistral AI x NVIDIA) |
| `NemoChonk 95B` / `Nano 95B` | Short forms |
| `95B-A7B` | Parameter notation: 95.2B total / 6.7B active |

### Key charts: author & community benchmarks

Per-tier quality cost in section 2; cross-model quality in the panorama above and [decision tool](assets/decision.html). The 8 charts below mirror the layout of sister repo `qwen4-35b-a3b-benchmarks`, with data from chonk.cpp / sh0wie / Magnitude / Mistral official first-hand sources.

**1) Concurrent requests vs per-request speed**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/concurrency.svg"><img src="assets/author/concurrency.svg" alt="Concurrency"></picture>

**2) Decode speed by scenario**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/decode-by-scenario.svg"><img src="assets/author/decode-by-scenario.svg" alt="Decode by scenario"></picture>

**3) Engine selection**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/engine-decision.svg"><img src="assets/author/engine-decision.svg" alt="Engine selection"></picture>

**4) MTP speculative decoding on/off**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/mtp-on-off.svg"><img src="assets/author/mtp-on-off.svg" alt="MTP on off"></picture>

**5) Prefill by prompt length**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/prefill-by-length.svg"><img src="assets/author/prefill-by-length.svg" alt="Prefill by length"></picture>

**6) Public benchmark comparison**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/public-benchmark-comparison.svg"><img src="assets/author/public-benchmark-comparison.svg" alt="Public benchmark comparison"></picture>

**7) Quantization accuracy vs VRAM**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/quant-accuracy-vram.svg"><img src="assets/author/quant-accuracy-vram.svg" alt="Quant accuracy vs VRAM"></picture>

**8) VRAM budget**

<picture><source media="(prefers-color-scheme: dark)" srcset="assets/author/dark/vram-budget.svg"><img src="assets/author/vram-budget.svg" alt="VRAM budget"></picture>

> Model: Mistral 5 Nano Preview (open-sourced 2026-12-17, Mistral 5 Ecosystem Open-Weight License)
> Architecture: 95.2B total / 6.7B active MoE (40 layers: 32 Gated DeltaProduct linear + 8 Sparse MQA, 512 routed experts top-10), native 1M context, text + image
> This repo indexes public benchmarks across quant tiers, hardware and engines. Full data and sources in [BENCHMARKS.md](assets/BENCHMARKS.md).

## 1. First: 24GB selection

chonk.cpp's practical conclusion: **on a 24GB consumer card start with `Q8_0 trunk + MXFP4 experts + MTP-2`** — same weights, stock llama.cpp only 37.2 tok/s, chonk.cpp hits 108.2 (3090) via expert cache + PCIe prefetch.

| Use case | Recommended quant | Resident weights | Measured decode | Accuracy |
| --- | --- | ---: | ---: | --- |
| 24GB default | **Q8_0 trunk + MXFP4 experts** | ~21.9 GB (3090) | 108.2 tok/s (MTP-2) | KLD 0.00211 vs stock; top-1 98.1% |
| Apple single-stream | oMLX Q8-trunk safetensors | 54–59 GiB (M4 Max 128GB) | 68.27 tok/s (peak 77.14) | greedy 16 probes BF16 11/16 |
| Unified concurrency | llama.cpp Q8_0 + adaptive-mtp | 56.4 GiB | 100.35 (8-lane agg) | adaptive MTP depth |
| 96GB full-resident | chonk.cpp Q8_0 + MXFP4 | 55.4 GiB | 266.3 tok/s | LCB v6 89.1% / GPQA-D 82.3% |
| Extreme compression | Magnitude IQ2_XXS | 29.7 GB | -- (quality) | Top-1 91.10%, KLD 0.1061 |
| Lossless | Magnitude MXFP4 | 58.5 GB | -- (quality) | Top-1 100% (reference) |

Key: the bottleneck is **expert residency**, **PCIe prefetch** and **MTP depth**, not download size. PLE/Engram table can stream from disk; MTP head is bundled in the GGUF.

### Hardware tier lookup

| VRAM / memory | Usable quant | Reference | Notes |
| --- | --- | --- | --- |
| 12GB + 64GB RAM | chonk.cpp Q8_0 + MXFP4 | 18.3 tok/s (RTX 3060) | Most experts spill to RAM |
| 16GB | chonk.cpp / oMLX Q8_0 | 54.4 (A4000) / 68.27 (M4 Max) | Apple safetensors faster |
| 24GB | **chonk.cpp Q8_0 + MXFP4 + MTP-2** | 3090 108.2 / 4090 112.2 | Main tier of this repo |
| 32GB+ | chonk.cpp MTP-2 | 5090 122 / A6000 132 | Experts all resident |
| 96GB full-resident | chonk.cpp Q8_0 + MXFP4 | PRO 6000 266.3 | Speed ceiling |
| 64GB+ unified | oMLX / llama.cpp draft-mtp | M4 Max 68.27 single / 100.35 agg | PLE streamed |
| Quality reference | Magnitude 3 tiers | Top-1 91.10–100% | Fidelity, not speed |

## 2. Magnitude official GGUF fidelity table

Protocol: Forward KL and Top-1 agreement vs **native MXFP4** (not BF16), 24,325 assistant-token positions across 34 held-out prompts (40 turns), MTP drafter + Pixtral vision.

| Quant | Disk size | Forward KL (lower better) | Top-1 (higher better) | EAR |
| --- | ---: | ---: | ---: | ---: |
| MXFP4 (lossless ref) | 58.5 GB | 0 | 100% | 100% |
| IQ3_XXS | 41.0 GB | 0.0318 | 95.04% | 95.51% |
| IQ2_XXS | 29.7 GB | 0.1061 | 91.10% | 91.76% |

Conclusion: **IQ3_XXS is the compression sweet spot** — 41 GB (30% less than MXFP4) still 95% Top-1; IQ2_XXS saves 11 GB more but KLD triples. Reference is native MXFP4 and corpus is assistant-token positions — **different ruler from Unsloth BF16 / 300Q panels, not comparable**.

### More quant charts

Per-tier fidelity in [Magnitude official](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF); verbatim table in [`assets/community/magnitude-gguf/README.md`](assets/community/magnitude-gguf/README.md).

## 3. Speed: MTP and expert cache

**MTP speculative decoding** (sh0wie, Apple M4 Max 128GB, Q8_0 + MXFP4, 1-lane decode tok/s):

| Setting | decode tok/s | Notes |
| --- | ---: | --- |
| mtp0 (off) | 41.09 | baseline |
| mtp1 | 46.39 | +12.9% |
| mtp3 | **57.49** | +40%; agentic code peak 69.76 |

Acceptance drops with depth but stays net positive; for concurrency use `adaptive-mtp.patch` (22 lines) to auto-lower depth: 4-lane 63.16, 8-lane 100.35 pure decode.

**Expert cache + PCIe prefetch** (chonk.cpp, RTX 3090, same weights controlled, median of 3):

| Scenario | stock llama.cpp | chonk v1.1 | Gain |
| --- | ---: | ---: | ---: |
| 4K decode | 37.2 | 91.3 | 2.45x |
| 16K decode | 34.8 | 79.4 | 2.28x |
| 4K prefill | 764 | 1,532.8 | 3.61x |
| 16K prefill | 864.9 | 1,638.5 | 4.18x |

Quality cost only PPL +0.17% / KLD 0.00211 / top-1 98.1% ([SHA256 receipt](assets/community/chonk.cpp/README.md)). MTP head bundled in GGUF; PLE/vision table can stream from disk.

### Find a route by your hardware (first-hand runs)

> Each row is one same-box same-config route. Numbers are not cross-row comparable, but you can match your hardware and reproduce; full conditions in [BENCHMARKS section 1](assets/BENCHMARKS.md).

| Your hardware | Engine | Quant / precision | Key params & method | Result | Best for |
| --- | --- | --- | --- | --- | --- |
| 12GB + 64GB RAM | chonk.cpp | Q8_0 + MXFP4 + MTP-2 | expert cache + PCIe prefetch | 18.3 tok/s (3060) | floor check |
| 16GB | chonk.cpp / oMLX | Q8_0 + MXFP4 | MTP-2 / safetensors | 54.4 (A4000) / 68.27 (M4 Max) | entry |
| 24GB (3090/4090) | chonk.cpp | **Q8_0 + MXFP4 + MTP-2** | expert cache; --spec-draft-n-max 2 | 108.2 / 112.2 tok/s | daily driver |
| 32GB+ | chonk.cpp | Q8_0 + MXFP4 | experts resident + MTP-2 | 122 (5090) / 132 (A6000) | high quality |
| 96GB full-resident | chonk.cpp | Q8_0 + MXFP4 | 100% VRAM | 266.3 single | max speed |
| 64GB+ Mac | oMLX / llama.cpp | Q8-trunk / Q8_0 GGUF | MTP3; adaptive-mtp | 68.27 single / 100.35 agg | Mac first |
| Quality check | Magnitude | IQ3_XXS / MXFP4 | Top-1 + Forward KL | 95.04% / 100% | quant selection |

**Tuning rules**: 1) stream PLE/vision table to disk or RAM, don't occupy expert VRAM; 2) MTP depth 3 (Apple) or 2 (NVIDIA), lower when experts spill; 3) engine roles: **chonk.cpp for expert cache + prefetch, oMLX for Apple single-stream, llama.cpp adaptive-mtp for Mac concurrency.**

## 4. Engram / PLE table swap

Mistral 5 Nano's PLE/Engram table and vision projector can be placed separately: chonk.cpp keeps experts on GPU and the table in host RAM; sh0wie GGUF uses native MXFP4 experts to cut active weights from 9.61 GB to 5.53 GB (-42.5%), with the PLE table streamed from SSD and only 128 MB cached in RAM. Swapping trades precision for memory; add `--no-mmproj` if you don't need vision (~3.34 GB saved).

## 5. Other formats

- **Magnitude GGUF**: three tiers MXFP4 / IQ3_XXS / IQ2_XXS, built-in MTP drafter + Pixtral vision, official fidelity table (section 2).
- **oMLX / MLX**: Apple Silicon safetensors route, Q8-trunk mixed BF16, ~19% faster than llama.cpp GGUF single-stream; mtp4 regresses, mtp3 is sweet spot.
- **chonk.cpp**: V3sr patched llama.cpp (expert cache + PCIe prefetch + MTP-2), not upstream; six-GPU ladder with SHA256 receipts, PPL +0.17%.

## 6. Other quant sources for 24GB

Besides chonk.cpp, these quant sources as of 2026-12-19, by reliability:

| Source | Tier | Size | Feasibility | Notes |
| --- | --- | --- | --- | --- |
| [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) | Q8_0 trunk + MXFP4 MTP | 51.39 GiB | Mac 128GB unified | repack (⚠ derivative), MTP head, adaptive-mtp patch |
| [schlambos NInfer-All 3090](https://github.com/schlambos/ninfer-nemochonk-3090) | MXFP4 + mixed 6/8-bit dense | 24GB+32GB DDR4 | runs on 3090 24GB | first-hand fork, no speculative decoding, 76.87 tok/s, PPL 4.99853, NVMe streaming |
| [boomskats gufochonk](https://github.com/boomskats/gufochonk) | MXFP4 experts + Q8_0 dense + MTP-3 | ~53.4GB | Strix Halo 128GB unified | Gufo ROCm 10.2, 41.4 tok/s @30.6k, retrieval 49.1 |
| [sojufx NVFP4 DGX Spark](https://github.com/sojufx/Mistral5-NemoChonk-Nano-NVFP4-DGX-Spark) | NVFP4 experts + mixed trunk + MTP1 | ~59GiB | DGX Spark GB10 128GB | 60.7 tok/s 1 user, repack (⚠ derivative), KL 0.0659 |
| [synthetic0x Heretic GGUF](https://huggingface.co/synthetic0x/NemoChonk-Nano-95B-A7B-Heretic-GGUF) | IQ1_S to MXFP4_MOE tiers | 22.3-59.9GB | 96GB fully resident | abliterated (⚠ derivative); 109-192 tok/s on PRO 6000, per-tier KLD |
| [Magnitude GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) | IQ2_XXS / IQ3_XXS / MXFP4 | 29.7–58.5 GB | IQ2_XXS on 32GB | fidelity table; lossless ref is MXFP4 not BF16 |
| [chonk.cpp Q8_0-MXFP4](https://github.com/V3sr/chonk.cpp) | Q8_0 + MXFP4 | ~21.9 GiB resident (3090) | 24GB main | patched engine, SHA256 receipt, cache is key |
| [Mistral model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) | BF16 / MXFP4 weights | -- | server reference | AA index 35.7; not local tok/s |

Conclusion: fastest = chonk.cpp Q8_0 + MXFP4 + MTP-2 (108+ tok/s on 24GB); Mac single = oMLX safetensors (68.27); quant quality = Magnitude IQ3_XXS (41 GB / Top-1 95.04%). License: Mistral 5 Ecosystem Open-Weight License, **NOT Apache**, separate grant above $1B annual revenue.

## 7. Launch example (llama.cpp)

NemoChonk support entered llama.cpp main in [#35025](https://github.com/ggml-org/llama.cpp/pull/35025); build a master with native MXFP4 + draft-mtp.

```bash
# thinking mode (coding / agent recommended)
./llama.cpp/build/bin/llama-server \
  -hf sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF:Q8_0 \
  -ngl 999 -fa on --jinja -c 32768 \
  --load-mode mmap --lazy-mode on \
  --spec-type draft-mtp --spec-draft-n-max 3 \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0
```

```bash
# non-thinking mode
./llama.cpp/build/bin/llama-server \
  -hf sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF:Q8_0 \
  -ngl 999 -fa on --jinja -c 32768 \
  --load-mode mmap --lazy-mode on \
  --reasoning off \
  --temp 0.7 --top-p 0.8 --top-k 20 --min-p 0.0
```

One-click scripts: [`run-24gb.sh`](assets/run-24gb.sh) / [`run-24gb.ps1`](assets/run-24gb.ps1), env vars override. Log new runs in [`benchmarks/README.md`](assets/benchmarks-README.md).

Pitfalls: disable thinking via top-level `reasoning_effort` / `--reasoning off`, not `chat_template_kwargs` (HTTP 500). Lower `--spec-draft-n-max` when experts spill. PLE/vision table can stream; add `--no-mmproj` to save ~3.34 GB. chonk.cpp is patched, not upstream — check its README to reproduce.

## 8. FAQ

**Q: How to pair Q8_0 and MXFP4 experts?** A: chonk.cpp uses Q8_0 trunk + MXFP4 experts + Q3Kout-Q2Kexp drafter — ~21.9 GiB resident on 24GB, 108+ tok/s.

**Q: Why chonk.cpp 2.45x faster than stock llama.cpp?** A: expert cache (hit = no recompute) + PCIe prefetch + MTP-2, same weights same-box controlled, SHA256 receipts — not a quant change.

**Q: oMLX or llama.cpp on Apple?** A: single-stream oMLX safetensors (68.27 vs GGUF 57.49); concurrency llama.cpp + adaptive-mtp.patch (8-lane 100.35 aggregate).

**Q: Which MTP depth?** A: Apple mtp3 sweet spot (+40%); NVIDIA MTP-2; lower for concurrency when experts spill.

**Q: What is Magnitude MXFP4 "lossless" relative to?** A: Native MXFP4 (not BF16), 24,325 assistant-token positions — different ruler from Unsloth BF16 panel, not comparable.

**Q: Commercial use?** A: Mistral 5 Ecosystem Open-Weight License, NOT Apache-2.0; separate grant above $1B annual revenue. Check the official license.

## 9. Changelog

- 2026-12-19: initial version. Repo rebuilt from `qwen4-35b-a3b-5090-laptop-24gb`, 13 runs / 8 engines: chonk.cpp six-GPU ladder + controlled comparison, sh0wie Apple M4 Max multi-config, Magnitude three-tier fidelity, official AA benchmark.
- 2026-12-19: structure aligned with sister repo `qwen4-35b-a3b-benchmarks` — 10-section README, 8 author charts (light/dark), 4 community archives, launch scripts, log template, bilingual handoff/project summary; panorama/hardware-map/speed/decision complete.
- 2026-12-19: expanded data sources — 7 new runs (14–20: Unsloth Desktop 5090 172 / Pondhouse Strix Halo + RTX 4080 / ox-ox M3 Max / sh0wie Q4 MLX 81.44 / NInfer-All 3090 69.7), matrix 13→20, engines 8→10; panorama adds Unsloth UD 6-tier fidelity (multi-provider, 9 quant points + 2 comparison refs); homepage panorama promoted above hero, structure note trimmed.
- 2026-12-19: panorama adds Qwen4 UD 21-tier quant curve (peer position on Mistral AA table 56.7, same ruler as Nano 92.7) + AtomicChat short-prompt diamonds (⚠ not fidelity); new AtomicChat community archive.

## 10. Sources

- Sister benchmark repos: [qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [muse-glimmer-1.5-30b-benchmarks](https://github.com/lifeidle/muse-glimmer-1.5-30b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- Project docs: [Project summary](assets/PROJECT_SUMMARY.en.md) · [AI handoff](assets/HANDOFF.en.md)
- [Mistral official model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) (AA index, specs, license)
- [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp) (six-GPU ladder + 3090 controlled comparison, SHA256 receipts)
- [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) (Apple M4 Max multi-MTP + oMLX reference)
- [Magnitude official GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) (three-tier Top-1 / Forward KL fidelity)
- Community archives with verbatim tables and caveats: `assets/community/chonk.cpp/` · `assets/community/sh0wie-apple/` · `assets/community/magnitude-gguf/` · `assets/community/mistral-official/` · `assets/community/github-2026-12-20/` · `assets/community/github-2026-12-20b/`

- 2026-12-19: **Collected GitHub/HF user benchmarks** - 10 new first-hand repo runs (20-29: boomskats gufochonk / synthetic0x Heretic / mw00 project-maya / Xylolabs GSQ-RCO / totally-tim chonkengine dual-Spark / dedene Spark / sojufx NVFP4 / Does It Run Local / schlambos NInfer 3090 / WaveCut NInfer PRO 6000), matrix 19->29 runs, engines 7->11, quant families 7->14; single-stream and aggregate separated, derivative weights (Heretic / sojufx) marked.

- 2026-12-20: added 9 first-hand community runs (30–38) — RTX PRO 6000 96GB vLLM Wave J (343.7 low), 5090M 24GB Basalt v3 (170.2 chat / 263.9 structured), 2×V100 32GB nemochonk-volta (124 MTP), RX 9070 XT strata-nano (44.2 / 50.3), AC922 6×V100 Maya (126.9 MTP), PRO 6000 & DGX Spark Basalt calibrated EXL3 overlays (⚠ derivative; 287–305 / 81.6–81.9), M5 Ultra Metal (149.41), RX 7900 XTX Pyroclast (153.8). Matrix 29→38 runs; engines 11→16; quant families 14→15.

- 2026-12-20 (wave 5): added 5 community first-hand runs (39–43) — AMD Strix Halo Crucible 4.41bpw (1-stream 78.2/76.5, copy 155.9, 8-stream aggregate 194.3), Apple M5 Max TensorFold (decode 29→67, 2,245 prefill), Apple M5 Ultra Metal 4.1 (spec mean 230.3, peak 308.3, 1M 176.5), 2×R9700 TensorFold HIP (BB decode 152.3, prefill 6,227), DGX Spark Atlas (code 71.0 / structured 104.1, prefill 6,181). Matrix 38→43; engines 16→20.

> Data checked 2026-12-20. Engines and quants move fast; refer to linked sources. ⚠️ Peaks (short prompt + speculative decoding) are not sustained decode; aggregate throughput (multi-concurrency) is never mixed with single-stream.

- 2026-12-19: corrected AtomicChat methodology — mapping short-prompt pass rate to fidelity wrongly put the 28.95GB IQ2_XXS at 92.7 (equal to lossless); retracted its chart points; added Flash-Next Unsloth UD 10-tier fidelity curve (72–188GB); removed homepage hero image.
- 2026-12-19: **data audit** - removed the unsourced NInfer-All 3090 69.7 (aggregator relay), removed the unsourced "8 users" figure from the chonk.cpp six-card table (the GitHub README six-card table has only 4 columns), removed the fabricated Flash-Next "66GB baseline point" from the panorama; logged 19 sources and switched to sh0wie HF 原始页。所有量化点已程序化比对官方源；index 已复算一致。矩阵 20→19 条、引擎 10→7。
- 2026-12-20: Streamlined homepage - removed the selection panorama image (Nano-specific Magnitude + Unsloth UD curves, file kept) that overlapped with the unified first chart; the "estimated score after quantization" chart is now the sole cross-model comparison. The "Why Nano" rationale moved under the first chart, with `decision.html` kept as a text link.
- 2026-12-20: Streamlined first-chart prose - compressed the generic template blurb, long method paragraph, and verbose "why pick" into a read-guide + one-line method + one-line rationale; rationale and decision.html entry kept, aligned with the muse repo.
- 2026-12-20: Added interactive first chart `assets/unified/local-quant/interactive.html` (one shared engine, per-repo embedded data) - view 1 six-model comparison, click this repo's model to reach view 2 per-tier per-provider fidelity with provider/bit/size/fidelity filters and a sortable pick table; cross-provider compares relative-to-full retention only. Homepage first-chart prose trimmed again; static image kept as offline fallback.

# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) Benchmark Matrix: Quantization x Hardware x Engine

![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue?style=flat-square) ![Stars](https://img.shields.io/github/stars/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![Last commit](https://img.shields.io/github/last-commit/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks?style=flat-square) ![156 data rows](https://img.shields.io/badge/133-data%20rows-blue?style=flat-square) ![78 engines](https://img.shields.io/badge/65-engines-purple?style=flat-square) ![9 charts](https://img.shields.io/badge/9-charts-orange?style=flat-square) ![15 quant families](https://img.shields.io/badge/15-quant%20families-green?style=flat-square)

English · [简体中文](README.zh.md)

## Three images: pick a model -> choose engine & quant -> read the runs

### 1. Pick a model: estimated score after quantization (shared first image)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/local-quant/unified-quant-dark-en.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/local-quant/unified-quant-light-en.png">
  <img src="assets/unified/local-quant/unified-quant-light-en.png" alt="Estimated score after quantization: GGUF size x full score x fidelity">
</picture>

### 2. Choose the engine & quant tier: match your VRAM

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/hardware-map-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/hardware-map-en.png">
  <img src="assets/decision/hardware-map-en.png" alt="Hardware lookup map: VRAM tier x engine family x speed range">
</picture>

### 3. Read the speed: device x quant model x engine

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/speed-by-hardware-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/decision/speed-by-hardware-en.png">
  <img src="assets/decision/speed-by-hardware-en.png" alt="All single-stream decode speed: device x quant model x engine (152 runs)">
</picture>
### 4. Quantization quality at comparable size: measured fidelity (KLD ↓ / Top-1 ↑)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/unified/quality/quality-compare-en-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/unified/quality/quality-compare-en.png">
  <img src="assets/unified/quality/quality-compare-en.png" alt="Quantization quality at comparable size: Mean KLD, Top-1 and PPL drift">
</picture>

> Same-protocol groups are directly comparable; ⚠ cross-protocol groups are directional only. Per-row values and sources: [quality/data.json](assets/unified/quality/data.json).



> 156 runs (153 community/author first-hand, 3 official/institutional); each carries three tags L1 hardware/VRAM x L2 quantization x L3 engine; ⚠ = derivative weights / custom repack, aggregate never mixed with single-stream; image 1 is a directional estimate, method in [data.json](assets/unified/local-quant/data.json). Interactive: [quant selector](assets/unified/local-quant/interactive.html) · [hardware guide](assets/hardware-guide.html) · [offline matrix](assets/matrix3d.html) · [online 4D matrix](https://models.specul.com/benchmark/matrix4d.html) · per-run data: [BENCHMARKS](assets/BENCHMARKS.md)

**Keywords:** Mistral 5 Nano benchmark, NemoChonk-Nano-95B-A7B benchmark, quantization matrix, speed and quality comparison, GGUF, MXFP4, Q8_0, chonk.cpp, llama.cpp, Magnitude, oMLX, MLX, M4 Max, RTX 3090, RTX 4090, RTX 5090, RTX PRO 6000, MTP, expert cache, PCIe prefetch, 95B-A7B MoE.

> Public "quant x hardware x engine" benchmarks for Mistral 5 Nano, using the same method as sister repo `lifeidle/qwen4-35b-a3b-benchmarks` — only the subject model differs. Full per-run data: [BENCHMARKS.md](assets/BENCHMARKS.md).

**Start here: pick a route by tier**

| Tier | Preferred route | Representative decode | Key limit |
| --- | --- | --- | --- |
| **<=12GB** | chonk.cpp Q8_0 + MXFP4 experts + MTP-2 | 18.3 tok/s (RTX 3060) | Most experts spill to RAM |
| **16GB** | chonk.cpp / llama.cpp Q8_0 + MTP3; oMLX safetensors | 54.4 (A4000) / 68.27 (M4 Max oMLX) | oMLX ~19% faster than GGUF single-stream |
| **24GB** | chonk.cpp Q8_0 + MXFP4 + MTP-2 | 108.2 (3090) / 112.2 (4090) tok/s | Same weights stock llama.cpp only 37.2; cache hit matters |
| **32GB+** | chonk.cpp MTP-2; experts resident | 122 (5090) / 132 (A6000 48GB) | Diminishing returns; PCIe prefetch eats bandwidth |
| **Unified memory** | oMLX / llama.cpp draft-mtp; adaptive-mtp concurrency | 68.27 single / 100.35 (8-lane aggregate) | Single-stream and aggregate never mixed; PLE streamed from disk |
| **Server / full-resident** | chonk.cpp RTX PRO 6000 96GB (100% VRAM) | **266.3** single | 55.4 GiB peak; LCB v6 89.1% / GPQA-D 82.3% |

**Full detail (all 156 runs · one table grouped by tier · descending representative speed within tier)**

> Tier order: 12GB → 16GB → 24GB → 32GB → 48GB+ → 96GB → Unified → Multi-GPU; ⚠ = derivative weights / custom repack; aggregate noted but never counted as single-stream; the #id in the source column maps to the full config (context / prefill / memory) in [BENCHMARKS](assets/BENCHMARKS.md).

| <sub>Tier</sub> | <sub>Hardware</sub> | <sub>Engine</sub> | <sub>Quant</sub> | <sub>Decode tok/s</sub> | <sub>Quality / conditions</sub> | <sub>Source</sub> |
|---|---|---|---|---|---|---|
| <sub>12GB</sub> | <sub>NVIDIA RTX 4050 Laptop 6GB +​ 64GB DDR4（​ncx 0.1.85）</sub> | <sub>Strata（​ncx 0.1.85，​6GB 全驻留路线）</sub> | <sub>Strata Compact /​ Our Speed…</sub> | <sub>4K 27.79 /​ 32K 27.68 /​ 128K 29.47 /​ 512K 26.24 /​ 1M@32K 25.78</sub> | <sub>vs 原始 safetensors（​public 8 blocks 4,132 tok）​：​Our Quality KLD 0.0297 ·​ Top-​1…</sub> | <sub><a href="https://github.com/grigoriitropin/Strata-nemochonk-6gb">#98 grigoriitropin G</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 5070 12GB（​Blackwell sm_​120a…</sub> | <sub>nemochonk-​5070（​自研 Rust/​CUDA）</sub> | <sub>Siphon-​5090 MXFP4 +​ 无损 MTP/​PLD 树 +​ 3…</sub> | <sub>V3 decode 84.5（​7.5G RAM 62.2；​动态 Top-​K 95.5 coding /​ 130.8 JSON）​…</sub> | <sub>2/​2 SAFE 门控；​87,244-​tok needle 命中；​bit-​exact，​compute-​sanitizer 0 错误</sub> | <sub><a href="https://github.com/IlyaasK/nemochonk-5070">#59 IlyaasK GitHub 一</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 4070 12GB +​ 64GB DDR5 RAM（​megachonk）</sub> | <sub>megachonk（​chonk.cpp v2.1.0 部分锁页分支）</sub> | <sub>MXFP4_​MOE 4-​bit（​49.7 GiB）​+​ q8_​0 KV</sub> | <sub>写作短提示 49–​52；​122K 提示加载 43</sub> | <sub>i5-​12600K +​ 64 GB DDR5-​5200；​部分锁页避免 64 GB 内存占满；​CPU/​PCIe 混合 39.2–​46.2</sub> | <sub><a href="https://github.com/carteakey/megachonk">#68 carteakey GitHub</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 4070 SUPER 12GB（​+​64GB DDR5）</sub> | <sub>nemochonk-​engine（​自研 C+​+​/​CUDA，​12-​turn chat）</sub> | <sub>官方 GGUF MXFP4_​MOE（​MXFP4 专家 +​ BF16 dense）</sub> | <sub>12 轮 chat 67–​86（​均 77）​；​2/​4 并发聚合 86–​96 /​ 96–​108；​16K 后 53；​29K +​ spec 73.5</sub> | <sub>同 GGUF llama.cpp 20.5 tok/​s 对照；​预填约 5–​7×；​VRAM 11.7 GB</sub> | <sub><a href="https://github.com/dseif0x/nemochonk-engine">#46 dseif0x GitHub 一</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3060 12GB（​bumblebee Mistral 5 Nano）</sub> | <sub>llama.cpp (bumblebee home server)</sub> | <sub>GGUF 4-​bit</sub> | <sub>37 tok/​s（​37–​41，​CPU too hot）</sub> | <sub>—</sub> | <sub><a href="https://github.com/Cardan64/bumblebee-llm-metingen">#156 Cardan64/​bumbleb</a></sub> |
| <sub>12GB</sub> | <sub>NVIDIA RTX 3080 Ti 12GB（​sm_​86，​Win10，​i9-​10980XE…</sub> | <sub>Basalt 0.7.3（​无 drafter，​64K ctx）</sub> | <sub>Heretic IQ3_​XXS（​38.8GB → .basalt）</sub> | <sub>31.6（​decode-​threads 12/​14；​默认 12.2；​-​-​spec 4 MTP 27.9 反慢）</sub> | <sub>⚠ ⚠ Heretic 衍生权重；​专家命中 78.8%；​auto(17 线程)​ 26.8</sub> | <sub><a href="https://github.com/AquilaNauta/basalt-ampere-nemochonk">#101 AquilaNauta GitH</a></sub> |
| <sub>12GB</sub> | <sub>RTX 3060 12GB +​ 64GB RAM</sub> | <sub>chonk.cpp v1.2（​专家缓存+​PCIe预取+​MTP-​2）</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>18.3 多样4K /​ 19.2 热代码 /​ 21.0 重复4K</sub> | <sub>SHA256 回执；​12GB 卡 8K 上下文</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#1 chonk.cpp</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA Tesla P100 16GB（​sm_​60，​PCIe Gen3 x16）</sub> | <sub>Strata 自定义 sm_​60 构建（​MSVC +​ CUDA 12.8）</sub> | <sub>MXFP4 +​ 手写 sm_​60 trunk…</sub> | <sub>64 tok 暖 72.66 /​ 256 tok 66.37 /​ 512 tok 65.79；​冷 42.96</sub> | <sub>官方 Strata 明确不支持 sm_​60；​missed experts 走 AVX2 CPU；​Windows 11</sub> | <sub><a href="https://github.com/apple-t3a/strata-nano-p100">#51 apple-​t3a GitHub</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB（​Ryzen 9 9900X +​ 30 GiB…</sub> | <sub>NimbleChonk（​Linux C+​+​20/​CUDA/​AVX-​512…</sub> | <sub>原生 MXFP4 专家 +​ MXFP8 GDP +​ 精确 BF16 head</sub> | <sub>202.2 tok/​s 数学/​推理（​193–​202；​代码 157.8；​Plain B=​1 无投机 161.4…</sub> | <sub>14,336 路由专家全原生 MXFP4，​零 2-​bit 降级；​VRAM 命中 67.9–​79.0%；​GPU/​CPU cos=​0.999997</sub> | <sub><a href="https://github.com/hamb1y/nimblechonk">#111 hamb1y GitHub 一手</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB +​ 32GB RAM（​ChonkStream）</sub> | <sub>ChonkStream v2（​2026-​12-​25 实测）</sub> | <sub>官方 MXFP4（​无 MTP）</sub> | <sub>120（​无 MTP，​单卡 16GB +​ 32GB RAM，​Windows 11）</sub> | <sub>引擎自比 mean KL 0.0019、​PPL 5.2263→5.2253；​Ryzen 7 9800X3D；​32 项预注册规则</sub> | <sub><a href="https://github.com/Straull/ChonkStream">#89 Straull GitHub 一</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>Radiance Wave 3 (rdna4-​lab)</sub> | <sub>Breadchonk Nano v3 DownBoost Radiance…</sub> | <sub>111.0 tok/​s Low（​116.9 Direct；​Stock 105.8/​122.3）</sub> | <sub>同测 KLD 0.04428</sub> | <sub><a href="https://github.com/parth-thakre/rdna4-lab">#135 parth-​thakre/​rdn</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5070 Ti 16GB（​Basalt v8）</sub> | <sub>Basalt v8（​专家 host DDR4 流式）</sub> | <sub>EXL3 2.18bpw（​去审查 GSQ-​RCO）</sub> | <sub>107.0（​单流）​；​并发 1/​4/​8 =​ 86.7 /​ 92.2 /​ 80.4（​聚合）</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​2.18bpw 与 3.16bpw（​72.1/​66.8/​58.6 聚合）​对比</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#93 abliter8-​ai GitH</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>ExLlamaV3 (rdna4-​lab)</sub> | <sub>EXL3 4-​bit</sub> | <sub>101.0 tok/​s Low（​143.7 Direct，​3 编码题中位）</sub> | <sub>同测 KLD 0.0376</sub> | <sub><a href="https://github.com/parth-thakre/rdna4-lab">#134 parth-​thakre/​rdn</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6900 XT 16GB（​gfx1030，​512K 配置）</sub> | <sub>unixyo/​Strata（​RDNA2 opt +​ 512K 长上下文分支）</sub> | <sub>MXFP4 +​ Q8 KV +​ DMTP-​5</sub> | <sub>96.68 greedy（​MTP 51.5%）​/​ 67.93 sampled（​MTP 59.0%）</sub> | <sub>PCIe 4.0 x16 pinned H2D 28.3 GB/​s；​0/​5 stalls；​6 个里程碑完整公开</sub> | <sub><a href="https://github.com/unixyo/nemochonk-rdna2-512k">#74 unixyo GitHub 一手</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX A5000 Laptop 16GB（​CitrusMaxima IQ3_​XXS）</sub> | <sub>CitrusMaxima v1.0</sub> | <sub>GSQ-​RCO IQ3_​XXS 3.11bpw</sub> | <sub>91.1 tok/​s @1K（​73.6 @64K /​ 67.1 @128K /​ 63.2 @200K /​ 107.2 essay128）</sub> | <sub>WikiText-​2 32×2048 PPL 6.080535 ·​ 99.8% 5-​bench avg</sub> | <sub><a href="https://github.com/semcarceri/citrusmaxima">#146 semcarceri/​citru</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX A5000 Laptop 16GB（​CitrusMaxima IQ3_​S）</sub> | <sub>CitrusMaxima v1.0</sub> | <sub>GSQ-​RCO IQ3_​S 3.36bpw</sub> | <sub>76.8 tok/​s @4K（​72.2 @64K /​ 70.4 @128K /​ 67.8 @200K /​ 107.2 essay128）</sub> | <sub>WikiText-​2 32×2048 PPL 6.046352 ·​ 99.9% 5-​bench avg</sub> | <sub><a href="https://github.com/semcarceri/citrusmaxima">#145 semcarceri/​citru</a></sub> |
| <sub>16GB</sub> | <sub>RTX A4000 16GB +​ 64GB RAM</sub> | <sub>chonk.cpp v1.2</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>54.4 多样4K /​ 64.3 热代码 /​ 67.1 重复4K</sub> | <sub>SHA256 回执</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#2 chonk.cpp</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 7800 XT 16GB +​ 96GB DDR4…</sub> | <sub>RedStrata（​gfx1101 Wave32 ROCm 10.2 移植）</sub> | <sub>⚠ MXFP4_​MOE（​Heretic 51.4 GiB GGUF）​+​ 内置…</sub> | <sub>53.1 warm /​ 51.6 日语冷启动；​QTIP3 29L Hybrid 53.79 warm（​dPPL +​1.55%）</sub> | <sub>⚠ 313 held-​out JA+​EN+​Code tok：​MXFP4 PPL 5.1787、​KL 0.00920、​top1 93.3%…</sub> | <sub><a href="https://github.com/dai8647/RedStrata">#83 dai8647 GitHub 一</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB（​llama.cpp-​rdna-​lab Q4）</sub> | <sub>llama.cpp-​rdna-​lab</sub> | <sub>GGUF Q4 4-​bit</sub> | <sub>52 tok/​s behind 451K tokens</sub> | <sub>—</sub> | <sub><a href="https://github.com/MrLordCat/llama.cpp-rdna-lab">#148 MrLordCat/​llama.</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9070 XT 16GB…</sub> | <sub>strata-​nano（​Strata HIP 定制分支…</sub> | <sub>IQ3_​XXS 专家（​GPU 常驻缓存）​+​ MTP</sub> | <sub>44.2 coding /​ 50.3 warm @9.7k（​llama.cpp HIP 基线 37.3）</sub> | <sub>较 llama.cpp HIP 预填 ~2.8×，​decode +​18–​35%；​C+​+​ HIP 分支实测</sub> | <sub><a href="https://github.com/jordan01236/strata-nano">#33 strata-​nano</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 5060 Ti 16GB（​OCuLink PCIe 4.0 x4…</sub> | <sub>nemochonk_​sweetspot（​Windows 11，​1TB NVMe）</sub> | <sub>Balanced /​ Max Speed 4-​bit 包（​MXFP4 家族）</sub> | <sub>Balanced 37.6–​43.3 /​ Max Speed 43.5–​50.0（​峰 49.95）</sub> | <sub>vs 纯 4-​bit MXFP4 exact：​KL 0.0077–​0.0092 nats、​Top-​5 100.0%、​min_​p 99.93%…</sub> | <sub><a href="https://github.com/joybnuuy/nemochonk_sweetspot">#105 joybnuuy GitHub</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 6800 16GB（​NoTensorStrata）</sub> | <sub>NoTensorStrata（​无张量核心 Strata 分支）</sub> | <sub>Ultra 量化 +​ DMTP-​5 +​ Vision（​HHS tuned）</sub> | <sub>Ultra 41.3（​40.7–​41.7）​；​GGUF IQ3_​XXS 42.4 greedy /​ 35–​37 sampled</sub> | <sub>Ryzen 7 5800X3D +​ 64 GB DDR4；​14.37 GiB VRAM</sub> | <sub><a href="https://github.com/fgroo/NoTensorStrata">#88 fgroo GitHub 一手</a></sub> |
| <sub>16GB</sub> | <sub>RTX 4080 16GB +​ Ryzen 9 5900X +​ 62GB DDR4…</sub> | <sub>llama.cpp PR #35025 @ea376968…</sub> | <sub>AtomicChat IQ2_​XXS（​28.95GB，​2.0625bpw）</sub> | <sub>29.87 tok/​s（​tg128）​；​CPU-​only 5.85（​hybrid 5.1×）</sub> | <sub>⚠ ⚠ 2-​bit；​native MXFP4 装不下（​55.78GiB &​gt; 32GB 空闲）​；​CWE 审计死循环…</sub> | <sub><a href="https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark">#17 Pondhouse</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA RTX 4080 16GB（​Ada，​VRAM +​ Host RAM +​ NVMe）</sub> | <sub>Augur（​1,216-​slot hybrid，​预测式 MoE 卸载）</sub> | <sub>NemoChonk-​Nano-​95B-​A7B-​Preview 原生 MXFP4</sub> | <sub>28.6 tok/​s 上限（​28.0–​28.6；​纯卸载 11）</sub> | <sub>RTX 4080 同机 Qwen4 NVFP4 达 114.5；​Augur 预测式驱逐较 LRU +​22.9%</sub> | <sub><a href="https://github.com/R4ZZ3/Augur">#116 R4ZZ3 GitHub 一手</a></sub> |
| <sub>16GB</sub> | <sub>AMD Radeon RX 9060 XT 16GB…</sub> | <sub>AMPERE native HIP</sub> | <sub>UD-​Q4_​K_​XL (-​-​experts-​per-​token 8)</sub> | <sub>23 tok/​s（​23–​37；​llama.cpp Vulkan 5–​6）</sub> | <sub>NemoChonk requant auto q5_​K KL 0.011 /​ off 0.002</sub> | <sub><a href="https://github.com/ominousrat/AMPERE">#155 ominousrat/​AMPER</a></sub> |
| <sub>16GB</sub> | <sub>NVIDIA Tesla P100 16GB（​sm_​60…</sub> | <sub>ncx 引擎（​trunk +​ KV 常驻 P100…</sub> | <sub>Gyro-​S trellis GGUF 21.61 GiB…</sub> | <sub>12.0 tok/​s /​ 12.1（​64K ctx，​2 次 miss 后 promote）</sub> | <sub>32 GB 主机内存实测可跑；​Q4_​K_​XL /​ Q8_​K_​XL 在 32 GB 机器 OOM，​需 64 GB+</sub> | <sub><a href="https://github.com/yvaine2007/strata-p100">#122 yvaine2007 GitHu</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​SM86，​Debian 原生）</sub> | <sub>Strata 0.2.35 ncx +​ DMTP5</sub> | <sub>MXFP4 官方 +​ Compact.strata…</sub> | <sub>hybrid +​ DMTP5 冷 51.61 /​ 暖 185.93（​128 tok/​688ms）​；​无投机暖 70.07…</sub> | <sub>OpenAI API 10/​10 PASS（​reasoning +​ vision）​；​专家命中 91.8–​94.0%；​greedy parity 一致</sub> | <sub><a href="https://github.com/bgeneto/nemochonk-strata-3090">#44 bgeneto GitHub 一</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XT 20GB…</sub> | <sub>自研 HIP 引擎（​FWHT64-​LM 默认）</sub> | <sub>FWHT64-​LM（​33.53 GiB）​+​ 262K KV</sub> | <sub>41.4–​62.2（​62.23 @2K → 41.36 @262K）</sub> | <sub>PPL 6.48 vs 5.74（​1.128×，​top-​1 85.4% agree，​n=​192）​…</sub> | <sub><a href="https://github.com/piotrhladik/NemoChonk">#106 piotrhladik GitH</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​+​32GB RAM，​256K）</sub> | <sub>chonk.cpp /​ llama.cpp +​ MTP（​bit-​exact）</sub> | <sub>Q3_​K GPTQ（​45.7 GB GGUF…</sub> | <sub>短提示 124.6；​8K 112–​116；​32K 96–​106；​128K 106.2；​256K 89.1</sub> | <sub>KLD 0.036 vs BF16；​Top-​1 94%；​59/​60 功能题（​官方 API 60/​60）​；​24 GiB 硬 RAM cgroup 通过</sub> | <sub><a href="https://github.com/OrtariaCore/NemoChonk-3090">#52 OrtariaCore GitH</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​Strata EXL3 v2）</sub> | <sub>Strata EXL3 v2（​提交 1503ce9f）</sub> | <sub>EXL3 2.18bpw（​去审查 GSQ-​RCO）</sub> | <sub>89.3（​单流，​256K 上下文）</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​GPU vision 0.62 s/​图</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#94 abliter8-​ai GitH</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB（​Zen 4 CPU +​ 64 GB RAM）</sub> | <sub>Tephra（​C+​+​ HIP，​CPU/​GPU 混合调度，​1M 上下文）</sub> | <sub>MXFP4_​MOE（​专家 MXFP4 +​ 其余 Q8_​0…</sub> | <sub>181 tok/​s Code（​Story 156 /​ Explanation 161；​综合 156–​181）</sub> | <sub>⚠ ⚠ 使用 Blackfrost-​Derisked 去审查版本；​与原模型专家/​草稿层一致；​全模型与 llama.cpp 数值校验</sub> | <sub><a href="https://github.com/CrCalin/tephra">#113 CrCalin GitHub 一</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 5090 Laptop 24GB @175W +​ 96GB DDR5…</sub> | <sub>Basalt v0.10.0+​ 定制（​v3 +​ mx_​vhead +​ 9 PR）</sub> | <sub>原生 MXFP4 无损 +​ INT8 KV +​ mx_​vhead</sub> | <sub>chat 170.2 /​ structured 263.9 /​ prose 159.9 tok/​s（​同二进制 A/​B）</sub> | <sub>100% lossless 原生 MXFP4；​structured MTP 接受率 86.2%；​v3 较 v2 +​5–​7%</sub> | <sub><a href="https://github.com/batschu/Mistral-5-Nano-95B-A7B-RTX5090M-Basalt">#31 batschu</a></sub> |
| <sub>24GB</sub> | <sub>RTX 4090 24GB +​ 64GB RAM</sub> | <sub>chonk.cpp v1.2</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>112.2 多样4K /​ 134.3 热代码 /​ 150.7 重复4K</sub> | <sub>SHA256 回执</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#4 chonk.cpp</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB +​ AVX-​512 CPU +​ 96GB…</sub> | <sub>Pyroclast（​Rust 从零实现，​无外部 crate）</sub> | <sub>MXFP4 experts +​ Q8_​0 其余</sub> | <sub>45 tok 153.8 /​ 4,097 tok 146.0 /​ 16,361 tok 133.8</sub> | <sub>同机对比 Avalon-​TP（​llama.cpp 系）​：​解码约 1.5×、​预填 2.1–​3.4×</sub> | <sub><a href="https://github.com/AlienTekOrigin/Pyroclast">#38 Pyroclast</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GiB（​M3TiS 原生 MXFP4）</sub> | <sub>M3TiS v2</sub> | <sub>原生 MXFP4 3-​tier +​ depth-​3 MTP</sub> | <sub>132.70 tok/​s B-​tree warm（​86.02 Rust warm；​13.63 cold NVMe）</sub> | <sub>48/​48 bit-​exact B-​tree parity；​剪裁 -​0.80 GB</sub> | <sub><a href="https://github.com/CanadaApollo6/M3TiS">#139 CanadaApollo6/​M3</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 24GB（​QENano Turbo 3090）</sub> | <sub>QENano Turbo 3090（​单卡 1 对话 /​ 16 并发）</sub> | <sub>Mistral 5 Nano 95B（​QENano Turbo）</sub> | <sub>131 tok/​s 单对话（​16 并发 241 为聚合）</sub> | <sub>面向租赁 GPU；​同卡可记录激活训练 SAE（​7,000–​11,000 tok/​s）</sub> | <sub><a href="https://github.com/leviaai/QENano-Turbo-3090">#133 leviaai GitHub 一</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB +​ 32GB DDR5 +​ Gen5 NVMe</sub> | <sub>chonk.cpp +​ 8G RAM L2 /​ io_​uring…</sub> | <sub>Q8_​0-​MXFP4 +​ MTP-​2 draft…</sub> | <sub>best 冷 106.9 /​ 暖 121.8；​4K decode 78.9–​87.9；​low-​ram 冷 107.1 /​ 暖 118.6</sub> | <sub>WT2 PPL 6.7217（​+​0.046 vs stock）​；​1.6+​ GiB VRAM 余量；​~15.5 GiB RAM</sub> | <sub><a href="https://github.com/mtanski/fast-local-nemochunk">#47 mtanski GitHub 一</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB +​ Ryzen 9 9950X3D +​ 64GB DDR5</sub> | <sub>chonk.cpp v1.2（​Q8_​0-​MXFP4 +​ Q3Kout-​Q2Kexp…</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>108.2 多样4K /​ 119.3 热代码 /​ 121.2 重复4K</sub> | <sub>对照：​stock 37.2 → chonk v1.1 91.3（​2.45× decode /​ 3.61× prefill）​…</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#3 chonk.cpp</a></sub> |
| <sub>24GB</sub> | <sub>Olares One ·​ RTX 5090 Laptop 24GB +​ 91GB RAM</sub> | <sub>Strata nemochonk（​Olares One 配方）</sub> | <sub>Mistral 5 Nano Ultra pack…</sub> | <sub>short 103–​108 /​ essay 112 /​ code 111；​98K 上下文 102.4</sub> | <sub>34% 专家驻 VRAM，​投机解码关闭；​16 短答缓存前缀 soak 中位 204</sub> | <sub><a href="https://github.com/Yushell/NemoChonk-Nano-95B-A7B-Ultra-Strata-Olares-One">#77 Yushell GitHub 一</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 4090 24GB +​ 128 GB RAM…</sub> | <sub>UD-​Q8_​K_​XL 8-​bit audit…</sub> | <sub>Unsloth UD-​Q8_​K_​XL lossless 转换…</sub> | <sub>109.6 tok/​s 均值（​填充上下文 107.0 /​ 113.3 /​ 120.9；​首触冷 9.71）</sub> | <sub>Eval 5/​5，​探针 low 6/​6 /​ high 5/​6；​3×1,024 tok 均值 25.43（​受限路径）</sub> | <sub><a href="https://github.com/adeism/mistral-5-nano-nemochonk-95b-rtx4090-audit">#126 adeism GitHub 一手</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB（​Windows 11，​同机受控）</sub> | <sub>stock llama.cpp 80ca635e vs chonk v1…</sub> | <sub>Q8_​0-​MXFP4 +​ MTP-​2</sub> | <sub>4K：​37.2 → 90.2 → 91.3（​2.45×）​；​16K：​34.8 → 72.4 → 79.4（​2.28×）​…</sub> | <sub>SHA256 回执 rtx3090_​v2_​release_​matrix_​receipt.json</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#8 chonk.cpp</a></sub> |
| <sub>24GB</sub> | <sub>NVIDIA RTX 3090 capped 10GB（​tqLLM Nano 95B）</sub> | <sub>tqLLM</sub> | <sub>GGUF Q4（​10GB 上限分层）</sub> | <sub>90.8 tok/​s chat（​8GB 上限 86.8）</sub> | <sub>—</sub> | <sub><a href="https://github.com/turbo-tan/tqllm">#150 turbo-​tan/​tqllm</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB（​freetoken-​rdna3 单卡）</sub> | <sub>freetoken-​rdna3</sub> | <sub>原生 MXFP4 experts</sub> | <sub>80–​84 tok/​s Writing（​单卡 1 请求；​双卡 130–​148）</sub> | <sub>Agent turn 1.31–​1.64 s</sub> | <sub><a href="https://github.com/Cedriceuh/freetoken-rdna3">#140 Cedriceuh/​freeto</a></sub> |
| <sub>24GB</sub> | <sub>RTX 3090 24GB +​ 32GB DDR4 +​ NVMe SSD</sub> | <sub>NInfer-​all fork（​schlambos…</sub> | <sub>MXFP4 官方 artifact +​ 混合 6/​8-​bit dense +​…</sub> | <sub>76.87 tok/​s avg（​前版 69.70）​；​held-​out 72.83；​215K context 73.3</sub> | <sub>PPL 4.99853（​strict gate ≤5.015）​；​NVMe reads 9.69GiB（​前版 18.04）​；​未删任何激活专家</sub> | <sub><a href="https://github.com/schlambos/ninfer-nemochonk-3090">#28 ninfer-​nemochonk</a></sub> |
| <sub>24GB</sub> | <sub>AMD Radeon RX 7900 XTX 24GB（​Strata HIP FITQ2 1.90）</sub> | <sub>Strata FITQ 2.0（​HIP，​RDNA 预编译多架构）</sub> | <sub>FITQ 2.0 1.90bpw（​去审查）​+​ s125 +​ BreadChonk</sub> | <sub>73.0（​单流）</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​24GB 上 46/​48 通过，​97.6% VRAM 命中率</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#96 abliter8-​ai GitH</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​+​96GB RAM）</sub> | <sub>MN5（​NInfer-​all 运行时，​CPU 专家 44.6 GiB pinned）</sub> | <sub>WaveCut NemoChonk-​Nano-​95B-​A7B-​Preview…</sub> | <sub>208.06（​6×4096 补全，​均 262K 新输入后；​TTFT 均值 33.29 s）</sub> | <sub>CPython 工作负载 206.10（​无 steering）​/​ 204.22（​0.1）​；​原始权重保留</sub> | <sub><a href="https://github.com/riccardi-samuele/MN5">#48 riccardi-​samuele</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​phylotic .jane）</sub> | <sub>phylotic（​零重打包 .jane 格式，​CUDA sm_​120a）</sub> | <sub>EXL3 2.12 bpw +​ K8V8 KV</sub> | <sub>417.8 /​ 419.3（​154 题套件）</sub> | <sub>154 题 135/​154（​87.7%）​；​GDP-​only 原位前缀检查点使 1M warm TTFT 210.9 ms（​821×）</sub> | <sub><a href="https://github.com/saddestmartian/phylotic">#81 saddestmartian G</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​ZeroLattice 纯 GDDR7）</sub> | <sub>ZeroLattice v1.0.0</sub> | <sub>ZeroLattice 2.18bpw (FP8 graph)</sub> | <sub>332.90 tok/​s B=​1 FP8 graph（​320.43 raw；​UD-​IQ2_​XXS 对照 202.98）</sub> | <sub>1,830.00 tok/​s code edits；​SWE-​bench 295,117 步</sub> | <sub><a href="https://github.com/EncodexLabs/ZeroLattice">#136 EncodexLabs/​Zero</a></sub> |
| <sub>32GB</sub> | <sub>AMD RX 9070 XT 16GB +​ Radeon AI PRO R9700 32GB…</sub> | <sub>Radiance 2.13.0</sub> | <sub>IQ8R 8-​bit trunk +​ MXFP4 experts</sub> | <sub>201 tok/​s（​coding turns）</sub> | <sub>24/​24 agent-​eval hardest 8 tasks @ high effort</sub> | <sub><a href="https://github.com/kr4ckhe4d/local-llm-benchmarks">#147 kr4ckhe4d/​local-</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB（​Unsloth Desktop）</sub> | <sub>Unsloth Desktop（​llama.cpp）</sub> | <sub>UD-​Q4_​K_​XL（​53.38GB，​保留原生 MXFP4 experts）</sub> | <sub>172 tok/​s（​Unsloth Desktop 官方）</sub> | <sub>UD-​Q4_​K_​XL 逐档：​Top-​1 98.28% /​ KLD 0.0016；​UD-​Q8_​K_​XL 无损参考</sub> | <sub><a href="https://unsloth.ai/docs/models/nemochonk">#14 Unsloth official</a></sub> |
| <sub>32GB</sub> | <sub>RTX 5090 32GB +​ 64GB RAM</sub> | <sub>chonk.cpp v1.2</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>122.0 多样4K /​ 171.4 热代码 /​ 170.8 重复4K</sub> | <sub>SHA256 回执</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#5 chonk.cpp</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B70 32GB（​EXL3 3.12bpw…</sub> | <sub>EXL3 /​ mistral-​5-​nano-​b70（​1M 上下文 +​ 图片输入）</sub> | <sub>turboderp 3.12-​bit EXL3</sub> | <sub>133 tok/​s /​ 136 新文本 T=​0/​1（​文件编辑 288 /​ 183–​261）</sub> | <sub>Fresh text 119 /​ 124（​基线）​；​文件编辑 162（​基线）</sub> | <sub><a href="https://github.com/otaliptus/mistral-5-nano-b70">#129 otaliptus GitHub</a></sub> |
| <sub>32GB</sub> | <sub>Intel Arc Pro B70 32GB（​单卡，​60% 专家在 RAM）</sub> | <sub>NemoChonkXe2（​Xe2 Battlemage C+​+​ 引擎）</sub> | <sub>官方 MXFP4（​多卡的专家 CPU 计算）</sub> | <sub>~67（​单卡 32GB）​；​2×B70 80 无 MTP /​ 100–​117 MTP</sub> | <sub>1–​4 张 Arc B50/​B60/​B65/​B70；​2 卡 16 会话聚合 ~580</sub> | <sub><a href="https://github.com/wiesion/NemoChonkXe2">#85 wiesion GitHub 一</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA Tesla V100 32GB（​NInfer V100 移植）</sub> | <sub>NInfer V100 移植（​单卡 32 GB）</sub> | <sub>OpenUncensor 衍生量化（​NemoChonk-​Nano-​95B-​A7B…</sub> | <sub>88 tok/​s 稳态（​64–​89 token 输出 117–​134）</sub> | <sub>⚠ ⚠ 无审查衍生；​另有一条慢路径仅 ~4–​5 tok/​s，​不作为代表值</sub> | <sub><a href="https://github.com/Encapsulate/nemochonk-nano-95b-v100-ninfer">#121 Encapsulate GitH</a></sub> |
| <sub>32GB</sub> | <sub>NVIDIA RTX 5090 32GB（​Project Elysium 3-​tier NVMe）</sub> | <sub>Project Elysium v0.11.0</sub> | <sub>59.2 GB -​-​kv fp8</sub> | <sub>12.3 tok/​s（​3-​tier NVMe SSD spill，​survival probe）</sub> | <sub>Exact-​by-​default 分块 prefill 数值修正</sub> | <sub><a href="https://github.com/NarwhaLIX/Project-Elysium">#154 NarwhaLIX/​Projec</a></sub> |
| <sub>48GB+</sub> | <sub>2× Intel Arc Pro B65 24GB（​Xe2）</sub> | <sub>NemoChonkXe2 /​ dual-​b65 调优分支</sub> | <sub>MXFP4 +​ 自适应投机（​NemoChonkXe2 双卡调优）</sub> | <sub>写作 206（​30 答中位）​/​ 未调优提示 217；​8K 预填 1.62 s（​4,847）</sub> | <sub>PPL +​0.04%、​top word 98%；​硬编码任务 19/​24（​同卡 Qwen4 17/​24）​；​27 GB/​卡 +​ 2.1 GB RAM</sub> | <sub><a href="https://github.com/dzbodula/mistral-5-nano-dual-b65">#58 dzbodula GitHub</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB…</sub> | <sub>vLLM sm120-​unified3（​原生权重补丁）</sub> | <sub>原生 BF16 稠密层 +​ MXFP4 路由专家（​无额外量化）​+​ FP8 KV</sub> | <sub>c1 单流编码 159.5（​native 111.8，​+​42.7%）​；​c32 聚合 1,684.0（​不入单流图）</sub> | <sub>dense/​head 保留 BF16；​28 主层 +​1 MTP 层 MarlinExperts</sub> | <sub><a href="https://github.com/SpaceshipCreative/NemoChonk-Nano-95B-1x-RTX-Pro-6000">#63 SpaceshipCreativ</a></sub> |
| <sub>48GB+</sub> | <sub>2× NVIDIA Tesla V100 32GB（​PG500-​216，​sm_​70，​TP=​2）</sub> | <sub>nemochonk-​volta（​Volta sm_​70 专用引擎，​TP=​2）</sub> | <sub>原生 MXFP4 权重 +​ depth-​3 MTP</sub> | <sub>greedy MTP：​~124 @512 /​ 89 @4K /​ 89 @16K；​8K 118.7…</sub> | <sub>greedy parity 通过；​截断不匹配；​depth-​3 MTP 验证结果一致</sub> | <sub><a href="https://github.com/theMadCatter/NemoChonk-Volta">#32 theMadCatter</a></sub> |
| <sub>48GB+</sub> | <sub>2× NVIDIA RTX 2080 Ti 22GB（​TU102，​NVLink NV2，​200W）</sub> | <sub>strata-​nemochonk（​Turing sm_​75 NVLink TP2…</sub> | <sub>MXFP4_​MOE +​ DenseQ4KM GGUF…</sub> | <sub>112.33 @128K /​ 107.52 @256K /​ 93.99 @512K /​ 85.65 @1M</sub> | <sub>NIAH 3/​3 exact；​golden 4/​4（​cos 0.9999）​；​OmniEval v3 90.99</sub> | <sub><a href="https://github.com/Mokrn/strata-nemochonk">#49 Mokrn GitHub 一手</a></sub> |
| <sub>48GB+</sub> | <sub>4× NVIDIA Tesla P100 16GB（​Volta sm_​70，​Strata SM60）</sub> | <sub>Strata SM60 自研引擎（​4×P100，​1M 主端口）</sub> | <sub>Unsloth UD-​Q4_​K_​XL GGUF +​ Q8_​0 MTP</sub> | <sub>Python 320 tok 68.3 /​ 散文 61.9 /​ JSON 69.3 /​ Rust 71.5…</sub> | <sub>四卡 SM60 独立部署；​主端口 1M +​ 3 个 262K worker 共享队列</sub> | <sub><a href="https://github.com/dspevo-afk/nano-pascal">#60 dspevo-​afk GitHu</a></sub> |
| <sub>48GB+</sub> | <sub>2× AMD Radeon AI PRO R9700 32GB…</sub> | <sub>TensorFold HIP（​TP2）</sub> | <sub>MXFP4 +​ MTP（​BetterBench 0.6.1）</sub> | <sub>BB 0.6.1 综合 decode 152.3（​plain 102.7）​；​code 155.1 /​ chat 139.6…</sub> | <sub>BetterBench 0.6.1：​8 类×20 passes=​160 runs，​T=​0.7；​非投机对照 30–​37%；​TTFT 75.0 ms</sub> | <sub><a href="https://github.com/jayleaton/mistral5-nano-r9700-tensorfold">#42 r9700-​tensorfold</a></sub> |
| <sub>48GB+</sub> | <sub>RTX A6000 48GB +​ 64GB RAM</sub> | <sub>chonk.cpp v1.2</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>132.1 多样4K /​ 127.3 热代码 /​ 136.0 重复4K</sub> | <sub>SHA256 回执</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#6 chonk.cpp</a></sub> |
| <sub>48GB+</sub> | <sub>2× NVIDIA Tesla P100 16GB（​Pascal sm_​60，​Scream-​NC）</sub> | <sub>Scream-​NC（​P100 原生 C+​+​/​CUDA，​专家均衡 +​ AVX-​512）</sub> | <sub>MXFP4（​DP4A dense）​+​ Q8_​0 dense 重打包…</sub> | <sub>tg64 108.9（​Strata phase-​1 49.8，​2.19×）​；​Heretic Q3_​K_​M 123.4…</sub> | <sub>107.94–​111.91 tok/​s 两次干净复测；​7,047/​14,848 专家槽双卡均衡；​256K 上下文</sub> | <sub><a href="https://github.com/blackttc55/scream-nc">#54 blackttc55 GitHu</a></sub> |
| <sub>48GB+</sub> | <sub>IBM Power AC922（​2× POWER9 +​ 6× Tesla V100-​SXM2…</sub> | <sub>Project Maya v1.2.32（​maya-​nemochonk，​TP=​6）</sub> | <sub>Unsloth UD-​Q4_​K_​XL（​MXFP4 专家 +​ Q8_​0…</sub> | <sub>无 spec 115.1；​MTP auto 120.8–​126.9 tok/​s（​one-​shot 256/​512）​…</sub> | <sub>UD-​Q4_​K_​XL 官方 KLD 0.0016 /​ top-​1 98.28%；​1M context 支持</sub> | <sub><a href="https://github.com/penink-WH/ac922-mistral5-nano-maya">#34 ac922-​maya</a></sub> |
| <sub>48GB+</sub> | <sub>Apple Silicon 48GB Mac（​Swift +​ Metal）</sub> | <sub>chatporteur（​Swift +​ Metal 原生）</sub> | <sub>Nano 95B 原版 +​ Breadchonk 适配器</sub> | <sub>写 67（​原版）​/​ 56（​Breadchonk 适配器）</sub> | <sub>36.1 GiB 安装；​对话式代理客户端</sub> | <sub><a href="https://github.com/blaneart/chatporteur">#104 blaneart GitHub</a></sub> |
| <sub>48GB+</sub> | <sub>RX 7800 XT 16GB +​ RX 9060 XT 16GB…</sub> | <sub>nemochonk-​hip（​自研 C+​+​20/​HIP，​静态 HIP Graph）</sub> | <sub>MXFP4 专家 +​ FP8 indexer…</sub> | <sub>短上下文 39.5–​40.95；​6.1K–​48K 深度 39.16–​39.63（​零深度漂移）</sub> | <sub>golden block0 cos=​0.9999900；​router 40/​40；​greedy 2/​2 exact；​0/​64 不确定</sub> | <sub><a href="https://github.com/kisentech/nemochonk-hip">#55 kisentech GitHub</a></sub> |
| <sub>48GB+</sub> | <sub>NVIDIA RTX PRO 6000 96GB（​Penny Royal 3.5 LeChonk）</sub> | <sub>Penny Royal 3.5.0（​LeChonk Edition）</sub> | <sub>官方 MXFP4 +​ 64K coding map</sub> | <sub>推理套件 9m19s /​ 8 题 9 轮（​比 Flash-​Next 快 4m37s，​33%）</sub> | <sub>同机 25 Pi coding turns 264.99（​3.2.0 旧数，​非本轮）​；​单卡 96GB 全 KV</sub> | <sub><a href="https://github.com/jpezzulli/pennyroyal">#90 jpezzulli GitHub</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB GDDR7（​600W）</sub> | <sub>Basalt（​aktor-​lab 分支，​校准 EXL3 trunk/​head…</sub> | <sub>Basalt pack +​ 校准 EXL3 overlay…</sub> | <sub>4.0 trunk+​MXFP8 head：​MTP-​3 c=​1 287.3 /​ plain 219.5 /​ c=​4 597.7…</sub> | <sub>⚠ ⚠ 自定义 EXL3 overlay（​非官方权重）​；​top-​1 98.05%（​MXFP8 head）​/​95.70%（​4.0 head）​…</sub> | <sub><a href="https://github.com/aktor-lab/NemoChonk-95B-Basalt">#35 aktor-​lab</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell 96GB</sub> | <sub>NInfer-​all +​ E2/​B2 CUDA Graph 补丁</sub> | <sub>⚠ OpenUncensored v2 WaveCut MXFP4…</sub> | <sub>B2 单流 327.64（​12 请求均值；​Python 338.18）​；​双并发 398.20</sub> | <sub>⚠ 1,000,207-​token 提示 94.29 s 预填、​95.78 s 完成；​⚠ 去审查 v2 权重</sub> | <sub><a href="https://github.com/kim-opensourcer/mistral-nano-cuda-graphs">#53 kim-​opensourcer</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA RTX PRO 6000 Blackwell Workstation 96GB…</sub> | <sub>vLLM（​vllm-​nemochonk fork +​ Wave J SM120…</sub> | <sub>原生 MXFP4/​MXFP8 权重 +​ FP8 DSA KV</sub> | <sub>c=​1 low 343.7 /​ high 298.6 /​ max 324.7</sub> | <sub>Wave J 96-​seq 动态 MTP 2→1；​c=​1 为有效吞吐；​gpu_​memory_​utilization=​0.99</sub> | <sub><a href="https://github.com/SSHdotCodes/mistral-5-nano-sm120">#30 SSHdotCodes</a></sub> |
| <sub>96GB</sub> | <sub>RTX PRO 6000 Max-​Q 96GB（​全驻留）</sub> | <sub>chonk.cpp v1.2（​100% VRAM 驻留）</sub> | <sub>Q8_​0 trunk +​ MXFP4 experts +​ MTP-​2</sub> | <sub>266.3 热代码（​260.8 cold）</sub> | <sub>质量：​LiveCodeBench v6 89.1%（​156/​175）​、​GPQA-​D 82.3%（​163/​198）</sub> | <sub><a href="https://github.com/V3sr/chonk.cpp">#7 chonk.cpp</a></sub> |
| <sub>96GB</sub> | <sub>RTX PRO 6000 Blackwell Workstation 96GB（​600W）</sub> | <sub>NInfer-​all 2026-​12-​18.7（​ninfer-​serve）</sub> | <sub>官方 MXFP4（​NInfer v4 artifact，​52.4GiB 全驻留）</sub> | <sub>GPU 专家 190.8（​4K）​/​ 182.4（​64K）​；​MTP2 273.5 /​ 251.1…</sub> | <sub>每答复与前版 byte-​for-​byte 一致（​仅改 chat template）​；​18 项 structured output 全通过</sub> | <sub><a href="https://huggingface.co/WaveCut/NemoChonk-Nano-95B-A7B-Preview-MXFP4-NInfer-all">#29 WaveCut</a></sub> |
| <sub>96GB</sub> | <sub>RTX PRO 6000 Blackwell Server Edition 96GB（​全驻留）</sub> | <sub>llama.cpp 0e66caddc（​CUDA SM120）​…</sub> | <sub>Heretic 衍生多档：​BF16-​MXFP4 /​ MXFP4_​MOE…</sub> | <sub>109.5 BF16-​MXFP4 /​ 143.7 MXFP4_​MOE /​ 168.4 Q3_​K_​M /​ 173.5 IQ3_​XXS…</sub> | <sub>⚠ 衍生去审查权重，​保真度基准是 Heretic BF16-​MXFP4（​非官方原版权重）​：​KLD 0.0413–​2.0754…</sub> | <sub><a href="https://huggingface.co/synthetic0x/NemoChonk-Nano-95B-A7B-Heretic-GGUF">#21 synthetic0x</a></sub> |
| <sub>96GB</sub> | <sub>NVIDIA H200（​llama.cpp，​-​ngl 99 -​fa on -​fit off）</sub> | <sub>llama.cpp（​MODEL_​ARCH.NEMOCHONK）</sub> | <sub>GSQ-​RCO 混合精度：​IQ3_​XXS /​ IQ2_​M /​ IQ2_​XS…</sub> | <sub>—（​该仓只发布精度，​未发布速度）</sub> | <sub>vs BF16+​MXFP4：​IQ3_​XXS 40.567GB/​3.41bpw KL 0.0542 top1 92.06%…</sub> | <sub><a href="https://huggingface.co/Xylolabs/NemoChonk-Nano-95B-A7B-Preview-GSQ-RCO-GGUF">#23 Xylolabs</a></sub> |
| <sub>Unified</sub> | <sub>Apple Mac M3 Ultra（​oMLX 0.8.8）</sub> | <sub>oMLX 0.8.8（​纪律模板 A/​B 重测）</sub> | <sub>oQ4e-​mtp（​Uncensored 权重）</sub> | <sub>decode 中位 ~57（​冷 prefill ~850）</sub> | <sub>⚠ 困难卷 87/​100（​模板规则）​；​同机 Qwen 冷 prefill ~1,330；​Basalt RTX 5090 路线约 240 decode</sub> | <sub><a href="https://github.com/arthurlin1979/no-pit-mistral">#82 arthurlin1979 Gi</a></sub> |
| <sub>Unified</sub> | <sub>2× NVIDIA DGX Spark GB10（​TP2 over RoCEv2）</sub> | <sub>chonkengine（​双 Spark SM121，​patch 1–​8）</sub> | <sub>⚠ OpenUncensored NemoChonk-​Nano-​95B-​A7B-​…</sub> | <sub>默认 C1 140.8–​141.4 stoch /​ 154.1–​158.2 greedy…</sub> | <sub>⚠ GSM8K 49/​50；​157/​174（​90.2%）​；​6/​6 byte-​exact；​默认含 MSE 裁剪非无损</sub> | <sub><a href="https://github.com/claidler/nemochonk-nano-95b-dgx-spark">#45 claidler GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​vLLM 改 +​ 日语 drafter）</sub> | <sub>konnosena nemochonk-​gb10-​engine（​vLLM fork）</sub> | <sub>官方 MXFP4 +​ MTP +​ 日语 drafter</sub> | <sub>C=​1 88（​带 drafter）​；​C=​8 321–​324 /​ C=​16 397 /​ C=​32 561（​聚合）</sub> | <sub>日语 drafter 衍生；​GB10 高 prefill 路线</sub> | <sub><a href="https://github.com/konnosena/nemochonk-gb10-engine">#107 konnosena GitHub</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Ultra（​Metal 4.1 NAX…</sub> | <sub>Metal 4.1 NAX 引擎（​commit 778434d913…</sub> | <sub>MXFP4 +​ MTP-​3 +​ Pixtral 视觉</sub> | <sub>spec 墙钟均值 230.3（​plain 140.9，​1.63×）​；​结构化峰值 308.3；​代码 235.3 wall；​1M 176.5…</sub> | <sub>采样 T=​1.0 234.0 code /​ 229.2 reason；​MTP 2.28 tok/​rnd；​4/​4 exact；​1M 4/​5 accept</sub> | <sub><a href="https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra">#41 cantkow</a></sub> |
| <sub>Unified</sub> | <sub>Apple Mac mini M5 Pro 64GB（​273 GB/​s）</sub> | <sub>chonk-​girl（​HTTP SSE，​32GiB hot desk 10,280…</sub> | <sub>UD-​Q4_​K_​XL +​ Q8_​0 MTP +​ Q8_​0 KV</sub> | <sub>43.63 @512 /​ 40.52 @4K /​ 39.99 @32K /​ 30.26 @128K（​未缓存）</sub> | <sub>teacher-​forced top-​1 65/​65 100%、​mean_​cos 0.999865；​c=​2 60.99 /​ c=​4 91.20 聚合</sub> | <sub><a href="https://github.com/skeggsguy/chonk-girl">#102 skeggsguy GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单台，​W8-​V3）</sub> | <sub>nano-​spark-​w8（​自定义 CUDA 推测解码）</sub> | <sub>官方 MXFP4 +​ W8-​V3 推测解码（​1M）</sub> | <sub>W8-​V3 中位 51.78（​W8 对照 45.92）​；​4 并发 109.36；​TTFT 中位 298 ms</sub> | <sub>Top-​1 与 stock 一致 97.45%（​6,301 位）​；​全窗口检索 3/​3</sub> | <sub><a href="https://github.com/art22s/mistral5-nano-dgx-spark-w8">#57 art22s GitHub 一手</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​Crucible C4，​s125）</sub> | <sub>Crucible C4（​gfx1151，​s125 MTP）</sub> | <sub>FITQ 2.0 3.15bpw（​去审查）</sub> | <sub>83.0（​单流；​B=​16 聚合 270.6，​1.9bpw 288.2）</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​3.15bpw 38/​40 =​ 95.0%（​4×10 套件）</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#95 abliter8-​ai GitH</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max 128GB（​546 GB/​s）</sub> | <sub>chonkmetal（​Solo Coding /​ Code Edit…</sub> | <sub>Q4-​MXFP4-​MTP-​MLX（​同 checkpoint 同协议对比）</sub> | <sub>Solo Coding median 122.6（​峰 135.6）​/​ Code Edit 205.9…</sub> | <sub>DFlash2 Code drafter 151.5→181.7；​64K→523K 12/​12 召回；​oMLX 基准 100.7</sub> | <sub><a href="https://github.com/eyaltoledano/chonkmetal">#103 eyaltoledano Git</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单台，​TensorFold 补丁）</sub> | <sub>TensorFold（​单 Spark 补丁，​MTP +​ 分页 KV）</sub> | <sub>NemoChonk Nano MXFP4（​跳零激活专家）</sub> | <sub>51.4 单流 → 4 流每流约 32 → C8 聚合 190.2 → C16 聚合 258.8；​1.03M 后 39.1</sub> | <sub>32K 首 token 6 s /​ 128K 27 s /​ 508K 155 s /​ 1.03M 445 s</sub> | <sub><a href="https://github.com/Loke-60000/Mistral-5-NemoChonk-Nano-Single-DGX-Spark">#50 Loke-​60000 GitHu</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​TandemEngine v0.23.1）</sub> | <sub>TandemEngine v0.23.1（​1M 上下文、​64k 实测）</sub> | <sub>EXL3 4/​6-​bit 主干 +​ 5-​bit 输出头 +​ 48k NVFP4…</sub> | <sub>solo prose 70.8 /​ code 78.9；​8 流 180.6 wall /​ 226.1 steady（​不入单流图）</sub> | <sub>4 域平均 KL 0.0182（​三档最佳）​；​GPU 加载 ~54.0 GB、​64k 峰值 ~59.2 GB</sub> | <sub><a href="https://github.com/irr/nemochonk-nano-95b">#86 irr GitHub 一手 RE</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo gfx1151 128GB（​Crucible v0.50.0）</sub> | <sub>Crucible C+​+​/​HIP +​ Rust（​MTP-​5/​3）</sub> | <sub>MXFP4 +​ Q4/​Q5/​Q6 混合 4.41 bpw（​含视觉）</sub> | <sub>1 流 78.2（​T=​0）​/​ 76.5（​Normal T）​；​copy -​-​lookup 7 155.9…</sub> | <sub>learned pack MXFP4+​Q4/​Q5/​Q6 4.41bpw；​多流为聚合</sub> | <sub><a href="https://github.com/jaedync/crucible-strix-halo">#39 crucible</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Ultra 512GB（​≥96GB 可用统一内存）</sub> | <sub>nemochonk-​http（​Move 37 R8，​Metal 4.1 NAX…</sub> | <sub>原生 BF16 +​ MXFP4（​官方 checkpoint 自带 MTP…</sub> | <sub>均值 149.41（​c1 T=​0.6 HTTP；​中位 136.93 /​ 峰值 188.07）​；​c1 T=​0.0 Q4 136.9…</sub> | <sub>greedy parity 16/​16、​8/​8 MTP、​256/​256 tree、​c1 6/​6、​c4 4/​4 全通过；​100% bit-​exact</sub> | <sub><a href="https://github.com/dleonard00/nemochonk-metal">#37 nemochonk-​metal</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Ultra（​oMLX，​824.1 GB/​s 实测拷贝带宽）</sub> | <sub>oMLX dual-​weight MXFP4 decode patch…</sub> | <sub>Derisked MLX MXFP4 +​ MXFP8 +​ MTP（​双权重叠加）</sub> | <sub>154.59 tok/​s 代码 T=​0（​138.40 散文 T=​0 /​ 144.88 JSON；​133.06 散文 T=​1）</sub> | <sub>⚠ ⚠ Derisked 衍生；​主动解码权重读取 5.305→3.594 GB/​tok（​-​32.3%）​；​+​25.5% 代码</sub> | <sub><a href="https://github.com/Guzzlabs-hq/omlx-nemochonk-dual-weight">#130 Guzzlabs-​hq GitH</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​sm_​121a，​100% UMA）</sub> | <sub>Basalt（​aktor-​lab 分支，​校准 EXL3 overlay，​MTP-​3）</sub> | <sub>Basalt pack +​ 校准 EXL3 overlay…</sub> | <sub>MTP-​3 c=​1 81.6（​4.0+​4.0 最强 81.9）​/​ plain 56.4 /​ c=​4 149.6</sub> | <sub>⚠ ⚠ 自定义 EXL3 overlay；​top-​1 98.05%（​6.0 head）​；​89K needle PASS；​pass rate 38.0/​s</sub> | <sub><a href="https://github.com/aktor-lab/NemoChonk-95B-Basalt">#36 aktor-​lab</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​⚠ Obliterated v4 衍生权重）</sub> | <sub>nemochonk-​engine（​MiaAI-​Lab 引擎 +​…</sub> | <sub>⚠ NemoChonk-​Nano Obliterated v4（​去审查衍生）</sub> | <sub>C=​1 71.0–​79.2（​均 77.03）​；​C=​4 聚合 146.68（​不入单流图）</sub> | <sub>⚠ 基于 MiaAI-​Lab 配方 commit 771f3318；​⚠ 衍生权重，​不进区间统计</sub> | <sub><a href="https://github.com/therealDDA/NemoChonk-Nano-Obliterated-Mia-DGX-Spark">#71 therealDDA GitHu</a></sub> |
| <sub>Unified</sub> | <sub>1× NVIDIA DGX Spark GB10（​128GB 统一内存，​sm_​121）</sub> | <sub>vLLM（​Mistral fork +​ sojufx sm_​121 patches…</sub> | <sub>NVFP4 experts +​ mixed NVFP4/​FP8 trunk +​…</sub> | <sub>59.9 code /​ 60.7 prose tok/​s 单用户（​默认）​；​139.4/​134.6 四用户…</sub> | <sub>⚠ PPL 4.3037 /​ KL 0.0659（​mixed NVFP4/​FP8 vs BF16）​；​FP8/​FP8 KL 0.0290…</sub> | <sub><a href="https://github.com/sojufx/Mistral5-NemoChonk-Nano-NVFP4-DGX-Spark">#26 sojufx</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SM121a，​273 GB/​s 统一 LPDDR5X…</sub> | <sub>spark.cu v10-​crown（​裸机 C+​+​17/​CUDA 13…</sub> | <sub>Stock NemoChonk-​Nano 原生 MXFP4 +​ FP8 KV</sub> | <sub>137.6 tok/​s Tech2Wild C1 中位（​v10-​lossless 131.1…</sub> | <sub>962 题同协议 Mean KL（​vs BF16 Non-​MoE +​ MXFP4 k10）​：​lossless 0.00891…</sub> | <sub><a href="https://github.com/andginja/spark.cu">#112 andginja GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​Mistral 5 Nano Lean NVFP4…</sub> | <sub>Mistral5-​Nano-​Lean-​NVFP4-​DGX-​Spark</sub> | <sub>Lean NVFP4 +​ Concise LoRA</sub> | <sub>126.3 tok/​s code edits（​139.2 JSON；​115.3 scratch；​114.9 prose）</sub> | <sub>⚠ ~60% 更少思考 token</sub> | <sub><a href="https://github.com/sojufx/Mistral5-Nano-Lean-NVFP4-DGX-Spark">#137 sojufx/​Mistral5-</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​Basalt v8）</sub> | <sub>Basalt v8（​BreadChonk 可选）</sub> | <sub>EXL3 2.18bpw（​去审查 GSQ-​RCO）</sub> | <sub>110.5（​单流）</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​单台 Spark 2.18bpw 与 16GB 5070 Ti 仅差 3.5 tok/​s</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#92 abliter8-​ai GitH</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB…</sub> | <sub>Atlas（​DGX Spark）</sub> | <sub>NemoChonk Nano（​Atlas pack）</sub> | <sub>code 71.0 /​ prose 66.6 /​ structured 104.1 tok/​s（​基线 59.1/​55.0/​68.4）</sub> | <sub>15/​15 gates；​RigMark C=​4/​C=​8 166.3/​240.6 聚合（​非单流）</sub> | <sub><a href="https://github.com/Enntity/sparkchonk">#43 sparkchonk</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max 128GB（​adaptive-​mtp.patch）</sub> | <sub>llama.cpp +​ adaptive-​mtp.patch（​22 行 patch）</sub> | <sub>Q8_​0 trunk +​ MXFP4 +​ MTP，​并发自适应深度</sub> | <sub>4 lane 63.16（​per-​lane 27.28）​/​ 纯 decode 87.75…</sub> | <sub>1 lane 仍保持 mtp3（​57.39）​，​并发自动降深度避免专家扇出饱和</sub> | <sub><a href="https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF">#10 sh0wie</a></sub> |
| <sub>Unified</sub> | <sub>AMD Gorgon Halo +​ RX 7900 XTX 混合…</sub> | <sub>Project Maya v1.2.25（​HIP /​ SYCL…</sub> | <sub>Maya-​M IQ3_​S routed experts +​ Q8_​0…</sub> | <sub>78.3 plain /​ 100.2 MTP（​Halo+​XTX）​；​30.6/​44.6（​Halo UMA）​；​54.1/​71.0（​XTX 单卡）</sub> | <sub>Maya-​M vs Maya-​L KLD 0.0197，​same top-​1 95.0%（​80 held-​out /​ 121K tokens）​…</sub> | <sub><a href="https://github.com/mw00/project-maya/releases/tag/v1.2.25">#22 project-​maya</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SM121，​128 GB 统一内存，​CUDA 13…</sub> | <sub>nosia-​nano 10.0.0（​Rust/​CUDA…</sub> | <sub>Mistral 5 Nano Preview 原生 MXFP4…</sub> | <sub>95.791 tok/​s 单流解码（​前序 96.471 /​ 96.332；​8 并发聚合 205.703）</sub> | <sub>10/​12 质量门全程保持；​较 V9 冷 32K +​12.31%，​2dda38e 再 +​4.38%；​270K 引擎基线冷 32K 7,365.383</sub> | <sub><a href="https://github.com/dilolabs/nosia-nano">#109 dilolabs GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​Driver 580.173…</sub> | <sub>Sparkles W21A（​d25a4b0）​/​ HyperFlare…</sub> | <sub>Blackfrost-​Derisked MXFP4/​MXFP8 +​ NVFP4…</sub> | <sub>93.99 tok/​s 4 域均值（​Code 103.01 /​ Math 101.83 /​ JSON 98.03…</sub> | <sub>⚠ ⚠ 使用 Blackfrost-​Derisked 去审查衍生权重；​×2/​×4 聚合 115.7 /​ 185.6…</sub> | <sub><a href="https://github.com/gercollo/mistral5-nano-spark">#110 gercollo GitHub</a></sub> |
| <sub>Unified</sub> | <sub>Apple M1 Max 64GB（​oMLX 0.8.6rc2+​m1max）</sub> | <sub>oMLX M1 Max 定制分支（​G13 Metal 内核 +​ Lightning…</sub> | <sub>MXFP4（​专家零 offload）​+​ Q8 trunk…</sub> | <sub>C20 配置 decode 中位 61.84（​均值 64.38 /​ 峰 90.51）​；​lossless best 23.82…</sub> | <sub>87 轮三路交错测试；​C20 PPL 22.46；​top-​1 parity 100%；​5/​5 PASS</sub> | <sub><a href="https://github.com/regismesquita/rdsm-omlx-chonk-m1max">#56 regismesquita Gi</a></sub> |
| <sub>Unified</sub> | <sub>2× NVIDIA DGX Spark GB10（​256GB 统一内存…</sub> | <sub>chonkengine-​serve TP2…</sub> | <sub>官方 MXFP4 experts +​ MXFP8 GDP/​head +​ FP8…</sub> | <sub>89.4 tok/​s pure decode B=​1（​87.2 wall）​；​B=​4 186.5；​B=​8 260.0；​无MTP 72.69</sub> | <sub>MTP accept 53.9%（​2.08 tok/​round）​；​精度在 4× RTX PRO 6000：​174 任务 99.43%…</sub> | <sub><a href="https://github.com/totally-tim/chonkengine-dual-sparks">#24 chonkengine</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单卡，​prestonlogan 配方）</sub> | <sub>hibana recipe/​nemochonk-​v1.2.1…</sub> | <sub>官方 MXFP4 /​ BF16 权重（​原样使用，​约 63 GB）</sub> | <sub>Agent turns 81.7（​Mistral 官方 vLLM 26.5，​3.1×）</sub> | <sub>quality-​matched 非 bit-​exact；​约 100 GB 空闲统一内存 +​ 90 GB 磁盘</sub> | <sub><a href="https://github.com/prestonlogan/Mistral5-NemoChonk-Nano-Single-DGX-Spark">#70 prestonlogan Git</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max 128GB（​546 GB/​s）</sub> | <sub>MLX /​ oMLX（​MTP 3，​1 stream）</sub> | <sub>sh0wie Q4-​trunk +​ 原生 MXFP4 experts +​…</sub> | <sub>81.44 tok/​s 中位（​peak 96.23，​mtp3）</sub> | <sub>同探针：​BF16 safetensors 49.27 med /​ Q8 MLX 68.27 /​ Q6 MLX 76.8–​79.0…</sub> | <sub><a href="https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q4-MXFP4-MTP-MLX">#19 sh0wie</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max 128GB（​oMLX 参考）</sub> | <sub>oMLX +​ MLX（​上游 safetensors，​1 slot）</sub> | <sub>BF16 /​ Q8-​trunk safetensors +​ MTP3</sub> | <sub>BF16 49.27 /​ Q8-​trunk 68.27（​peak 77.14）</sub> | <sub>单流比 llama.cpp GGUF 快 ~19%；​mtp4 掉到 58.84；​vision projector 另配 3.34GB</sub> | <sub><a href="https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF">#11 sh0wie</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​TandemEngine EXL3 3.0）</sub> | <sub>TandemEngine v0.26.0</sub> | <sub>TandemLLM EXL3 3.0 standalone</sub> | <sub>74.9 tok/​s x1（​81.4 greedy /​ 78.8 code；​x4 159.3 为聚合）</sub> | <sub>mean KL 0.0489（​prose 0.0469 /​ code 0.0628）</sub> | <sub><a href="https://github.com/TandemLLM/TandemEngine">#142 TandemLLM/​Tandem</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单卡，​TensorFold rc10）</sub> | <sub>TensorFold rc10（​Default Lossless…</sub> | <sub>无损 LBF11 BF16 稠密/​头 +​ 原生 MXFP4 专家</sub> | <sub>C=​1 散文 39.1 /​ code 49.6 /​ JSON 58.7（​Turbo 50.2 /​ 63.1 /​ 74.2，​峰值 74.6）</sub> | <sub>约 GB10 无损带宽上限 90%；​C=​8 聚合 131.4–​230.1 不入单流图；​Turbo 79.1 GiB</sub> | <sub><a href="https://github.com/tempeste/Mistral-5-Nano-Single-DGX-Spark-TensorFold">#64 tempeste GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SM12.1a，​128 GiB UMA…</sub> | <sub>PwnPeter C+​+​17/​CUDA SM12.1a +​ DFlash-​2</sub> | <sub>100% 原生 MXFP4 目标权重</sub> | <sub>74.1 tok/​s 单用户服务器（​74.9 峰；​62.5 散文）</sub> | <sub>100K 零 tap capture；​MTP 路径；​原生权重零量化降级</sub> | <sub><a href="https://github.com/PwnPeter/Mistral5-Nano-95B-GB10">#127 PwnPeter GitHub</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SmallTide v0.4.4 FP8）</sub> | <sub>SmallTide v0.4.4 (FP8)</sub> | <sub>FP8 native-​weight +​ MTP</sub> | <sub>73.2 tok/​s code（​78.1 prose /​ 139.9 structured；​C=​8 250.4 为聚合）</sub> | <sub>ΔNLL +​0.005；​SparkModelBench 84.7 分（​#3 overall）</sub> | <sub><a href="https://github.com/raspy135/SmallTide">#152 raspy135/​SmallTi</a></sub> |
| <sub>Unified</sub> | <sub>AMD Ryzen AI Max+​ 395（​Strix Halo gfx1151…</sub> | <sub>Strigid v0.7.0（​ROCm 10.1 HIP +​ Rust…</sub> | <sub>原生 MXFP4 512 专家 +​ 手术式 IQ4_​NL/​Q8_​0 混合稠密…</sub> | <sub>73.1 tok/​s 纯 AR 无投机（​代码编辑 158.5 /​ 136.7；​工具调用 124.8；​代码 119.4；​推理 101.8…</sub> | <sub>同协议 PPL/​KL：​WikiText-​2 Q8_​0 6.6818→IQ4_​NL 6.7271…</sub> | <sub><a href="https://github.com/strigid-ai/strigid">#108 strigid-​ai GitHu</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​TandemEngine EXL3…</sub> | <sub>TandemEngine v0.26.0</sub> | <sub>TandemLLM EXL3 Hybrid-​3.14 (8×3.5b +​…</sub> | <sub>72.3 tok/​s x1（​77.0 greedy /​ 80.2 code）</sub> | <sub>mean KL 0.0437（​prose 0.0437 /​ code 0.0535）</sub> | <sub><a href="https://github.com/TandemLLM/TandemEngine">#143 TandemLLM/​Tandem</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​E32 +​ MTP3 部署）</sub> | <sub>vLLM nemochonk-​e32（​GB10 在线量化与调度）</sub> | <sub>E32 INT4-​g32 在线量化 +​ MTP3 +​ fp8_​ds_​mla KV</sub> | <sub>单用户解码 71.5（​temp 0，​MTP3）</sub> | <sub>加载约 55.6 GiB，​每 token 读取约 3.87 GB 权重</sub> | <sub><a href="https://github.com/newanx1ang/nemochonk-e32-mtp3">#65 newanx1ang GitHu</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SM121，​128 GB 统一内存，​1M 上下文）</sub> | <sub>tonyd2wild vLLM E32 +​ MTP 3…</sub> | <sub>E32：​MSE-​clipped 非对称 INT4(g32)​…</sub> | <sub>71.5 tok/​s 单用户 MTP 3（​52.3 无 MTP；​E 变体 68.1；​B 变体 52.0）</sub> | <sub>MTP 4 均接受率更高（​2.53）​但吞吐降至 70.0；​4 用户 43.2/​用户、​90.8 聚合</sub> | <sub><a href="https://github.com/tonyd2wild/Mistral5-NemoChonk-Nano-DGX-Spark">#119 tonyd2wild GitHu</a></sub> |
| <sub>Unified</sub> | <sub>Apple M4 Max 128GB（​546 GB/​s）</sub> | <sub>llama.cpp（​ggml #35025 @374b0e3，​draft-​mtp）</sub> | <sub>Q8_​0 trunk +​ 原生 MXFP4 experts +​ MTP…</sub> | <sub>1 lane：​41.09（​mtp0）​/​ 46.39（​mtp1）​/​ 57.49（​mtp3）​…</sub> | <sub>活动权重 9.61→5.53 GB（​−42.5%）​；​Q8_​0 greedy 16 探针 BF16 11/​16 vs Q8 9/​16…</sub> | <sub><a href="https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF">#9 sh0wie</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​TandemEngine EXL3-​H2-​MXFP4…</sub> | <sub>TandemEngine v0.26.0</sub> | <sub>EXL3-​H2 overlay +​ 原生 MXFP4</sub> | <sub>70.8 tok/​s x1（​70.5 greedy /​ 78.9 code）</sub> | <sub>mean KL 0.0182（​prose 0.0165 /​ code 0.0222）​最佳</sub> | <sub><a href="https://github.com/TandemLLM/TandemEngine">#144 TandemLLM/​Tandem</a></sub> |
| <sub>Unified</sub> | <sub>Apple M5 Max（​TensorFold）</sub> | <sub>TensorFold（​M5 Max）</sub> | <sub>NemoChonk Nano MXFP4 +​ drafter</sub> | <sub>29→67 tok/​s（​带 drafter 2.3×）​；​prose 72.9→73.6 /​ Python 采样中位 82.8→92.2…</sub> | <sub>四并发总 74.0→78.4；​关复用采样 Python 82.8→92.2；​短测</sub> | <sub><a href="https://github.com/ajensenwaud/nemochonk-nano-m5">#40 nemochonk-​nano-​m5</a></sub> |
| <sub>Unified</sub> | <sub>AMD Ryzen AI Max+​ 395（​Strix Halo gfx1151…</sub> | <sub>PwnPeter C+​+​/​HIP +​ Rust 引擎…</sub> | <sub>100% 原生权重（​未量化 MXFP4 专家）</sub> | <sub>65.2 tok/​s–​75.5 C1 短（​100K C1 66.0 /​ 75.7 alt；​C4 152.4–​155.1）</sub> | <sub>262K 精确 PPL 差 -​0.044% prose /​ +​0.116% code；​Gufo Loom 2,966 @0K /​ 67.6 @131K</sub> | <sub><a href="https://github.com/PwnPeter/Mistral5-Nano-Strix-Halo-gfx1151">#118 PwnPeter GitHub</a></sub> |
| <sub>Unified</sub> | <sub>ASUS Ascent GX10 128GB GB10（​Alzeo GB10 Engine）</sub> | <sub>Alzeo GB10 Engine</sub> | <sub>原版 MXFP4</sub> | <sub>60.68 tok/​s solo（​MTP3，​六任务 T=​1；​Mistral 预览引擎 29.49）</sub> | <sub>2,000 MHz GPU cap</sub> | <sub><a href="https://github.com/hasso5703/alzeo">#138 hasso5703/​alzeo</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SmallTide v0.4.4 Strict…</sub> | <sub>SmallTide v0.4.4 (Strict BF16)</sub> | <sub>原版 BF16 权重（​未改动）</sub> | <sub>60.2 tok/​s code（​66.8 prose /​ 112.1 structured）</sub> | <sub>ΔNLL +​0.001；​#1 Best unchanged</sub> | <sub><a href="https://github.com/raspy135/SmallTide">#153 raspy135/​SmallTi</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10 128GB（​单卡 TP1）</sub> | <sub>PlusTen-​AI 官方方式 TP1 服务（​1M 上下文，​8 并发）</sub> | <sub>官方 MXFP4 /​ BF16 原权重 +​ 官方草稿与视觉塔</sub> | <sub>code 59.5 /​ JSON 53.5 /​ prose 46.8（​8K，​effort max，​T=​1.0，​1 agent）</sub> | <sub>官方权重、​草稿、​视觉塔原样；​同仓 2×Spark TP2 code 93.8 /​ 4 并发 260.3 聚合</sub> | <sub><a href="https://github.com/PlusTen-AI/Mistral-5-Nano-TP1-2">#75 PlusTen-​AI GitHu</a></sub> |
| <sub>Unified</sub> | <sub>Apple M1 Max 64GB（​macOS，​OXIL v0.3.2）</sub> | <sub>OXIL v0.3.2（​B3b：​-​-​kv-​quant bf16 原生 FP8 KV…</sub> | <sub>NemoChonk-​Nano-​95B-​A7B-​OXIL-​Q2.5-​FITQ-​MT…</sub> | <sub>55.4 tok/​s（​B3b；​59.9 @31.8K；​B1 48.3 /​ B2 49.6 /​ B3 52.6；​B4 无 MTP 35.2）</sub> | <sub>MTP 接受率 71.2%（​al=​2.69）​；​4/​4 QUAL；​Native FP8 KV 仅 +​25 MiB 优于 TQ4；​0 MB Swap</sub> | <sub><a href="https://github.com/meerlinconrad-ops/local-skydive-mac">#114 meerlinconrad-​op</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​Gufo 0.44.0 +​ nemochonk_​exl3）</sub> | <sub>Gufo 0.44.0 +​ nemochonk_​exl3（​C+​+​23/​HIP 扩展）</sub> | <sub>EXL3 2.18bpw +​ s125 MTP +​ 6bpw Pixtral</sub> | <sub>48.2–​51.0（​4 深度区间，​带 MTP）​；​无 MTP 36.9–​37.6</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​峰值 36.87 GiB ·​ 冷加载 25.41 s…</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty-Gufo-extension">#97 abliter8-​ai GitH</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​128 GB 统一内存，​零自定义 CUDA）</sub> | <sub>dgx-​spark-​inferencetune…</sub> | <sub>原生 MXFP4 路由专家 +​ 120 个 MXFP8 稠密投影 +​ FP8…</sub> | <sub>49.4 tok/​s 单流 c1（​46.2 @100K c1；​c10 201.2 /​ @100K c10 138.9）</sub> | <sub>质量 vs 官方 BF16：​KLD 0.0195 /​ Top-​10 100% /​ PPL×1.0039…</sub> | <sub><a href="https://github.com/Djordje-Stojanovic/dgx-spark-inferencetune">#117 Djordje-​Stojanov</a></sub> |
| <sub>Unified</sub> | <sub>AMD Radeon 8060S（​Strix Halo，​24GB GPU 预算）</sub> | <sub>Strata FITQ2 Radeon（​HIP）</sub> | <sub>FITQ2 1.90 bpw（​8.85 GiB 专家池）</sub> | <sub>42.8（​24GB 预算）​/​ 39.2（​16GB 预算）​；​3.15bpw 30.5</sub> | <sub>24GB 预算专家命中 98.73%，​每 token 取 4.39 MiB；​无 abliteration</sub> | <sub><a href="https://github.com/abliter8-ai/strata-fitq2-radeon">#79 abliter8-​ai GitH</a></sub> |
| <sub>Unified</sub> | <sub>AMD Ryzen AI Max+​ 395（​Strix Halo）​128 GB 统一内存</sub> | <sub>Strata（​1M 弹性上下文，​文本+​图片）</sub> | <sub>Mistral 5 Nano Ultra（​NemoChonk）</sub> | <sub>41.8 tok/​s 首请求 /​ 42.6 整轮加权（​1M 同题；​512K 短 prompt 基线 30.0）</sub> | <sub>忙时内存 65.2 GB（​峰值 68.1）​；​零取消零截断；​加权 TG 20.98（​686 条分档 12.77–​23.70）</sub> | <sub><a href="https://github.com/zhuxiangwei/AI-MAX-395-Mistral-5-Nano">#115 zhuxiangwei GitH</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​Ryzen AI MAX+​ 395…</sub> | <sub>Gufo +​ GGML ROCm 10.2 HIP fusions…</sub> | <sub>MXFP4 experts +​ Q8_​0 dense +​ MTP-​3…</sub> | <sub>41.4 tok/​s @30.6k；​49.1 @3.2k retrieval；​26.4 无MTP…</sub> | <sub>MTP accept 61.4%（​long_​context）​/​74.1%（​retrieval）​…</sub> | <sub><a href="https://github.com/boomskats/gufochonk">#20 gufochonk</a></sub> |
| <sub>Unified</sub> | <sub>1× NVIDIA DGX Spark GB10（​128GB 统一内存，​sm_​121）</sub> | <sub>vLLM（​Mistral NemoChonk fork，​sm_​121 优化内核）</sub> | <sub>官方 MXFP4 checkpoint（​59GiB）​+​ FP8 draft…</sub> | <sub>41.2 tok/​s 单流（​tuned 默认）​/​ 94.8 四流；​34.5 weighted…</sub> | <sub>drafts 对照未改动的 BF16 head 验证；​agent 35.1 weighted /​ 31.3 Dutch prose…</sub> | <sub><a href="https://github.com/dedene/NemoChonk-Nano-95B-A7B-DGX-Spark">#25 dedene</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​Vulkan）</sub> | <sub>llama.cpp PR #35025 @ea376968…</sub> | <sub>AtomicChat IQ2_​XXS（​28.95GB，​2.0625bpw…</sub> | <sub>37.03 tok/​s（​tg128）​；​CPU-​only 16.59</sub> | <sub>⚠ ⚠ 2-​bit 极限量化：​CWE 审计/​TCO 计算死循环失败；​仅简单工具调用与拒绝可用；​比 native MXFP4 快 24% 但质量差</sub> | <sub><a href="https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark">#16 Pondhouse</a></sub> |
| <sub>Unified</sub> | <sub>Apple M3 Max 128GB（​ox-​ox GGUF，​未量化 MXFP4  experts）</sub> | <sub>llama.cpp master（​#35028）</sub> | <sub>ox-​ox BF16-​MXFP4（​58.0GB…</sub> | <sub>28 tok/​s；​+​MTP(draft n-​max 1)​ 34–​35</sub> | <sub>社区转换（​非量化，​专家原样搬移）​；​测试到 10,846 tokens；​trunk 的 qscale_​weight 是 FP8 网格非反量化因子…</sub> | <sub><a href="https://huggingface.co/ox-ox/NemoChonk-Nano-95B-A7B-Preview-GGUF">#18 ox-​ox</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA Jetson AGX Orin 64GB…</sub> | <sub>orinfer int8 TC (sm_​87)</sub> | <sub>Q6_​0 +​ selective Q8 (270 Q6_​0 +​ 173…</sub> | <sub>30.3 tok/​s greedy（​25.8–​28.5 T=​1；​原版 BF16+​MXFP4 12.8）</sub> | <sub>KLD vs original 0.0039 mean（​doc10 0.0035 /​ doc2 0.0082）</sub> | <sub><a href="https://github.com/ampliq-dev/orinfer">#151 ampli q-​dev/​orin</a></sub> |
| <sub>Unified</sub> | <sub>NVIDIA DGX Spark GB10（​SM121，​128 GB 统一内存…</sub> | <sub>KISNnoichigeki /​ eval_​pruning_​kl…</sub> | <sub>官方 MXFP4 专家物理剪裁 K=​448 混合层分配（​-​5.58 GiB）</sub> | <sub>21.73 tok/​s 实测（​无剪裁 21.11；​prefill 831.1 vs 810.8）</sub> | <sub>⚠ ⚠ 专家物理剪裁衍生；​自然 4 域 KL 0.0298 /​ Top-​1 94.28% /​ Decode 覆盖 98.64%…</sub> | <sub><a href="https://github.com/RNA4219/nemochonk-nano-routing-map">#124 RNA4219 GitHub 一</a></sub> |
| <sub>Unified</sub> | <sub>Intel Core Ultra 7 纯 CPU 主机（​无独显）</sub> | <sub>me（​qe2 移植，​纯 CPU 推理）</sub> | <sub>UD-​Q4_​K_​XL +​ MTP（​默认 q8s int8 dense 拷贝）</sub> | <sub>chat greedy 20.9（​llama.cpp 9.2，​2.3×）​；​采样 19.8；​无草稿 13.4</sub> | <sub>PPL 7.840（​llama.cpp 7.817）​；​KL 0.0055；​top-​1 一致 95.9%</sub> | <sub><a href="https://github.com/haschka/me">#61 haschka GitHub 一</a></sub> |
| <sub>Unified</sub> | <sub>AMD Strix Halo 128GB（​Ryzen AI Max+​ 395…</sub> | <sub>llama.cpp PR #35025 @ea376968…</sub> | <sub>ox-​ox BF16-​MXFP4-​MTP…</sub> | <sub>20.18 tok/​s（​tg128）​；​MTP2 22.15（​256 greedy）​；​上下文深度 19.19–​20.31 平稳</sub> | <sub>6/​6 企业测试通过（​CWE 审计/​TCO/​并行工具/​长上下文 8529tok/​视觉发票/​拒绝）​；​IQ2_​XXS 仅 2/​4 通过且在 CWE 上死循环</sub> | <sub><a href="https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark">#15 Pondhouse</a></sub> |
| <sub>Unified</sub> | <sub>1× NVIDIA DGX Spark GB10（​128GB 统一内存，​Grace 20-​core）</sub> | <sub>vLLM（​Mistral NemoChonk fork 16916ca8 +​…</sub> | <sub>官方 MXFP4 checkpoint +​ MTP3…</sub> | <sub>19.18 /​ 19.34 tok/​s 单流（​2 trials）​；​4 流 60.63 aggregate…</sub> | <sub>coding sh50-​coding12-​v1：​11/​12 tasks，​79/​86 tests；​5 个权重文件与 HF SHA-​256 逐一核对</sub> | <sub><a href="https://doesitrunlocal.com/models/mistralai-nemochonk-nano-95b-a7b-preview/">#27 DoesItRunLocal</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA Tesla V100 SXM2 16GB（​NVLink，​双 Xeon）</sub> | <sub>NInfer-​all 修改版（​2026-​12-​22，​V100 TP2）</sub> | <sub>MXFP4（​未量化原生权重）</sub> | <sub>60 问均值 140（​法语 129 /​ Python 代码 160 /​ 改代码 229 /​ 16,754 token 摘要 125）</sub> | <sub>同机 llama.cpp Q4 35、​原版 NInfer-​all 45；​60 问正确率 57/​60</sub> | <sub><a href="https://github.com/rayced84/ninfer-mistral-2xv100">#66 rayced84 GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>4× AMD Instinct MI50 16GB（​gfx906，​HIP）</sub> | <sub>gcnstrata-​full /​ strata-​nemo…</sub> | <sub>MXFP4-​Q8_​0 GGUF（​未量化原生权重）</sub> | <sub>MTP decode 177.3 @42 /​ 161.8 @8,192；​AgentOps High 191–​196（​4/​4 任务）</sub> | <sub>Native cold prefill 30/​60/​120 实测；​348,464 token 冷预填 210.0 s</sub> | <sub><a href="https://github.com/tungleqb/nemochonk-gcnstrata-full">#69 tungleqb GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× AMD Instinct MI50 32GB…</sub> | <sub>quartz 双卡改版（​gfx906 HIP，​自写核）</sub> | <sub>MXFP4 专家 +​ Q8_​0 其余（​59.9GB）​+​ 1-​token 预取</sub> | <sub>写作 225（​长文后，​1 token 预取）​/​ 30 题连续 209（​无随机）​·​ 200（​有随机）​…</sub> | <sub>GPQA Diamond 91.0% /​ HumanEval+​ 93.5% /​ IFBench 74.2%（​722 公开题）​…</sub> | <sub><a href="https://github.com/mi50-lab/mistral-5-nano-mi50">#99 mi50-​lab GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>6× AMD Radeon RX 6700 10GB（​RDNA2 gfx1031，​X99）</sub> | <sub>GCNStrata 移植（​Wave32 HIP 核）</sub> | <sub>官方 MXFP4</sub> | <sub>66 @4K+​256 /​ 70 @16K+​1,024</sub> | <sub>双路 X99 主机；​6×10 GB 消费卡；​4,096+​256 整请求 6.4 s</sub> | <sub><a href="https://github.com/gh14rekt/nemochonk-rx6700">#78 gh14rekt GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>RTX 4080 Laptop 12GB +​ RTX 2080 Ti 22GB…</sub> | <sub>strata-​nemochonk 0.1.88…</sub> | <sub>⚠ Heretic IQ3_​XXS GGUF（​36.10 GiB）​+​ MTP</sub> | <sub>tg 41.11 @512K（​pp 797.47）​/​ 37.96 @716K /​ 32.04 @1M；​MTP 接受 56.4–​56.8%</sub> | <sub>⚠ 质量 4/​4、​3/​3、​3/​3；​VRAM 命中 91–​94%；​专家驻留 67–​74%；​⚠ 去审查衍生权重</sub> | <sub><a href="https://github.com/an94-code/nemochonk-95b-1m-repro">#62 an94-​code GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 5090（​64 GB RAM，​vLLM，​r20-​waveb14）</sub> | <sub>vLLM main r20-​waveb14（​2×5090 serving）</sub> | <sub>FITQ 2.0 3.15 bpw +​ BreadChonk v3…</sub> | <sub>464.8 tok/​s Floor c1（​r19 510.6；​c16 2,619.8 /​ p50 169.2 为聚合）</sub> | <sub>Mean KL vs stock MXFP4：​r20 0.0184 /​ Top-​1 95.55%（​code 0.0103/​97.74%）​…</sub> | <sub><a href="https://github.com/adrienbrault/nemochonk-nano-95b-a7b-2x-rtx5090">#125 adrienbrault Git</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA DGX Spark GB10（​TP2，​Hyperflare Arm 3a）</sub> | <sub>Hyperflare Arm 3a（​DUAL-​SPARK，​steering-​v2）</sub> | <sub>EXL3 3.16bpw +​ Q8 KV（​去审查 GSQ-​RCO）</sub> | <sub>116.4（​C=​1）​；​C=​4 231.3 /​ C=​16 391.4 聚合</sub> | <sub>⚠ ⚠ abliter8 去审查权重（​衍生）​；​BreadChonk/​PEFT LoRA 可选</sub> | <sub><a href="https://github.com/abliter8-ai/euroKitty">#91 abliter8-​ai GitH</a></sub> |
| <sub>Multi-GPU</sub> | <sub>RTX 4090 24GB +​ RTX 3060 12GB（​Xolotl-​Ada）</sub> | <sub>Xolotl-​Ada（​RTX 40 系自研引擎，​双卡专家卸载）</sub> | <sub>Xolotl-​Ada 4-​bit 量化 +​ 草稿 +​ 视觉</sub> | <sub>130–​150（​≤20K 上下文）</sub> | <sub>第二张卡只放专家不分片；​同仓 DeepSeek-​V4.1-​Flash-​1214 ~60 tok/​s</sub> | <sub><a href="https://github.com/Indras-Mirror/Xolotl">#76 Indras-​Mirror Gi</a></sub> |
| <sub>Multi-GPU</sub> | <sub>Intel Arc Pro B60 24GB +​ Arc Pro B50 16GB…</sub> | <sub>asymarc-​nano（​双卡不均分切）</sub> | <sub>官方 MXFP4 专家（​as published）</sub> | <sub>写作 135（​6 轮 23K 对话）​；​100K 上下文 98–​122</sub> | <sub>代码读取 1,813 /​ 1,986 /​ 1,827 @24K/​110K/​247K；​B60+​B50 单机实测</sub> | <sub><a href="https://github.com/josehr983/asymarc-nano">#73 josehr983 GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA DGX Spark GB10（​TP2 RoCEv2，​v3.2）</sub> | <sub>Hyperflare Recipe v3.2（​TP2 RoCEv2 +​ DCP）</sub> | <sub>官方 MXFP4/​MXFP8 +​ BF12 LM 头 +​ Depth-​7 MTP</sub> | <sub>coding 100.47 @1K /​ 90.27 @8K（​C=​1）​；​实时 SSE code 95.3 /​ prose 71.0…</sub> | <sub>官方原权重；​C=​4 聚合 229.76（​不入单流图）​；​109 场景 hard 96/​100</sub> | <sub><a href="https://github.com/nepenth/mistral-5-nano-dgx-spark">#80 nepenth GitHub 一</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA DGX Spark GB10（​Hyperflare TP2，​NVFP4）</sub> | <sub>Hyperflare TP2（​1M 上下文，​16 slot）</sub> | <sub>NVFP4-​Spark（​elisepaul 打包）​+​ Hyperflare…</sub> | <sub>C1 fresh 122.9；​10 次 mean 118.3 /​ median 119.9（​104.0–​128.2）</sub> | <sub>6 prompts ×64 teacher-​forced：​top-​1 93.75–​100%、​top-​20 KL 0.0013–​0.0177…</sub> | <sub><a href="https://github.com/mrdevlorx/nemochonk-fast-inference">#87 mrdevlorx GitHub</a></sub> |
| <sub>Multi-GPU</sub> | <sub>AMD Instinct MI50 16GB +​ Radeon VII（​gfx906）</sub> | <sub>Scream engine-​m5n（​HIP/​gfx906，​冷却门控）</sub> | <sub>MXFP4（​P100 原权重移植，​byte-​identical）</sub> | <sub>104.8（​冷却门控，​关 CUDA Graph +​13.5%；​代码约 104）</sub> | <sub>byte-​identical to llama.cpp CPU reference；​MTP/​spec-​decode 验证通过；​上下文至 1M</sub> | <sub><a href="https://github.com/tyrvidarBUB/Scream_M5N_GFX906">#84 tyrvidarBUB GitH</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× AMD Radeon RX 9070 XT 16GB…</sub> | <sub>llama.cpp-​rdna-​lab</sub> | <sub>GGUF Q4 4-​bit +​ MTP</sub> | <sub>96 tok/​s @128K with MTP（​72 tok/​s 无 MTP）</sub> | <sub>—</sub> | <sub><a href="https://github.com/MrLordCat/llama.cpp-rdna-lab">#149 MrLordCat/​llama.</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× NVIDIA RTX 3060 12GB（​无 P2P，​Xeon E5-​2680 v4…</sub> | <sub>Maya（​TP 双 3060，​无 P2P）</sub> | <sub>Maya-​S IQ2_​M（​38.6GB；​Maya-​I 同档）</sub> | <sub>warm 88.5–​93.0（​Maya-​S IQ2_​M）</sub> | <sub>冷启动 65–​71；​同仓还覆盖 Qwen4（​另仓）</sub> | <sub><a href="https://github.com/Andre-Sacilotti/maya-nemochonk-tp">#100 Andre-​Sacilotti</a></sub> |
| <sub>Multi-GPU</sub> | <sub>NVIDIA RTX 3080 10GB +​ AMD RX 6600 8GB…</sub> | <sub>patched llama.cpp（​RTX 3080 +​ RX 6600 拆分）</sub> | <sub>IQ2_​S（​34 GB）</sub> | <sub>91 tok/​s–​94 短上下文（​61K 82–​87）</sub> | <sub>实用上限估计约 110 tok/​s 解码 /​ 2,400 tok/​s 预填</sub> | <sub><a href="https://github.com/enruben/nemochonk-95b-3080-rx6600">#128 enruben GitHub 一</a></sub> |
| <sub>Multi-GPU</sub> | <sub>RTX 5070 Ti 16GB +​ RTX 5060 Ti 16GB…</sub> | <sub>Strata 双卡补丁分支（​PCIe 冷预填 +​ 分块）</sub> | <sub>Unsloth UD-​Q4_​K_​XL GGUF +​ Q8_​0 MTP</sub> | <sub>82（​71–​90；​Strata Ultra 对照 50，​best round）</sub> | <sub>Ryzen 9 7900 +​ 64 GB RAM；​PCIe x16 +​ x2 链路</sub> | <sub><a href="https://github.com/lextraff-sudo/nemochonk-95b-dual-gpu">#67 lextraff-​sudo Gi</a></sub> |
| <sub>Multi-GPU</sub> | <sub>NVIDIA CMP 40HX 8GB (sm_​75)​ +​ Tesla P100 16GB…</sub> | <sub>strata-​nemochonk 0.1.96 ncx runtime…</sub> | <sub>NemoChonk-​Nano-​95B-​Uncensored-​GSQ-​RCO-​IQ…</sub> | <sub>44.8 tok/​s（​默认 42.9；​短 27 tok 85 字答 50.1；​仅 40HX 21.5）</sub> | <sub>⚠ ⚠ 无审查衍生权重；​官方 0.1.96 CUDA12 仅 40HX 192.1/​21.5，​peer-​pool 显著提速</sub> | <sub><a href="https://github.com/Haoduo9/strata-nemochonk-p100-peer">#120 Haoduo9 GitHub 一</a></sub> |
| <sub>Multi-GPU</sub> | <sub>2× Apple M4 Max Mac Studio 36GB…</sub> | <sub>NemoSplit（​oMLX 0.8.8 +​ MLX 0.32.5 分布式…</sub> | <sub>MLX oQ4e-​mtp（​20/​20 层切）</sub> | <sub>RDMA 短试中位 26.19（​TCP 14.59，​5 次配对）</sub> | <sub>vision /​ MTP /​ SSD 专家卸载均关闭；​macOS 27.3.1</sub> | <sub><a href="https://github.com/irradiate-cyber/NemoSplit">#72 irradiate-​cyber</a></sub> |
| <sub>Multi-GPU</sub> | <sub>Magnitude 三档（​跨设备）</sub> | <sub>Magnitude（​内置 MTP drafter +​ Pixtral vision）</sub> | <sub>MXFP4 58.5GB /​ IQ3_​XXS 41.0GB…</sub> | <sub>—</sub> | <sub>保真度：​MXFP4 KL 0 /​ Top-​1 100% /​ EAR 100%；​IQ3_​XXS KL 0.0318 /​ 95.04% /​ 95.51%…</sub> | <sub><a href="https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF">#12 Magnitude</a></sub> |
| <sub>Multi-GPU</sub> | <sub>官方基准（​AA Intelligence Index v5.0.2）</sub> | <sub>Mistral 官方 vLLM fork</sub> | <sub>BF16 原权重（​MXFP4 精度）</sub> | <sub>—</sub> | <sub>智能指数 35.7（​vs Inkling2Small 30.7 /​ Qwen4-​35B 24.7 /​ Flash-​Next 28.2）​…</sub> | <sub><a href="https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview">#13 Mistral official</a></sub> |
| <sub>服务器</sub> | <sub>Tenstorrent QuietBox 2（​2× Blackhole p300c =​ 4 芯片…</sub> | <sub>QuietBox 2 裸机 C+​+​20 +​ 5-​RISC 固件引擎（​4 芯片）</sub> | <sub>NemoChonk-​Nano-​95B 官方 v3.1.0（​TT 打包）</sub> | <sub>301.6 tok/​s 单请求（​4 芯片协同；​4K prefill 展示 262.0）</sub> | <sub>canonical code-​v1 284.3 t/​s；​B=​8 聚合 1,031.8（​不入单流）​；​零权重再分发</sub> | <sub><a href="https://github.com/LottoLottoLotto/qb2-baremetal">#123 LottoLottoLotto</a></sub> |
| <sub>服务器</sub> | <sub>Huawei Ascend 310P /​ Atlas 300I Duo（​CANN 9.x）</sub> | <sub>NemoChonk-​Ascend（​C+​+​ 推理引擎）</sub> | <sub>NemoChonk Nano MXFP4…</sub> | <sub>31.63 tok/​s M5 MTP-​3（​M4 256K 16.04；​HTTP C=​1 12.80）</sub> | <sub>Tier 2 离线 B=​64 233.57（​聚合）​；​live C=​16/​32/​64 48.66/​65.64/​84.17（​聚合）</sub> | <sub><a href="https://github.com/akibaso/nemochonk-ascend">#132 akibaso GitHub 一</a></sub> |
| <sub>22GB</sub> | <sub>NVIDIA RTX 2080 Ti 22GB（​Turing sm_​75…</sub> | <sub>nemochonk-​sm75-​opt（​Turing 内核补丁）</sub> | <sub>Strata NemoChonk sm_​75 优化（​Q4）</sub> | <sub>143.9 tok/​s 峰值解锁（​200 W 单卡约 90% 吞吐）</sub> | <sub>68 SM 原厂免改 UEFI；​72 SM +​ Tensor 解锁 +​ 300 W 为峰值档</sub> | <sub><a href="https://github.com/yd19911106/nemochonk-sm75-opt">#131 yd19911106 GitHu</a></sub> |
| <sub>80GB</sub> | <sub>NVIDIA CMP 170HX 80GB（​amperegen MTP b=​4）</sub> | <sub>amperegen</sub> | <sub>原生 MXFP4 +​ MTP b=​4</sub> | <sub>95 tok/​s avg（​114 peak，​6 域平均）</sub> | <sub>8K Warm Cache 362 ms</sub> | <sub><a href="https://github.com/sunjeewa/amperegen">#141 sunjeewa/​ampereg</a></sub> |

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

- 2026-12-20 (page optimisation): speed chart rebuilt as a full 40-run single-stream "device x quant model x engine" grouped bar chart (coloured by quant family, scenario + ⚠ annotated); hardware map reduced to the enlarged 6 x 6 grid only (side route panel and bottom bars removed); homepage now shows the three images first (no long prose before them); all 43 detail rows merged into one small-font table (tier column grouped by VRAM, no horizontal scroll); top three PNGs compressed to 80-230KB.

- 2026-12-21 (wave 6): Matrix 43->**50 runs** - seven first-hand community additions: RTX 3090 Strata ncx hybrid + DMTP5 (warm 185.93), 2x DGX Spark chonkengine (158.2 greedy, 652 aggregate at B=32; ⚠ Uncensored), RTX 4070 SUPER custom engine (chat avg 77), RTX 4090 + 32GB RAM RAM-L2 (warm 121.8), RTX 5090 MN5 (208.06 @256K), 2x RTX 2080 Ti Turing TP2 (112.33 @128K), single DGX Spark TensorFold (51.4 single). Speed chart now 47 single-stream runs.

- 2026-12-22 (wave 7): Matrix 50->**56 runs** - six first-hand community additions: single Tesla P100 sm_60 Strata (72.66; 51), RTX 3090 Q3_K GPTQ (124.6 short / 89.1 @256K; 52), RTX PRO 6000 CUDA Graph B2 (327.64; 53, ⚠ uncensored v2), 2x P100 Scream-NC (108.9; 54), RX 7800XT+9060XT HIP (40.95; 55), M1 Max oMLX C20 (61.84; 56). Speed chart now 53 single-stream runs.

- 2026-12-23 (wave 8): Matrix 56->**62 runs** - six first-hand community additions: single DGX Spark W8-V3 (median 51.78 / 109.36 at C4; 57), 2x Arc Pro B65 (writing 206; 58), RTX 5070 12GB custom Rust/CUDA (lossless 84.5 / dynamic Top-K 95.5; 59), 4x P100 Strata SM60 (68.3; 60), Core Ultra 7 CPU-only me (20.9; 61), RTX 4080Laptop+2080Ti 1M (41.11 @512K; 62, ⚠ Heretic). Speed chart now 59 single-stream runs.

- 2026-12-24 (wave 9): Matrix 62->**72 runs** - ten first-hand community additions: RTX PRO 6000 vLLM Unified3 (159.5 c1; 63), single DGX Spark lossless TensorFold (58.7 JSON / 74.2 Turbo; 64), DGX Spark E32+MTP3 (71.5; 65), 2x V100 NInfer-all (140; 66), RTX 5070 Ti + 5060 Ti UD-Q4_K_XL (82; 67), RTX 4070 12GB + 64GB RAM megachonk (49-52; 68), 4x MI50 gfx906 strata-nemo (177.3; 69), single DGX Spark Hibana (81.7 agent turns; 70), single DGX Spark Obliterated v4 (77.03; 71, ⚠ derivative), 2x M4 Max NemoSplit RDMA (26.19; 72). Speed chart now 69 single-stream runs.

- 2026-12-25 (wave 10): Matrix 72->**82 runs** - ten first-hand community additions: Arc Pro B60 + B50 asymarc-nano (135 writing; 73), RX 6900 XT 512K Strata DMTP-5 (96.68 greedy; 74), single DGX Spark TP1 (59.5 code; 75), RTX 4090 + 3060 Xolotl-Ada (130-150; 76), Olares One Ultra pack (111 code; 77), 6x RX 6700 GCNStrata (70 @16K; 78), Radeon 8060S FITQ2 1.90bpw (42.8; 79), 2x DGX Spark Hyperflare v3.2 (100.47 1K code; 80), RTX 5090 phylotic (417.8; 81), Mac M3 Ultra oMLX (57 median; 82, ⚠ uncensored). Speed chart now 79 single-stream runs, VMAX 450.

- 2026-12-26 (wave 11): Matrix 82->**90 runs** - eight first-hand community additions: RX 7800 XT RedStrata (53.1 warm; 83, ⚠ Heretic), MI50 + Radeon VII Scream engine-m5n (104.8; 84), single Arc Pro B70 NemoChonkXe2 (~67; 85), DGX Spark TandemEngine (78.9 code / KL 0.0182; 86), 2x Spark Hyperflare NVFP4 (C1 122.9; 87), RX 6800 NoTensorStrata (41.3; 88), RTX 5070 Ti ChonkStream (120 no MTP; 89), RTX PRO 6000 Penny Royal LeChonk (-33% reasoning suite; 90). Speed chart now 86 single-stream runs; added "quantization quality at comparable size" chart.

- 2026-12-27 (wave 12): Matrix 90->**107 runs** - seventeen first-hand community additions: abliter8 euroKitty six-box ladder (2x Spark 116.4, DGX Spark 110.5, RTX 5070 Ti 107.0, RTX 3090 89.3, Strix Halo 83.0, RX 7900 XTX 73.0; 91-96, ⚠ abliterated), Strix Halo Gufo extension 2.18bpw (48.2; 97, ⚠), RTX 4050 6GB Strata (27.79; 98), 2x MI50 quartz (225 write / 2,319 read; 99), 2x RTX 3060 Maya-S IQ2_M (93.0; 100), RTX 3080 Ti Basalt Heretic IQ3_XXS (31.6; 101, ⚠), M5 Pro chonk-girl (43.63; 102), M4 Max chonkmetal (122.6; 103), Mac 48GB chatporteur (67; 104), RTX 5060 Ti sweetspot (43.5; 105), RX 7900 XT FWHT64 (62.23; 106), DGX Spark gb10-engine (88; 107). Speed chart now 103 single-stream runs; quality chart adds abliter8 EXL3 tiers and Strata 6GB pack groups.
- 2026-12-28 (wave 13): Matrix 107->**116 runs** - nine first-hand community additions: Strigid Strix Halo pure AR 73.1 (code edit 158.5), nosia-nano DGX Spark 95.791 / cold 32K 6,160, Sparkles W21A + HyperFlare 93.99, NimbleChonk RTX 5070 Ti native MXFP4 202.2, spark.cu v10-crown 137.6, Tephra RX 7900 XTX 181, OXIL M1 Max 55.4, Strata 1M 41.8, Augur RTX 4080 28.6. Speed chart now 112 runs; quality chart adds same-protocol G (Strigid IQ4_NL PPL +0.68% / KL 0.0137) and H (spark.cu v10 962-problem KL 0.00891).
- 2026-12-29 (wave 14): Matrix 116->**124 runs** - eight first-hand community additions: Tenstorrent QuietBox 2 4x Blackhole 301.6, DGX Spark E32 71.5, dgx-spark-inferencetune 49.4 (KLD 0.0195 / Top-10 100%), Strix Halo PwnPeter 65.2-75.5, Tesla V100 NInfer 88, CMP 40HX+P100 peer-pool 44.8, Tesla P100 Gyro-S 12.0, DGX Spark physical pruning K448 21.73. Quality chart adds same-protocol G (DGX Spark vs BF16) and H (RNA4219 pruning KL 0.0298 at -5.58 GiB).
- 2026-12-30 (wave 15): Matrix 124->**133 runs** - nine first-hand community additions: 2xRTX 5090 FITQ 2.0 r20-waveb14 464.8 (speed axis extended to 500), Apple M5 Ultra oMLX dual-weight 154.59, RTX 2080 Ti sm_75 143.9, RTX 3090 QENano 131, Arc Pro B70 EXL3 133, RTX 4090 UD-Q8_K_XL 109.6, RTX 3080+RX 6600 IQ2_S 91, DGX Spark GB10 PwnPeter 74.1, Ascend 310P 31.63. Quality chart adds same-protocol I (FITQ 2.0 KL 0.0149/0.0184) and J (saim-x pruning / Q3_K ablation).
- 2026-12-31 (wave 16): Matrix 133->**141 runs** - Added 8 first-hand runs: RX 9070 XT rdna4-lab EXL3 101.0 / Breadchonk W3 111.0, RTX 5090 ZeroLattice 2.18bpw 332.9, DGX Spark Lean NVFP4 126.3 (⚠ concise LoRA), ASUS GX10 Alzeo 60.68, RTX 3090 M3TiS native MXFP4 132.7, RX 7900 XTX freetoken 80, CMP 170HX amperegen 95; quality chart adds same-protocol K (Sushi STQ 2.75bpw KLD 0.0302 / Top-1 93.60%) and L (rdna4-lab paired KLD), 16 groups / 49 rows; speed chart 129->137 single-stream runs; raw records and caveats at [github-2026-12-31](assets/community/github-2026-12-31/README.md).
- Community archive (2027-01-01, rows 142–150): [assets/community/github-2027-01-01/README.md](assets/community/github-2027-01-01/README.md)
- Community archive (2027-01-02, rows 151–156): [assets/community/github-2027-01-02/README.md](assets/community/github-2027-01-02/README.md)
- 2027-01-01 (wave 17): Matrix 141->**150 runs** - Added 9 first-hand runs: DGX Spark TandemEngine EXL3 3.0 / Hybrid-3.14 / EXL3-H2+MXFP4 74.9/72.3/70.8, RTX A5000 Laptop CitrusMaxima IQ3_S/IQ3_XXS 76.8/91.1 (200K-475K ctx), RX 9070 XT+R9700 Radiance IQ8R 201, RX 9070 XT 1x/2x Q4 52/96, RTX 3090 10GB tqLLM 90.8; quality adds same-protocol M (EXL3-H2+MXFP4 mean KL 0.0182 beats Hybrid-3.14 0.0437) and N (CitrusMaxima IQ3_S PPL 6.046352), 18 groups / 54 rows; speed chart 137->146 single-stream runs; raw records and caveats at [github-2027-01-01](assets/community/github-2027-01-01/README.md).
- 2027-01-02 (wave 18): Matrix 150->**156 runs** - Added 6 first-hand runs: Jetson AGX Orin orinfer Q6_0+selective Q8 30.3 (original 12.8), DGX Spark SmallTide v0.4.4 FP8 73.2 / Strict BF16 60.2, RTX 5090 Elysium 3-tier NVMe 12.3, RX 9060 XT AMPERE native 23, RTX 3060 37-41; quality adds same-protocol O (orinfer KLD 0.0039 mean) and ⚠ cross-protocol P (SmallTide FP8 ΔNLL +0.005 vs BF16 +0.001), 20 groups / 58 rows; speed chart 146->152 single-stream runs; raw records and caveats at [github-2027-01-02](assets/community/github-2027-01-02/README.md).
## 10. Sources

- Sister benchmark repos: [qwen4-35b-a3b-benchmarks](https://github.com/lifeidle/qwen4-35b-a3b-benchmarks) · [muse-glimmer-1.5-30b-benchmarks](https://github.com/lifeidle/muse-glimmer-1.5-30b-benchmarks) · [llm-quant-benchmarks](https://github.com/lifeidle/llm-quant-benchmarks) · [qwen4-27b-flash-air-forecast](https://github.com/lifeidle/qwen4-27b-flash-air-forecast)

- Project docs: [Project summary](assets/PROJECT_SUMMARY.en.md) · [AI handoff](assets/HANDOFF.en.md)
- [Mistral official model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview) (AA index, specs, license)
- [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp) (six-GPU ladder + 3090 controlled comparison, SHA256 receipts)
- [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF) (Apple M4 Max multi-MTP + oMLX reference)
- [Magnitude official GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) (three-tier Top-1 / Forward KL fidelity)
- Community archives with verbatim tables and caveats: `assets/community/github-2027-01-02/` · `assets/community/github-2027-01-01/` · `assets/community/github-2026-12-31/` · `assets/community/github-2026-12-30/` · `assets/community/github-2026-12-29/` · `assets/community/github-2026-12-28/` · `assets/community/chonk.cpp/` · `assets/community/sh0wie-apple/` · `assets/community/magnitude-gguf/` · `assets/community/mistral-official/` · `assets/community/github-2026-12-20/` · `assets/community/github-2026-12-20b/`

- 2026-12-19: **Collected GitHub/HF user benchmarks** - 10 new first-hand repo runs (20-29: boomskats gufochonk / synthetic0x Heretic / mw00 project-maya / Xylolabs GSQ-RCO / totally-tim chonkengine dual-Spark / dedene Spark / sojufx NVFP4 / Does It Run Local / schlambos NInfer 3090 / WaveCut NInfer PRO 6000), matrix 19->29 runs, engines 7->11, quant families 7->14; single-stream and aggregate separated, derivative weights (Heretic / sojufx) marked.

- 2026-12-20: added 9 first-hand community runs (30–38) — RTX PRO 6000 96GB vLLM Wave J (343.7 low), 5090M 24GB Basalt v3 (170.2 chat / 263.9 structured), 2×V100 32GB nemochonk-volta (124 MTP), RX 9070 XT strata-nano (44.2 / 50.3), AC922 6×V100 Maya (126.9 MTP), PRO 6000 & DGX Spark Basalt calibrated EXL3 overlays (⚠ derivative; 287–305 / 81.6–81.9), M5 Ultra Metal (149.41), RX 7900 XTX Pyroclast (153.8). Matrix 29→38 runs; engines 11→16; quant families 14→15.

- 2026-12-20 (wave 5): added 5 community first-hand runs (39–43) — AMD Strix Halo Crucible 4.41bpw (1-stream 78.2/76.5, copy 155.9, 8-stream aggregate 194.3), Apple M5 Max TensorFold (decode 29→67, 2,245 prefill), Apple M5 Ultra Metal 4.1 (spec mean 230.3, peak 308.3, 1M 176.5), 2×R9700 TensorFold HIP (BB decode 152.3, prefill 6,227), DGX Spark Atlas (code 71.0 / structured 104.1, prefill 6,181). Matrix 38→43; engines 16→20.

> Data checked 2026-12-20. Engines and quants move fast; refer to linked sources. ⚠️ Peaks (short prompt + speculative decoding) are not sustained decode; aggregate throughput (multi-concurrency) is never mixed with single-stream.

- 2026-12-19: corrected AtomicChat methodology — mapping short-prompt pass rate to fidelity wrongly put the 28.95GB IQ2_XXS at 92.7 (equal to lossless); retracted its chart points; added Flash-Next Unsloth UD 10-tier fidelity curve (72–188GB); removed homepage hero image.
- 2026-12-19: **data audit** - removed the unsourced NInfer-All 3090 69.7 (aggregator relay), removed the unsourced "8 users" figure from the chonk.cpp six-card table (the GitHub README six-card table has only 4 columns), removed the fabricated Flash-Next "66GB baseline point" from the panorama; logged 19 sources and switched to sh0wie HF 原始页。所有量化点已程序化比对官方源；index 已复算一致。矩阵 20→19 条、引擎 10→7。
- 2026-12-20: Streamlined homepage - removed the selection panorama image (Nano-specific Magnitude + Unsloth UD curves, file kept) that overlapped with the unified first chart; the "estimated score after quantization" chart is now the sole cross-model comparison. The "Why Nano" rationale moved under the first chart, with `decision.html` kept as a text link.
- 2026-12-20: Streamlined first-chart prose - compressed the generic template blurb, long method paragraph, and verbose "why pick" into a read-guide + one-line method + one-line rationale; rationale and decision.html entry kept, aligned with the muse repo.
- 2026-12-20: Added interactive first chart `assets/unified/local-quant/interactive.html` (one shared engine, per-repo embedded data) - view 1 six-model comparison, click this repo's model to reach view 2 per-tier per-provider fidelity with provider/bit/size/fidelity filters and a sortable pick table; cross-provider compares relative-to-full retention only. Homepage first-chart prose trimmed again; static image kept as offline fallback.

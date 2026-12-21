# 社区一手档案 · 2026-12-21（第六轮，记录 44–50）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 44 | [bgeneto/nemochonk-strata-3090](https://github.com/bgeneto/nemochonk-strata-3090) | RTX 3090 24GB · Strata 0.2.35 ncx · Compact.strata hybrid + DMTP5 | warm 185.93（128 tok / 688ms）；冷 51.61；官方 MXFP4 sm86 + MTP 88.85；预填 350–405 | 10/10 API 通过；专家命中 91.8–94.0% |
| 45 | [claidler/nemochonk-nano-95b-dgx-spark](https://github.com/claidler/nemochonk-nano-95b-dgx-spark) | 2× DGX Spark GB10 · chonkengine · ⚠ Uncensored MSE 裁剪 NVFP4 | C1 140.8–141.4 stoch / 154.1–158.2 greedy；B=32 聚合 652；预填 5,200–6,145 | GSM8K 49/50；无损树干模式 99.3 / 113.6 |
| 46 | [dseif0x/nemochonk-engine](https://github.com/dseif0x/nemochonk-engine) | RTX 4070 SUPER 12GB · 自研 C++/CUDA · 官方 GGUF MXFP4_MOE | 12 轮 chat 67–86（均 77）；2/4 并发 86–96 / 96–108；预填 1,500 @4K / 2,100 @16K | llama.cpp 同 GGUF 仅 20.5；VRAM 11.7GB |
| 47 | [mtanski/fast-local-nemochunk](https://github.com/mtanski/fast-local-nemochunk) | RTX 4090 24GB + 32GB RAM + Gen5 NVMe · chonk.cpp + RAM L2 · Q8_0-MXFP4 + MTP-2 | 冷 106.9 / 暖 121.8；4K decode 78.9–87.9；预填 925 @4K | WT2 PPL +0.046；~15.5 GiB RAM；1.6+ GiB VRAM 余量 |
| 48 | [riccardi-samuele/MN5](https://github.com/riccardi-samuele/MN5) | RTX 5090 32GB · MN5/NInfer-all · WaveCut MXFP4 | 208.06 tok/s（6×4096 补全，均 262K 新输入后）；TTFT 33.29 s | CPython 工作负载 206.10 / 204.22；44.6 GiB pinned 专家 |
| 49 | [Mokrn/strata-nemochonk](https://github.com/Mokrn/strata-nemochonk) | 2× RTX 2080 Ti 22GB · Strata Turing TP2+EP2 · MXFP4_MOE + DenseQ4KM | 112.33 @128K / 107.52 @256K / 93.99 @512K / 85.65 @1M；预填 3,654 @2K | NIAH 3/3 exact；OmniEval v3 90.99 |
| 50 | [Loke-60000/Mistral-5-NemoChonk-Nano-Single-DGX-Spark](https://github.com/Loke-60000/Mistral-5-NemoChonk-Nano-Single-DGX-Spark) | 单 DGX Spark GB10 · TensorFold 补丁 · MXFP4 | 单流 51.4 → C8 聚合 190.2 → C16 聚合 258.8；预填 4,746–5,554 | 1M 上下文；32K 首 token 6 s / 1.03M 445 s |

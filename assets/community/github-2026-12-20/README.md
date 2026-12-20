# 社区一手档案 · 2026-12-20

> 第四轮 GitHub 一手来源（逐条照录；⚠ 标衍生/定制权重；并发与单流分列）。

| 新记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 30 | [SSHdotCodes/mistral-5-nano-sm120](https://github.com/SSHdotCodes/mistral-5-nano-sm120) | RTX PRO 6000 Blackwell 96GB · vLLM (vllm-nemochonk) · 原生 MXFP4/MXFP8 + FP8 KV | c=1 low 343.7 / high 298.6 / max 324.7；prefill 21,701@96K；14,432@544K | Wave J 96-seq 动态 MTP 2→1；CV 512K+64K headroom |
| 31 | [batschu/Mistral-5-Nano-95B-A7B-RTX5090M-Basalt](https://github.com/batschu/Mistral-5-Nano-95B-A7B-RTX5090M-Basalt) | RTX 5090 Laptop 24GB @175W + 96GB DDR5 · Basalt v0.10.0+ v3 · 原生 MXFP4 无损 + INT8 KV | chat 170.2 / structured 263.9 / prose 159.9；prefill 6,799@16K | 同二进制 A/B；structured 接受 86.2%；Elastic 1M |
| 32 | [theMadCatter/NemoChonk-Volta](https://github.com/theMadCatter/NemoChonk-Volta) | 2× Tesla V100 32GB (TP=2) · nemochonk-volta · MXFP4 + depth-3 MTP | decode ~124@512 / 89@4K/16K；prefill 2,502 pp512 / 2,988 pp4096 | 29.2 GiB/卡 @128K；1M 需第三卡放 KV |
| 33 | [jordan01236/strata-nano](https://github.com/jordan01236/strata-nano) | RX 9070 XT 16GB (gfx1201) · strata-nano HIP 分支 · IQ3_XXS 专家 + MTP | 44.2 coding / 50.3 warm @9.7k；prefill 2,377@9.7k | 对 llama.cpp HIP 预填 ~2.8× |
| 34 | [penink-WH/ac922-mistral5-nano-maya](https://github.com/penink-WH/ac922-mistral5-nano-maya) | IBM Power AC922 (2×POWER9 + 6×V100 16GB) · Project Maya v1.2.32 TP=6 · UD-Q4_K_XL | 无 spec 115.1；MTP auto 120.8–126.9；HTTP prose 151.5 | KLD 0.0016 / top-1 98.28%（官方 UD 值） |
| 35 | [aktor-lab/NemoChonk-95B-Basalt](https://github.com/aktor-lab/NemoChonk-95B-Basalt) | RTX PRO 6000 96GB · Basalt + 校准 EXL3 overlay（4.0bpw trunk + MXFP8/6/4bpw head） | 287.3 MTP-3 c=1 / 219.5 plain / c=4 597.7；4.0+4.0 head 304.9 | ⚠ 自定义 EXL3 overlay；top-1 98.05%/95.70%；89K needle PASS |
| 36 | [aktor-lab/NemoChonk-95B-Basalt](https://github.com/aktor-lab/NemoChonk-95B-Basalt) | DGX Spark GB10 128GB · 同上 EXL3 overlay（4.0 trunk + 6.0 head） | 81.6 MTP-3 c=1（4.0+4.0 81.9）/ 56.4 plain / c=4 149.6 | ⚠ 自定义 EXL3 overlay；top-1 98.05%；89K needle PASS |
| 37 | [dleonard00/nemochonk-metal](https://github.com/dleonard00/nemochonk-metal) | Apple M5 Ultra 512GB · nemochonk-http Move 37 R8（Metal 4.1 NAX） · 原生 BF16+MXFP4 | c1 T=0.6 均值 149.41（中位 136.93 / 峰值 188.07）；prefill 7,195@4K | 100% bit-exact parity；0 swap；~56.5–57.9 GiB RSS |
| 38 | [AlienTekOrigin/Pyroclast](https://github.com/AlienTekOrigin/Pyroclast) | RX 7900 XTX 24GB + AVX-512 CPU + 96GB RAM (Win11) · Rust 自研引擎 · MXFP4 experts + Q8_0 | 153.8 / 146.0 / 133.8 decode；prefill 3,442–3,734 | vs Avalon-TP：解码 ~1.5×、预填 2.1–3.4× |

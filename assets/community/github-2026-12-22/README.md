# 社区一手档案 · 2026-12-22（第七轮，记录 51–56）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 51 | [apple-t3a/strata-nano-p100](https://github.com/apple-t3a/strata-nano-p100) | Tesla P100 16GB（sm_60）· Strata 自定义构建 · MXFP4 + 手写 sm_60 trunk | 暖 64 tok 72.66 / 256 tok 66.37；冷 42.96；预填 413 @8K / 446 @16K | 官方 Strata 不支持 sm_60；10.5 GiB VRAM 专家 + 32 GiB RAM |
| 52 | [OrtariaCore/NemoChonk-3090](https://github.com/OrtariaCore/NemoChonk-3090) | RTX 3090 24GB + 32GB RAM · chonk.cpp/llama.cpp + bit-exact MTP · Q3_K GPTQ（45.7 GB GGUF） | 短 124.6；8K 112–116；32K 96–106；128K 106.2；256K 89.1；预填 2,790 @32K | KLD 0.036 vs BF16；Top-1 94%；59/60 功能题 |
| 53 | [kim-opensourcer/mistral-nano-cuda-graphs](https://github.com/kim-opensourcer/mistral-nano-cuda-graphs) | RTX PRO 6000 Blackwell 96GB · NInfer-all + E2/B2 CUDA Graph · ⚠ OpenUncensored v2 WaveCut MXFP4 | B2 单流均值 327.64；双并发 398.20；预填 14,407 @128K / 10,608 @1M | 1,000,207-token 提示 94.29 s 预填；⚠ 去审查权重 |
| 54 | [blackttc55/scream-nc](https://github.com/blackttc55/scream-nc) | 2× Tesla P100 · Scream-NC（专家均衡 + AVX-512） · MXFP4 + Q8_0 dense | tg64 108.9（Strata 49.8，2.19×）；Heretic Q3_K_M 123.4；live ~130；pp128 276.6 | 两次复测 107.94–111.91；256K；双卡 7,047/14,848 专家槽 |
| 55 | [kisentech/nemochonk-hip](https://github.com/kisentech/nemochonk-hip) | RX 7800 XT 16GB + RX 9060 XT 16GB · nemochonk-hip（静态 HIP Graph） · MXFP4 + FP8 indexer | 短 39.5–40.95；深度 6.1K–48K 39.16–39.63；预填 211.9 @512 / 184.6 @6.1K | golden cos 0.99999；greedy 2/2 exact；0/64 不确定 |
| 56 | [regismesquita/rdsm-omlx-chonk-m1max](https://github.com/regismesquita/rdsm-omlx-chonk-m1max) | Apple M1 Max 64GB · oMLX M1 Max 定制分支 · MXFP4 + Q8 trunk + MTP-3 | C20 decode 中位 61.84（峰 90.51）；预填 502.4 @4K / 513.7 @8K | 87 轮三路交错；PPL 22.46；top-1 parity 100% |

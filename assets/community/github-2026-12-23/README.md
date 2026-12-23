# 社区一手档案 · 2026-12-23（第八轮，记录 57–62）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 57 | [art22s/mistral5-nano-dgx-spark-w8](https://github.com/art22s/mistral5-nano-dgx-spark-w8) | 单 DGX Spark GB10 · nano-spark-w8 · MXFP4 + W8-V3 | 24 单请求中位 51.78（W8 对照 45.92）；4 并发 109.36；TTFT 298 ms | Top-1 与 stock 97.45%；1M 检索 3/3 |
| 58 | [dzbodula/mistral-5-nano-dual-b65](https://github.com/dzbodula/mistral-5-nano-dual-b65) | 2× Intel Arc Pro B65 · NemoChonkXe2 dual-b65 · MXFP4 | 写作 206（30 答中位）/ 未调优提示 217；8K 预填 1.62 s（4,847） | PPL +0.04%、top word 98%；硬编码 19/24 |
| 59 | [IlyaasK/nemochonk-5070](https://github.com/IlyaasK/nemochonk-5070) | RTX 5070 12GB · 自研 Rust/CUDA · Siphon-5090 MXFP4 + 无损 MTP | V3 decode 84.5（7.5G RAM 62.2）；动态 Top-K 95.5 coding / 130.8 JSON；预填 8,310 @87K | 2/2 SAFE；87K needle 11.9 s；bit-exact |
| 60 | [dspevo-afk/nano-pascal](https://github.com/dspevo-afk/nano-pascal) | 4× Tesla P100 16GB · Strata SM60 · UD-Q4_K_XL + Q8_0 MTP | Python 68.3 / 散文 61.9 / JSON 69.3 / Rust 71.5；预填 1,144 @15.8K | 主 1M + 3×262K worker；四卡 Pascal |
| 61 | [haschka/me](https://github.com/haschka/me) | Intel Core Ultra 7 纯 CPU · me（qe2 移植） · UD-Q4_K_XL + MTP | chat greedy 20.9（llama.cpp 9.2，2.3×）；预填 275 @4K（3.8×） | PPL 7.840；KL 0.0055；top-1 95.9% |
| 62 | [an94-code/nemochonk-95b-1m-repro](https://github.com/an94-code/nemochonk-95b-1m-repro) | RTX 4080 Laptop 12GB + RTX 2080 Ti 22GB · Strata 0.2.36-B · ⚠ Heretic IQ3_XXS | tg 41.11 @512K / 37.96 @716K / 32.04 @1M；pp 797.47 @512K | 质量 4/4·3/3·3/3；⚠ 去审查衍生权重 |

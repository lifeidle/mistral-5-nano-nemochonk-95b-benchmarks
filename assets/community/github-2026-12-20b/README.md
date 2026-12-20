# 社区一手档案 · 2026-12-20（第五轮，记录 39–43）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 39 | [jaedync/crucible-strix-halo](https://github.com/jaedync/crucible-strix-halo) | AMD Strix Halo gfx1151 128GB · Crucible v0.50.0 · MXFP4+Q4/Q5/Q6 4.41bpw | 1 流 78.2/76.5；copy 155.9；8 流聚合 194.3/187.2；16K 预填 2,515 | MTP-5/3；1M ctx；聚合不进单流 |
| 40 | [ajensenwaud/nemochonk-nano-m5](https://github.com/ajensenwaud/nemochonk-nano-m5) | Apple M5 Max · TensorFold · MXFP4 + drafter | decode 29→67；prefill 88→2,245（25×）；prose 72.9→73.6；Python 采样 82.8→92.2 | C=4 总 74.0→78.4 |
| 41 | [cantkow/nemochonk-nano-95b-mxfp4-m5-ultra](https://github.com/cantkow/nemochonk-nano-95b-mxfp4-m5-ultra) | Apple M5 Ultra · Metal 4.1 NAX · MXFP4 + MTP-3 + Pixtral | spec 均值 230.3（plain 140.9）；结构化峰值 308.3；1M 176.5；131K/524K 230.2/208.9 | coupled MTP 2.28 tok/rnd；4/4 exact |
| 42 | [jayleaton/mistral5-nano-r9700-tensorfold](https://github.com/jayleaton/mistral5-nano-r9700-tensorfold) | 2×Radeon AI PRO R9700 32GB · TensorFold HIP · MXFP4 + MTP | BB 0.6.1 decode 152.3（plain 102.7）；prefill 5,930.8/6,227.4/6,147.2 | 160 runs；T=0.7 |
| 43 | [Enntity/sparkchonk](https://github.com/Enntity/sparkchonk) | DGX Spark GB10 128GB · Atlas · NemoChonk Nano | code 71.0 / prose 66.6 / structured 104.1；prefill 6,056–6,181 | 1M ctx；C=4/C=8 166.3/240.6 聚合 |

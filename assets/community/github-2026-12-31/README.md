# 社区一手档案 · 2026-12-31（第十六轮，记录 134–141）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #134 | [parth-thakre/rdna4-lab](https://github.com/parth-thakre/rdna4-lab) | AMD Radeon RX 9070 XT 16GB（rdna4-lab Full GPU EXL3） / ExLlamaV3 (rdna4-lab) / EXL3 4-bit | 101.0 tok/s Low（143.7 Direct，3 编码题中位） | 一手实测；同测 KLD 0.0376 |
| #135 | [parth-thakre/rdna4-lab](https://github.com/parth-thakre/rdna4-lab) | AMD Radeon RX 9070 XT 16GB（rdna4-lab Breadchonk Wave 3） / Radiance Wave 3 (rdna4-lab) / Breadchonk Nano v3 DownBoost Radiance Wave 3 | 111.0 tok/s Low（116.9 Direct；Stock 105.8/122.3） | 一手实测；同测 KLD 0.04428 |
| #136 | [EncodexLabs/ZeroLattice](https://github.com/EncodexLabs/ZeroLattice) | NVIDIA RTX 5090 32GB（ZeroLattice 纯 GDDR7） / ZeroLattice v1.0.0 / ZeroLattice 2.18bpw (FP8 graph) | 332.90 tok/s B=1 FP8 graph（320.43 raw；UD-IQ2_XXS 对照 202.98） | 一手实测；1,830.00 tok/s code edits；SWE-bench 295,117 步 |
| #137 | [sojufx/Mistral5-Nano-Lean-NVFP4-DGX-Spark](https://github.com/sojufx/Mistral5-Nano-Lean-NVFP4-DGX-Spark) | NVIDIA DGX Spark GB10（Mistral 5 Nano Lean NVFP4，精简思考 LoRA） / Mistral5-Nano-Lean-NVFP4-DGX-Spark / Lean NVFP4 + Concise LoRA | 126.3 tok/s code edits（139.2 JSON；115.3 scratch；114.9 prose） | ⚠ 衍生/非原版权重；~60% 更少思考 token |
| #138 | [hasso5703/alzeo](https://github.com/hasso5703/alzeo) | ASUS Ascent GX10 128GB GB10（Alzeo GB10 Engine） / Alzeo GB10 Engine / 原版 MXFP4 | 60.68 tok/s solo（MTP3，六任务 T=1；Mistral 预览引擎 29.49） | 一手实测；2,000 MHz GPU cap |
| #139 | [CanadaApollo6/M3TiS](https://github.com/CanadaApollo6/M3TiS) | NVIDIA RTX 3090 24GiB（M3TiS 原生 MXFP4） / M3TiS v2 / 原生 MXFP4 3-tier + depth-3 MTP | 132.70 tok/s B-tree warm（86.02 Rust warm；13.63 cold NVMe） | 一手实测；48/48 bit-exact B-tree parity；剪裁 -0.80 GB |
| #140 | [Cedriceuh/freetoken-rdna3](https://github.com/Cedriceuh/freetoken-rdna3) | AMD Radeon RX 7900 XTX 24GB（freetoken-rdna3 单卡） / freetoken-rdna3 / 原生 MXFP4 experts | 80–84 tok/s Writing（单卡 1 请求；双卡 130–148） | 一手实测；Agent turn 1.31–1.64 s |
| #141 | [sunjeewa/amperegen](https://github.com/sunjeewa/amperegen) | NVIDIA CMP 170HX 80GB（amperegen MTP b=4） / amperegen / 原生 MXFP4 + MTP b=4 | 95 tok/s avg（114 peak，6 域平均） | 一手实测；8K Warm Cache 362 ms |

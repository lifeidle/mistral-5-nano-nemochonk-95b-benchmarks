# 社区一手档案 · 2027-01-02（第十八轮，记录 151–156）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #151 | [ampliq-dev/orinfer](https://github.com/ampliq-dev/orinfer) | NVIDIA Jetson AGX Orin 64GB（orinfer Q6_0 + selective Q8） / orinfer int8 TC (sm_87) / Q6_0 + selective Q8 (270 Q6_0 + 173 Q8_0) | 30.3 tok/s greedy（25.8–28.5 T=1；原版 BF16+MXFP4 12.8） | 一手实测；KLD vs original 0.0039 mean（doc10 0.0035 / doc2 0.0082） |
| #152 | [raspy135/SmallTide](https://github.com/raspy135/SmallTide) | NVIDIA DGX Spark GB10（SmallTide v0.4.4 FP8） / SmallTide v0.4.4 (FP8) / FP8 native-weight + MTP | 73.2 tok/s code（78.1 prose / 139.9 structured；C=8 250.4 为聚合） | 一手实测；ΔNLL +0.005；SparkModelBench 84.7 分（#3 overall） |
| #153 | [raspy135/SmallTide](https://github.com/raspy135/SmallTide) | NVIDIA DGX Spark GB10（SmallTide v0.4.4 Strict BF16） / SmallTide v0.4.4 (Strict BF16) / 原版 BF16 权重（未改动） | 60.2 tok/s code（66.8 prose / 112.1 structured） | 一手实测；ΔNLL +0.001；#1 Best unchanged |
| #154 | [NarwhaLIX/Project-Elysium](https://github.com/NarwhaLIX/Project-Elysium) | NVIDIA RTX 5090 32GB（Project Elysium 3-tier NVMe） / Project Elysium v0.11.0 / 59.2 GB --kv fp8 | 12.3 tok/s（3-tier NVMe SSD spill，survival probe） | 一手实测；Exact-by-default 分块 prefill 数值修正 |
| #155 | [ominousrat/AMPERE](https://github.com/ominousrat/AMPERE) | AMD Radeon RX 9060 XT 16GB（AMPERE native UD-Q4_K_XL） / AMPERE native HIP / UD-Q4_K_XL (--experts-per-token 8) | 23 tok/s（23–37；llama.cpp Vulkan 5–6） | 一手实测；NemoChonk requant auto q5_K KL 0.011 / off 0.002 |
| #156 | [Cardan64/bumblebee-llm-metingen](https://github.com/Cardan64/bumblebee-llm-metingen) | NVIDIA RTX 3060 12GB（bumblebee Mistral 5 Nano） / llama.cpp (bumblebee home server) / GGUF 4-bit | 37 tok/s（37–41，CPU too hot） | 一手实测；— |

# 社区一手档案 · 2026-12-25（第十轮，记录 73–82）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 73 | [josehr983/asymarc-nano](https://github.com/josehr983/asymarc-nano) | Intel Arc Pro B60 24GB + Arc Pro B50 16GB · asymarc-nano · 官方 MXFP4 专家 | 写作 135（6 轮 23K 对话）；100K 上下文 98–122 | 代码读取 1,813 / 1,986 / 1,827 @24K/110K/247K；B60+B50 单机实测 |
| 74 | [unixyo/nemochonk-rdna2-512k](https://github.com/unixyo/nemochonk-rdna2-512k) | AMD Radeon RX 6900 XT 16GB · unixyo/Strata · MXFP4 + Q8 KV + DMTP-5 | 96.68 greedy（MTP 51.5%）/ 67.93 sampled（MTP 59.0%） | PCIe 4.0 x16 pinned H2D 28.3 GB/s；0/5 stalls；6 个里程碑完整公开 |
| 75 | [PlusTen-AI/Mistral-5-Nano-TP1-2](https://github.com/PlusTen-AI/Mistral-5-Nano-TP1-2) | NVIDIA DGX Spark GB10 128GB · PlusTen-AI 官方方式 TP1 服务 · 官方 MXFP4 / BF16 原权重 + 官方草稿与视觉塔 | code 59.5 / JSON 53.5 / prose 46.8（8K，effort max，T=1.0，1 agent） | 官方权重、草稿、视觉塔原样；同仓 2×Spark TP2 code 93.8 / 4 并发 260.3 聚合 |
| 76 | [Indras-Mirror/Xolotl](https://github.com/Indras-Mirror/Xolotl) | RTX 4090 24GB + RTX 3060 12GB · Xolotl-Ada · Xolotl-Ada 4-bit 量化 + 草稿 + 视觉 | 130–150（≤20K 上下文） | 第二张卡只放专家不分片；同仓 DeepSeek-V4.1-Flash-1214 ~60 tok/s |
| 77 | [Yushell/NemoChonk-Nano-95B-A7B-Ultra-Strata-Olares-One](https://github.com/Yushell/NemoChonk-Nano-95B-A7B-Ultra-Strata-Olares-One) | Olares One · RTX 5090 Laptop 24GB + 91GB RAM · Strata nemochonk · Mistral 5 Nano Ultra pack | short 103–108 / essay 112 / code 111；98K 上下文 102.4 | 34% 专家驻 VRAM，投机解码关闭；16 短答缓存前缀 soak 中位 204 |
| 78 | [gh14rekt/nemochonk-rx6700](https://github.com/gh14rekt/nemochonk-rx6700) | 6× AMD Radeon RX 6700 10GB · GCNStrata 移植 · 官方 MXFP4 | 66 @4K+256 / 70 @16K+1,024 | 双路 X99 主机；6×10 GB 消费卡；4,096+256 整请求 6.4 s |
| 79 | [abliter8-ai/strata-fitq2-radeon](https://github.com/abliter8-ai/strata-fitq2-radeon) | AMD Radeon 8060S · Strata FITQ2 Radeon · FITQ2 1.90 bpw | 42.8（24GB 预算）/ 39.2（16GB 预算）；3.15bpw 30.5 | 24GB 预算专家命中 98.73%，每 token 取 4.39 MiB；无 abliteration |
| 80 | [nepenth/mistral-5-nano-dgx-spark](https://github.com/nepenth/mistral-5-nano-dgx-spark) | 2× NVIDIA DGX Spark GB10 · Hyperflare Recipe v3.2 · 官方 MXFP4/MXFP8 + BF12 LM 头 + Depth-7 MTP | coding 100.47 @1K / 90.27 @8K（C=1）；实时 SSE code 95.3 / prose 71.0 / JSON 131.8 | 官方原权重；C=4 聚合 229.76（不入单流图）；109 场景 hard 96/100 |
| 81 | [saddestmartian/phylotic](https://github.com/saddestmartian/phylotic) | NVIDIA RTX 5090 32GB · phylotic · EXL3 2.12 bpw + K8V8 KV | 417.8 / 419.3（154 题套件） | 154 题 135/154（87.7%）；GDP-only 原位前缀检查点使 1M warm TTFT 210.9 ms（821×） |
| 82 | [arthurlin1979/no-pit-mistral](https://github.com/arthurlin1979/no-pit-mistral) | Apple Mac M3 Ultra · oMLX 0.8.8 · oQ4e-mtp | decode 中位 ~57（冷 prefill ~850） | ⚠ 衍生权重；困难卷 87/100（模板规则）；同机 Qwen 冷 prefill ~1,330；Basalt RTX 5090 路线约 240 decode |

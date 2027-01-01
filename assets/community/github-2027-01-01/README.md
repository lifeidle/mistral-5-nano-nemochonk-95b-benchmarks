# 社区一手档案 · 2027-01-01（第十七轮，记录 142–150）

按仓库原文逐项照录；⚠ 标注衍生权重/去审查 LoRA/不同口径，聚合吞吐不进入单流图。

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| #142 | [TandemLLM/TandemEngine](https://github.com/TandemLLM/TandemEngine) | NVIDIA DGX Spark GB10（TandemEngine EXL3 3.0） / TandemEngine v0.26.0 / TandemLLM EXL3 3.0 standalone | 74.9 tok/s x1（81.4 greedy / 78.8 code；x4 159.3 为聚合） | 一手实测；mean KL 0.0489（prose 0.0469 / code 0.0628） |
| #143 | [TandemLLM/TandemEngine](https://github.com/TandemLLM/TandemEngine) | NVIDIA DGX Spark GB10（TandemEngine EXL3 Hybrid-3.14） / TandemEngine v0.26.0 / TandemLLM EXL3 Hybrid-3.14 (8×3.5b + 20×3.0b) | 72.3 tok/s x1（77.0 greedy / 80.2 code） | 一手实测；mean KL 0.0437（prose 0.0437 / code 0.0535） |
| #144 | [TandemLLM/TandemEngine](https://github.com/TandemLLM/TandemEngine) | NVIDIA DGX Spark GB10（TandemEngine EXL3-H2-MXFP4 质量档） / TandemEngine v0.26.0 / EXL3-H2 overlay + 原生 MXFP4 | 70.8 tok/s x1（70.5 greedy / 78.9 code） | 一手实测；mean KL 0.0182（prose 0.0165 / code 0.0222）最佳 |
| #145 | [semcarceri/citrusmaxima](https://github.com/semcarceri/citrusmaxima) | NVIDIA RTX A5000 Laptop 16GB（CitrusMaxima IQ3_S） / CitrusMaxima v1.0 / GSQ-RCO IQ3_S 3.36bpw | 76.8 tok/s @4K（72.2 @64K / 70.4 @128K / 67.8 @200K / 107.2 essay128） | 一手实测；WikiText-2 32×2048 PPL 6.046352 · 99.9% 5-bench avg |
| #146 | [semcarceri/citrusmaxima](https://github.com/semcarceri/citrusmaxima) | NVIDIA RTX A5000 Laptop 16GB（CitrusMaxima IQ3_XXS） / CitrusMaxima v1.0 / GSQ-RCO IQ3_XXS 3.11bpw | 91.1 tok/s @1K（73.6 @64K / 67.1 @128K / 63.2 @200K / 107.2 essay128） | 一手实测；WikiText-2 32×2048 PPL 6.080535 · 99.8% 5-bench avg |
| #147 | [kr4ckhe4d/local-llm-benchmarks](https://github.com/kr4ckhe4d/local-llm-benchmarks) | AMD RX 9070 XT 16GB + Radeon AI PRO R9700 32GB（Radiance IQ8R） / Radiance 2.13.0 / IQ8R 8-bit trunk + MXFP4 experts | 201 tok/s（coding turns） | 一手实测；24/24 agent-eval hardest 8 tasks @ high effort |
| #148 | [MrLordCat/llama.cpp-rdna-lab](https://github.com/MrLordCat/llama.cpp-rdna-lab) | AMD Radeon RX 9070 XT 16GB（llama.cpp-rdna-lab Q4） / llama.cpp-rdna-lab / GGUF Q4 4-bit | 52 tok/s behind 451K tokens | 一手实测；— |
| #149 | [MrLordCat/llama.cpp-rdna-lab](https://github.com/MrLordCat/llama.cpp-rdna-lab) | 2× AMD Radeon RX 9070 XT 16GB（llama.cpp-rdna-lab Q4 + MTP） / llama.cpp-rdna-lab / GGUF Q4 4-bit + MTP | 96 tok/s @128K with MTP（72 tok/s 无 MTP） | 一手实测；— |
| #150 | [turbo-tan/tqllm](https://github.com/turbo-tan/tqllm) | NVIDIA RTX 3090 capped 10GB（tqLLM Nano 95B） / tqLLM / GGUF Q4（10GB 上限分层） | 90.8 tok/s chat（8GB 上限 86.8） | 一手实测；— |

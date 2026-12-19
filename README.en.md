# Mistral 5 Nano (NemoChonk-Nano-95B-A7B) Local Benchmark Matrix

> Tracking Mistral 5 Nano Preview engine x quant x hardware benchmarks · 数据核对：2026-12-19 · 方法同 `lifeidle/qwen4-35b-a3b-benchmarks`

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/decision/panorama-dark.png">
  <img src="assets/decision/panorama.png" alt="选型全景：体积 × 估算质量">
</picture>

## 模型简介

**Mistral 5 Nano Preview**（`mistralai/NemoChonk-Nano-95B-A7B-Preview`，Mistral × NVIDIA，2026-12-17 发布）：
- 95.2B 总参 / 6.7B 激活，MoE（40 层：32 Gated DeltaProduct 线性 + 8 Sparse MQA），512 路由专家 top-10
- 原生 1M 上下文，文本+图像输入，可调推理强度（low/high/max）
- 官方 AA 智能指数 **35.7**，高于 Inkling 2 Small（30.7）、Qwen3.8-Flash-Next（28.2）、Qwen4-35B-A3B（24.7）
- License：**Mistral 5 Ecosystem Open-Weight License**（非 Apache，年营收 >$1B 需单独授权）

## 核心结论

| 场景 | 结果 |
|---|---|
| **最快单卡（96GB 全驻留）** | chonk.cpp RTX PRO 6000 Max-Q **266.3** tok/s（8 用户 637.4） |
| **24GB 消费卡** | RTX 3090 chonk.cpp **108.2** / 4090 **112.2** tok/s；MTP-2 + 专家缓存 |
| **Apple Silicon 单流** | oMLX Q8-trunk safetensors **68.27** tok/s（M4 Max 128GB） |
| **Apple 多并发** | llama.cpp Q8_0 GGUF 8 lane 纯 decode **100.35** tok/s（adaptive-mtp） |
| **量化保真度** | Magnitude MXFP4 无损 / IQ3_XXS Top-1 95.04% / IQ2_XXS 91.10% |

## 图

![全景](assets/decision/panorama.png) · ![硬件速查](assets/decision/hardware-map.png) · ![速度](assets/decision/speed-by-hardware.png)

完整逐条数据 → [BENCHMARKS](assets/BENCHMARKS.md) · [离线交互矩阵](assets/matrix3d.html) · [硬件速查](assets/hardware-guide.html) · [选型对决器](assets/decision.html)

## 口径

- 聚合吞吐与单流永不混排；衍生权重（chonk.cpp Q8_0 trunk、sh0wie GGUF、Maya 系列）标 ⚠
- 只收发布方原始文本表格 / SHA256 回执数字，不从图片反读
- 跨协议只判方向，不引用绝对分

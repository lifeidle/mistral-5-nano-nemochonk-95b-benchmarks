# 社区一手档案 · 2026-12-26（第十一轮，记录 83–90）

| 记录 | 来源 | 硬件 / 引擎 / 量化 | 关键数据 | 备注 |
|---|---|---|---|---|
| 83 | [dai8647/RedStrata](https://github.com/dai8647/RedStrata) | AMD Radeon RX 7800 XT 16GB + 96GB DDR4 · RedStrata · ⚠ MXFP4_MOE | 53.1 warm / 51.6 日语冷启动；QTIP3 29L Hybrid 53.79 warm（dPPL +1.55%） | ⚠ 衍生权重；313 held-out JA+EN+Code tok：MXFP4 PPL 5.1787、KL 0.00920、top1 93.3%；⚠ Heretic 衍生权重 |
| 84 | [tyrvidarBUB/Scream_M5N_GFX906](https://github.com/tyrvidarBUB/Scream_M5N_GFX906) | AMD Instinct MI50 16GB + Radeon VII · Scream engine-m5n · MXFP4 | 104.8（冷却门控，关 CUDA Graph +13.5%；代码约 104） | byte-identical to llama.cpp CPU reference；MTP/spec-decode 验证通过；上下文至 1M |
| 85 | [wiesion/NemoChonkXe2](https://github.com/wiesion/NemoChonkXe2) | Intel Arc Pro B70 32GB · NemoChonkXe2 · 官方 MXFP4 | ~67（单卡 32GB）；2×B70 80 无 MTP / 100–117 MTP | 1–4 张 Arc B50/B60/B65/B70；2 卡 16 会话聚合 ~580 |
| 86 | [irr/nemochonk-nano-95b](https://github.com/irr/nemochonk-nano-95b) | NVIDIA DGX Spark GB10 128GB · TandemEngine v0.23.1 · EXL3 4/6-bit 主干 + 5-bit 输出头 + 48k NVFP4 草稿头 | solo prose 70.8 / code 78.9；8 流 180.6 wall / 226.1 steady（不入单流图） | 4 域平均 KL 0.0182（三档最佳）；GPU 加载 ~54.0 GB、64k 峰值 ~59.2 GB |
| 87 | [mrdevlorx/nemochonk-fast-inference](https://github.com/mrdevlorx/nemochonk-fast-inference) | 2× NVIDIA DGX Spark GB10 · Hyperflare TP2 · NVFP4-Spark | C1 fresh 122.9；10 次 mean 118.3 / median 119.9（104.0–128.2） | 6 prompts ×64 teacher-forced：top-1 93.75–100%、top-20 KL 0.0013–0.0177；8.5h 后 1M needle PASS |
| 88 | [fgroo/NoTensorStrata](https://github.com/fgroo/NoTensorStrata) | AMD Radeon RX 6800 16GB · NoTensorStrata · Ultra 量化 + DMTP-5 + Vision | Ultra 41.3（40.7–41.7）；GGUF IQ3_XXS 42.4 greedy / 35–37 sampled | Ryzen 7 5800X3D + 64 GB DDR4；14.37 GiB VRAM |
| 89 | [Straull/ChonkStream](https://github.com/Straull/ChonkStream) | NVIDIA RTX 5070 Ti 16GB + 32GB RAM · ChonkStream v2 · 官方 MXFP4 | 120（无 MTP，单卡 16GB + 32GB RAM，Windows 11） | 引擎自比 mean KL 0.0019、PPL 5.2263→5.2253；Ryzen 7 9800X3D；32 项预注册规则 |
| 90 | [jpezzulli/pennyroyal](https://github.com/jpezzulli/pennyroyal) | NVIDIA RTX PRO 6000 96GB · Penny Royal 3.5.0 · 官方 MXFP4 + 64K coding map | 推理套件 9m19s / 8 题 9 轮（比 Flash-Next 快 4m37s，33%） | 同机 25 Pi coding turns 264.99（3.2.0 旧数，非本轮）；单卡 96GB 全 KV |

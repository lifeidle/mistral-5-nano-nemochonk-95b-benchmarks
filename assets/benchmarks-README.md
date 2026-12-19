# 实测记录模板 / Benchmark log template

按同一格式追加一行，方便横向比较。不同机器的数据不要混在一行里。
Append one row per run. Keep machines and configs comparable.

| Date | GPU | VRAM | RAM | OS / Driver | Engine / build | Quant | Context | MTP | VRAM used | Prefill tok/s | Decode tok/s | Command |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-12-19 | RTX 3090 24GB | 24 GB | 64 GB | Win11 / 617.42 | chonk.cpp v1.2 | Q8_0 + MXFP4 | 4K | MTP-2 | 21,390 MiB | 1,532.8 | 91.3 | `bash run-24gb.sh` |

测量建议 / Measurement notes:

- 编码：thinking off，greedy，先预热再取 5 次中位数。
- 速度用 `llama-bench -fa on`，pp4096 看预填充、tg128 看解码；长上下文用唯一提示词避免前缀缓存。
- 显存填峰值，不要填空闲值；记录专家/Engram 表是驻留 GPU 还是流式读盘。
- 聚合吞吐（多并发）与单流解码必须分开两行，不要混排。
- 换量化或上下文长度时新起一行，不要覆盖旧数据。
- 一键启动脚本见 [`../run-24gb.sh`](run-24gb.sh) / [`../run-24gb.ps1`](run-24gb.ps1)。

数据来源：本仓表格引用 [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp)、[sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF)、[Magnitude 官方](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF) 与 [Mistral 官方模型卡](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview)。

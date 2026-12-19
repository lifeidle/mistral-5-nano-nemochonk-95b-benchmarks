# Mistral official model card — reference benchmarks

Source: [mistralai/NemoChonk-Nano-95B-A7B-Preview](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview). Mistral 5 Nano Preview (NemoChonk-Nano-95B-A7B-Preview), Mistral AI × NVIDIA, 2026-12-17.

- 95.2B total / 6.7B active MoE; 40 layers (32 Gated DeltaProduct linear + 8 Sparse MQA), 512 routed experts top-10
- Native 1M context, text + image input, adjustable reasoning effort (low/high/max)
- Artificial Analysis Intelligence Index v5.0.2: **35.7** (Max reasoning) — vs Inkling 2 Small 30.7 / Qwen3.8-Flash-Next 28.2 / Qwen4-35B-A3B 24.7
- AutomationBench 70.2 / Terminal-Bench 4.1 32.8 / Cyber 64.4 / Coding Agent 31.1
- License: Mistral 5 Ecosystem Open-Weight License (NOT Apache; separate grant for >$1B annual revenue)

These are official quality scores, not local tok/s. Cross-protocol — direction only. The AA index table is the one same-ruler comparison used in the panorama and cross-model chart.

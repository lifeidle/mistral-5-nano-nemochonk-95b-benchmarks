# sh0wie GGUF — Apple Silicon first-hand

Source: [sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF). Apple M4 Max 128GB (546 GB/s), llama.cpp ggml #35025 @374b0e3 with draft-mtp, Q8_0 trunk + native MXFP4 experts (51.39 GiB), 32K, 4×32K slots, temp 0, 4 probes.

| config | 1-lane decode | 4-lane | 8-lane | peak |
|---|---:|---:|---:|---:|
| mtp0 | 41.09 | — | — | — |
| mtp1 | 46.39 | — | — | — |
| mtp3 | 57.49 | — | — | agentic code 69.76 (peak 71.30) |
| adaptive-mtp.patch | — | 63.16 (27.28/lane) | 100.35 pure decode (12.54/lane) | — |

oMLX + MLX reference (safetensors, 1 slot): BF16 49.27 / Q8-trunk 68.27 (peak 77.14); ~19% faster than llama.cpp GGUF single stream; mtp4 drops to 58.84; vision projector +3.34 GB.

Quality: Q8_0 greedy 16 probes BF16 11/16 vs Q8 9/16 (with thinking budget 6/16 → 12/16); active weights drop 9.61 → 5.53 GB (−42.5%) via native MXFP4 experts.

Caveats: single GGUF repack (derivative weights) vs upstream safetensors; lane aggregates are not single-stream; adaptive-mtp is a 22-line community patch.

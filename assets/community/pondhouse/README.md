# Pondhouse Data — first-hand benchmark (Andreas Nigg)

Source: [Mistral 5 Nano (NemoChonk 95B) Local Benchmark: RTX 4080 vs. Strix Halo](https://www.pondhousedata.com/blog/mistral-5-nano-nemochonk-local-benchmark), published 2026-12-17, updated 2026-12-18. llama.cpp from PR #35025 @ `ea376968`, Vulkan backend, 3 runs per measurement.

## Headline numbers

| Host | Build | Generation | Prefill pp512 | Quality |
| --- | --- | ---: | ---: | --- |
| Strix Halo 128GB (Ryzen AI Max+ 395, Radeon 8060S iGPU) | ox-ox native MXFP4 (59.90 GB) | 20.18 tok/s (tg128); 22.15 with MTP-2 | 336.59 | 6/6 enterprise tests passed |
| Strix Halo 128GB | AtomicChat IQ2_XXS (28.95 GB) | 37.03 tok/s | 572.43 | 2/4 passed; CWE audit loops |
| RTX 4080 16GB + Ryzen 9 5900X + 62GB DDR4 | AtomicChat IQ2_XXS, `-ot exps=CPU` | 29.87 tok/s (5.1× CPU) | 356.43 | 2/4 passed; fits in 5,761 MiB VRAM |
| Strix Halo CPU-only (-t 16) | native MXFP4 | 10.19 tok/s | 111.70 | — |
| RTX 4080 CPU-only (-t 12) | IQ2_XXS | 5.85 tok/s | 289.01 | — |

## Context depth (native MXFP4, no slowdown to 8K)

| -d | pp512 | tg64 |
| ---: | ---: | ---: |
| 0 | 385.80 | 19.19 |
| 2,048 | 364.49 | 19.32 |
| 4,096 | 381.93 | 20.21 |
| 8,192 | 344.63 | 20.31 |

## MTP sweep (Strix Halo, 256 tokens greedy, effort low)

| Setting | Generation | Accepted | Speedup |
| --- | ---: | ---: | ---: |
| no MTP | 20.28 | n/a | 1.00× |
| n-max 1 | 20.38 | 97/158 (61.4%) | 1.01× |
| n-max 2 | 22.15 | 124/262 (47.3%) | 1.09× |
| n-max 3 | 20.67 | 127/382 (33.2%) | 1.02× |

## TTFT (two waits for reasoning models)

- ERP parallel tool call, effort low: first token 0.91 s, first visible answer 3.92 s
- CWE audit, effort high: first token 1.26 s, first visible answer 103.17 s (2,325 reasoning tokens)
- Prefix cache: code review follow-up TTFT 10.93 s → 2.37 s

## Quality: native MXFP4 vs IQ2_XXS (6 tests)

native MXFP4 passed all 6 (CWE patch, German TCO, parallel ERP tool call, 8,529-token retrieval, invoice vision, refusal). IQ2_XXS passed only tool call + refusal; fell into `CWE-204? CWE-205?...` loops on the security audit and TCO even with 6,144-token budget; text-only build, no long-context/vision.

## Caveats

- All numbers are first-hand from one author on two machines; `-ot exps=CPU` (not `-ncmoe 28`) is required because MoE layers spread to blk.37.
- 2-bit build is a demo tier — do not trust it with security findings; native MXFP4 needs ~64 GB fast memory in one pool.
- Custom GGUF conversion trap: `qscale_weight` is an FP8 grid scale, not a dequantization factor — multiplying by it produces `O le le le...` output.
- Everything ran on an unmerged llama.cpp PR and preview-model community conversions; expect changes.

# AtomicChat GGUF — variants & short-prompt checks

Source: [AtomicChat/NemoChonk-Nano-95B-A7B-GGUF](https://huggingface.co/AtomicChat/NemoChonk-Nano-95B-A7B-GGUF). Standard quantizations of the official Mistral 5 Nano checkpoint, with SHA-256 checksums and torrents.

## Variants (decimal GB)

| Variant | Size | Notes |
| --- | ---: | --- |
| IQ1_S | 23.91 GB | experimental; 8/10 exact on 10 short prompts (256 & 768 tok); A10 peak 22,431 MiB |
| IQ2_S | 28.79 GB | experimental; 4/5 correct; translation prompt never returned final answer even at 640 tokens |
| IQ2_XXS | 28.95 GB | 5/5 exact short prompts; mixed recipe (Q8_0 matrices); vision peak 30.74 GiB |
| IQ2_M | 34.71 GB | 5/5 factually correct (4 exact); vision peak 36.11 GiB |
| Q3_K_M | 47.57 GB | answers translation prompt correctly |
| MXFP4_MOE | 53.38 GB | keeps original packed expert weights; Q8_0 rest; no importance matrix |
| Q4_K_M | 59.05 GB | requantizes MXFP4 experts to Q4_K/Q6_K (larger file); no importance matrix |

## Quality — what is actually reported

AtomicChat does **not** publish a per-tier KLD / Top-1 fidelity table against a reference model. What it reports:
- Short-prompt checks: IQ1_S 8/10, IQ2_XXS 5/5, IQ2_M 5/5, IQ2_S 4/5 (arithmetic, translation, factual recall, 256-token budget)
- Vision checks on IQ2_XXS and IQ2_M: colour of a square, landscape classification, author name from newspaper clipping — all correct
- IQ1_S experimental: no final answer for capital of Italy, mistranslated "good morning"

The model card explicitly states these checks "do not measure general accuracy" and the prompt sets are "too small to rank general capabilities".

**Implication for the panorama chart**: AtomicChat appears as 4 diamond markers (short-prompt pass rate mapped to 80%/100%), clearly marked as **not fidelity** and **not mixed with the solid quant-fidelity curves**. Do not read those diamonds as comparable quality scores.

## Caveats

- Lower-bit builds use an AtomicChat calibration corpus (192 sequences × 512 tokens, 14,303/14,336 layer-expert pairs calibrated).
- IQ1_S is experimental; IQ2_S translation fails; use Q3_K_M or MXFP4_MOE for translation.
- No MTP head included; vision projector separate (3.38 GB, ggml-org's unchanged).
- Tested on llama.cpp 80ca635 on an RTX A6000, 2,048-token context.

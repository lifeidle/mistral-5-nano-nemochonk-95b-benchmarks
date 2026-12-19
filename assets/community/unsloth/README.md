# Unsloth Dynamic v3.1 — official GGUF fidelity + speed

Source: [Unsloth NemoChonk guide](https://unsloth.ai/docs/models/nemochonk). GGUF repo: [unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF](https://huggingface.co/unsloth/NemoChonk-Nano-95B-A7B-Preview-GGUF). UD GGUFs keep Mistral's original MXFP4 experts; UD-Q8_K_XL is a lossless conversion.

## System requirements / per-tier fidelity (10 task areas: Wikipedia, chat, code, math, Chinese, Japanese, French, multilingual web/chat, 32K long context)

| Quant | Size | Avg top-1 | Avg KLD | Code | Math | Multilingual | 32K | 128K |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| UD-IQ2_XXS | 26.76 GB | 81.84% | 0.2286 | 89.2% | 91.7% | 77.6% | 82.3% | 91.5% |
| UD-Q2_K_XL | 38.33 GB | 91.27% | 0.0512 | 94.6% | 96.5% | 89.4% | 90.9% | 95.3% |
| UD-IQ3_XXS | 41.40 GB | 92.19% | 0.0418 | 95.3% | 96.9% | 90.5% | 91.9% | 95.9% |
| UD-Q3_K_XL | 49.91 GB | 96.28% | 0.0081 | 98.0% | 98.5% | 95.4% | 95.9% | 98.1% |
| UD-Q4_K_XL | 53.38 GB | 98.28% | 0.0016 | 99.0% | 99.2% | 98.0% | 98.0% | 99.0% |
| UD-Q8_K_XL | 58.02 GB | lossless | 0 | — | — | — | — | — |

128K long context measured separately, not part of averages. Multilingual = mean of Chinese/Japanese/French/multilingual web/chat.

## Hardware tiers (estimated RAM+VRAM or unified, text)

| Quant | GGUF size | Memory |
| --- | --- | --- |
| 2-bit | 26.8–38.3 GB | 32–48 GB |
| 3-bit | 41.4–49.9 GB | 48–64 GB |
| 4-bit UD-Q4_K_XL | 53.4 GB | 64 GB |
| 8-bit UD-Q8_K_XL | 58 GB | 64 GB+ |

## Speed

- RTX 5090: **172 tok/s** via Unsloth Desktop (UD-Q4_K_XL).

## Caveats

- Reference for top-1/KLD is lossless UD-Q8_K_XL (not BF16), 10 task areas — different ruler from Magnitude (native MXFP4, 24,325 assistant-token positions); compare shape only.
- Chat template: Unsloth's GGUFs match mistral_common 292/301 conversations, 301/301 with their llama.cpp fork; upstream ggml template only 255/301.
- Vision mmproj 3.34–3.38 GB; MTP draft 3.53 GB (Q8_0) / 5.11 GB (BF16) separate.

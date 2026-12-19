# Magnitude GGUF — official fidelity table

Source: [magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF). Forward KL and Top-1 agreement vs **native MXFP4** (not BF16), 24,325 assistant-token positions across 34 held-out prompts (40 turns), MTP drafter + Pixtral vision.

| Quant | Disk size | Forward KL | Top-1 | EAR |
|---|---:|---:|---:|---:|
| MXFP4 (lossless) | 58.5 GB | 0 | 100% | 100% |
| IQ3_XXS | 41.0 GB | 0.0318 | 95.04% | 95.51% |
| IQ2_XXS | 29.7 GB | 0.1061 | 91.10% | 91.76% |

This is a FIDELITY table (quality), not a speed table. Reference is native MXFP4 — do NOT mix these KLD/Top-1 numbers with Unsloth BF16-referenced panels (different ruler). The decision chart uses these as a directional approximation only.

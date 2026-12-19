# Mistral 5 Nano Benchmarks — Project Summary

[简体中文](PROJECT_SUMMARY.md) · English · [AI handoff](HANDOFF.en.md)

> One line: organize public / community first-hand / official Mistral 5 Nano (NemoChonk-Nano-95B-A7B) benchmarks into a directly queryable "quant x hardware x engine" table, with a decision tool answering "which model / quant".
> Structure is fully aligned with sister repo `lifeidle/qwen4-35b-a3b-benchmarks`; only the subject model differs.

Repo: <https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks> · default branch `main` · Mistral 5 Ecosystem Open-Weight License

## Why this repo

Mistral 5 Nano Preview (NemoChonk-Nano-95B-A7B-Preview) was released 2026-12-17 by Mistral AI x NVIDIA: 95.2B total / 6.7B active MoE (40 layers: 32 Gated DeltaProduct linear + 8 Sparse MQA, 512 routed experts top-10), native 1M context, official AA Intelligence Index 35.7 (above Qwen4-35B 24.7). First-hand data soon appeared across chonk.cpp (six-GPU ladder + SHA256 receipts), sh0wie Apple GGUF matrix, Magnitude three-tier fidelity — scattered across GitHub / HF / model cards with inconsistent rulers.

This repo only does **data curation, indexing and selection tooling**; no benchmarking, no cross-source mixing. Each number keeps its original conditions and source link; derivative weights marked ⚠ and separate.

## What's here

| Content | Count / notes |
| --- | --- |
| Hardware matrix | **13 runs**: chonk.cpp six-GPU ladder (3060/A4000/3090/4090/5090/A6000/PRO 6000) + 3090 controlled, sh0wie Apple M4 Max multi-config, Magnitude three-tier fidelity, official AA |
| Three-layer matrix | Three tags per run (L1 hardware/VRAM x L2 quant x L3 engine tech); offline filter `matrix3d.html` + overview + `matrix3d/data.json` (source of truth) |
| First-hand | chonk.cpp ladder with SHA256 receipts; sh0wie Apple multi-MTP + oMLX; Magnitude official fidelity |
| Quant tiers | MXFP4 (58.5GB lossless ref) / IQ3_XXS (41GB) / IQ2_XXS (29.7GB) / Q8_0 trunk + MXFP4 experts (chonk.cpp) |
| Engines | chonk.cpp, llama.cpp (ggml #35025 + adaptive-mtp.patch), oMLX, MLX, Magnitude, Mistral vLLM fork |
| Decision tool | `assets/decision.html`: 4-model AA same-protocol scores + 5 panels (Nano Magnitude/Unsloth + Qwen4 UD 21-tier + AtomicChat short-prompt + Flash ref), dual ruler, 24GB line, raw table |
| Top charts | hero, panorama (size x estimated quality), hardware map; 8 author charts (light/dark), 2x PNG + SVG, repo address watermark |
| Docs | Root only `README.md` / `README.en.md`; everything else in `assets/`: bilingual BENCHMARKS, project summary, AI handoff, launch scripts, log template |

## Key conclusions

1. **24GB -> chonk.cpp Q8_0 + MXFP4 + MTP-2**: RTX 3090 108.2 / 4090 112.2 tok/s, same weights stock llama.cpp only 37.2 (2.45x).
2. **Engine gap up to 2.5x**: 3090 controlled stock 37.2 -> chonk v1.1 91.3 tok/s, PPL only +0.17%.
3. **Apple single-stream -> oMLX safetensors**: M4 Max 128GB Q8-trunk 68.27 tok/s (peak 77.14), ~19% faster than llama.cpp GGUF.
4. **MTP depth 3 Apple sweet spot**: mtp0 41.09 -> mtp3 57.49 (+40%); 8-lane aggregate 100.35.
5. **96GB full-resident speed ceiling**: RTX PRO 6000 Max-Q chonk.cpp 266.3 tok/s single, 637.4 8-user aggregate, LCB v6 89.1% / GPQA-D 82.3%.
6. **Quant fidelity**: Magnitude MXFP4 lossless / IQ3_XXS Top-1 95.04% (41GB) / IQ2_XXS 91.10% (29.7GB); reference native MXFP4 not BF16.
7. **Cross-model**: official AA same-ruler, Nano 35.7 above Inkling 2 Small 30.7 / Flash-Next 28.2 / Qwen4-35B 24.7, directional estimate not absolute.
8. **License note**: Mistral 5 Ecosystem Open-Weight License, not Apache, separate grant above $1B annual revenue.

## File map

- `README.md` / `README.en.md`: homepage, 10 sections, hero + panorama + hardware map, 8 author charts, TL;DR, 24GB selection, FAQ, changelog, sources.
- `assets/BENCHMARKS.md` / `.en.md`: full data, §0 first-hand, §1 13-run matrix (three-layer tags), §2 quality baseline, §3 by engine, §4 template, §5 sources.
- `assets/matrix3d.html` + `data.json`: three-layer filter + source of truth (13 runs).
- `assets/hardware-guide.html`: offline interactive hardware guide (13 runs).
- `assets/decision.html` + `data.json`: decision tool + source of truth.
- `assets/decision/*.svg/png`: panorama, hardware-map, cross-model-quality.
- `assets/author/`: 8 author charts (light/dark SVG); `assets/hero-*.{svg,png}`: banner.
- `assets/community/{chonk.cpp,sh0wie-apple,magnitude-gguf,mistral-official}/`: first-hand verbatim tables + caveats.
- `assets/run-24gb.sh` / `.ps1`: launch scripts; `assets/benchmarks-README.md`: log template.
- `.workbuddy/tools/`: local generators, **not uploaded**.

## Sources

[V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp), [sh0wie GGUF](https://huggingface.co/sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF), [Magnitude official GGUF](https://huggingface.co/magnitudedev/NemoChonk-Nano-95B-A7B-Preview-GGUF), [Mistral model card](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview). Full per-row links in BENCHMARKS §5 and README §10.

## State & next steps

- Current: data, charts, decision tool, bilingual docs synced to 2026-12-19; root minimal, structure fully aligned with sister repo.
- To add: more hardware (AMD / Intel Arc / more NVIDIA); formal quality benchmarks (PPL / GSM8K / full HumanEval); more project-maya runs when available.
- Note: engines iterate fast; no cross-source mixing; peaks (short prompt + speculative) != sustained decode; aggregate != single-stream. This repo only curates data, does not benchmark.

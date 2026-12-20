# AI Handoff — mistral-5-nano-nemochonk-95b-benchmarks

[简体中文](HANDOFF.md) · English · [Project summary](PROJECT_SUMMARY.en.md)

This doc is for the next AI: goals, state, file roles, operations, known pitfalls. Last updated 2026-12-20.

## 1. Goals & boundaries

- Maintain the **quantization x hardware x engine** benchmark index for **Mistral 5 Nano Preview (NemoChonk-Nano-95B-A7B)** — both speed and quality — plus a decision tool.
- Structure is **fully aligned** with sister repo `lifeidle/qwen4-35b-a3b-benchmarks` (10-section README, 8 author charts, three-layer matrix, decision tool, bilingual docs); only the subject model differs.
- Data only from public GitHub / HF repos, official model cards, community first-hand runs; derivative weights (sh0wie GGUF repack) marked ⚠ and separate.
- **No cross-source mixing**: different prompt lengths, KV precision, concurrency, MTP depth, sampling cannot be merged into new numbers.
- This repo only collects / indexes data, **does not run benchmarks**.
- Bilingual sync mandatory; charts must have light/dark pairs; homepage top images must be PNG.

## 2. Current state

- Name: `lifeidle/mistral-5-nano-nemochonk-95b-benchmarks` (lowercase, do NOT rename); default branch `main`; public.
- Rename history: `qwen4-35b-a3b-5090-laptop-24gb` (author self-test repo) -> `nemochonk-nano-95b-benchmarks` -> current. repo id 1483090993 unchanged.
- ⚠️ Original 5090-laptop Qwen4 self-test content was fully merged into `lifeidle/qwen4-35b-a3b-benchmarks/assets/community/author-5090-laptop/` — do NOT look for Qwen4 data here.
- **Root minimal: only `README.md` and `README.md`**, everything else under a single `assets/`. `.workbuddy/` is local, **never upload**.

## 3. File roles

| Path | Role |
| --- | --- |
| `README.md` / `README.md` | Homepage: hero / panorama / hardware map; 10-section structure |
| `assets/BENCHMARKS.md` / `.en.md` | Main data: §0 first-hand, §1 43-run matrix, §2 quality baseline, §3 by engine, §4 template, §5 sources |
| `assets/matrix3d.html` + `matrix3d/data.json` | Three-layer interactive filter + its single source of truth (43 runs) |
| `assets/matrix3d/overview*.{svg,png}` | Static taxonomy overview (light/dark) |
| `assets/decision.html` + `decision/data.json` | Decision tool + its source of truth (4-model AA table + 5 panels (Nano Magnitude/Unsloth/AtomicChat + Qwen4 UD 21-tier + Flash ref)) |
| `assets/decision/panorama*.{svg,png}` | Top panorama (light/dark) |
| `assets/decision/hardware-map*.{svg,png}` | Homepage image #2: enlarged 6 x 6 grid only (1240x1084/1100, no side route panel, no bottom bars; zh/en x light/dark, 8 files); generator `gen_hardware_map.py` reads `matrix3d/data.json` |
| `assets/decision/speed-by-hardware*.{svg,png}` | Homepage image #3: full 40 single-stream runs "device x quant x engine" grouped by tier (1220x1384, coloured by quant family; zh/en x light/dark); generator `gen_speed_chart.py` reads `matrix3d/data.json` |
| `assets/decision/cross-model-quality*.svg` | Cross-model quality (AA v5.0.2, 5-test geometric mean) |
| `assets/hardware-guide.html` | Offline interactive hardware guide (20 runs embedded) |
| `assets/author/` | 8 author charts (light/dark SVG), generator `gen_author_charts.py` |
| `assets/hero-*.{svg,png}` | Homepage banner |
| `assets/community/{chonk.cpp,sh0wie-apple,magnitude-gguf,mistral-official}/` | First-hand raw tables + caveats |
| `assets/run-24gb.sh` / `.ps1` | One-click launch scripts (Q8_0 + MXFP4) |
| `assets/benchmarks-README.md` | Benchmark log template |
| `.workbuddy/tools/*.py` | Local generators, **not uploaded** |

## 4. Adding a run

1. Confirm source link, extract **raw numbers + conditions** (hardware, VRAM, RAM, driver, engine build, quant, context, KV, MTP depth, batch, sampling).
2. Append a row to `assets/BENCHMARKS.md` / `.en.md` §1; first-hand in §0; store raw tables in `assets/community/<name>/`.
3. After editing `matrix3d/data.json`, rerun `gen_hardware_map.py`, `gen_hardware_guide_html.py`, `gen_matrix3d_overview.py`, `gen_matrix3d_html.py`, `svg_to_png.py`.
4. Keep zh/en in sync; numbers must match.
5. Push via API (§7), then read back and verify bytes.

## 5. Themes & colors

- Images use `<picture>` with a dark `<source>` + light `<img>`.
- Author charts use SVG (light/dark in `assets/author/` and `assets/author/dark/`); top hero/panormap/hardware-map use 2x PNG.
- Subject model color: Mistral 5 Nano **red `#e03131`**; comparison models Inkling green `#2f9e44`, Qwen4 orange `#e8590c`, Flash-Next purple `#7048e8`.
- Provider color map lives in `assets/decision/data.json` `meta.providerColors`.

## 6. Generator chain (pitfalls)

```bash
python .workbuddy/tools/gen_matrix3d_overview.py
python .workbuddy/tools/gen_matrix3d_html.py
python .workbuddy/tools/gen_speed_chart.py
python .workbuddy/tools/gen_readme_detail.py
python .workbuddy/tools/gen_hardware_map.py
python .workbuddy/tools/gen_hardware_guide_html.py
python .workbuddy/tools/gen_decision_html.py
python .workbuddy/tools/gen_panorama_svg.py
python .workbuddy/tools/gen_author_charts.py
python .workbuddy/tools/svg_to_png.py
```

- ⚠️ **NEVER run `gen_matrix3d.py`** (overwrites hand-corrected `data.json`); `data.json` is the single source of truth.
- `gen_author_charts.py` has data hardcoded (chonk.cpp / sh0wie / Magnitude / official); edit the script then rerun.
- New engines need three places: `gen_hardware_map.py` `FAMILIES`/`family_of()`, and `gen_hardware_guide_html.py` JS engine list.
- `svg_to_png.py` uses Edge `--force-device-scale-factor=2`.

## 7. GitHub operations

- No gh CLI; use GitHub REST API.
- Token file: `C:/Users/chenhua/.config/gh_api_env/lifeidle.env`. **Never print the token.**
- Single file: `GET contents/{path}?ref=main` for sha -> `PUT` (sha, base64 content, branch=main).
- Multi-file commit: Git Data API `git/blobs` -> `git/trees` (omit base_tree for full replace) -> `git/commits` -> `PATCH git/refs/heads/main`.
- Verify: `GET git/trees/main?recursive=1`, compare local blob SHA1 with remote, expect ALL MATCH.

## 8. Known tool limits

- Bash heredoc with certain keywords may be security-blocked; use Write tool for such files.
- WebFetch to HF sometimes returns 502; use WebSearch cross-check.
- Large PNG read-back via contents API causes IncompleteRead; use tree SHA comparison.

## 9. Local paths

- Workspace: `C:/Users/chenhua/Desktop/lifeidle/mistral5-nano-bench-work`
- Remote: `https://github.com/lifeidle/mistral-5-nano-nemochonk-95b-benchmarks`

## 10. Don'ts

- Don't rename the repo again; don't move content out of `assets/`; don't upload `.workbuddy/`.
- Keep README's route table + single 43-row compact detail table (`<sub>` + zero-width breaks); full context/prefill/memory configs live in BENCHMARKS — do not split the detail table back into per-tier tables.
- Don't treat sh0wie GGUF repack as official weights; mark ⚠ derivative.
- Don't fabricate numbers without public links; don't treat peaks as sustained decode.
- Don't leave white-background images in dark theme; homepage top images must be PNG.
- Don't run `gen_matrix3d.py`.
- Don't mix Magnitude fidelity (MXFP4 reference) with Unsloth BF16 panels.
- Don't mix aggregate throughput with single-stream; don't treat second-hand relays as first-hand.

## 11. Next steps

- More hardware runs (AMD / Intel Arc / more NVIDIA), chonk.cpp is mostly NVIDIA now.
- Formal quality benchmarks (PPL / GSM8K / full HumanEval).
- Track chonk.cpp / llama.cpp #35025 / oMLX version iterations.
- Add more project-maya multi-hardware runs when available.

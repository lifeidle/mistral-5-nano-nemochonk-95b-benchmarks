# chonk.cpp — V3sr first-hand (NVIDIA)

Source: [V3sr/chonk.cpp](https://github.com/V3sr/chonk.cpp). Patched llama.cpp: expert cache + PCIe prefetch + MTP-2, weights Q8_0 trunk + MXFP4 experts + Q3Kout-Q2Kexp drafter. Every run has a SHA256 receipt (`rtx3090_v2_release_matrix_receipt.json`).

| GPU (vRAM) | Diverse 4K | Hot code | Repeated 4K | Prefill |
|---|---:|---:|---:|---:|
| RTX 3060 12GB | 18.3 | 19.2 | 21.0 | 389 |
| RTX A4000 16GB | 54.4 | 64.3 | 67.1 | 1,185 |
| RTX 3090 24GB | 108.2 | 119.3 | 121.2 | 1,661 |
| RTX 4090 24GB | 112.2 | 134.3 | 150.7 | 2,187 |
| RTX 5090 32GB | 122.0 | 171.4 | 170.8 | 1,883 |
| RTX A6000 48GB | 132.1 | 127.3 | 136.0 | 2,044 |
| RTX PRO 6000 96GB (full resident) | — | 266.3 hot (260.8 cold) | — | — |

Concurrent serving (RTX 3090, separate receipt): 1 req 51.7 / 2 req 79.4 / 4 req 136.0 / 8 req 209.1 tok/s aggregate; cache hit 80.4%→87.8%, PCIe traffic 161.5→47.8 MiB/tok.

Controlled comparison on RTX 3090 (stock llama.cpp 80ca635e → chonk v1 → v1.1, 3-run median):
- decode 4K 37.2 → 90.2 → 91.3 (2.45×); 16K 34.8 → 72.4 → 79.4 (2.28×); 32K 35.1 → 67.6 → 79.3 (2.26×)
- prefill 4K 764 → 424 → 1,532.8 (3.61×); 16K 864.9 → 392.1 → 1,638.5 (4.18×)
- quality: PPL +0.17%, KLD 0.00211, top-1 98.1% vs stock; 21,390 MiB peak

96GB full-resident quality: LiveCodeBench v6 89.1% (156/175), GPQA-D 82.3% (163/198).

Caveats: patched engine, not upstream; cross-row GPU/weights/method differ — do not rank across rows beyond the controlled comparison.

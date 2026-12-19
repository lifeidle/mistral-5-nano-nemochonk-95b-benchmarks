#!/usr/bin/env bash
# Mistral 5 Nano (NemoChonk 95B-A7B) on a single GPU, default quant Q8_0 + MXFP4.
# Requires a llama.cpp build with NemoChonk native MXFP4 + draft-mtp support
# (ggml-org/llama.cpp #35025 or newer). 1M context; PLE/vision streamed from disk.
set -euo pipefail

QUANT="${QUANT:-Q8_0}"
CTX="${CTX:-32768}"
MTP="${MTP:-3}"
THINKING="${THINKING:-on}"
LLAMA_SERVER="${LLAMA_SERVER:-./llama.cpp/build/bin/llama-server}"
MODEL="${MODEL:-sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF}"

args=(
  -hf "$MODEL:$QUANT"
  -ngl 999
  -fa on
  --jinja
  -c "$CTX"
  --load-mode mmap
  --lazy-mode on
)

if [ "$THINKING" = "off" ]; then
  args+=(--reasoning off --temp 0.7 --top-p 0.8 --top-k 20 --min-p 0.0)
else
  args+=(--spec-type draft-mtp --spec-draft-n-max "$MTP" --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0)
fi

echo "Launching: $LLAMA_SERVER ${args[*]}"
exec "$LLAMA_SERVER" "${args[@]}"

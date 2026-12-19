# Mistral 5 Nano (NemoChonk 95B-A7B) on a single GPU, Windows PowerShell.
$QUANT = if ($env:QUANT) { $env:QUANT } else { "Q8_0" }
$CTX = if ($env:CTX) { [int]$env:CTX } else { 32768 }
$MTP = if ($env:MTP) { [int]$env:MTP } else { 3 }
$THINKING = if ($env:THINKING) { $env:THINKING } else { "on" }
$SERVER = if ($env:LLAMA_SERVER) { $env:LLAMA_SERVER } else { ".\llama.cpp\build\bin\llama-server.exe" }
$MODEL = if ($env:MODEL) { $env:MODEL } else { "sh0wie/NemoChonk-Nano-95B-A7B-Preview-Q8_0-MXFP4-MTP-GGUF" }

$args = @("-hf", "$MODEL`:$QUANT", "-ngl", "999", "-fa", "on", "--jinja", "-c", "$CTX", "--load-mode", "mmap", "--lazy-mode", "on")
if ($THINKING -eq "off") {
  $args += @("--reasoning", "off", "--temp", "0.7", "--top-p", "0.8", "--top-k", "20", "--min-p", "0.0")
} else {
  $args += @("--spec-type", "draft-mtp", "--spec-draft-n-max", "$MTP", "--temp", "1.0", "--top-p", "0.95", "--top-k", "20", "--min-p", "0.0")
}
Write-Host "Launching: $SERVER $args"
& $SERVER @args

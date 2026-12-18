#!/usr/bin/env bash
# Compare Mac inference engines on the same model with one client: Splash's speed.py
# (https://github.com/incoai/splash/blob/main/dev/benchmarks/speed.py), which talks to every
# engine through its OpenAI-compatible API.
# Usage: ./engine_bench.sh <engine> <out_dir>
#   engine: llamacpp | llamacpp-mtp | ollama | mlxlm | splash
# One engine at a time: the script starts a fresh server, waits for an idle Mac, runs speed.py
# (16 short coding prompts at concurrency 1 and 4, then a 32K-token prompt three times),
# stops the server, and writes <out_dir>/<engine>.{json,log,server.log,meta.txt}.
# Env: SPEED_PY (default ~/splash-src/dev/benchmarks/speed.py), NONCE (default 1218),
#   CTX (context window for engines that need one, default 65536),
#   ALLOW_BUSY=1 (measure even if the idle gate times out; the meta file records it).
set -euo pipefail

engine="${1:?usage: engine_bench.sh <engine> <out_dir>}"
out="${2:?usage: engine_bench.sh <engine> <out_dir>}"
mkdir -p "$out"
speed_py="${SPEED_PY:-$HOME/splash-src/dev/benchmarks/speed.py}"
nonce="${NONCE:-1218}"
ctx="${CTX:-65536}"
export PATH="/opt/homebrew/bin:$PATH"

gguf_repo="unsloth/Qwen4-35B-A3B-GGUF"
mlx_repo="mlx-community/Qwen4-35B-A3B-4bit-text"
hf_cache="${HF_HUB_CACHE:-$HOME/.cache/huggingface/hub}"
# The snapshot that refs/main points to, not whichever snapshot sorts first.
gguf_dir="$hf_cache/models--unsloth--Qwen4-35B-A3B-GGUF"
rev=$(cat "$gguf_dir/refs/main" 2>/dev/null || true)
gguf=$(ls "$gguf_dir/snapshots/$rev"/UD-Q4_K_M/*-00001-of-*.gguf 2>/dev/null | head -1 || true)

case "$engine" in
  llamacpp)
    [[ -f "$gguf" ]] || { echo "GGUF not found; run: hf download $gguf_repo --include 'UD-Q4_K_M/*'" >&2; exit 1; }
    port=9931; model=""
    cmd=(llama-server --model "$gguf" --port "$port" --ctx-size "$ctx") ;;
  llamacpp-mtp)
    # Same, plus the MTP draft head that ships inside the Unsloth GGUF.
    [[ -f "$gguf" ]] || { echo "GGUF not found; run: hf download $gguf_repo --include 'UD-Q4_K_M/*'" >&2; exit 1; }
    port=9931; model=""
    cmd=(llama-server --model "$gguf" --port "$port" --ctx-size "$ctx" --spec-type draft-mtp --spec-draft-n-max 2) ;;
  ollama)
    port=11434; model="qwen4:35b-a3b"
    cmd=(env OLLAMA_HOST="127.0.0.1:$port" OLLAMA_CONTEXT_LENGTH="$ctx" ollama serve) ;;
  mlxlm)
    port=8080; model="$mlx_repo"
    cmd=(mlx_lm.server --model "$mlx_repo" --port "$port") ;;
  splash)
    port=8000; model=""
    cmd=(splash serve --model "$gguf_repo:UD-Q4_K_M" --port "$port" --max-memory 34G
         --max-context 1M --idle-release off --offline) ;;
  *) echo "unknown engine $engine" >&2; exit 1 ;;
esac
base="http://127.0.0.1:$port"

if curl -sf --max-time 3 "$base/v1/models" >/dev/null; then
  echo "ERROR: something already listens on $base; stop it first." >&2; exit 1
fi

"${cmd[@]}" >"$out/$engine.server.log" 2>&1 &
pid=$!
stop() { kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; }
trap stop EXIT

echo "== $engine: waiting for $base (pid $pid)"
ready=0
for _ in $(seq 1 600); do
  curl -sf --max-time 3 "$base/v1/models" >/dev/null && { ready=1; break; }
  kill -0 "$pid" 2>/dev/null || { echo "server exited; see $out/$engine.server.log" >&2; exit 1; }
  sleep 1
done
(( ready )) || { echo "server not ready after 600 s; see $out/$engine.server.log" >&2; exit 1; }
if [[ "$engine" == ollama ]]; then
  # Load the model before measuring (a first request otherwise includes the load time).
  curl -sf "$base/api/generate" -d "{\"model\":\"$model\",\"prompt\":\"hi\",\"stream\":false,\"options\":{\"num_predict\":1}}" >/dev/null
fi

# Idle gate: five consecutive 1 s samples of GPU utilization under 15%, up to 300 s.
gpu_util() { ioreg -r -c IOAccelerator -d 1 | grep -o '"Device Utilization %"=[0-9]*' | head -1 | cut -d= -f2 || true; }
gate=timeout; quiet=0; end=$(( $(date +%s) + 300 ))
while (( $(date +%s) < end )); do
  u=$(gpu_util)
  if [[ "$u" =~ ^[0-9]+$ ]] && (( u < 15 )); then quiet=$((quiet + 1)); else quiet=0; fi
  (( quiet >= 5 )) && { gate=passed; break; }
  sleep 1
done
if [[ "$gate" != passed && "${ALLOW_BUSY:-0}" != 1 ]]; then
  echo "GPU not idle after 300 s; stop other GPU work or set ALLOW_BUSY=1" >&2; exit 1
fi

{
  echo "date=$(date '+%Y-%m-%d %H:%M %Z')"
  echo "engine=$engine"
  echo "command=${cmd[*]}"
  echo "chip=$(sysctl -n machdep.cpu.brand_string) memory_gb=$(( $(sysctl -n hw.memsize) / 1073741824 )) model_id=$(sysctl -n hw.model) macos=$(sw_vers -productVersion)"
  echo "power=$(pmset -g batt | head -1 | sed "s/.*'\(.*\)'.*/\1/") swap=$(sysctl -n vm.swapusage | awk '{print $6}')"
  echo "idle_gate=$gate"
  case "$engine" in
    llamacpp*) llama-server --version 2>&1 | head -1 ;;
    ollama) ollama --version 2>&1 | tail -1 ;;
    mlxlm) echo "mlx-lm $(brew list --versions mlx-lm)" ;;
    splash) splash --version ;;
  esac
} | sed "s#$HOME#~#g" > "$out/$engine.meta.txt"   # publishable: no home path

eng=("$engine" "$base/v1"); [[ -n "$model" ]] && eng+=("$model")
# Thinking off: speed.py sends chat_template_kwargs.enable_thinking=false; Ollama ignores that
# and needs its own switch.
extra=(); [[ "$engine" == ollama ]] && extra=(--extra-body '{"reasoning_effort": "none"}')
python3 -I "$speed_py" --engine "${eng[@]}" --concurrency 1,4 --nonce "$nonce" "${extra[@]}" \
  --out "$out/$engine.json" 2>&1 | tee "$out/$engine.log"
echo "after: swap=$(sysctl -n vm.swapusage | awk '{print $6}') free_pct=$(memory_pressure | awk -F': ' '/free percentage/ {print $2}')" >> "$out/$engine.meta.txt"

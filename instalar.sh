#!/bin/bash
# Instala a "Central de Agentes" (Linux, macOS ou WSL): ambiente Python, bibliotecas e modelos de voz.
# Pode rodar de novo sem medo: o que ja existe e pulado.
set -e
VENV="${VOZ_VENV:-$HOME/.voz-local-venv}"
MODELS="${VOZ_MODELS:-$HOME/.voz-local-models}"
KOKORO_URL=https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0
WHISPER_URL=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-whisper-small.tar.bz2

command -v python3 >/dev/null || { echo "Precisa de python3 (3.9 ou mais novo)."; exit 1; }
command -v curl >/dev/null || { echo "Precisa de curl."; exit 1; }
command -v claude >/dev/null || [ -x "$HOME/.local/bin/claude" ] || echo "AVISO: o comando 'claude' (Claude Code) nao foi encontrado no PATH. Instale e faca login antes de usar o chat."

echo "== 1/3 ambiente Python em $VENV"
if [ ! -x "$VENV/bin/python" ]; then
  python3 -m venv "$VENV" || { echo; echo "Nao consegui criar o ambiente Python. No Debian/Ubuntu/WSL rode: sudo apt install python3-venv  (e tente de novo)."; exit 1; }
fi
"$VENV/bin/pip" install --quiet --upgrade pip
"$VENV/bin/pip" install --quiet kokoro-onnx soundfile numpy sherpa-onnx

echo "== 2/3 voz (Kokoro, ~120 MB) em $MODELS"
mkdir -p "$MODELS/whisper"
for f in kokoro-v1.0.int8.onnx voices-v1.0.bin; do
  [ -s "$MODELS/$f" ] || curl -L --fail -C - -o "$MODELS/$f" "$KOKORO_URL/$f"
done

echo "== 3/3 escuta (Whisper small, ~640 MB para baixar, ~375 MB depois de extraido)"
if [ ! -s "$MODELS/whisper/small/small-encoder.int8.onnx" ]; then
  curl -L --fail -C - -o "$MODELS/whisper/small.tar.bz2" "$WHISPER_URL"
  "$VENV/bin/python" -I - "$MODELS/whisper" <<'PY'
import os, sys, tarfile
base = sys.argv[1]; want = ("small-encoder.int8.onnx", "small-decoder.int8.onnx", "small-tokens.txt")
os.makedirs(os.path.join(base, "small"), exist_ok=True)
with tarfile.open(os.path.join(base, "small.tar.bz2"), "r:bz2") as t:
    for m in t:
        b = os.path.basename(m.name)
        if m.isfile() and b in want:
            m.name = b; t.extract(m, os.path.join(base, "small"), filter="data")
os.remove(os.path.join(base, "small.tar.bz2"))
PY
fi

echo
echo "Pronto. Rode ./criar_atalhos.sh para criar os icones, ou ./abrir.sh para abrir agora."

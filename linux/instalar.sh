#!/bin/bash
# Instala a "Central de Agentes" (Linux ou WSL): ambiente Python, bibliotecas e modelos de voz.
# Pode rodar de novo sem medo: o que ja existe e pulado.
set -e
VENV="${VOZ_VENV:-$HOME/.voz-local-venv}"
MODELS="${VOZ_MODELS:-$HOME/.voz-local-models}"
KOKORO_URL=https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0
WHISPER_URL=https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-whisper-small.tar.bz2

PYTHON=""
for p in python3 python3.13 python3.12 python3.11 python3.10; do
  command -v "$p" >/dev/null && "$p" -c 'import sys; sys.exit(not (3, 10) <= sys.version_info < (3, 14))' && { PYTHON="$p"; break; }
done
command -v curl >/dev/null || { echo "Precisa de curl."; exit 1; }
command -v claude >/dev/null || [ -x "$HOME/.local/bin/claude" ] || echo "AVISO: o comando 'claude' (Claude Code) nao foi encontrado no PATH. Instale e faca login antes de usar o chat."

echo "== 1/3 ambiente Python em $VENV"
if [ ! -x "$VENV/bin/pip" ]; then
  if [ -z "$PYTHON" ] || ! "$PYTHON" -m venv "$VENV" >/dev/null 2>&1; then
    # sem Python 3.10 a 3.13 (ou sem o pacote python3-venv): o uv baixa um Python 3.12 so para a Central, sem mexer no do sistema
    echo "Baixando um Python 3.12 so para a Central..."
    TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
    curl -L --fail --silent --show-error "https://github.com/astral-sh/uv/releases/latest/download/uv-$(uname -m)-unknown-linux-gnu.tar.gz" | tar -xz -C "$TMP" --strip-components=1
    "$TMP/uv" venv --quiet --clear --seed --managed-python --python 3.12 "$VENV"
  fi
fi
"$VENV/bin/pip" install --quiet --upgrade pip
"$VENV/bin/pip" install --quiet kokoro-onnx soundfile numpy "sherpa-onnx>=2.0.4" wordfreq

echo "== 2/3 voz (Kokoro, ~120 MB) em $MODELS"
mkdir -p "$MODELS/whisper"
for f in kokoro-v1.0.int8.onnx voices-v1.0.bin; do
  [ -s "$MODELS/$f" ] || { curl -L --fail -C - -o "$MODELS/$f.parte" "$KOKORO_URL/$f" && mv "$MODELS/$f.parte" "$MODELS/$f"; }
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
echo "Pronto. Rode ./linux/criar_atalhos.sh para criar os icones, ou ./linux/abrir.sh para abrir agora."

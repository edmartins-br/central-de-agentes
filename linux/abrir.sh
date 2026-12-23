#!/bin/bash
# Liga o servidor (se preciso) e abre a Central de Agentes em janela propria. Usado pelos icones.
cd "$(dirname "$(readlink -f "$0")")/.." || exit 1
PORT="${CENTRAL_PORT:-8771}"; URL="http://localhost:$PORT"
DATA="${CENTRAL_DATA:-$HOME/.central-de-agentes}"; PY="${VOZ_VENV:-$HOME/.voz-local-venv}/bin/python"
no_ar() { curl -s -m 2 "$URL/" | grep -q "<title>Central de Agentes"; }
aviso() { echo "$1" >&2; notify-send -i "$PWD/icone.png" "Central de Agentes" "$1" 2>/dev/null; }
if ! no_ar; then
  [ -x "$PY" ] || { aviso "Falta instalar: rode ./linux/instalar.sh."; exit 1; }
  mkdir -p "$DATA"
  # no WSL, a janela que chamou fica presa ao servidor: sem isso o Windows desligaria o Linux
  [ "$1" = "--primeiro-plano" ] && exec "$PY" -I server.py >> "$DATA/servidor.log" 2>&1 < /dev/null
  setsid "$PY" -I server.py >> "$DATA/servidor.log" 2>&1 < /dev/null &
  for _ in $(seq 60); do no_ar && break; sleep 0.25; done
  no_ar || { aviso "O servidor não respondeu. Veja $DATA/servidor.log"; exit 1; }
fi
[ -n "$1" ] && exit 0
for b in google-chrome google-chrome-stable chromium microsoft-edge brave-browser; do
  command -v "$b" >/dev/null && exec "$b" --app="$URL/" --window-size=1280,860
done
exec xdg-open "$URL/"

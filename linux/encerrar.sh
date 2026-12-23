#!/bin/bash
# Desliga o servidor da Central de Agentes (e as respostas em andamento).
PIDF="${CENTRAL_DATA:-$HOME/.central-de-agentes}/servidor.pid"
pid=$(cat "$PIDF" 2>/dev/null)
if [ -n "$pid" ] && tr '\0' ' ' < "/proc/$pid/cmdline" 2>/dev/null | grep -q "server.py"; then
  kill "$pid" && echo "Central de Agentes desligada."
else echo "A Central de Agentes não está ligada."; fi

#!/bin/bash
# Cria o icone no menu de programas e na area de trabalho. Rode de novo se mudar esta pasta de lugar.
set -e
DIR="$(dirname "$(readlink -f "$0")")"
MENU="$HOME/.local/share/applications"; DESK="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
F="$MENU/central-de-agentes.desktop"
mkdir -p "$MENU"
cat > "$F" <<D
[Desktop Entry]
Type=Application
Name=Central de Agentes
Comment=Converse por voz ou texto com seus agentes do Claude Code
Exec="$DIR/abrir.sh"
Icon=$(dirname "$DIR")/icone.png
Terminal=false
Categories=Development;
Keywords=claude;agentes;voz;ia;
StartupWMClass=chrome-localhost__-Default
Actions=encerrar;

[Desktop Action encerrar]
Name=Desligar o servidor
Exec="$DIR/encerrar.sh"
D
chmod +x "$F"; desktop-file-validate "$F" || true
update-desktop-database "$MENU" 2>/dev/null || true
if [ -d "$DESK" ]; then
  cp "$F" "$DESK/central-de-agentes.desktop"; chmod +x "$DESK/central-de-agentes.desktop"
  gio set "$DESK/central-de-agentes.desktop" metadata::trusted true 2>/dev/null || echo "Na area de trabalho: botao direito no icone > Permitir iniciar."
fi
echo "Atalhos criados no menu de programas e em $DESK"

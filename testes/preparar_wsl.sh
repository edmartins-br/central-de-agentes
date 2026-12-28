#!/bin/bash
# Usado pelo teste no WSL: põe o Claude falso no lugar do verdadeiro; com "testar", roda o teste.
cd "$(dirname "$0")/.." || exit 1
if [ "$1" = testar ]; then exec "$HOME/.voz-local-venv/bin/python" -B testes/teste.py 8771 "$HOME/pasta ção"; fi
command -v python3 >/dev/null || apt-get install -y -q python3 >/dev/null
mkdir -p "$HOME/.local/bin" "$HOME/pasta ção"
cp testes/falso_claude.py "$HOME/"
printf '#!/bin/sh\nexec python3 "$HOME/falso_claude.py" "$@"\n' > "$HOME/.local/bin/claude"
chmod +x "$HOME/.local/bin/claude"
"$HOME/.local/bin/claude" --version

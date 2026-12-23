# Desliga o servidor da Central de Agentes dentro do WSL (e as respostas em andamento).
Set-Location (Split-Path -Parent $PSScriptRoot)
wsl.exe -e bash ./linux/encerrar.sh

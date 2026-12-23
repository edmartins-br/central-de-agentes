# Instala a Central de Agentes no Windows com WSL: prepara tudo dentro do Linux e cria os ícones no Windows.
# Pode rodar de novo sem medo: o que já existe é pulado.  -Sim: não faz perguntas.
param([switch]$Sim)
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
function Parar($texto) { Write-Host "`n$texto" -ForegroundColor Red; exit 1 }

Write-Host '== 1/3 WSL'
$ErrorActionPreference = 'Continue'
if (-not (Get-Command wsl.exe -ErrorAction SilentlyContinue)) { Parar 'O WSL não está instalado. No PowerShell como administrador, rode:  wsl --install -d Ubuntu   Reinicie e rode isto de novo.' }
wsl.exe -e bash -c 'exit 0' 2>$null
if ($LASTEXITCODE -ne 0) { Parar 'Nenhum Linux com bash foi encontrado no WSL. No PowerShell como administrador, rode:  wsl --install -d Ubuntu   Reinicie, abra o Ubuntu uma vez para criar o usuário e rode isto de novo.' }
wsl.exe -e bash -c 'command -v curl >/dev/null && python3 -c "import ensurepip"' 2>$null
if ($LASTEXITCODE -ne 0) {
    if (-not $Sim -and (Read-Host 'Faltam os pacotes curl e python3-venv no Linux. Instalar agora? (S/N)') -notmatch '^[sS]') { Parar 'Instale os dois pacotes e rode de novo.' }
    wsl.exe -u root -e bash -c 'apt-get update -q && apt-get install -y -q curl python3 python3-venv'
    if ($LASTEXITCODE -ne 0) { Parar 'Não consegui instalar os pacotes. No Ubuntu, rode:  sudo apt install curl python3-venv' }
}

Write-Host '== 2/3 Central (cerca de 760 MB na primeira vez)'
Push-Location $raiz
wsl.exe -e bash -lc 'bash ./linux/instalar.sh'
$codigo = $LASTEXITCODE
Pop-Location
if ($codigo -ne 0) { Parar 'A instalação dentro do Linux falhou. Leia a mensagem acima e rode de novo.' }
$ErrorActionPreference = 'Stop'

Write-Host '== 3/3 ícones'
$shell = New-Object -ComObject WScript.Shell
$menu = [Environment]::GetFolderPath('Programs'); $mesa = [Environment]::GetFolderPath('Desktop')
$atalhos = @(@("$menu\Central de Agentes (WSL).lnk", 'abrir.ps1'), @("$menu\Desligar Central de Agentes (WSL).lnk", 'encerrar.ps1'))
if ($mesa) { $atalhos += , @("$mesa\Central de Agentes (WSL).lnk", 'abrir.ps1') }
foreach ($a in $atalhos) {
    $s = $shell.CreateShortcut($a[0])
    $s.TargetPath = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
    $s.Arguments = "-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$PSScriptRoot\$($a[1])`""
    $s.WorkingDirectory = $raiz
    $s.IconLocation = "$raiz\icone.ico"
    $s.WindowStyle = 7
    $s.Save()
}
Write-Host "`nPronto. Abra pelo ícone Central de Agentes (WSL), na área de trabalho ou no menu Iniciar." -ForegroundColor Green
exit 0

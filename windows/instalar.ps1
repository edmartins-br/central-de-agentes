# Instala a Central de Agentes no Windows (sem WSL): ambiente Python, modelos de voz e ícones.
# Pode rodar de novo sem medo: o que já existe é pulado.  -Sim: não faz perguntas.
param([switch]$Sim)
$ErrorActionPreference = 'Stop'
$raiz = Split-Path -Parent $PSScriptRoot
$venv = if ($env:VOZ_VENV) { $env:VOZ_VENV } else { "$HOME\.voz-local-venv" }
$modelos = if ($env:VOZ_MODELS) { $env:VOZ_MODELS } else { "$HOME\.voz-local-models" }
$py = "$venv\Scripts\python.exe"

function Parar($texto) { Write-Host "`n$texto" -ForegroundColor Red; exit 1 }
function Conferir($texto) { if ($LASTEXITCODE -ne 0) { Parar $texto } }
function Baixar($url, $destino) {
    if (Test-Path $destino) { return }
    curl.exe -L --fail -C - -o "$destino.parte" $url
    Conferir 'O download falhou. Confira a internet e rode de novo: ele continua de onde parou.'
    Move-Item "$destino.parte" $destino
}
function Achar-Python {
    $teste = 'import sys; print(sys.executable if (3, 11) <= sys.version_info < (3, 14) and sys.maxsize > 2**32 else str())'
    foreach ($c in @('py -3.13'), @('py -3.12'), @('py -3.11'), @('python')) {
        $p = $c.Split(' ')
        if (-not (Get-Command $p[0] -ErrorAction SilentlyContinue)) { continue }
        $extra = @($p | Select-Object -Skip 1)
        $ErrorActionPreference = 'Continue'
        $exe = & $p[0] @extra -c $teste 2>$null | Select-Object -Last 1
        $ErrorActionPreference = 'Stop'
        if ($exe -and (Test-Path $exe)) { return $exe }
    }
    $direto = "$env:LOCALAPPDATA\Programs\Python\Python312\python.exe"
    if (Test-Path $direto) { return $direto }
}

Write-Host '== 1/4 Python'
if (-not (Test-Path $py)) {
    $base = Achar-Python
    if (-not $base) {
        if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Parar 'Instale o Python 3.12 de https://www.python.org/downloads/ e rode de novo.' }
        if (-not $Sim -and (Read-Host 'O Python 3.12 não foi encontrado. Instalar agora? (S/N)') -notmatch '^[sS]') { Parar 'A Central precisa do Python 3.11 a 3.13, de 64 bits.' }
        winget install --exact --id Python.Python.3.12 --scope user --accept-source-agreements --accept-package-agreements
        $base = Achar-Python
        if (-not $base) { Parar 'O Python foi instalado, mas não o encontrei. Feche esta janela e rode de novo.' }
    }
    & $base -m venv $venv
    Conferir 'Não consegui criar o ambiente Python.'
}
& $py -m pip install --quiet --upgrade pip
& $py -m pip install --quiet kokoro-onnx soundfile numpy "sherpa-onnx>=2.0.4" wordfreq
Conferir 'Não consegui instalar as bibliotecas de voz.'

Write-Host '== 2/4 voz (cerca de 120 MB)'
New-Item -ItemType Directory -Force "$modelos\whisper" | Out-Null
foreach ($f in 'kokoro-v1.0.int8.onnx', 'voices-v1.0.bin') {
    Baixar "https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0/$f" "$modelos\$f"
}

Write-Host '== 3/4 escuta (cerca de 640 MB)'
if (-not (Test-Path "$modelos\whisper\small\small-tokens.txt")) {
    Baixar 'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-whisper-small.tar.bz2' "$modelos\whisper\small.tar.bz2"
    Write-Host 'Extraindo (pode levar alguns minutos)...'
    & $py -I "$PSScriptRoot\extrair_whisper.py" "$modelos\whisper\small.tar.bz2" "$modelos\whisper\small"
    Conferir 'Não consegui extrair o modelo de escuta. Rode de novo.'
}

Write-Host '== 4/4 ícones'
$shell = New-Object -ComObject WScript.Shell
$menu = [Environment]::GetFolderPath('Programs'); $mesa = [Environment]::GetFolderPath('Desktop')
$atalhos = @(@("$menu\Central de Agentes.lnk", 'abrir.py'), @("$menu\Desligar Central de Agentes.lnk", 'encerrar.py'))
if ($mesa) { $atalhos += , @("$mesa\Central de Agentes.lnk", 'abrir.py') }
foreach ($a in $atalhos) {
    $s = $shell.CreateShortcut($a[0])
    $s.TargetPath = "$venv\Scripts\pythonw.exe"
    $s.Arguments = "-I -X utf8 `"$PSScriptRoot\$($a[1])`""
    $s.WorkingDirectory = $raiz
    $s.IconLocation = "$raiz\icone.ico"
    $s.Save()
}

if (-not (Get-Command claude -ErrorAction SilentlyContinue) -and -not (Test-Path "$HOME\.local\bin\claude.exe")) {
    Write-Host "`nFalta o Claude Code. No PowerShell, rode:  irm https://claude.ai/install.ps1 | iex" -ForegroundColor Yellow
    Write-Host 'Depois rode  claude  uma vez para fazer login.' -ForegroundColor Yellow
}
Write-Host "`nPronto. Abra pelo ícone Central de Agentes, na área de trabalho ou no menu Iniciar." -ForegroundColor Green
exit 0

# Liga o servidor dentro do WSL (se preciso) e abre a Central de Agentes em janela própria. Usado pelos ícones.
param([switch]$SoServidor)
$raiz = Split-Path -Parent $PSScriptRoot
$porta = if ($env:CENTRAL_PORT) { $env:CENTRAL_PORT } else { '8771' }
$url = "http://localhost:$porta/"
function No-Ar { try { (Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 3).Content -match '<title>Central de Agentes' } catch { $false } }
if (-not (No-Ar)) {
    # este wsl.exe escondido fica aberto junto com o servidor: sem ele, o Windows desligaria o Linux
    Start-Process wsl.exe -WorkingDirectory $raiz -WindowStyle Hidden -ArgumentList '-e bash -lc "bash ./linux/abrir.sh --primeiro-plano"'
    $limite = (Get-Date).AddSeconds(60)
    while (-not (No-Ar)) {
        if ((Get-Date) -gt $limite) {
            (New-Object -ComObject WScript.Shell).Popup('O servidor não respondeu. No Ubuntu, veja ~/.central-de-agentes/servidor.log', 60, 'Central de Agentes', 48) | Out-Null
            exit 1
        }
        Start-Sleep -Milliseconds 400
    }
}
if ($SoServidor) { exit 0 }
foreach ($exe in 'Google\Chrome\Application\chrome.exe', 'Microsoft\Edge\Application\msedge.exe') {
    foreach ($base in $env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:LOCALAPPDATA) {
        if ($base -and (Test-Path "$base\$exe")) { Start-Process "$base\$exe" "--app=$url --window-size=1280,860"; exit 0 }
    }
}
Start-Process $url

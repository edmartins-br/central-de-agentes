"""Desliga o servidor da Central de Agentes no Windows (e as respostas em andamento)."""
import ctypes, os, subprocess, sys
from pathlib import Path

PID_FILE = Path(os.environ.get("CENTRAL_DATA", str(Path.home() / ".central-de-agentes"))) / "servidor.pid"
HIDDEN = {"capture_output": True, "text": True, "errors": "replace", "creationflags": 0x08000000}


def message(text):
    if sys.stdout is None:                        # aberto pelo icone (pythonw): nao ha terminal
        ctypes.windll.user32.MessageBoxW(None, text, "Central de Agentes", 0x40)
    else:
        print(text)


try:
    pid = int(PID_FILE.read_text())
    ask = f"(Get-CimInstance Win32_Process -Filter 'ProcessId={pid}').CommandLine"
    ours = "server.py" in subprocess.run(["powershell", "-NoProfile", "-Command", ask], **HIDDEN).stdout
except (OSError, ValueError):
    ours = False
if ours:
    subprocess.run(["taskkill", "/T", "/F", "/PID", str(pid)], **HIDDEN)
    PID_FILE.unlink(missing_ok=True)
message("Central de Agentes desligada." if ours else "A Central de Agentes não está ligada.")

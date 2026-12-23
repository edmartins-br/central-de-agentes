"""Liga o servidor (se preciso) e abre a Central de Agentes em janela propria. Usado pelos icones do Windows."""
import ctypes, os, subprocess, sys, time, urllib.request, webbrowser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PORT = os.environ.get("CENTRAL_PORT", "8771")
DATA = Path(os.environ.get("CENTRAL_DATA", str(Path.home() / ".central-de-agentes")))
LOG = DATA / "servidor.log"


def message(text):
    if sys.stdout is None:                        # aberto pelo icone (pythonw): nao ha terminal
        ctypes.windll.user32.MessageBoxW(None, text, "Central de Agentes", 0x40)
    else:
        print(text)


def online():
    try:
        with urllib.request.urlopen(f"http://127.0.0.1:{PORT}/", timeout=2) as r:
            return b"<title>Central de Agentes" in r.read()
    except OSError:
        return False


def start():
    DATA.mkdir(parents=True, exist_ok=True)
    python = Path(sys.executable).with_name("python.exe")
    with open(LOG, "ab") as log:                  # 0x08000000 = sem janela de terminal
        subprocess.Popen([str(python), "-I", "-X", "utf8", str(ROOT / "server.py")], cwd=ROOT, stdin=subprocess.DEVNULL,
                         stdout=log, stderr=log, creationflags=0x08000000 | 0x00000200)
    for _ in range(120):
        if online():
            return True
        time.sleep(0.25)
    return False


def browser():
    places = [os.environ.get(v) for v in ("ProgramFiles", "ProgramFiles(x86)", "LOCALAPPDATA")]
    for exe in (r"Google\Chrome\Application\chrome.exe", r"Microsoft\Edge\Application\msedge.exe"):
        for base in places:
            if base and os.path.isfile(os.path.join(base, exe)):
                return os.path.join(base, exe)
    return None


if not online() and not start():
    message(f"O servidor não respondeu. Veja o arquivo {LOG}")
    sys.exit(1)
if "--so-servidor" not in sys.argv:
    url, exe = f"http://localhost:{PORT}/", browser()
    if exe:
        subprocess.Popen([exe, f"--app={url}", "--window-size=1280,860"])
    else:
        webbrowser.open(url)

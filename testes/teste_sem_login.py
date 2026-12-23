"""Confere que o Claude Code verdadeiro aceita os comandos da Central. Sem conta, a resposta certa e um aviso de login."""
import json, re, sys, time, urllib.request

sys.stdout.reconfigure(encoding="utf-8")
URL = f"http://localhost:{sys.argv[1]}"
TOKEN = json.loads(re.search(r"const TOKEN = (\"[^\"]+\")", urllib.request.urlopen(URL).read().decode())[1])


def call(route, /, **d):
    req = urllib.request.Request(URL + route, json.dumps(d).encode(), {"X-Token": TOKEN, "Origin": URL})
    return json.load(urllib.request.urlopen(req))


aid = call("/agent/save", name="Real", cwd=sys.argv[2], mode="auto")["id"]
call("/chat", id=aid, text="oi")
for _ in range(120):
    ev = call("/poll", id=aid, since=0)["events"]
    if any(e["type"] == "done" for e in ev):
        break
    time.sleep(0.5)
print(json.dumps(ev, ensure_ascii=False, indent=1))
sys.exit(not any(e["type"] == "error" and re.search(r"log ?in", e["text"], re.I) for e in ev))

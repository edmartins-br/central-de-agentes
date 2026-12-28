"""Teste do servidor ligado, com o falso Claude. Uso: teste.py PORTA PASTA_DE_TRABALHO"""
import array, io, json, re, sys, time, urllib.error, urllib.request, wave
from pathlib import Path

sys.stdout.reconfigure(encoding="utf-8")
sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
URL, WORK = f"http://localhost:{sys.argv[1]}", sys.argv[2]
TOKEN = json.loads(re.search(r"const TOKEN = (\"[^\"]+\")", urllib.request.urlopen(URL).read().decode())[1])


def raw(path, data, **headers):
    return urllib.request.urlopen(urllib.request.Request(URL + path, data, {"X-Token": TOKEN, "Origin": URL, **headers})).read()


def call(route, /, **d):
    return json.loads(raw(route, json.dumps(d).encode()))


def events(aid, kind):
    return [e for e in call("/poll", id=aid, since=0)["events"] if e["type"] == kind]


def wait(what, test, seconds=30):
    end = time.time() + seconds
    while time.time() < end:
        got = test()
        if got:
            print("ok  ", what, flush=True)
            return got
        time.sleep(0.2)
    print(json.dumps(call("/poll", id=dev, since=0), ensure_ascii=False, indent=1))
    sys.exit(f"FALHOU: {what}")


here = call("/browse", path=f'"{WORK}"')
wait("abre pasta com espaço e acento", lambda: here["path"])
dev = call("/agent/save", name="Dev", cwd=WORK, mode="acceptEdits")["id"]
jur = call("/agent/save", name="Jurídico", cwd=WORK, mode="auto")["id"]
if "\\" in here["path"] or here["drives"]:
    wait("lista as unidades do Windows", lambda: any(u["name"] == "C:" for u in here["drives"]))
    wait("abre C:\\", lambda: call("/browse", path="C:\\")["dirs"])

name = json.loads(raw("/upload", b"conteudo", **{"X-Agent": dev, "X-Name": "contrato%20%C3%A1.txt"}))["name"]
call("/chat", id=dev, text="Olá, ação!", files=[name])
wait("conversa com acento e anexo", lambda: any("Olá, ação!" in e["text"] and name in e["text"] for e in events(dev, "done")))
info = lambda aid: next(a for a in call("/poll")["agents"] if a["id"] == aid)
wait("mostra o modelo em uso", lambda: info(dev)["used"] == "claude-opus-5-6" and not info(dev)["busy"])
call("/agent/patch", id=dev, model="sonnet")
assert info(dev)["used_for"] == "" and info(jur)["model"] == ""      # so este agente, e so na proxima resposta
call("/chat", id=dev, text="PERMISSAO")
key = wait("pedido de aprovação", lambda: events(dev, "ask"))[0]["key"]
call("/answer", id=dev, key=key, allow=True)
wait("aprovação chega ao agente", lambda: any(e["text"] == "permissão: allow" for e in events(dev, "done")))
wait("troca o modelo de um agente só", lambda: (info(dev)["used"], info(dev)["used_for"]) == ("claude-sonnet-5-6", "sonnet"))
call("/btw", id=dev, text="pergunta")
wait("pergunta paralela", lambda: any(e["text"] == "resposta paralela" for e in events(dev, "btw_done")))
call("/chat", id=jur, text="PERGUNTE")
wait("um agente fala com o outro", lambda: any((e.get("peer") or {}).get("kind") == "resposta" for e in events(jur, "user")))

import server                                     # noqa: E402
real = server.RELEASES
server.check_update()
wait("consulta a última versão no GitHub", lambda: re.fullmatch(r"\d+\.\d+\.\d+", server.LATEST["version"]))
server.LATEST["version"] = "99.10.0"
assert server.update_info() == {"version": "99.10.0", "url": real + "/tag/v99.10.0"} and server.newer("1.10.0", "1.9.0")
server.LATEST["version"] = server.VERSION
assert server.update_info() is None
call("/settings", updates=False)
assert call("/poll")["settings"] == {"images": True, "updates": False, "english": True}      # mudar um ajuste nao mexe no outro
call("/settings", updates=True)
marked = lambda t: [t[a:b] for a, b in server.english_spans(t)]
assert marked("Fiz o merge do branch e abri o pull request no GitHub.") == ["merge", "branch", "pull request", "GitHub"]
assert marked("O time come a base de dados; use a ferramenta e compare os casos.") == []
assert marked("The server is running in the main branch.") == ["The server is running in the main branch"]
assert server.hybrid("commitar") == ("commit", "ar") and server.hybrid("trabalhar") is None
assert [server.reading_language(*x) for x in (("Fiz o merge do branch.", "pf_dora"), ("The tests are passing now.", "pf_dora"),
        ("The tests are passing now.", "bf_emma"), ("A mensagem chegou ao agente.", "af_heart"))] == ["mix", "en-us", "en-gb", "mix"]
print("ok   separa inglês de português")

phon = lambda t, lang: f"<{lang}:{t}>".replace("zuzu", "zuzˈu")
assert server.to_phonemes("Vou commitar o merge.", phon) == "<pt-br:Vou <en-us:commit><pt-br:ar> o <en-us:merge>.>"
call("/phone", id=dev)
wait("abre a conversa no terminal, para o celular", lambda: info(dev)["outside"])
try:
    call("/chat", id=dev, text="oi")
    sys.exit("FALHOU: aceitou mensagem com a conversa aberta no terminal")
except urllib.error.HTTPError as e:
    assert e.code == 409
call("/phone/back", id=dev)
wait("traz de volta com o que foi dito no celular", lambda: not info(dev)["outside"] and events(dev, "reload")
     and [print("    ", e["text"]) or 1 for e in events(dev, "user") if e["text"].startswith("pelo celular: Dev")])
from server import alive                          # noqa: E402 - mesma verificacao usada pelo servidor
call("/chat", id=dev, text="FILHO")
pid = int(wait("programa aberto pelo agente", lambda: [e for e in events(dev, "assistant") if e["text"].startswith("filho")])[0]["text"].split()[1])
assert alive(pid)
call("/stop", id=dev)
wait("Parar encerra o agente e o que ele abriu", lambda: not alive(pid) and not any(a["busy"] for a in call("/poll")["agents"]))

def hear(text, voice, lang):
    w = wave.open(io.BytesIO(raw("/tts", json.dumps({"text": text, "voice": voice}).encode())))
    x, k = array.array("h", w.readframes(w.getnframes())), w.getframerate() / 16000
    got = json.loads(raw("/stt", array.array("h", (x[int(i * k)] for i in range(int(len(x) / k)))).tobytes(), **{"X-Lang": lang}))["text"]
    print(f"     ouviu: {got} ({len(x) / w.getframerate():.1f} s de áudio, volume máximo {max(map(abs, x), default=0)})")
    return got.lower()


assert call("/update/check")["current"] == server.VERSION
got = call("/docs")
assert "## Primeiros passos" in got["guide"] and f"## {server.VERSION}\n" in got["news"] and got["latest"] is None
server.VERSION, server.LATEST["version"] = "1.3.0", "1.4.0"
got = server.docs({"latest": True})["latest"]
wait("mostra o que mudou na versão nova", lambda: "## 1.4.0\n" in got["news"] and got["download"].startswith(real + "/download/v1.4.0/"))
heard = hear("Bom dia, a instalação funcionou.", "pf_dora", "pt")
wait("voz e escuta", lambda: "funcionou" in heard)
heard = hear("Good morning, please check the weather in the city.", "af_heart", "en")
wait("voz e escuta em inglês", lambda: "weather" in heard)
try:
    urllib.request.urlopen(urllib.request.Request(URL + "/chat", b"{}", {"Origin": URL}))
    sys.exit("FALHOU: aceitou pedido sem token")
except urllib.error.HTTPError as e:
    assert e.code == 403
call("/chat", id=dev, text="FILHO")
pid = int(wait("agente trabalhando", lambda: [e for e in events(dev, "assistant") if e["text"].startswith("filho") and not e["text"].endswith(str(pid))])[-1]["text"].split()[1])
try:
    call("/restart")
    sys.exit("FALHOU: reiniciou com agente trabalhando")
except urllib.error.HTTPError as e:
    assert e.code == 409
old = TOKEN
call("/restart", force=True)


def new_token():
    global TOKEN
    try:
        TOKEN = json.loads(re.search(r"const TOKEN = (\"[^\"]+\")", urllib.request.urlopen(URL).read().decode())[1])
    except OSError:
        return False
    return TOKEN != old


wait("reinicia pela Central", new_token)
wait("agentes continuam e nada fica para trás", lambda: info(dev)["used"] and not info(dev)["busy"] and not alive(pid))
print("Tudo certo.")

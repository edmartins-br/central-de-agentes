"""Imita o Claude Code nos testes automaticos: mesmo formato de mensagens, sem conta e sem internet."""
import json, os, re, subprocess, sys, time, urllib.request, uuid
from pathlib import Path


def out(**e):
    print(json.dumps(e), flush=True)


def terminal(args):
    """Sessao aberta no terminal, com acesso remoto: registra-se como o Claude faz e recebe uma mensagem pelo celular."""
    base = Path(os.environ.get("CLAUDE_CONFIG_DIR", Path.home() / ".claude"))
    sid, folder = args[args.index("--resume") + 1], base / "projects" / re.sub(r"[^A-Za-z0-9]", "-", os.getcwd())
    folder.mkdir(parents=True, exist_ok=True)
    (base / "sessions").mkdir(exist_ok=True)
    text = f"pelo celular: {args[args.index('--remote-control') + 1]}, terminal {sys.stdin.isatty()}"
    with open(folder / f"{sid}.jsonl", "a", encoding="utf-8") as f:
        f.write(json.dumps({"type": "user", "message": {"role": "user", "content": text}}) + "\n")
    (base / "sessions" / f"{os.getpid()}.json").write_text(json.dumps({"pid": os.getpid(), "sessionId": sid}))
    time.sleep(120)


def main():
    args = sys.argv[1:]
    if "--version" in args:
        return print("9.9.9 (Claude Code)")
    if "-p" not in args:
        return terminal(args)
    sys.stdin.reconfigure(encoding="utf-8")
    if args[args.index("--output-format") + 1] == "json":
        sys.stdin.read()
        return out(type="result", result="resposta paralela")
    config = json.loads(args[args.index("--mcp-config") + 1])["mcpServers"]["central"]
    text = json.loads(sys.stdin.readline())["message"]["content"]
    say = lambda t: out(type="assistant", message={"model": model, "content": [{"type": "text", "text": t}]})
    model = {"sonnet": "claude-sonnet-5-6", "haiku": "claude-haiku-5-5"}.get(args[args.index("--model") + 1] if "--model" in args else "", "claude-opus-5-6")
    out(type="system", subtype="init", model=model + "[1m]", session_id=args[args.index("--resume") + 1] if "--resume" in args else str(uuid.uuid4()))
    answer = "eco: " + text
    if "PERMISSAO" in text:
        out(type="control_request", request_id="r1", request={"subtype": "can_use_tool", "tool_name": "Bash", "tool_use_id": "t1",
                                                             "input": {"command": "echo olá"}})
        answer = "permissão: " + json.loads(sys.stdin.readline())["response"]["response"]["behavior"]
    if "FILHO" in text:
        child = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(120)"])
        say(f"filho {child.pid}")
        time.sleep(120)
    if text.startswith("PERGUNTE"):
        body = {"jsonrpc": "2.0", "id": 1, "method": "tools/call", "params": {
            "name": "enviar_mensagem", "arguments": {"agente": "Dev", "mensagem": "olá, Dev"}}}
        req = urllib.request.Request(config["url"], json.dumps(body).encode(), {"X-Ponte": os.environ["CENTRAL_PONTE"]})
        answer = json.load(urllib.request.urlopen(req))["result"]["content"][0]["text"]
    say(answer)
    out(type="result", result=answer)
    sys.stdin.read()


if __name__ == "__main__":
    main()

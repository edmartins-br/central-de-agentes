# Central de Agentes

Vários agentes do Claude Code numa janela só, por voz ou texto. Voz (Kokoro) e escuta (Whisper) rodam neste
computador; só a conversa com o próprio Claude usa a internet.

**Criado por Eduardo Machado Martins**

<a href="https://github.com/edmartins-br"><img src="imagens/github.svg" width="18" height="18" align="center" alt="GitHub"> edmartins-br</a> &nbsp;·&nbsp; <a href="https://www.linkedin.com/in/eduardommartins"><img src="imagens/linkedin.svg" width="18" height="18" align="center" alt="LinkedIn"> eduardommartins</a>

## Requisitos
- Linux com ambiente gráfico (desenvolvido e testado no Ubuntu/GNOME), Python 3.9+ com `venv`, `curl` e Chrome ou Chromium.
- [Claude Code](https://code.claude.com/docs) instalado e com login feito (testado na versão 2.1.356).
- Cerca de 1 GB livre para os modelos de voz.

## Instalar
```bash
git clone https://github.com/edmartins-br/central-de-agentes.git
cd central-de-agentes
./instalar.sh          # ambiente Python e modelos de voz (~760 MB, uma vez)
./criar_atalhos.sh     # ícones no menu e na área de trabalho
```
Se mudar a pasta de lugar, rode `./criar_atalhos.sh` de novo.

## Segurança
Os agentes leem e alteram arquivos e executam comandos no seu computador, conforme a permissão de cada um. Use em
pastas que você aceite que eles alterem. O servidor só atende em `127.0.0.1` e exige um token da própria página;
não o exponha na rede.

## Usar
Abra **Central de Agentes** pelo menu de programas ou pela área de trabalho. Fechar a janela não interrompe os
agentes. Para desligar tudo: botão direito no ícone > **Desligar o servidor** (ou `./encerrar.sh`).

- **＋ Nova conversa**: nome, grupo, pasta, conversa (nova ou uma já existente), permissão, modelo e voz.
- **Lateral**: dois cliques renomeiam; arrastar reordena ou muda de grupo; clicar no grupo recolhe.
- **Ctrl+Espaço** fala; **Alt+1 a 9** troca de agente; **Recomeçar** inicia outra conversa com o mesmo agente.
- **📎**, arrastar ou colar: anexa arquivos (até 30 MB cada; ficam em `~/.central-de-agentes/anexos/`).
- **Fila**: mensagens enviadas com o agente ocupado esperam a vez. **Parar** pausa a fila até o próximo envio.
- **/btw pergunta**: pergunta paralela, sem ferramentas; não interrompe o agente nem entra na conversa.
- **Trocar por voz**: "falar com o jurídico da loja".
- **Ajustes**: voz, avisos de outros agentes, cores e imagem de fundo.

## Permissões (por agente)
| Modo | O que faz |
|---|---|
| Automático (padrão) | trabalha sozinho; o que o agente julgar arriscado vira uma pergunta na tela |
| Edita arquivos | altera arquivos da pasta e pergunta antes da maioria dos comandos |
| Restrito | pergunta antes de editar ou executar |
| Planejamento | só lê e propõe um plano |

"Permitir sempre" grava a regra em `.claude/settings.local.json`, na pasta do agente.
Regras de permissão já existentes nos seus `settings.json` continuam valendo em todos os modos.

## Agentes conversando entre si
Peça: "pergunte ao Dev da loja se...". O outro agente recebe a mensagem, trabalha com a permissão dele e a resposta
volta sozinha. Se precisar, ele consulta um terceiro antes de responder. Limites: 8 trocas seguidas sem você e 5
mensagens por resposta. Para agentes de outro grupo, só quando você pedir (é uma instrução ao agente, não uma trava).

## Cuidados
- Fila, pedidos de aprovação e mensagens entre agentes ainda sem resposta se perdem ao desligar o servidor.
- Não use a mesma conversa no terminal e aqui ao mesmo tempo. A Central recusa o envio se detectar isso; a opção
  "Continuar em uma cópia" resolve.
- Processos que um agente deixa em segundo plano podem ser encerrados quando a resposta termina.

## Configuração
- Cadastro dos agentes e log: `~/.central-de-agentes/` (`agentes.json`, `servidor.log`).
- Variáveis opcionais: `CENTRAL_PORT` (8771), `CENTRAL_CLAUDE` (caminho do `claude`; padrão: a versão mais nova
  instalada), `VOZ_USER_NAME` (como os agentes chamam você).

## Autor e licença
Copyright (c) 2026 **Eduardo Machado Martins** ([GitHub](https://github.com/edmartins-br), [LinkedIn](https://www.linkedin.com/in/eduardommartins)). Distribuído sob a [licença MIT](LICENSE): pode usar, modificar e
redistribuir, desde que mantenha o aviso de autoria.

Desenvolvido com o auxílio do Claude Code. Projeto independente, sem vínculo com a Anthropic; "Claude" é marca dela.
Voz e escuta: [Kokoro](https://github.com/thewh1teagle/kokoro-onnx), Whisper e
[sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx), baixados na instalação e sujeitos às próprias licenças.

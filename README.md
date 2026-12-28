# Central de Agentes

Todos os seus agentes do [Claude Code](https://code.claude.com/docs) em uma janela só, por voz ou texto. Cada agente
trabalha na própria pasta, com a própria conversa, e eles podem conversar entre si.

**Criado por Eduardo Machado Martins**

<a href="https://github.com/edmartins-br"><img src="imagens/github.svg" width="18" height="18" align="center" alt="GitHub"> edmartins-br</a> &nbsp;·&nbsp; <a href="https://www.linkedin.com/in/eduardommartins"><img src="imagens/linkedin.svg" width="18" height="18" align="center" alt="LinkedIn"> eduardommartins</a>

![Tela principal: à esquerda, os agentes separados por grupo; à direita, o agente Jurídico usa a resposta do Desenvolvedor](imagens/tela-principal.png)

*Os agentes e dados das imagens são fictícios.*

🆕 **[Versão mais recente](https://github.com/edmartins-br/central-de-agentes/releases/latest)** · [O que mudou](NOVIDADES.md)

**Conteúdo:** [O que faz](#o-que-faz) · [Instalar](#instalar) · [Primeiro agente](#criar-o-primeiro-agente) ·
[Usar](#usar-no-dia-a-dia) · [Permissões](#permissões) · [Segurança](#segurança-e-privacidade) ·
[Problemas comuns](#problemas-comuns) · [Atualizar e remover](#atualizar-e-remover)

## O que faz
- **Vários agentes ao mesmo tempo**, organizados em grupos, sem precisar de vários terminais.
- **Voz nos dois sentidos, em português:** você fala, o agente responde em voz alta. Termos em inglês no meio da frase saem
  com pronúncia inglesa.
- **Agentes que conversam entre si:** o Jurídico pode consultar o Desenvolvedor e usar a resposta.
- **Aprovação na tela:** você permite ou nega o que o agente quer fazer.
- **Imagens na conversa:** o agente mostra prints das telas que cria ou verifica (opcional, gasta mais tokens).
- **Anexos, fila de mensagens, texto ao vivo** e perguntas paralelas com `/btw`.
- **Conversas preservadas:** dá para continuar as que você já tem no Claude Code.

## Instalar
Escolha o seu sistema. Cada download traz só o que aquele sistema precisa.

| Seu sistema | Baixar | Como instalar |
|---|---|---|
| 🪟 **Windows** (recomendado para a maioria) | [**Baixar para Windows**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-windows.zip) | [Guia do Windows](windows/README.md) |
| 🪟🐧 **Windows com WSL** (seus projetos ficam no Ubuntu dentro do Windows) | [**Baixar para Windows com WSL**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-windows-wsl.zip) | [Guia do WSL](windows-wsl/README.md) |
| 🐧 **Linux** | [**Baixar para Linux**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-linux.zip) | [Guia do Linux](linux/README.md) |

**Não sabe o que é WSL?** Baixe a versão **Windows**.

Em qualquer sistema você precisa de uma conta com acesso ao Claude Code (o uso dos agentes conta no limite do seu
plano), de cerca de 2 GB livres e de internet para baixar os modelos de voz (cerca de 760 MB, só na primeira vez).

## Criar o primeiro agente
![Janela Nova conversa, com nome, grupo, pasta, conversa e permissão](imagens/nova-conversa.png)

1. Clique em **＋ Nova conversa**.
2. Dê um **nome** e, se quiser, um **grupo** (por exemplo, o nome do projeto).
3. Escolha a **pasta** onde o agente vai trabalhar. Se ela tiver um arquivo `CLAUDE.md`, ele segue essas instruções.
4. Comece uma **conversa nova** ou continue uma que já existe naquela pasta.
5. Escolha a [**permissão**](#permissões) e clique em **Salvar**.

Depois é só escrever, ou apertar **Ctrl+Espaço** e falar.

> **Dica:** é o `CLAUDE.md` que torna um agente especialista. Escreva nele quem o agente é, o que deve fazer e quais
> regras seguir. Exemplo: "Você cuida do marketing da padaria. Escreva em tom informal e nunca prometa descontos."

## Usar no dia a dia

| Para | Faça |
|---|---|
| Falar | **Ctrl+Espaço** ou 🎤. A mensagem é enviada quando você para de falar |
| Conversar sem as mãos | Marque **Conversa contínua**: o microfone reabre depois de cada resposta |
| Conversar em inglês | Escolha uma voz em inglês em **🎨 Ajustes → Voz** ou, para um agente só, em **⚙ Agente**. A Central passa a ouvir em inglês, e o agente responde no idioma em que você escrever |
| Calar a voz | **Parar áudio**, ou desmarque **Falar respostas** |
| Trocar de agente | Clique nele, use **Alt+1** a **Alt+9** ou diga "falar com o jurídico da padaria" |
| Renomear um agente | Dois cliques no nome |
| Reordenar ou mudar de grupo | Arraste o agente na lateral |
| Anexar arquivos | 📎, arraste para a janela ou cole uma imagem (até 30 MB cada) |
| Enviar com o agente ocupado | Envie normalmente: a mensagem entra na fila |
| Interromper | **Parar**. A fila fica pausada até o próximo envio |
| Perguntar sem interromper | `/btw qual arquivo você está alterando?` |
| Começar do zero | **Recomeçar**. A conversa anterior fica guardada em **⚙ Agente** |
| Ver as telas que o agente cria ou verifica | Ligue **🎨 Ajustes → Geral → Mostrar imagens**. Gasta mais tokens |
| Ampliar uma imagem | Clique nela |
| Ouvir de novo ou copiar | **Ouvir** e **Copiar resposta**, em cada resposta. Tabelas têm **Copiar tabela**, para colar em planilhas |
| Ver ou trocar o modelo do Claude (Opus, Sonnet, Haiku...) | Lista ao lado do microfone, na barra de baixo. Vale só para aquele agente, a partir da próxima resposta; a conversa continua |
| Mudar ícone, cor, voz ou pasta de um agente | **⚙ Agente** |
| Tirar um agente da lista | **⚙ Agente → Arquivar** (dá para desfazer) ou **Excluir**. A pasta e a conversa não são apagadas |

**Em 🎨 Ajustes** você escolhe:
- **Voz:** voz padrão (português ou inglês), velocidade, idioma da sua fala, pronúncia dos termos em inglês e como avisar
  quando outro agente termina.
- **Aparência:** 7 temas prontos, tamanho da letra, cores, efeitos e imagem de fundo.
- **Geral:** imagens na conversa, busca e aviso de versão nova, e reiniciar a Central.

**Na lateral:** círculo girando, trabalhando; ponto azul, terminou; ponto laranja, esperando você; ponto vermelho, erro.

### Agentes conversando entre si
Peça com suas palavras: *"pergunte ao Desenvolvedor quais dados o site guarda"*. O outro agente recebe a mensagem,
trabalha com a permissão dele, e a resposta volta sozinha para a conversa. Ele também pode consultar um terceiro agente.

Para evitar conversas sem fim, há um limite de 8 trocas seguidas sem você e de 5 mensagens por resposta. Agentes de
outro grupo só devem ser procurados se você pedir; isso é uma instrução ao agente, não um bloqueio.

### Fechar e desligar
Fechar a janela **não** interrompe os agentes. Para desligar tudo:
- **Windows:** no menu Iniciar, abra **Desligar Central de Agentes**.
- **Linux:** botão direito no ícone, no menu de programas, e **Desligar o servidor**.

Para só desligar e ligar de novo, use **🎨 Ajustes → Geral → Reiniciar**.

Ao abrir de novo, os agentes e as conversas
continuam lá. Perdem-se a resposta em andamento, a fila e os pedidos de aprovação abertos.

### Continuar no celular
1. Com o agente parado, clique em **📱 Celular**. Um terminal abre com a mesma conversa. Se ele perguntar se você confia na
   pasta, responda lá.
2. No celular, abra o app do Claude, na aba **Code**, e escolha a conversa com o nome do agente.
3. Ao voltar, clique em **Trazer de volta**. O terminal fecha, e as mensagens novas aparecem na Central.

Deixe o computador ligado, sem suspender, e o terminal aberto. Enquanto isso, a Central não envia mensagens nessa
conversa, e o agente não fala com os outros. É preciso entrar no Claude Code com uma conta Pro, Max, Team ou Enterprise
(chave de API não serve). Em contas Team e Enterprise, o administrador precisa liberar o Remote Control.

## Permissões
![Cartão em que o agente pede para executar um comando, com os botões Permitir, Permitir sempre e Negar](imagens/aprovacao.png)

Cada agente tem a sua, em **⚙ Agente → Permissão**:

| Modo | O que o agente faz |
|---|---|
| **Automático** (padrão) | Trabalha sozinho e pergunta o que julgar arriscado |
| **Edita arquivos** | Altera arquivos sozinho e pergunta antes da maioria dos comandos |
| **Restrito** | Pergunta antes de editar ou executar |
| **Planejamento** | Só lê e propõe um plano |

No Automático, quem julga o que é arriscado é o próprio agente. Para trabalhos delicados, prefira o **Restrito**.
"Permitir sempre" grava a regra em `.claude/settings.local.json`, na pasta do agente.

## Segurança e privacidade
- Os agentes leem e alteram arquivos e executam comandos **no seu computador**. Use pastas que você aceite que eles
  alterem e mantenha cópias do que for importante.
- A voz e o reconhecimento de fala rodam no seu computador. As mensagens e o que os agentes leem são enviados à
  Anthropic pelo Claude Code, como no uso normal dele.
- Para avisar de versões novas, a Central consulta a página do projeto no GitHub, sem enviar nada das conversas. Dá para
  desligar em **🎨 Ajustes → Geral**.
- A Central só atende no próprio computador (`127.0.0.1`). Não a exponha na internet.
- Não envie senhas nas mensagens: elas ficam gravadas na conversa.

| Dado | Onde fica |
|---|---|
| Lista de agentes, anexos, imagens mostradas e log | `~/.central-de-agentes/` |
| Conversas (gravadas pelo Claude Code) | `~/.claude/projects/` |
| Modelos de voz e ambiente Python | `~/.voz-local-models/` e `~/.voz-local-venv/` |

No Windows, `~` é a sua pasta de usuário, como `C:\Users\SeuNome`. Na versão WSL, é a sua pasta dentro do Linux.

## Problemas comuns

| Problema | Solução |
|---|---|
| O microfone não funciona | Abra `http://localhost:8771` no Chrome, clique no ícone ao lado do endereço, libere o microfone e reabra a Central |
| "Esta conversa está aberta no terminal" | Feche-a no terminal ou marque **Continuar em uma cópia** em **⚙ Agente** |
| O agente não responde ou pede login | Rode `claude` no terminal e confira o login |
| Usa uma versão antiga do Claude Code | Rode `claude update`. A Central escolhe a versão mais nova que encontrar |

Problemas de instalação ou com os ícones: veja o guia do seu sistema ([Windows](windows/README.md#problemas-comuns),
[WSL](windows-wsl/README.md#problemas-comuns), [Linux](linux/README.md#problemas-comuns)).

**Configuração opcional**, por variáveis de ambiente: `CENTRAL_PORT` (porta, padrão 8771), `CENTRAL_CLAUDE` (caminho do
comando `claude`), `CENTRAL_DATA` (pasta de dados) e `VOZ_USER_NAME` (como os agentes chamam você).

## Atualizar e remover
Os passos estão no guia de cada sistema: [Windows](windows/README.md#atualizar), [WSL](windows-wsl/README.md#atualizar)
e [Linux](linux/README.md#atualizar).

## Para desenvolvedores
O programa é o mesmo em todos os sistemas: `server.py` e `index.html`. As pastas `windows/`, `windows-wsl/` e `linux/`
têm só a instalação e os ícones de cada um. A cada mudança, o GitHub instala e testa tudo nos três, com um Claude
simulado (pasta `testes/`).

## Autor e licença
Copyright (c) 2026 **Eduardo Machado Martins** ([GitHub](https://github.com/edmartins-br),
[LinkedIn](https://www.linkedin.com/in/eduardommartins)). Distribuído sob a [licença MIT](LICENSE): você pode usar,
modificar e redistribuir, desde que mantenha o aviso de autoria.

Desenvolvido com o auxílio do Claude Code. Projeto independente, sem vínculo com a Anthropic; "Claude" é marca dela.
Voz e escuta: [Kokoro](https://github.com/thewh1teagle/kokoro-onnx), Whisper e
[sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx), baixados na instalação e sujeitos às próprias licenças.

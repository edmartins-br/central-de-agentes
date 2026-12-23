# Central de Agentes no Linux

Testado no Ubuntu 22.04, 24.04 e mais novo; feito no GNOME. Outras distribuições podem funcionar.

## Instalar

### 1. Instale o Claude Code e faça login
Pule esta etapa se o comando `claude` já funciona no seu terminal.
```bash
sudo apt install curl
curl -fsSL https://claude.ai/install.sh | bash
```
Feche o terminal, abra de novo, rode `claude`, faça login e saia com `/exit`.

### 2. Baixe e instale a Central
Você precisa também do [Google Chrome](https://www.google.com/chrome/) ou do Chromium.

[**Baixe o arquivo para Linux**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-linux.zip), extraia em um lugar definitivo (os ícones apontam para a
pasta), abra um terminal na pasta extraída e rode:
```bash
./linux/instalar.sh
./linux/criar_atalhos.sh
```
O primeiro baixa os modelos de voz (cerca de 760 MB, só na primeira vez) e, se o Python do sistema não servir, um Python
só para a Central. O segundo cria os ícones no menu de programas e na área de trabalho.

Prefere o Git? `git clone https://github.com/edmartins-br/central-de-agentes.git` e os mesmos comandos.

### 3. Abra
Clique em **Central de Agentes** no menu de programas. Na primeira vez que usar o microfone, clique em **Permitir**.

Pronto. Agora [crie o primeiro agente](https://github.com/edmartins-br/central-de-agentes#criar-o-primeiro-agente).

## Desligar
Fechar a janela não interrompe os agentes. Para desligar tudo, clique com o botão direito no ícone, no menu de programas,
e escolha **Desligar o servidor**, ou rode `./linux/encerrar.sh`.

## Problemas comuns

| Problema | Solução |
|---|---|
| Nada acontece ao clicar no ícone | Rode `./linux/abrir.sh` no terminal e leia a mensagem. O log fica em `~/.central-de-agentes/servidor.log` |
| O ícone da área de trabalho não abre | Botão direito nele e **Permitir iniciar** |
| Ícones pararam depois de mover a pasta ou atualizar | Rode `./linux/criar_atalhos.sh` de novo |
| O agente não responde ou pede login | Rode `claude` no terminal e confira o login |

## Atualizar
Desligue a Central com `./linux/encerrar.sh`. Baixe o arquivo de novo e extraia no mesmo lugar, substituindo os arquivos
(ou rode `git pull`). Depois rode de novo os dois comandos da instalação. Seus agentes e conversas continuam lá.

## Remover
Isto apaga também a lista de agentes e os anexos. Seus projetos e as conversas do Claude Code não são apagados.
```bash
./linux/encerrar.sh
rm ~/.local/share/applications/central-de-agentes.desktop
rm "$(xdg-user-dir DESKTOP)/central-de-agentes.desktop"
rm -r ~/.central-de-agentes ~/.voz-local-models ~/.voz-local-venv
```
Depois, apague a pasta da Central.

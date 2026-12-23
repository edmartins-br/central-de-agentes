# Central de Agentes no Windows

Para Windows 10 ou 11, de 64 bits, **sem WSL**. Usa o WSL? Veja o [outro guia](../windows-wsl/README.md).

## Instalar

### 1. Instale o Claude Code e faça login
Pule esta etapa se o comando `claude` já funciona no PowerShell. Senão, abra o **PowerShell** pelo menu Iniciar e rode:
```powershell
irm https://claude.ai/install.ps1 | iex
```
Se ele avisar que falta uma pasta no PATH, siga a instrução que aparecer. Depois feche o PowerShell, abra de novo, rode
`claude`, faça login e saia com `/exit`.

### 2. Baixe a Central
1. [**Baixe o arquivo para Windows**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-windows.zip).
2. Clique nele com o botão direito e escolha **Extrair tudo**. Extraia em um lugar definitivo, como **Documentos**: os
   ícones apontam para essa pasta.

### 3. Instale
Na pasta extraída, abra `windows` e dê dois cliques em **Instalar.bat**. Ele instala o Python 3.12 se faltar (pergunta
antes), baixa os modelos de voz (cerca de 760 MB, só na primeira vez) e cria os ícones. Não precisa de administrador.

Se aparecer **"O Windows protegeu o computador"**, clique em **Mais informações** e em **Executar assim mesmo**. O aviso
surge porque o arquivo veio da internet e não tem assinatura paga; o conteúdo dele está aberto aqui para conferir.

### 4. Abra
Use o ícone **Central de Agentes**, na área de trabalho ou no menu Iniciar. A janela abre pelo Chrome ou pelo Edge. Na
primeira vez que usar o microfone, clique em **Permitir**.

Pronto. Agora [crie o primeiro agente](https://github.com/edmartins-br/central-de-agentes#criar-o-primeiro-agente).

## Desligar
Fechar a janela não interrompe os agentes. Para desligar tudo, abra **Desligar Central de Agentes** no menu Iniciar.

## Problemas comuns

| Problema | Solução |
|---|---|
| Nada acontece ao clicar no ícone | Veja o arquivo `servidor.log` na pasta `.central-de-agentes`, dentro da sua pasta de usuário |
| Ícones pararam depois de mover a pasta | Rode `Instalar.bat` de novo |
| O download parou no meio | Rode `Instalar.bat` de novo: ele continua de onde parou |
| O agente não responde ou pede login | Rode `claude` no PowerShell e confira o login |
| O microfone não funciona | Em **Configurações → Privacidade e segurança → Microfone**, libere o acesso para aplicativos da área de trabalho |

## Atualizar
1. Abra **Desligar Central de Agentes** no menu Iniciar.
2. Baixe o arquivo de novo e extraia no mesmo lugar, substituindo os arquivos.
3. Rode `Instalar.bat`. Seus agentes e conversas continuam lá.

## Remover
Desligue a Central e rode no PowerShell. Isto apaga também a lista de agentes e os anexos; seus projetos e as conversas
do Claude Code não são apagados.
```powershell
Remove-Item -Recurse -Force "$HOME\.central-de-agentes", "$HOME\.voz-local-models", "$HOME\.voz-local-venv"
Remove-Item "$([Environment]::GetFolderPath('Programs'))\*Central de Agentes.lnk"
Remove-Item "$([Environment]::GetFolderPath('Desktop'))\Central de Agentes.lnk"
```
Depois, apague a pasta da Central.

# Central de Agentes no Windows com WSL

Para quem já trabalha com o Ubuntu dentro do Windows (WSL): os agentes rodam **no Linux** e a janela abre **no Windows**.
Não usa WSL? A [versão para Windows](../windows/README.md) é mais simples.

## Instalar

### 1. Tenha o WSL funcionando
Pule esta etapa se você já usa o Ubuntu no Windows. Senão, abra o **PowerShell como administrador** e rode:
```powershell
wsl --install -d Ubuntu
```
Reinicie o computador, abra o **Ubuntu** pelo menu Iniciar e crie o usuário e a senha que ele pedir.

### 2. Instale o Claude Code dentro do Ubuntu e faça login
Mesmo que você já tenha o Claude Code no Windows, ele precisa estar também no Ubuntu. No terminal do **Ubuntu**:
```bash
curl -fsSL https://claude.ai/install.sh | bash
```
Feche o terminal, abra de novo, rode `claude`, faça login e saia com `/exit`.

### 3. Baixe e instale a Central
1. [**Baixe o arquivo para Windows com WSL**](https://github.com/edmartins-br/central-de-agentes/releases/latest/download/central-de-agentes-windows-wsl.zip).
2. No Windows, clique nele com o botão direito e escolha **Extrair tudo**. Extraia em um lugar definitivo, como
   **Documentos**: os ícones apontam para essa pasta.
3. Na pasta extraída, abra `windows-wsl` e dê dois cliques em **Instalar.bat**.

Ele baixa os modelos de voz (cerca de 760 MB, só na primeira vez) e cria os ícones no Windows. Se aparecer **"O Windows
protegeu o computador"**, clique em **Mais informações** e em **Executar assim mesmo**: o arquivo veio da internet e não
tem assinatura paga.

### 4. Abra
Use o ícone **Central de Agentes (WSL)**, na área de trabalho ou no menu Iniciar. Na primeira vez que usar o microfone,
clique em **Permitir**.

Pronto. Agora [crie o primeiro agente](https://github.com/edmartins-br/central-de-agentes#criar-o-primeiro-agente).

> **Pastas dos agentes:** use as do Linux (`/home/voce/projeto`), que são mais rápidas. As do Windows também servem: cole
> `C:\Users\SeuNome\projeto` e a Central converte.

## Desligar
Fechar a janela não interrompe os agentes. Para desligar tudo, abra **Desligar Central de Agentes (WSL)** no menu Iniciar.

## Problemas comuns

| Problema | Solução |
|---|---|
| "Nenhum Linux com bash foi encontrado" | Rode `wsl -l -v` no PowerShell. O Ubuntu deve ser o padrão (com `*`); se não for, rode `wsl --set-default Ubuntu` |
| O servidor não respondeu | No Ubuntu, rode `cat ~/.central-de-agentes/servidor.log` |
| Ícones pararam depois de mover a pasta | Rode `Instalar.bat` de novo |
| O agente não responde ou pede login | Rode `claude` no terminal do **Ubuntu** e confira o login |
| Tenho também a versão sem WSL | Use uma de cada vez: as duas ocupam o mesmo endereço |

## Atualizar
1. Abra **Desligar Central de Agentes (WSL)** no menu Iniciar.
2. Baixe o arquivo de novo e extraia no mesmo lugar, substituindo os arquivos.
3. Rode `Instalar.bat`. Seus agentes e conversas continuam lá.

## Remover
Desligue a Central e rode no terminal do **Ubuntu**. Isto apaga também a lista de agentes e os anexos; seus projetos e as
conversas do Claude Code não são apagados.
```bash
rm -r ~/.central-de-agentes ~/.voz-local-models ~/.voz-local-venv
```
Depois, apague a pasta da Central e os ícones no Windows.

# Guia de uso

Tudo o que você precisa para usar a Central de Agentes no dia a dia. Dentro do programa, ele abre em **❓ Ajuda**.

## Primeiros passos
![Janela Nova conversa, com nome, grupo, pasta, conversa e permissão](imagens/nova-conversa.png)

1. Clique em **＋ Nova conversa**.
2. Dê um **nome** ao agente e, se quiser, um **grupo**, como o nome do projeto.
3. Escolha a **pasta** onde ele vai trabalhar.
4. Comece uma conversa nova ou continue uma que já existe naquela pasta.
5. Escolha a **permissão** (veja abaixo) e clique em **Salvar**.
6. Escreva a primeira mensagem, ou aperte **Ctrl+Espaço** e fale.

> **Dica:** crie na pasta um arquivo `CLAUDE.md` dizendo quem o agente é e quais regras seguir. Exemplo: "Você cuida do marketing da padaria. Escreva em tom informal e nunca prometa descontos."

## Conversar
- **Enviar:** Enter.
- **Enviar com o agente ocupado:** envie normalmente. A mensagem entra na fila.
- **Interromper:** **Parar**. A fila fica pausada até o próximo envio.
- **Perguntar sem interromper:** comece com `/btw`. Exemplo: `/btw qual arquivo você está alterando?`
- **Anexar arquivos:** 📎, arraste para a janela ou cole uma imagem. Até 30 MB cada.
- **Copiar:** **Copiar resposta**, em cada resposta. **Copiar tabela** serve para colar em planilhas.
- **Começar do zero:** **Recomeçar**. A conversa anterior fica guardada em **⚙ Agente**.

## Voz
- **Falar:** **Ctrl+Espaço** ou 🎤. A mensagem é enviada quando você para de falar.
- **Conversar sem as mãos:** marque **Conversa contínua**. O microfone reabre depois de cada resposta.
- **Calar a voz:** **Parar áudio**. Para não ouvir mais, desmarque **Falar respostas**.
- **Ouvir de novo:** **Ouvir**, na resposta.
- **Conversar em inglês:** escolha uma voz em inglês em **🎨 Ajustes → Voz** ou, para um agente só, em **⚙ Agente**. A Central passa a ouvir em inglês, e o agente responde no idioma em que você escrever.

## Organizar os agentes
- **Trocar de agente:** clique nele, use **Alt+1** a **Alt+9** ou diga "falar com o jurídico da padaria".
- **Renomear:** dois cliques no nome.
- **Mudar a ordem ou o grupo:** arraste o agente na lateral.
- **Mudar ícone, cor, voz ou pasta:** **⚙ Agente**.
- **Tirar da lista:** **⚙ Agente → Arquivar** (dá para desfazer) ou **Excluir**. A pasta e a conversa não são apagadas.

**Sinais na lateral:**
- Círculo girando: trabalhando.
- Ponto azul: terminou.
- Ponto laranja: esperando você.
- Ponto vermelho: erro.
- Círculo vazado: aberto no terminal ou no celular.

## Permissões
![Cartão em que o agente pede para executar um comando, com os botões Permitir, Permitir sempre e Negar](imagens/aprovacao.png)

Quando o agente precisa de aprovação, aparece um cartão com **Permitir**, **Permitir sempre** e **Negar**. Cada agente tem o seu modo, em **⚙ Agente → Permissão**:

| Modo | O que o agente faz |
|---|---|
| **Automático** (padrão) | Trabalha sozinho e pergunta o que julgar arriscado |
| **Edita arquivos** | Altera arquivos sozinho e pergunta antes da maioria dos comandos |
| **Restrito** | Pergunta antes de editar ou executar |
| **Planejamento** | Só lê e propõe um plano |

No Automático, quem julga o que é arriscado é o próprio agente. Para trabalhos delicados, prefira o **Restrito**.

"Permitir sempre" grava a regra em `.claude/settings.local.json`, na pasta do agente.

## Modelo do Claude
A lista ao lado do microfone mostra o modelo em uso (Opus, Sonnet, Haiku...). Ao trocar, a mudança vale só para aquele agente, a partir da próxima resposta, e a conversa continua.

## Agentes que conversam entre si
Peça com suas palavras: "pergunte ao Desenvolvedor quais dados o site guarda". O outro agente recebe a mensagem, trabalha com a permissão dele, e a resposta volta sozinha.

Para evitar conversas sem fim, há um limite de 8 trocas seguidas sem você e de 5 mensagens por resposta. Agentes de outro grupo só devem ser procurados se você pedir; isso é uma instrução ao agente, não um bloqueio.

## Continuar no celular
1. Com o agente parado, clique em **📱 Celular**. Um terminal abre com a mesma conversa. Se ele perguntar se você confia na pasta, responda lá.
2. No celular, abra o app do Claude, na aba **Code**, e escolha a conversa com o nome do agente.
3. Ao voltar, clique em **Trazer de volta**. O terminal fecha, e as mensagens novas aparecem na Central.

Deixe o computador ligado, sem suspender, e o terminal aberto. Enquanto isso, a Central não envia mensagens nessa conversa, e o agente não fala com os outros.

É preciso entrar no Claude Code com uma conta Pro, Max, Team ou Enterprise (chave de API não serve). Em contas Team e Enterprise, o administrador precisa liberar o Remote Control.

## Ajustes
- **Voz:** voz padrão, velocidade, idioma da sua fala, pronúncia dos termos em inglês e avisos de quando outro agente termina.
- **Aparência:** temas prontos, tamanho da letra, cores, efeitos e imagem de fundo.
- **Geral:** imagens na conversa, atualizações e reiniciar a Central.

**Mostrar imagens** faz o agente exibir as telas que cria ou verifica. Gasta mais tokens. Clique em uma imagem para ampliar.

## Atualizar
Quando sai uma versão nova, aparece um aviso embaixo da lista de agentes. Clique nele para ver o que mudou e baixar. Para procurar na hora, use **🎨 Ajustes → Geral → Procurar**.

Depois de atualizar, a Central mostra as novidades uma vez. Para rever, abra **❓ Ajuda → Novidades**. Seus agentes e conversas são mantidos.

## Fechar e desligar
Fechar a janela **não** interrompe os agentes. Para desligar tudo:
- **Windows:** no menu Iniciar, abra **Desligar Central de Agentes**.
- **Linux:** botão direito no ícone, no menu de programas, e **Desligar o servidor**.

Para só desligar e ligar de novo, use **🎨 Ajustes → Geral → Reiniciar**.

Ao abrir de novo, os agentes e as conversas continuam lá. Perdem-se a resposta em andamento, a fila e os pedidos de aprovação abertos.

## Se algo não funcionar
- **O microfone não funciona:** abra `http://localhost:8771` no Chrome, clique no ícone ao lado do endereço, libere o microfone e reabra a Central.
- **"Esta conversa está aberta no terminal":** clique em **Trazer de volta** ou marque **Continuar em uma cópia** em **⚙ Agente**.
- **O agente não responde ou pede login:** rode `claude` no terminal e confira o login.
- **Versão antiga do Claude Code:** rode `claude update`. A Central escolhe a versão mais nova que encontrar.

Outros problemas e dúvidas de instalação: [página do projeto](https://github.com/edmartins-br/central-de-agentes#problemas-comuns).

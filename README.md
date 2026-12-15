<p align="center">
  <img src=".github/banner.jpg" alt="Mama Nocry, personagem da Magrão Community" width="100%">
</p>

# Magrão Community Addon

### Um addon no lugar de dez, para o WoW Forever.

Mapa único com terreno realista, missões no mapa e no minimapa, seta que leva até lá, guias da Horda do **1 ao 60**, bolsas unificadas, preços do leilão e GearScore. Grátis, em **português**, **inglês** e **espanhol**.

**[Baixar no CurseForge](https://www.curseforge.com/wow/addons/magrao-community-tools)** · **[Entrar no Discord](https://discord.gg/BwWEpDnJC7)** · [English description](https://www.curseforge.com/wow/addons/magrao-community-tools)

![Mapa com os objetivos e o caminho](https://media.forgecdn.net/attachments/2288/673/cbfe5e21-c267-42d5-babf-d6f36e634834-png.png)

Criado por **Magrão Community** · Discord: **magrao_.** · Instagram: **@Oliveirareal7**
Comunidade no Discord: https://discord.gg/BwWEpDnJC7

[![Publicar no CurseForge](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/actions/workflows/release.yml/badge.svg)](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/actions/workflows/release.yml)
[![Última versão](https://img.shields.io/github/v/release/Magrao456/MagraoCommunity-Addon-Wow-Forever?label=vers%C3%A3o)](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/releases/latest)
[![Licença: GPL-3.0](https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-blue)](LICENSE)

---

## Recursos

### Mapa
- **Mapa único**: o continente inteiro sem trocar de mapa, com zoom suave que segue o mouse e arrastar entre as regiões.
- **Terreno realista** visto de cima em todas as zonas, com o mar azul.
- Nomes e níveis das zonas, vilas e cidades, mestres de voo, zepelins, navios, masmorras e serviços (leiloeiro, banco, estalagem, mercadores, treinadores).
- **Busca de locais**: digite o nome (em português ou inglês) e o mapa vai até lá.
- **Missões no minimapa** e mapa todo visto ou só **por onde você passou**.
- Revela as áreas não exploradas e reabre onde você parou.
- Botão **"Onde estou"**, que leva o mapa até você e acompanha.
- **Bússola** (N, S, L, O) e **ícones de serviços** no minimapa.

### Missões
- No mapa: os objetivos que faltam, onde entregar (**?**) e quem tem missão nova para você (**!**), só as que você pode pegar.
- **Janela própria de detalhes**: objetivos, texto e recompensas, com ícones, sem o mapa se mexer.
- **Seguir esta missão**: rastreia, deixa em destaque e a seta vai sozinha de objetivo em objetivo e depois para a entrega.
- **Compartilhar todas as missões** com o grupo num clique (da de nível mais alto para a mais baixa).
- Ícone pequeno em cima dos monstros da missão e progresso no tooltip.
- Aceitar e entregar sozinho, voo automático e avisos ao grupo.

### Navegação
- **Seta verde da guia** e **seta amarela só sua**, com distância em metros e quilômetros.
- Clique no mapa para marcar; botão direito na seta ou no marcador apaga.
- **"Ir até..."** alguém do grupo e linha pontilhada no mapa até o destino.
- Ao morrer, a seta aponta para o seu corpo.

### Guias
- Guias de up da **Horda do 1 ao 60**, passo a passo. `/magrao guia analisar` acha a certa para quem já tem nível.
- Clique num passo para marcar no mapa.

### Experiência
- Pedaço **verde na barra de XP** com o XP das missões prontas para entregar.
- Clique na barra (ou `/xp`) para ver cada missão e quanto falta para upar.

### Bolsas, vendas e itens
- Bolsas e banco **unificados** (inclusive bolsas de profissão), com busca e valor pelo leilão ou vendedor.
- Vende o lixo e conserta sozinho no vendedor.
- **Destruir com um clique** os itens mais baratos quando a bolsa enche e pegar o item de missão.
- Saque rápido e tecla para saquear.
- **GearScore**, nível médio e valor do equipamento pelo leilão: seus e de quem você inspecionar.
- **Setinha** nos itens melhores que os seus, pela sua função.

### Leilão
- Preço na dica de cada item, por unidade e por pilha.
- Consulta os seus itens ao abrir; **Escanear tudo** lê o leilão inteiro.
- **Anunciar todos**: gire a rodinha e cada toque anuncia um item, pelo menor preço.

### Grupo e chat
- A busca no mapa indica as entradas das masmorras. Dentro delas, use o DungeonJournal.
- `/grupo` junta os pedidos de grupo do chat; aviso de raros e tesouros.
- Copiar texto do chat, botões de canal e aviso quando falam de você.
- `/tempo`: cronômetro, XP por hora e tempo para o próximo nível.

### Treino
- Aba no grimório com as magias que você já pode aprender e as próximas.
- No treinador de classe, **Aprender todas** mostra o total para confirmar. **Atualizar barras** substitui os postos baixos pelo maior já aprendido.

---

## Instalação

**Pelo CurseForge (recomendado):** instale pela [página do projeto](https://www.curseforge.com/wow/addons/magrao-community-tools) ou procure **Magrão Community Tools** no app do CurseForge. As atualizações chegam sozinhas.

**Manual:**
1. Baixe o `MagraoCommunityAddon-vX.Y.Z-forever.zip` na [última versão](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/releases/latest).
2. Extraia dentro de `World of Warcraft\_forever_\Interface\AddOns\`. O caminho final fica `...\AddOns\MagraoCommunityAddon\MagraoCommunityAddon.toc`.
3. Na tela de personagens, em **AddOns**, confira se o **Magrão Community Addon** está ligado.

> Use o zip da página de versões, e não o botão "Code → Download ZIP": o zip das versões já vem com o número da versão e o nome de pasta certo.

## Comandos

| Comando | O que faz |
|---|---|
| `/magrao` ou `/mca` | Abre as configurações (também pelo ícone do minimapa) |
| `/magrao guia` | Escolhe uma guia de up |
| `/mapa <lugar>` | Abre o mapa no lugar buscado |
| `/caminho 45 60` | Marca a seta nas coordenadas da zona atual |
| `/caminho missao` | Seta até onde entregar a missão selecionada |
| `/caminho limpar` | Apaga a sua marcação |
| `/xp` | Lista as missões e o XP de cada uma |
| `/grupo` | Procurar grupo pelo chat |
| `/tempo` | Cronômetro e XP por hora |
| `/magrao valor` | Valor do equipamento e GS |
| `/terreno` | Informações do terreno do mapa |
| `/magraodiag` | Diagnóstico (para relatar problemas) |

## Compatibilidade

- Feito para o **WoW Forever** (interface 16001, versão 1.60.1).
- Substitui funções de outros addons de mapa, missões, guias e bolsas. Para evitar conflitos e coisas em dobro, **deixe desligados** addons que fazem o mesmo (por exemplo MapUtils, QuestMaster, Questie, Bagnon).

## Problemas e sugestões

Abra uma [issue](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/issues) ou fale no [Discord](https://discord.gg/BwWEpDnJC7). Ajuda muito mandar:
- o que aconteceu e o que você esperava;
- a mensagem de erro (se houver) e o resultado de `/magraodiag`;
- os outros addons ligados.

## Licença e créditos

© Magrão Community. O código é distribuído sob a **[GNU GPL v3.0](LICENSE)**: você pode usar, estudar, modificar e redistribuir, desde que mantenha os créditos e a mesma licença.

- **Guias 20-38 (Sendas do Rio)**: Magrão Community Tools.
- **Guias 1-22**: adaptadas do [RestedXP Guides](https://github.com/RestedXP/RXPGuides), licença [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) (uso não comercial). Mudanças: adaptadas a este addon, coordenadas corrigidas e traduzidas.
- **Guias 22-60 e Ilha de Zefras**: convertidas do [Polestar](https://github.com/fitzforge/polestar), de fitzforge e colaboradores (GPL-3.0).
- **Missões, NPCs, objetos, itens e XP**: baseados no Questie / QuestieDB (GPL-3.0).
- **Máscaras de água do minimapa**: MapUtils, de D4KiR (GPL-3.0).

World of Warcraft é marca registrada da Blizzard Entertainment. Este projeto não tem ligação com a Blizzard.

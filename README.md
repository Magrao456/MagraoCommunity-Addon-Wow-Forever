# Magrão Community Addon

**Tudo em um para o WoW Forever**: mapa único com terreno realista, missões no mapa, seta de navegação, guias de up da Horda, bolsas unificadas, vendas, experiência e muito mais. Em **português**, **inglês** e **espanhol**.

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
- Guias de up da **Horda do 1 ao 38**, passo a passo (Durotar, Mulgore, Tirisfal, Sertões e mais).
- Clique num passo para marcar no mapa.

### Experiência
- Pedaço **verde na barra de XP** com o XP das missões prontas para entregar.
- Clique na barra (ou `/xp`) para ver cada missão e quanto falta para upar.

### Bolsas, vendas e itens
- Bolsas e banco **unificados** (inclusive bolsas de profissão), com busca e valor de venda.
- Vende o lixo e conserta sozinho no vendedor.
- **Destruir com um clique** os itens mais baratos quando a bolsa enche e pegar o item de missão.
- Saque rápido e tecla para saquear.
- **Valor do equipamento** na janela do personagem e no Inspecionar.

### Treino
- Aba no grimório com as magias que você já pode aprender e as próximas.

---

## Instalação

**Pelo CurseForge (recomendado):** procure **Magrão Community Addon** no app do CurseForge e instale. As atualizações chegam sozinhas.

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
| `/terreno` | Informações do terreno do mapa |
| `/magraodiag` | Diagnóstico (para relatar problemas) |

## Compatibilidade

- Feito para o **WoW Forever** (interface 16001, versão 1.60.1).
- Substitui funções de outros addons de mapa, missões, guias e bolsas. Para evitar conflitos e coisas em dobro, **deixe desligados** addons que fazem o mesmo (por exemplo MapUtils, QuestMaster, Questie, RXPGuides, Bagnon).

## Problemas e sugestões

Abra uma [issue](https://github.com/Magrao456/MagraoCommunity-Addon-Wow-Forever/issues) ou fale no [Discord](https://discord.gg/BwWEpDnJC7). Ajuda muito mandar:
- o que aconteceu e o que você esperava;
- a mensagem de erro (se houver) e o resultado de `/magraodiag`;
- os outros addons ligados.

## Para quem desenvolve

- Cada versão é publicada sozinha: ao enviar uma tag `vX.Y.Z`, o GitHub Actions empacota com o [BigWigs packager](https://github.com/BigWigsMods/packager), envia ao CurseForge e cria a Release aqui.
- O que entra em cada versão fica no [CHANGELOG.md](CHANGELOG.md) (a versão nova no topo).
- A versão no `.toc` (`@project-version@`) é trocada pelo número da tag no empacotamento.

```
git tag v1.2.3
git push origin v1.2.3
```

## Licença e créditos

© Magrão Community. Distribuído sob a **[GNU GPL v3.0](LICENSE)**: você pode usar, estudar, modificar e redistribuir, desde que mantenha os créditos e a mesma licença.

Dados de terceiros usados no addon, com agradecimento:
- **[Questie](https://github.com/Questie/Questie) / [QuestieDB](https://github.com/Questie/QuestieDB)** (GPL-3.0): base de dados de missões, NPCs, objetos, itens e experiência.
- **MapUtils**, de D4KiR (GPL-3.0): máscaras de água do terreno do minimapa.

World of Warcraft é marca registrada da Blizzard Entertainment. Este projeto não tem ligação com a Blizzard.

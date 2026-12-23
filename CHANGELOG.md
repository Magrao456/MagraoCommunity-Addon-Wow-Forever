# Magrão Community Addon — Changelog

Criado por **Magrão Community** · Discord: **magrao_.** · Instagram: **@Oliveirareal7**
Comunidade: https://discord.gg/BwWEpDnJC7

## v1.3.18

### Equipamentos
- Em `/magrao` > **Itens e ouro** > **Melhorias** > **Sua função**, escolha como quer jogar com cada personagem. O druida pode escolher gato, urso, cura ou equilíbrio. **Automática** continua usando os talentos.
- A dica mostra primeiro o ganho ou a perda estimada para a função ativa. Para ver só essa função, desmarque **Mostrar também as outras funções na dica do item**. Só a função ativa orienta as setas, a proteção de itens e a busca no leilão.
- A conta considera classe, nível e atributos úteis à função, inclusive quando duas versões da mesma peça têm bônus diferentes. Para gato e urso, o dano da arma não aumenta a nota. Para dano e cura, vida e armadura sozinhas não fazem um item virar melhoria. Efeitos especiais ficam fora da conta.

### Leilão
- Clique em **Escanear tudo**, espere terminar e abra **Para mim**. A lista compara os anúncios com compra imediata com seu equipamento e mostra o que já pode usar. Pesquise pelo nome, filtre pelo espaço, marque **Posso pagar** ou alterne entre **Maior ganho** e **Menor preço**. **Escolher função** abre Melhorias sem precisar escanear de novo.
- A lista vale por 24 horas no mesmo reino e mercado. Confira a oferta antes da compra. Em **Leilão**, use **Botões embaixo da janela do leilão** para exibir ou esconder o acesso.
- O preço na dica e no carrinho separa as variantes e o mercado neutro do da facção. A busca detalhada atualiza o preço por unidade sem dividir de novo as mercadorias. Uma varredura completa limpa ofertas que sumiram. Para ocultar os preços, desmarque **Mostrar o preço do leilão na dica do item** em **Leilão**.

### Treino
- Ao falar com um treinador da sua classe, **Treino** confere o custo do posto oferecido. O sinal **~** indica uma estimativa e **?** indica valor desconhecido. Confira o total no treinador antes de confirmar **Aprender todas**. Ajuste os avisos em **Missões e nível** > **Treino**.

### Mapa
- O mapa centraliza em você ao mudar de continente ou ao concluir uma viagem registrada de zepelim ou navio, mesmo que estivesse fechado. Em combate, a troca aguarda o fim da luta. Depois, você pode explorar à vontade. Para desligar, desmarque **Centralizar o mapa ao mudar de continente ou chegar de zepelim ou navio** em **Mapa**.

### Bolsas
- A janela do Magrão agora **continua em combate**: aperte **B** para abrir ou fechar e use a poção (ou outro item) com o **botão direito**, sem trocar para a bolsa do WoW. Onde liga/desliga: `/magrao` > **Itens e ouro** > **Bolsas**. Se aparecer "A ação falhou devido a um AddOn", digite `/magraobloqueio` e mande o resultado para a gente.

### Correções
- **Dungeon Journal (e outros addons de mapa)** — ao mostrar um lugar no mapa, o Dungeon Journal abria a zona e o "Um mapa só" voltava para o continente, então a marca sumia. Agora o mapa fica na zona pedida até você ir para outro mapa ou fechar; ao reabrir, volta onde você tinha parado. Funciona sozinho, não há nada para ligar.
- **Seta no "Rastrear" do Dungeon Journal** — clique em **Rastrear** numa masmorra: a seta do Magrão aponta para pegar ou entregar a missão dela mais perto e, sem nenhuma do lado de fora, para a entrada. Clique em **Rastreando** para tirar. Se você marcar outro destino, ele vale até clicar em Rastrear de novo. Dentro da masmorra não há seta. Onde liga/desliga: `/magrao` > **Mapa** ou **Navegação** > **Seta no "Rastrear" do Dungeon Journal**.
- **Mapa em combate** — corrigido o "A ação falhou devido a um AddOn" que ainda aparecia ao abrir o mapa durante a luta, quando o jogo criava ícones novos.
- **Compartilhar missões** — se o combate começar (ou já estiver em andamento), o envio de várias missões espera a luta acabar e continua sozinho. Uma missão só: clique de novo depois da luta.
- **Janelas do jogo** — em combate o addon não tenta mais abrir o mapa, a página da missão ou o banco padrão (o jogo bloqueia); quando você clica, ele avisa ou espera. Nada para ligar ou desligar.
- **Seta do grupo** — um nome de jogador que o jogo esconde durante a luta não causa mais erro.

## v1.3.17

### Treino
- No treinador de classe, clique em **Aprender todas**, confira a quantidade e o preço total e clique em **Confirmar**. A compra inclui as magias disponíveis na lista naquele momento. Se liberar novos postos, confira o novo total e repita. **Cancelar** interrompe as próximas compras.
- **Atualizar barras** troca cada atalho de posto baixo pelo maior posto aprendido da mesma magia, inclusive nas barras de formas e posturas. Macros e itens ficam como estão. Use fora de combate e com o cursor livre.
- Em `/magrao` > **Missões e nível** > **Treino**, você pode ocultar os botões do treinador, atualizar as barras agora ou ligar a atualização automática ao aprender. Ela vem desligada para quem prefere manter algum posto baixo.

### Configurações
- Abra `/magrao` e clique em um grupo para ver as abas, ou busque pelo nome da opção. **Geral** reúne idioma, minimapa e tutoriais. Para ligar ou desligar uma parte do addon, marque **Ativar este módulo** na própria aba e clique em **Recarregar agora**.
- O mapa interno e a aba **Masmorras** saíram. Use o **DungeonJournal** dentro da masmorra. A busca e as entradas no mapa do mundo continuam em **Mapa** > **Ícones no mapa**.

### Mapa e seta
- Passe o mouse na torre ou no porto para ver o destino, quanto falta para o transporte chegar, a partida e a previsão de chegada ao destino. Os ícones de plataformas vizinhas ficam separados. O zepelim parado também informa para onde vai.
- Clique na torre para a seta amarela mostrar o destino e contar o tempo de espera, inclusive depois que você chega à torre. Clique de novo para apagar. Em **Mapa**, ajuste **Zepelins e navios (com destino)** e **Clique nos ícones do mapa marca o destino**.
- Em **Zepelins e navios**, ligue **Gravar as viagens que eu faço**. Antes da primeira viagem você já vê o destino. O sinal **~** indica estimativa. Faça uma ida e volta sem descer para completar o horário.

### Leilão
- **Carrinho de compras** (novo): junte no carrinho tudo o que quer comprar e compre em sequência, sem procurar item por item. O carrinho sempre compra o **mais barato** que está à venda (e nunca um leilão seu nem um que só aceita lance).
- **Como pôr no carrinho**: com o leilão aberto, clique em **"Carrinho"** na barra embaixo da janela do leilão. Abra um item no leilão (clique nele na lista) e clique em **"Pôr no carrinho: ..."**. Também dá para clicar na caixa do topo e dar **Shift + clique** num item (bolsa, chat ou leilão), ou digitar o nome do item, escolher a quantidade e clicar em **"Pôr"**.
- **Como comprar**: clique em **"Comprar"**. O jogo só deixa comprar com um clique seu por compra (senão aparece "ação bloqueada"), então cada clique compra o próximo item. Itens comuns: um clique. Itens de pilha (ervas, tecidos, minérios...): o primeiro clique mostra o preço certo do leilão e o segundo confirma, igual ao próprio jogo. O botão sempre mostra a quantidade e o preço antes.
- **Preço máximo**: clique numa linha do carrinho para mudar a quantidade, pôr um preço máximo por unidade ou tirar o item. Se o preço passar do máximo, ou se faltar ouro, o item é pulado e o aviso fica na linha. Se o preço subir mais de 10% entre a busca e a confirmação, ele aparece em vermelho no botão.
- O rodapé mostra o total do carrinho e o seu ouro (vermelho se não der). "Pular" passa para o próximo item e "Esvaziar" limpa tudo. O carrinho fica **guardado** até você comprar ou esvaziar, mesmo saindo do jogo.
- Onde fica: botão "Carrinho" embaixo da janela do leilão; explicação e o botão "Esvaziar o carrinho" em `/magrao` > **Leilão**. O `/magraodiag` ganhou a linha "diag leilão", que mostra se o leilão do jogo tem tudo o que o carrinho usa.

### Correções
- **Poções em combate** — pressione **B** e use o item com o botão direito na bolsa original do WoW. Se a bolsa já estava aberta, ela troca ao entrar em combate. Ao sair da luta, a bolsa unificada volta se estiver ligada em `/magrao` > **Itens e ouro** > **Bolsas**.
- **Usar item pela bolsa dava "A ação falhou devido a um AddOn"**: a bolsa do Magrão trocava as funções do próprio jogo que abrem e fecham as bolsas. Quando o jogo abria as bolsas sozinho (vendedor, correio, troca...), isso "contaminava" o jogo, e usar um item (poção, comida, item de missão) com o botão direito podia ser bloqueado. Agora a bolsa do Magrão só **acompanha** as bolsas do jogo, sem mexer nelas, e usar itens volta a funcionar normalmente.
- Nada muda no jeito de usar: **B** abre e fecha, o vendedor abre e fecha sozinho, e fechar pelo **X** também fecha a bolsa do jogo, para a próxima tecla B abrir de primeira. Onde liga/desliga: `/magrao` > **Bolsas**.
- Se aparecer de novo "A ação falhou devido a um AddOn", digite `/magraobloqueio`: ele mostra qual ação foi bloqueada.

## v1.3.16

### Missões no mapa
- **Rota de entrega** (novo): um clique e a seta vai te levando para entregar as missões prontas, sempre a **mais perto primeiro**. No chat ela diz certinho o que fazer: com quem falar, em que zona, a distância e qual missão entregar. Entregou, a seta passa sozinha para a próxima mais perto, até não sobrar nenhuma. Se a entrega for em outro continente, ela diz qual zepelim ou navio pegar.
- **Como usar**: abra o mapa (**M**) e clique no botão **"Rota de entrega"** na coluna de botões do canto do mapa (junto com "Onde estou"); enquanto está ligada ele fica verde, "Rota de entrega: ligada". Ou digite **`/entregar`**. Também tem o botão "Rota de entrega (ligar/parar)" em `/magrao` > **Missões no mapa**.
- **Para parar**: clique de novo no botão, digite `/entregar` de novo, ou marque outro lugar no mapa / apague a seta com o botão direito.
- Enquanto a rota está ligada, a linha verde da guia some do mapa e fica só a laranja até a entrega (a seta da guia continua). Quando a rota acaba, a linha verde volta.
- **Bolinha de moldura nos ícones, no estilo do jogo**: o **?** de entrega e os objetivos (caveira, bolsa e engrenagem) ficam dentro do mesmo botão redondo que o próprio jogo usa nas missões do mapa, com o **?** dourado do jogo. O **!** de missão nova usa a arte do jogo e fica solto, como no jogo. Onde liga/desliga: `/magrao` > **Missões no mapa**, "Bolinha de moldura nos ícones das missões".

### Correções
- **Ícones de missão duplicados**: o destino da seta de missão punha mais um "?" (o antigo, sem moldura) por cima do ícone que já estava no mapa. Agora o destino fica marcado só com o brilho do próprio jogo em volta do ícone.
- Quando o próprio jogo também mostra o "?" de uma missão pronta, o dele some e fica só o do Magrão, para não ficar dois.
- Várias missões para entregar no mesmo NPC viram um "?" só; passe o mouse para ver todas.
- **Só as missões para entregar**: os **?** sumiam do mapa (principalmente no mapa do continente). Agora eles aparecem sempre e, nesse modo, ficam **bem maiores**, com o brilho do jogo piscando de leve e sem encolher com o mapa afastado, para achar fácil.
- O modo agora liga e desliga num **botão no canto do mapa**, **"Só entregas"** (fica verde, "Só entregas: ligado"). A caixinha e o botão que ficavam embaixo da lista de missões saíram: tapavam a lista e confundiam.

## v1.3.15

### Masmorras
- **A bolinha de onde você está não fica mais escondida**: dentro da masmorra, o DungeonJournal põe o mapa dele por cima do mapa do jogo e desenha ali a bolinha de onde você está (nas masmorras que ele já conhece). O mapa da masmorra do Magrão podia ficar por cima e esconder essa bolinha; agora, quando o mapa do DungeonJournal está aberto no mapa do jogo, o do Magrão sai da frente.
- O mapa do Magrão continua aparecendo quando o mapa do DungeonJournal não está no mapa do jogo. Onde liga/desliga: `/magrao` > **Masmorras**.
- **`/magraobolinha`** (novo): dentro da masmorra, fora de combate, testa em uns 4 segundos se o jogo deixa medir a sua posição (distância até três mestres de voo, como o DungeonJournal faz) e mostra no meio da tela "o jogo DEIXA medir" ou "o jogo BLOQUEIA". Depois devolve o destino/missão que você tinha antes.
- **Bolinha não aparece?** Dentro da masmorra, abra o mapa, espere uns 10 segundos e digite `/magraodiag`: a linha "diag bolinha" mostra se o DungeonJournal conhece aquela masmorra, se o mapa dele está aberto e se a bolinha existe; 1,5 segundo depois, a linha "diag medição" testa se o jogo deixa medir a distância até um mestre de voo (é assim que o DungeonJournal acha você) e devolve o destino que você tinha antes.

### Missões no mapa
- **Só as missões para entregar** (novo): deixa no mapa só os **(?)** das missões prontas, para você ir entregando tudo de uma vez sem a bagunça dos outros ícones. Somem os objetivos (caveira, bolsa, engrenagem), as missões novas **(!)** e os números que o próprio jogo põe nas missões que ainda faltam.
- **Como usar**: aperte **L** (ou abra o mapa) e marque a caixinha **"Só missões para entregar no mapa"** embaixo da lista de missões. Desmarque para ver tudo de novo.
- Também liga/desliga em `/magrao` > **Missões no mapa**, opção "Só as missões para entregar". Vale para o mapa grande; o minimapa continua igual.

### Correções
- **Janela de Troca**: ao entrar no jogo aparecia no chat "não deu para preparar a janela TradeFrame ... forbidden object". Uma parte da janela de Troca é protegida pelo jogo e o addon tentava ler a camada dela para pôr o cantinho de aumentar por cima. Agora ele pula as partes protegidas, a mensagem não aparece mais e a janela de Troca volta a poder ser arrastada e aumentada (aba **Janelas** do `/magrao`).

## v1.3.14

### Masmorras
- **Mapa da masmorra e "onde você está" continuam**: dentro de uma masmorra, aperte **M** e o mapa abre nela, desenhado com as imagens do próprio jogo (precisa do addon **DungeonJournal** instalado), com um botão para cada andar, os chefes no lugar e um X vermelho nos que você já derrotou. Quando o jogo não desenha o seu ponto, o addon põe uma **setinha onde você está**, virada para onde você olha.
- O botão **Ver o mapa do mundo** esconde o mapa da masmorra; o botão **Ver o mapa da masmorra**, no canto de cima do mapa, traz de volta (fechar e abrir o mapa também traz).
- Onde liga/desliga: `/magrao` > **Masmorras**: "Desenhar o mapa da masmorra com as imagens do jogo" e "Mostrar onde você está no mapa da masmorra".
- **Saíram** (não funcionavam direito): a janelinha do cronômetro da masmorra, a lista de chefes e tempo no canto do mapa, o nome dos chefes no mapa normal do jogo e os avisos no chat de início, chefe derrotado e tempo final.
- **O que continua igual**: o `/grupo` (pedidos de grupo do chat, com filtro "Só masmorras do meu nível"), as entradas de masmorra no mapa com a faixa de nível (aba **Mapa**, "Entradas de masmorras") e a busca de masmorras no mapa.

## v1.3.13

### Chat
- **Linkar missão ou item** (novo): uma janelinha para mandar no chat o link de uma missão ou de um item sem precisar caçar ele no diário ou nas bolsas.
- **Como abrir**: clique no botão de pergaminho no canto de cima do chat (ao lado do copiar e do anúncio), digite `/linkar` (ou `/linkar missao`, `/linkar item`) ou use o botão "Linkar missão ou item" na aba **Chat** do `/magrao`.
- **Missões**: mostra todas as missões do seu diário, com o nível e "pronta" nas que já dá para entregar. **Itens**: tudo o que está nas bolsas e o que você está vestindo, cada item uma vez só (com a quantidade). A busca em cima filtra pelo nome, com ou sem acento.
- **Como usar**: clique numa missão ou num item e escolha o canal no menu (Região, Comércio, LFG, Guilda, Grupo ou Dizer, só os que estão disponíveis agora). **Shift + clique** põe o link direto na caixa de digitar. Passe o mouse para ver a dica da missão ou do item.
- Nada é enviado sozinho: a caixa do chat abre com o link e você escreve o resto e aperta Enter.
- O Alt + botão direito num item continua funcionando igual. Para esconder o botão de pergaminho: aba Chat, "Botões de copiar, linkar, mensagens e anunciar no canto do chat".
- **Mensagens salvas** (novo): guarde os textos que você manda sempre (procurando grupo, vendendo algo, recado da guilda) e use com um clique. Abra pelo botão de **carta** no canto do chat, por `/mensagens` ou pela aba **Mensagens** da janela Linkar no chat.
- **Salvar**: escreva na caixa de baixo e clique em **Salvar** (ou aperte Enter). Cabem até 40 mensagens, e elas valem em todos os seus personagens.
- **Usar**: clique na mensagem e escolha o canal (Região, Comércio, LFG, Guilda, Grupo ou Dizer): a caixa do chat abre com o texto pronto, é só apertar Enter. **Shift + clique** põe o texto na caixa de digitar que já estiver aberta. No mesmo menu tem **Editar** e **Apagar**.
- Nada é enviado sozinho, para não virar spam nem dar punição. Também está na aba Chat do `/magrao`, botão "Mensagens salvas".

### Mapa e seta
- **Zepelim e navio da outra facção**: os portos da Aliança (Menethil, Auberdine, Theramore, Ventobravo, Vila Rut'theran, Costa Esquecida, Forte Plumaluna e Southshore) estavam sem facção e apareciam para a Horda como se desse para embarcar. Agora, para quem é Horda, eles ficam **cinza e avermelhados** e a dica avisa em vermelho **"Só da Aliança: a Horda não pode embarcar"**. Para quem é Aliança vale o contrário com os zepelins da Horda.
- Marcar um desses portos como destino também mostra o aviso no chat. A seta e o caminho entre continentes nunca usam transporte da outra facção, e o zepelim/navio andando no mapa só aparece nas rotas que você pode usar.
- Onde ajustar: aba **Mapa**, "Mostrar os da outra facção, apagados e com aviso". Desligado, eles somem do mapa.

### Correções
- **"A ação falhou devido a um AddOn" ao abrir o mapa em combate**: ao abrir, o jogo prepara os ícones do mapa (pontos de área, missões) de um jeito que fica proibido em combate depois que o addon mexeu no mapa, e o chat mostrava o erro. Agora, só durante o combate, o addon pula essa preparação dos ícones; quando o combate acaba tudo volta a ser como o jogo faz. Os ícones continuam aparecendo e não há nada para ligar.

## v1.3.12

### Janelas
- **Aumentar e diminuir com a rodinha**: pare o mouse em cima da barra do título e gire a rodinha do mouse: para cima aumenta, para baixo diminui (de metade até o dobro). Fica guardado para a próxima vez.
- **Cantinho que aparece**: na janela do personagem, o cantinho de aumentar ficava escondido por baixo da moldura. Agora ele fica por cima de tudo, no canto de baixo à direita; arraste para mudar o tamanho e use o botão direito nele para voltar ao normal.
- Onde ligar e desligar: aba **Janelas** do `/magrao` ("Arrastar as janelas do jogo" e "Cantinho para aumentar e diminuir a janela").

## v1.3.11

### Janelas
- **Arrastar pelo título**: em janelas como a do personagem, quase todo o fundo fica coberto pelo modelo, pelos atributos e pelos itens, e o arrastar não pegava. Agora é só clicar na **barra do título** (onde aparece o nome, como "Mama Nocry") e arrastar. Vale para todas as janelas da aba Janelas. O X de fechar e o retrato continuam funcionando normal.
- Se alguma janela não puder ser preparada, o chat avisa qual foi, em vez de ela só não se mexer.
- Lembrete: a aba Janelas é um arquivo novo do addon. Depois de atualizar, **saia do jogo e entre de novo** (só `/reload` não carrega).

## v1.3.10

### Janelas
- **Mover as janelas do jogo** (novo): igual às bolsas, agora dá para arrastar as janelas do próprio jogo para onde quiser: personagem, Inspecionar, grimório e talentos, missões, vendedor, correio, amigos, guilda, banco, leilão, treinador, profissões e outras. Clique num lugar vazio da janela e arraste. Cada janela lembra o lugar, mesmo depois de fechar e abrir de novo.
- **Aumentar e diminuir**: o cantinho de baixo à direita de cada janela muda o tamanho dela (de metade até o dobro), com tudo dentro crescendo junto. Botão direito no cantinho volta ao tamanho normal.
- **Onde ajustar**: aba **Janelas** do `/magrao`. Dá para só mover segurando Shift (para não arrastar sem querer), esconder o cantinho, desligar o arrastar ou "Voltar todas ao lugar e ao tamanho normal".
- Em combate, as janelas protegidas do jogo não se movem (o jogo bloquearia); o lugar guardado é aplicado assim que o combate acaba. O mapa continua com a opção própria de mover, na aba Mapa.

## v1.3.9

### Bolsas
- **Valor das bolsas pelo leilão**: o "Valor" no rodapé das bolsas e do banco só contava o preço do vendedor. Agora usa o menor preço visto no leilão (vezes a pilha) ou o do vendedor, o que pagar mais (já descontada a taxa do leilão na comparação). Item vinculado ou de missão conta só pelo vendedor.
- **Atualiza na hora**: com a bolsa aberta, o valor muda ao escanear ou consultar o leilão. Passe o mouse no valor para ver quanto vem do leilão, quanto do vendedor e de quando é o preço. `/magrao valor` usa a mesma conta.
- Para voltar ao preço do vendedor: aba Bolsas, "Valor das bolsas pelo preço do leilão".

### Guias
- **Horda do 1 ao 60**: a descrição na lista de addons, o tutorial e "Tudo que o addon tem" ainda diziam 1 ao 38, mas as guias já vão até o 60. Escolha a sua em `/magrao guia`.
- **Sem a marca do addon antigo**: os arquivos das guias ainda guardavam o nome e os comentários de origem do addon de guias que serviu de base. Trocamos por nomes da Magrão Community. O conteúdo, a ordem dos passos, a seta e o mapa continuam iguais.

### Mapa
- **Masmorras e lugares em inglês**: "Excavation Site: Wetlands", "City of Dalaran", "The Drowned City" e outros lugares novos do WoW Forever apareciam em inglês na dica do mapa e na busca. Agora usam o nome que o próprio jogo dá no seu idioma ou, se ele não tiver, a nossa tradução. As alas do Gládio Cruel também: Leste, Norte e Oeste. Vale em português e espanhol. A busca ainda acha pelo nome em inglês. Não há nada para ligar; os ícones ficam em Mapa.

### Leilão
- **Leilão ou vendedor?**: a dica do item agora mostra, em verde, **Lucro no leilão +** quanto ele paga a mais que o vendedor ou, em vermelho, **Prejuízo no leilão -** quanto você perderia, e diz onde é melhor vender. A conta já tira a taxa de 5% do leilão e, em pilha, vale para a pilha toda. O depósito não entra, porque volta quando o item vende. Item vinculado não mostra. No valor do rodapé das bolsas, a dica mostra o lucro somado. Para desligar: aba Leilão, "Mostrar o lucro: leilão ou vendedor?".
- **Barra de baixo**: "Vender meus itens", "Meus itens" e "Escanear tudo" não ficam mais por cima das abas do leilão. A barra começa depois da última aba e, se não couber, desce para baixo delas.

### Idioma
- **Tudo no idioma escolhido** (português, inglês ou espanhol): os tipos na busca do mapa ("Zona", "Masmorra"...) ficavam sempre em português, e várias mensagens do chat não tinham tradução. Os nomes de zonas, cidades e masmorras seguem o idioma do addon mesmo com o jogo em outro idioma.
- **Chefes, NPCs e missões**: com o jogo no mesmo idioma do addon, o nome vem do próprio jogo em vez do nome em inglês. NPC sem nome no seu idioma mostra só o serviço. Para trocar o idioma: `/magrao`, aba Geral, "Idioma / Language".

### Créditos
- Os autores e as licenças das guias (Magrão Community Tools, RestedXP e Polestar) e dos dados (Questie e MapUtils) estão no `CREDITOS.txt` do addon, citado no começo de cada guia, e no GitHub.

## v1.3.8

### Equipamento e GS
- **GS (GearScore)**: o seu aparece na janela do personagem e o dos outros jogadores ao **inspecionar**, com o nível médio dos itens. O cálculo é o do GearScoreLite. Para desligar: aba Bolsas, "Mostrar o GS".
- **Valor do equipamento pelo leilão**: "Equipamento vale" agora usa o menor preço visto no leilão, no seu e no de quem você inspeciona. Item sem preço lá (ou que vale mais no vendedor) conta pelo vendedor. Para voltar ao preço do vendedor: aba Bolsas, "Valor do equipamento pelo preço do leilão".
- **Atualiza ao escanear**: "Escanear tudo", "Meus itens" e até as suas buscas no leilão mudam o valor na hora, com a janela aberta.
- Os dois ficam numa **plaquinha no pé do personagem**, logo acima das armas, sem cobrir os botões de girar e aproximar.
- Passe o mouse em cima para ver quanto vem do leilão, quanto do vendedor e de quando é o preço. `/magrao valor` também mostra o seu GS.

## v1.3.7

### Leilão
- **Anunciar todos**: botão novo em "Vender meus itens". Clique nele e **gire a rodinha do mouse** em cima da janela: cada toque anuncia um item marcado, até acabar. Clique em "Parar" (ou feche a janela) para interromper. O jogo exige uma ação sua por anúncio, por isso um clique só não anuncia tudo.
- Se o jogo pedir confirmação de um item, a rodinha **pula esse item** e anota na lista: ela nunca confirma sem você ver. Para anunciar esse item, marque de novo e use "Anunciar próximo".

### Mapa
- **Mapa sem ícones nem nomes**: aberto em combate, o mapa ficava preso na zona e, ao arrastar para fora dela, só aparecia o terreno. Agora ele **volta sozinho ao continente** assim que o combate acaba (ou você fecha a página da missão), sem mudar o que está na tela. Vale com "Um mapa só" ligado, em Mapa.
- **Durante o combate** o jogo não deixa trocar de mapa, então os ícones, as missões e os nomes das **zonas vizinhas** aparecem ali mesmo ao arrastar. Vale com "arrastar entre regiões" ligado, em Mapa.
- Reabrir o mapa depois de um combate não troca mais de mapa várias vezes seguidas.

### Correções
- **"A ação falhou devido a um AddOn"**: essa mensagem do jogo não diz qual addon foi. Digite `/magraobloqueio` para ver o addon e a ação das últimas vezes. Fica guardado sozinho e não há nada para ligar.

## v1.3.6

### Mapa
- **Mapa todo visto ou onde passei**: o botão novo no canto esquerdo do mapa troca entre os dois. Em "onde passei", os lugares em que o seu personagem ainda não esteve ficam escurecidos e clareiam conforme você anda. Vale o que o jogo já marcou como explorado, e o caminho que você andar a partir de agora (voo de mestre de voo não conta no caminho).
- **Você escolhe a opacidade**: em Mapa, Áreas não exploradas, "Quanto escurecer onde não passei" vai de 10% a 100% (tudo escondido). A sombra segue o desenho da costa: o mar continua azul. Começa em "todo visto", como era. No mesmo lugar dá para esconder o botão.

### Minimapa
- **Ícones das missões no minimapa**: os mesmos do mapa (caveira, bolsa, engrenagem, `?` de entregar e `!` de missão nova), no lugar certo, em vez da área azul. Passe o mouse para ver a missão e o que falta. Se o addon não conhece o lugar de uma missão, usa o ponto que o jogo informa.
- Em Missões no mapa, "Missões no minimapa": liga e desliga os ícones, muda o tamanho e traz a área azul de volta (pede recarregar).

### Guias
- **Guia certa para quem já jogou parte do caminho**: `/magrao guia analisar` dá uma nota a cada guia pelo seu nível, raça, classe, missões feitas, missões no diário, XP que falta e onde você está, e mostra o porquê.
- **Entrar no ponto certo**: `/magrao guia entrar` começa a melhor guia no primeiro trecho que ainda serve, em vez do passo 1. `/magrao guia desfazer` volta ao que estava antes.
- Até o nível 14, dá preferência à região onde a sua raça nasce.

### Correções
- **Congelamento em grupo**: com o mapa aberto e dois membros do grupo perto um do outro, o jogo podia travar de vez. Corrigido.
- **Mapa em combate**: "Onde estou" não troca mais de mapa durante o combate (podia abrir a janela "ação bloqueada"). Ele centraliza no mapa que estiver aberto.
- **Minimapa que gira**: os ícones e a bússola apareciam espelhados para quem usa o minimapa girando com o personagem.
- **Guia**: avança ao chegar no lugar mesmo quando o jogo esconde a sua posição exata.
- **Mapa, seta e coordenadas**: sem erros repetidos quando o jogo esconde a posição ou o nome de alguém.
- **Melhor recompensa**: espera os itens carregarem antes de escolher. Se não carregarem em 3 segundos, não escolhe nada e avisa você. Liga e desliga na aba Missões.
- **Saque**: desligar o módulo devolve o saque automático e a tecla de interação do jogo como estavam.
- **Terreno**: se o jogo ainda não tinha os dados ao entrar, o mapa tenta de novo sozinho, sem precisar de `/reload`.
- **Abandonar** na janela da missão: confere se o jogo marcou a missão certa antes de pedir a confirmação.

## v1.3.5

### Mapa
- **Nome no ícone do grupo**: um nome pequeno, na cor da classe, embaixo do ícone de cada um do seu grupo ou raide. Quem está junto fica um embaixo do outro. Para desligar: aba Navegação.
- **Mais zoom**: a rodinha aproxima até 2,5 vezes mais no continente, e o dobro nas zonas. Em Mapa, "Zoom máximo do mapa" vai de 100% (como era) a 400%.
- A linha pontilhada continua com os pontos juntos, mesmo com muito zoom.

### Chat
- **Linkar item**: Alt + botão direito num item (bolsa, banco, equipamento, vendedor) abre um menu para pôr ele na caixa de digitar ou direto em Região, Comércio, LFG, Guilda, Grupo ou Dizer. Nada é enviado sozinho. O botão direito sozinho continua usando o item. Para desligar: aba Chat.

### Destruir itens
- **Bolsa cheia**: ao destruir um item na janelinha que abriu sozinha, o addon **pega o item que não coube e fecha a janela**. Pega só o que cabe, sem repetir o aviso de bolsa cheia. Se o item não puder ser pego, ela continua aberta. Aberta por você, continua como antes. Para desligar: aba Destruir itens.

### Correções
- **Nomes no mapa**: lugares repetidos ("Encruzilhada" e "A Encruzilhada") aparecem uma vez só, no mapa e na busca. Nomes de teste que sobraram nos dados do jogo, como "zzOLDPowderfuse Port", não aparecem mais no mapa, no mapa de voo nem na busca.
- **Mapa**: os botões Onde estou, Ir até..., Compartilhar missões e Abandonar missões ficam em coluna no canto esquerdo e não cobrem mais o **nome da zona**, no alto do mapa.
- **Dica dos botões do mapa**: uma frase só, ao lado do botão, e só depois de parar o mouse nele. Os menus de "Ir até..." e "Compartilhar" também abrem ao lado, sem cobrir os outros botões.
- **Barra de baixo do mapa**: sem a faixa preta. Fica só o nome da zona, o nível e as coordenadas, com contorno para ler em qualquer terreno.

## v1.3.4

### Chat (novo)
- **Aparência**: hora nas mensagens, nome na cor da classe, tamanho da letra, rodinha e se o texto some. Começa em "Como está no jogo": nada muda até você escolher.
- **Falar sem comandos**: botões em cima do chat para Região, Comércio, LFG, Guilda, Grupo, Dizer e Gritar. Clique, escreva e aperte Enter. Escolha quais aparecem na aba Chat.
- **Copiar** por cima do próprio chat, com os links no fim: botãozinho no canto do chat ou `/copiar`.
- **Aviso quando falam de você**: o seu nome ou palavras que você escolher, com som (desligado por padrão).

### Anúncio (novo)
- **Anunciar com um clique**: escreva a mensagem na aba Chat, escolha o canal (procurar grupo, geral, comércio, guilda ou grupo) e o addon lembra na hora certa. Aparece em cima do chat; `/anuncio` mostra na hora.
- **Seguro**: nada é enviado sozinho. Limite de 5 minutos por canal, 1 minuto entre canais e 6 por hora, somando todos os personagens. Não aparece em combate, em masmorra nem ausente.

### Guilda (novo)
- **A janela da guilda do jogo melhorada** (tecla J, aba de membros): busca por nome, nota, zona ou patente; filtros de online, sumidos, classe e função; ordena clicando na coluna; notas, sussurrar e convidar ali mesmo.
- A função (tanque, cura, dano) vem da nota pública.
- O botão embaixo da janela volta para a lista do jogo, para promover, expulsar e mudar notas. Para desligar: aba Guilda.

### Seta e guias
- **Destino em outro continente**: em vez de sumir e dizer só "outro continente", a seta leva até o **zepelim ou navio certo** e diz qual pegar e para onde. Perto dele, avisa para esperar e mostra o tempo, se o horário já foi aprendido.
- O chat avisa uma vez, a guia mostra "Primeiro: pegue o zepelim em...", e a linha do mapa vai até a torre. Escolhe o caminho mais curto da sua facção, com baldeação se precisar.

### Correções
- **Retirada a caveira automática em grupo**: o WoW Forever não deixa addon marcar o alvo, e ela abria a janela "ação bloqueada" ao bater num monstro. As opções dela saíram da aba Procurar grupo.
- Os botões de sussurrar e pedir convite (Procurar grupo) e o link da missão na guia usam a caixa de digitar do jeito deste cliente.

### Novidades
- **Aviso de versão nova** no chat ao entrar no jogo, no idioma escolhido. O addon fica sabendo pelos outros jogadores que o usam (da 1.3.4 em diante). Para desligar: aba Sobre.
- **Mensagem ao entrar**: agora diz "Magrão Community Tools carregado". O número da versão fica no título das janelas.

## v1.3.3

### Leilão (novo)
- **Preço na dica do item**: menor preço do leilão, por unidade e por pilha, e há quanto tempo foi visto.
- **Bolsa consultada sozinha** ao abrir o leilão e a cada item novo que entra nela. O botão "Escanear tudo" lê o leilão inteiro.
- **Vender meus itens**: lista a bolsa com o menor preço e anuncia um item por clique. Não anuncia sozinho o que o vendedor paga mais, preço suspeito ou item melhor que o seu.

### Melhorias (novo)
- **Setinha nos itens melhores que os seus** (bolsas, banco, vendedor, missão e saque): verde dá para usar, amarela falta nível. A dica diz quanto melhora, pela sua classe e função.
- Item melhor que o seu **não é vendido como lixo** nem aparece para destruir.

### Configurações
- Menu em grupos com ícones, seções que abrem e fecham e topo fixo.
- **Ícone de novidades** (cartinha), com um "!" quando há algo que você ainda não viu.

### Guias, mapa e seta
- **Clicar num passo** da lista leva a guia para ele; Shift + clique só marca no mapa.
- **Posições padrão novas**: setas da guia e da sua marcação lado a lado no alto da tela, e a guia na borda direita. Quem já moveu não perde o lugar.
- Botão para resetar a posição da janela da guia.

### Missões
- **Abandonar várias missões de uma vez** (opção desligada por padrão): escolha por cor (brancas/cinzas, verdes, amarelas...) ou todas, com confirmação. Missões prontas ou só de entregar nunca são abandonadas.

### Zepelins e navios (novo)
- **Aprende o horário viajando**: guarda partida, chegada, parada e caminho, para todos os personagens. Uma ida e volta sem descer completa.
- **Ícone andando no mapa**, com a linha da rota, e na torre o tempo até o próximo. `/magrao partiu` acerta o horário.
- Troca de horários com o grupo e a guilda (opção desligada por padrão).

### Ícones e animações do mapa
- **Tamanho separado** para caveira, bolsa, engrenagem, entregar e missão nova, de 30% a 180%. Caveira, bolsa e engrenagem nascem menores.
- **Ícones amontoados do mesmo objetivo viram um**, e todos encolhem com o mapa afastado.
- **Animações suaves** (dá para desligar): o arraste desliza, ícones e nomes surgem aos poucos e a marcação aparece com um salto.

### Grupo
- **Caveira automática** no monstro que você bate, em grupo (opção desligada por padrão).

### Tempo e treino
- Relógio ao lado do minimapa, com as opções de tempo.
- A lista de treino mostra as magias de todos os níveis, com o preço.

### Correções
- Com a janela da guia travada, arrastar não grava mais uma posição.

## v1.3.2

### Novidades
- **Novo:** Tempo.
- Melhorias em: Configurações, Núcleo, Tutoriais, Dados, Traduções, Bolsas, Destruir itens, Experiência, Procurar grupo, Guias, Mapa, Missões no mapa, Masmorras, Navegação, Raros, Saque, Boas-vindas, Treino, Vendas.

## v1.3.1

### Missões
- **Ícone em cima dos monstros da missão**: mais confiável; usa também o que o próprio jogo informa, vale para missões novas e atualiza assim que você pega a missão.
- Aviso quando as placas de nome (tecla V) estão desligadas, e `/magrao icones` para conferir.

### Guias
- **Guias novas da Horda do 22 ao 60**, só do WoW Forever, com Sendas do Rio, Shen'dralas e Monte Hyjal, e **Ilha de Zefras 1-15** (Skyborne). Feitas e adaptadas pela Magrão Community.
- **Próxima guia automática**: ao terminar uma guia, a próxima começa sozinha, certa para a sua raça, classe e nível (dá para desligar).
- **Guia recomendada no topo da lista**, seguida da próxima; as concluídas ficam marcadas.
- **Sem nível para aprender uma magia ou aceitar uma missão**: a guia volta para a parte de upar, com a seta no lugar de caça e quanto falta de XP, e retorna sozinha quando você alcança o nível.
- Avisa quando **falta dinheiro** para a magia do passo.
- **Passos de treino por nível** estavam invertidos (apareciam para quem não tinha o nível e sumiam para quem tinha). Corrigido.
- **Janela da guia**: não fica mais com os textos por cima dos botões quando o passo muda em combate.
- **Voltar / Shift + clique**: o passo aberto assim agora avança sozinho quando você termina.
- A guia 17-22 agora continua na 22-23.
- **Destinos das guias corrigidos**: muitos passos (todos os de Mulgore) ficavam sem destino, com a mensagem "o passo não tem destino no mapa". Agora a seta, a linha e o marcador vão para o lugar certo.
- **Passos sem lugar anotado** usam o banco de missões: quem dá, onde entregar ou onde fica o objetivo.
- **Rotas de caça** começam pelo ponto mais perto de você, e a seta não fica mais presa no marcador da área.
- **Passos que dependem de outro** não são mais pulados sem querer.
- "Entre em/saia de" uma zona funciona com o jogo em português ou espanhol.
- A seta de um passo marcado some quando você termina o passo.

### Correções
- **Mapa da masmorra**: não cobre mais a tela de preto quando o jogo não tem a imagem.
- **Masmorras com alas** (Scarlet Monastery, Dire Maul, Stratholme): botão para escolher a ala no mapa.
- O mapa respeita o modo RPG do DungeonJournal.

## v1.3.0

### Tutoriais
- **Tutorial passo a passo** de tudo que o addon tem: abre sozinho na primeira vez, logo depois da janela de boas-vindas, com botões para abrir cada coisa de que o passo fala.
- **Cada aba das configurações tem o seu tutorial**, que abre na primeira vez que você entra nela; depois, o botão "Tutorial" no alto da aba mostra de novo.
- Opção para **não abrir os tutoriais sozinho** e para mostrar todos de novo. Também: `/magrao tutorial`.

### Masmorras (novo)
- **Cronômetro da masmorra**: conta o tempo e os chefes derrotados; morreu ou deu /reload, o tempo continua. Ao derrotar o último chefe, mostra o tempo final.
- **Chefes com X vermelho** quando derrotados, com o nome sempre visível no mapa. Lista própria dos chefes das masmorras clássicas, com o nome no seu idioma.
- **Mapa da masmorra lá dentro**, desenhado com as imagens do próprio jogo, com andares e chefes no lugar (com o addon DungeonJournal instalado).
- **"Você está perto de..."**: mostra de qual chefe você está perto e troca sozinho para o andar dele.

### Raros (novo)
- **Aviso de monstro raro e de tesouro** perto de você: som, mensagem no meio da tela e no chat, com o lugar.
- **Botão para mirar o raro** e pôr a seta até ele; raros vistos ficam marcados no mapa.

### Procurar grupo (novo)
- **Janela com os pedidos de grupo do chat** (`/grupo`): masmorra, função que falta, quem pediu e há quanto tempo, com filtros por nível e função.
- Botões para **sussurrar, pedir convite e convidar**, e para publicar o seu pedido no canal.

### Mapa e seta
- **Clique duplo** num lugar vazio marca e desmarca; **num ícone basta um clique**. Arrastar move o mapa sem marcar, e a dica dos ícones aparece como antes.
- **Busca de locais** acha masmorras e raides pelo nome e vai até o lugar **centralizando com zoom**; a caixa fica no canto de baixo, com fundo escuro.
- **Mapa de voo**: nome de cada voo sempre visível (verde onde você está, cinza onde ainda não dá) e nomes e níveis das zonas.
- **Mortes do grupo**: uma caveira com o nome fica onde alguém do grupo morreu, no mapa e no minimapa; clique nela para pôr a seta até o corpo.
- Dentro de caverna ou masmorra com mapa próprio, o mapa abre nela.

### Missões
- **Compartilhar missões por região**: escolha a região do diário (ou todas).
- Clicar na **bolinha da missão** na lista do mapa também segue a missão.

### Correções
- Marcar outro lugar troca a marcação de verdade (o losango antigo do jogo não fica para trás).
- Arrastar o mapa e as dicas dos ícones de missão voltaram a funcionar.
- O mapa não volta para fora da masmorra ao abrir.

## v1.2.2

### Missões
- **Janela própria de detalhes da missão**: clicar numa missão (lista do mapa, ícone ou rastreador) abre uma janela com objetivos, texto e recompensas, e o mapa não se mexe nem pisca.
- Tudo com **ícones fáceis de identificar**: tipo de cada objetivo (monstro, item, objeto), progresso em destaque, nível na cor da dificuldade, recompensas só com ícone e borda da qualidade.
- **Seguir esta missão**: rastreia, deixa em destaque e põe a seta amarela no próximo objetivo; a seta pula sozinha para o próximo e, com a missão pronta, para o NPC de entrega.
- **Clicar numa missão já põe a seta nela** (pode desligar nas opções do Mapa).
- **Compartilhar todas as missões** com o grupo num clique, da de nível mais alto para a mais baixa (botão no mapa e na janela).

### Mapa e seta
- **Ícones no minimapa**: leiloeiro, banco, estalagem, mercadores, treinadores, voos e mais, em volta de você, seguindo zoom e rotação.
- **Marcar no mapa ficou confiável**: no mapa único qualquer clique no continente marca, um tremido da mão não cancela o clique e os ícones de voo, área e masmorra também marcam.
- **Marcar outro lugar troca a seta** e **desmarcar com o botão direito apaga de verdade**; uma missão seguida não passa mais por cima da sua marcação depois de /reload.

### Correções
- O mapa não troca de zona durante o combate (evita "Ação falhou devido a um AddOn").
- Proteção contra valores ocultos do WoW Forever na distância da guia, na seta do grupo, na bússola e nos serviços.
- Reparo automático e página de missão do jogo mais seguros; traduções que faltavam em inglês e espanhol.

## v1.2.1

### Mapa
- **Nomes de vilas e cidades sempre visíveis**: Encruzilhada, Vila Catraca, Orgrimmar, Cidade Baixa etc. aparecem ao abrir o mapa, sem precisar aproximar ou carregar nada.
- Os nomes agora vêm dos pontos de voo e dos pontos de área do próprio jogo; funcionam no mapa da zona e no continente.
- A opção "Nomes das vilas e cidades" continua podendo desligar os rótulos.
- **Busca de locais corrigida**: agora encontra vilas e cidades (Vila Catraca, Encruzilhada, Angra do Butim...) sem precisar explorar ou visitar antes.
- A busca aceita o nome em **português ou inglês** ("encruzilhada" ou "crossroads"), com ou sem artigo.
- Ao escolher um resultado, o mapa **desliza e aproxima suavemente** até o lugar certo, sem dar saltos bruscos.
- **Clique nos ícones do mapa também marca destino**: loja, banco, mestre de voo, masmorra, zepelim etc. colocam a seta amarela no ponto exato. Botão direito no ícone apaga.

### Bolsas
- **Correção**: o clique na bolsa de herbalismo, mineração ou reagentes (ID 5 no WoW Forever) agora abre a janela unificada.
- Bolsas de profissão e reagentes passam a aparecer junto com as outras; somente os baús do banco (ID 6 em diante) abrem a janela do banco.
- A chaveira continua abrindo a janela de bolsas, como antes.

### Guias
- Grupos das guias renomeados para **Magrão Community**; links antigos de vídeo trocados pelo Discord da comunidade.
- Marcadores de cor das guias passaram a usar o formato interno do addon (`|cMC_`), sem identificadores de outros projetos.

### Geral
- **Créditos centralizados na Magrão Community**: agora apenas a Magrão Community aparece nos arquivos, nas traduções e na janela de configurações.
- Removida a seção "Addons substituídos" (e suas traduções), que listava projetos externos.
- Cabeçalhos e textos com acentuação corrompida corrigidos.

## v1.2.0

### Mapa
- **Mapa único**: tudo fica no continente, sem trocar de mapa. Ao abrir uma zona, o mapa mostra o continente já com zoom nela.
- **Terreno realista** visto de cima em todas as zonas, com o mar em azul.
- Zoom suave que acompanha o mouse; a rodinha não pula mais para outro mapa.
- Arrastar o mapa passa para as regiões vizinhas.
- O mapa **abre onde você parou** (mesma região, zoom e posição).
- Nomes e faixas de nível das zonas no continente.
- Mestres de voo, zepelins, navios e masmorras no continente.
- Botão **"Onde estou"**: o mapa vai até você e acompanha enquanto anda.
- Clique esquerdo não troca de mapa sem querer.
- Coordenadas repetidas removidas (ficam as do jogo).
- **Bússola** no minimapa (N, S, L, O).

### Missões no mapa
- Ícones dos **objetivos** que faltam (monstros, itens e objetos).
- **"?"** onde entregar as missões prontas e **"!"** nas missões que você já pode pegar.
- Clique num ícone para marcar o caminho até ele.
- Opção para esconder a área azul de objetivos do jogo.

### Navegação
- **Seta amarela pessoal**: lugar marcado no mapa, missão marcada ou membro do grupo.
- A seta verde da guia fica sempre na guia.
- Ctrl + clique em qualquer lugar do mapa marca; botão direito na seta ou no marcador apaga.
- Distâncias em **metros e quilômetros**.

### Experiência
- Barra de XP com um **pedaço verde** mostrando o XP das missões prontas para entregar.
- Clique na barra (ou `/xp`) para ver a lista de missões, o XP de cada uma e quanto falta para upar.

### Itens e personagem
- **Destruir com um clique**, sem confirmação dupla, e pegar logo em seguida o item que estava esperando.
- Quando um **item de missão** não cabe nas bolsas, a janela de destruir abre sozinha.
- **Valor do equipamento** no topo da janela do personagem.

### Geral
- **Janela de boas-vindas** com criador, Discord, novidades e "Tudo que o addon tem".
- **Escolha de idioma** na primeira vez que o addon é aberto.
- Janela de escolher guia com fundo sólido.
- Correções de erros do mapa e do aviso "A ação falhou devido a um AddOn".

## v1.1.0
- Módulo **Missões**: aceitar e entregar sozinho (com guia ativa, só as missões da guia), voo automático para o destino da guia e avisos ao grupo.
- **Navegação**: seta com distância, linha pontilhada no mapa e "Ir até..." alguém do grupo.
- Aba de **treino no grimório**: magias que você já pode aprender e as próximas.
- Valor de venda das bolsas e do equipamento (também no Inspecionar).
- Ícone no menu de addons do minimapa.
- Idiomas: **português, inglês e espanhol**.

## v1.0.0
- Primeira versão: busca de locais no mapa, ícones de serviços, vendas automáticas de lixo e reparo, destruir itens baratos, bolsas e banco unificados, saque rápido e guias de up da Horda do 1 ao 38.

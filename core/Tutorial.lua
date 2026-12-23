-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Tutoriais passo a passo
-- Um tour de tudo que o addon tem (abre sozinho na primeira vez) e um tutorial
-- para cada aba das configurações (abre sozinho na primeira vez que a aba é
-- aberta). Dá para desligar a abertura automática e rever quando quiser:
-- botão "Tutorial" de cada aba ou /magrao tutorial.
local _, M = ...
local T = M.T

---------------------------------------------------------------------------
-- Ações dos passos ("Fazer agora")
---------------------------------------------------------------------------
local function OpenMap()
	if InCombatLockdown() then M.Print("saia do combate para abrir o mapa.") return end
	if WorldMapFrame and not WorldMapFrame:IsShown() then
		if ToggleWorldMap then ToggleWorldMap() else ShowUIPanel(WorldMapFrame) end
	end
end
local function OpenConfig(key) return function() M:ToggleConfig(key) end end
local function Call(name) return function() if M[name] then M[name]() end end end

local A = {
	config = { label = "Abrir configurações", func = OpenConfig("geral") },
	map = { label = "Abrir o mapa", func = OpenMap },
	guides = { label = "Escolher guia", func = Call("ShowGuideList") },
	xp = { label = "Abrir a lista de XP", func = Call("ToggleXPWindow") },
	bags = { label = "Abrir as bolsas", func = Call("ToggleBags") },
	training = { label = "Abrir lista agora", func = Call("ToggleTraining") },
	destroy = { label = "Abrir janela agora", func = Call("ShowDestroyWindow") },
	welcome = { label = "Abrir boas-vindas", func = Call("ShowWelcome") },
}

---------------------------------------------------------------------------
-- Passos
---------------------------------------------------------------------------
local TUTORIALS = {
	inicio = { title = "Tutorial do addon", steps = {
		{ title = "Bem-vindo!", text = "Este tutorial mostra, passo a passo, tudo que o Magrão Community Addon faz. Use |cffffd100Próximo|r para avançar. Para rever depois: |cffffd100/magrao tutorial|r." },
		{ title = "Configurações", text = "Digite |cffffd100/magrao|r ou clique no ícone do minimapa. Cada aba tem um botão |cffffd100Tutorial|r que explica tudo que ela tem.", action = A.config },
		{ title = "Mapa", text = "Aperte |cffffd100M|r. O mapa é um só: arraste para andar e use a rodinha para dar zoom. A caixa de busca, no canto de baixo, acha cidades, vilas e masmorras.", action = A.map },
		{ title = "Marcar um destino", text = "No mapa, clique duplo num lugar vazio põe a sua seta amarela; clique duplo em cima da marcação apaga. Num ícone (missão, entrada, serviço) basta um clique." },
		{ title = "Missões no mapa", text = "Os ícones mostram os objetivos que faltam, onde entregar (|cffffd100?|r) e quem tem missão nova (|cffffd100!|r). Passe o mouse para ver o nome e o nível." },
		{ title = "Seguir uma missão", text = "Clique numa missão na lista do mapa (ou na bolinha ao lado dela): a seta vai de objetivo em objetivo e depois para a entrega." },
		{ title = "Guias de up", text = "Guias da Horda do 1 ao 60, passo a passo. Escolha uma guia em |cffffd100Escolher guia|r ou clique com o botão direito no ícone do minimapa.", action = A.guides },
		{ title = "Experiência", text = "O pedaço verde na barra de XP é o XP das missões prontas. Clique na barra (ou digite |cffffd100/xp|r) para ver cada missão.", action = A.xp },
		{ title = "Bolsas e vendas", text = "Aperte |cffffd100B|r: todas as bolsas numa janela só, com busca. No vendedor, o lixo é vendido e o equipamento consertado sozinho.", action = A.bags },
		{ title = "Treino e saque", text = "No grimório (|cffffd100P|r) tem a aba |cffffd100O que treinar?|r. A tecla |cffffd100G|r saqueia o corpo mais perto." },
		{ title = "Pronto!", text = "Esse é o principal. Dúvidas e sugestões no Discord da comunidade (link na janela de boas-vindas). Bom jogo!", action = A.welcome },
	} },
	geral = { title = "Tutorial: Geral", steps = {
		{ title = "Aba Geral", text = "Aqui você escolhe o idioma, o botão do minimapa e os tutoriais." },
		{ title = "Idioma", text = "Clique no botão de idioma para trocar entre português, inglês e espanhol. Depois clique em |cffffd100Recarregar agora|r." },
		{ title = "Módulos", text = "Abra um grupo à esquerda e escolha uma aba. Marque ou desmarque Ativar este módulo e clique em Recarregar agora." },
		{ title = "Menu e seções", text = "Clique no nome do grupo para abrir ou fechar. Nas abas maiores, os títulos das seções também abrem e fecham." },
		{ title = "Novidades", text = "A cartinha no alto da janela mostra o que mudou. Um |cffffd100!|r nela quer dizer que há novidade que você ainda não viu. Botão direito: todas as versões." },
		{ title = "Buscar opção", text = "Não achou uma opção? Digite na caixa |cffffd100Buscar opção...|r, no alto à esquerda: o addon leva você até ela." },
		{ title = "Tutoriais", text = "Cada aba tem o seu tutorial, que abre sozinho na primeira vez. Não quer que abram sozinhos? Desmarque |cffffd100Abrir os tutoriais sozinhos na primeira vez|r." },
	} },
	mapa = { title = "Tutorial: Mapa", steps = {
		{ title = "Um mapa só", text = "O mapa do addon mostra o continente inteiro, sem trocar de mapa, com o terreno visto de cima.", action = A.map },
		{ title = "Depois da viagem", text = "Ao mudar de continente, o mapa volta para você, mesmo se estava fechado. Em combate, ele espera a luta acabar. Desmarque Centralizar o mapa nesta aba para desligar." },
		{ title = "Andar e dar zoom", text = "Arraste com o botão esquerdo para andar. A rodinha aproxima e afasta seguindo o mouse. O botão direito volta para o continente." },
		{ title = "Busca de locais", text = "Use a caixa |cffffd100Buscar local ou masmorra...|r no canto de baixo do mapa. Escolha o resultado e o mapa vai até lá, com zoom. Alt + arrastar move a caixa." },
		{ title = "Onde estou", text = "O botão do bonequinho leva o mapa até você e acompanha enquanto você anda. Arrastar o mapa para de seguir." },
		{ title = "Tudo ou onde passei", text = "O botão |cffffd100Mapa: tudo visto|r, no canto esquerdo do mapa, troca para |cffffd100Mapa: onde passei|r: o que você ainda não visitou fica escurecido. Ajuste quanto nesta aba, em |cffffd100Áreas não exploradas|r." },
		{ title = "Ícones", text = "Voos, zepelins, navios, masmorras e serviços (banco, leiloeiro, estalagem...) aparecem no mapa e no minimapa. Escolha quais nesta aba, em |cffffd100Ícones no mapa|r." },
		{ title = "Detalhes da missão", text = "Clicar numa missão abre uma janela própria com objetivos e recompensas, e o mapa não se mexe. O botão |cffffd100Compartilhar missões|r manda todas para o grupo." },
	} },
	navegacao = { title = "Tutorial: Navegação", steps = {
		{ title = "Duas setas", text = "A seta verde é da guia. A seta amarela é só sua: lugar marcado, missão seguida ou alguém do grupo. As duas mostram a distância." },
		{ title = "Marcar no mapa", text = "Clique duplo num lugar vazio marca; clique duplo em cima da marcação apaga. Ctrl + clique marca em qualquer lugar de uma vez.", action = A.map },
		{ title = "Marcar num ícone", text = "Num ícone do mapa basta um clique para marcar; outro clique no mesmo ícone desmarca. O botão direito na marcação também apaga." },
		{ title = "Ir até...", text = "O botão |cffffd100Ir até...|r, no canto esquerdo do mapa, segue alguém do grupo. A linha pontilhada mostra o caminho." },
		{ title = "Comandos", text = "|cffffd100/caminho 45 60|r marca coordenadas da zona atual. |cffffd100/caminho missao|r vai até a entrega da missão selecionada. |cffffd100/caminho limpar|r apaga." },
		{ title = "Outro continente", text = "Se o destino for em outro continente, a seta leva até o zepelim ou navio certo e diz qual pegar." },
		{ title = "Dungeon Journal", text = "Clique em Rastrear numa masmorra: a seta leva até pegar ou entregar as missões dela e depois até a entrada." },
		{ title = "Ao morrer", text = "A seta amarela aponta para o seu corpo. Ao reviver, ela volta para o destino de antes." },
		{ title = "Mortes do grupo", text = "Se alguém do seu grupo morrer, uma caveira com o nome dele fica no lugar, no mapa e no minimapa (longe, ela fica na borda do minimapa apontando a direção). Clique na caveira do mapa para pôr a seta até o corpo." },
	} },
	raros = { title = "Tutorial: Raros", steps = {
		{ title = "Aviso de raro", text = "Quando aparece um monstro raro ou um tesouro perto de você, o addon toca um som, mostra uma mensagem no meio da tela e escreve no chat onde ele está." },
		{ title = "Botão do raro", text = "Aparece um botão no alto da tela. Clique nele para mirar o raro e pôr a seta amarela até ele. Botão direito fecha; Shift + botão direito nunca mais avisa daquele raro." },
		{ title = "Raros no mapa", text = "Os raros que você já viu ficam marcados no mapa com uma caveira laranja. Passe o mouse para ver o nome e quando foi visto.", action = A.map },
		{ title = "Ajustes", text = "Nesta aba você escolhe avisar de raros, de tesouros, dentro de masmorras, o som, a mensagem e se a seta vai sozinha." },
	} },
	grupo = { title = "Tutorial: Procurar grupo", steps = {
		{ title = "Pedidos do chat", text = "O addon lê os pedidos de grupo do chat (LFG, LFM, \"procurando\", \"precisa de tank\"...) e junta tudo numa janela. Digite |cffffd100/grupo|r para abrir.", action = { label = "Abrir a janela", func = function() if M.byKey.grupo and M.byKey.grupo.Toggle then M.byKey.grupo.Toggle(true) end end } },
		{ title = "Cada linha", text = "Cada linha mostra há quanto tempo foi o pedido, se é um |cffffd100Grupo|r procurando gente ou um |cff80c0ffJogador|r procurando grupo, a masmorra (verde = do seu nível), a função que falta e quem pediu." },
		{ title = "Botões", text = "|cffffd100Sussurrar|r e |cffffd100Pedir convite|r abrem o chat com o texto pronto: você confere e aperta Enter. |cffffd100Convidar|r chama o jogador para o seu grupo." },
		{ title = "Filtros", text = "Busque por palavra, mostre só as masmorras do seu nível e escolha a sua função: aparecem só os grupos que precisam de você." },
		{ title = "Seu pedido", text = "Escreva o seu pedido embaixo e clique em |cffffd100Publicar no canal|r para mandar no canal de procurar grupo (você precisa estar nele)." },
	} },
	mapaMissoes = { title = "Tutorial: Missões no mapa", steps = {
		{ title = "Os ícones", text = "Caveira, bolsa ou engrenagem: objetivos que faltam (monstros, itens, objetos). |cffffd100?|r: onde entregar. |cffffd100!|r: quem tem missão nova para você.", action = A.map },
		{ title = "Ver os detalhes", text = "Passe o mouse num ícone para ver o nome da missão, o nível e o que falta." },
		{ title = "Marcar", text = "Um clique no ícone põe a seta amarela até ele e abre os detalhes da missão. Outro clique no mesmo ícone desmarca." },
		{ title = "No mundo", text = "Os monstros da missão ganham um ícone pequeno em cima da cabeça, e o tooltip deles mostra o seu progresso." },
		{ title = "No minimapa", text = "Os mesmos ícones aparecem no minimapa, no lugar da área azul do jogo. Passe o mouse para ver a missão. Ligue, desligue e mude o tamanho nesta aba." },
		{ title = "Rota de entrega", text = "Abra o mapa e clique em |cffffd100Rota de entrega|r, no canto do mapa (ou digite |cffffd100/entregar|r): a seta leva até a missão pronta mais perto e o chat diz com quem falar. Entregou, ela vai para a próxima." },
		{ title = "Só para entregar", text = "Abra o mapa e clique em |cffffd100Só entregas|r, no canto do mapa: o mapa fica só com os |cffffd100?|r das missões prontas, grandes e brilhando. Clique de novo para ver tudo." },
		{ title = "Ajustes", text = "Nesta aba você escolhe o que aparece (objetivos, entregas, missões novas, missões cinzas) e o tamanho dos ícones." },
	} },
	transportes = { title = "Tutorial: Zepelins e navios", steps = {
		{ title = "Depois da viagem", text = "O mapa acompanha a chegada em outro continente. No mesmo continente, mantenha a gravação de viagens ligada para reconhecer o desembarque." },
		{ title = "Aprender viajando", text = "O jogo não diz onde o zepelim está. Viaje nele com a opção de gravar ligada: o addon guarda partida, chegada, parada e caminho. Uma ida e volta sem descer completa o horário." },
		{ title = "No mapa", text = "Passe o mouse na torre para ver o destino, a espera e a chegada prevista. O sinal ~ indica uma estimativa. Clique para acompanhar a espera na seta e clique de novo para apagar.", action = A.map },
		{ title = "Acertar o horário", text = "Se desacertar (reinício do servidor, outra camada), a próxima viagem corrige. Ou digite |cffffd100/magrao partiu|r na torre, na hora em que ele sair." },
		{ title = "Compartilhar", text = "Ligue a troca de horários com o grupo e a guilda: um viaja e todos que usam o addon veem." },
	} },
	guilda = { title = "Tutorial: Guilda", steps = {
		{ title = "Abrir", text = "Abra a janela da guilda do jogo (tecla |cffffd100J|r), na aba de membros: a lista melhorada fica dentro dela." },
		{ title = "Filtros", text = "Busque por nome, nota, zona ou patente. Mostre só quem está online, os sumidos, uma classe ou uma função. Clique no título de uma coluna para ordenar." },
		{ title = "Lista do jogo", text = "O botão embaixo da janela volta para a lista do jogo, para promover, expulsar e mudar notas." },
	} },
	chat = { title = "Tutorial: Chat", steps = {
		{ title = "Falar sem comandos", text = "Em cima do chat há um botão para cada canal. Clique em |cffffd100Região|r, escreva e aperte Enter: todos da zona leem. Botão apagado: esse canal não está disponível agora." },
		{ title = "Aparência", text = "Hora nas mensagens, cor da classe, tamanho da letra e se o texto some. Enquanto estiver em |cffffd100Como está no jogo|r, o addon não mexe." },
		{ title = "Linkar item", text = "|cffffd100Alt + botão direito|r num item abre um menu: escolha o canal, escreva o que quiser e aperte Enter." },
		{ title = "Linkar missão ou item", text = "O |cffffd100pergaminho|r no canto do chat (ou |cffffd100/linkar|r) lista as missões do diário e os itens das bolsas. Clique num deles e escolha o canal; Shift + clique põe na caixa de digitar." },
		{ title = "Mensagens salvas", text = "A |cffffd100carta|r no canto do chat (ou |cffffd100/mensagens|r) guarda textos prontos. Escreva embaixo e clique em Salvar; depois é só clicar na mensagem, escolher o canal e apertar Enter." },
		{ title = "Copiar", text = "|cffffd100/copiar|r (ou o botãozinho no canto do chat) mostra o texto por cima do chat, com os links no fim, para copiar com Ctrl + C." },
		{ title = "Quando falam de você", text = "O addon avisa, com som, quando escrevem o seu nome ou as palavras que você escolher." },
		{ title = "Anúncio", text = "Escreva a mensagem e escolha o canal. Na hora certa aparece, em cima do chat, o botão |cffffd100Anunciar|r. Nada é enviado sozinho, e os limites protegem você de spam." },
	} },
	vendas = { title = "Tutorial: Vendas", steps = {
		{ title = "Vendas automáticas", text = "Ao abrir um vendedor, o addon vende o lixo e conserta o equipamento sozinho." },
		{ title = "O que é lixo", text = "Por padrão, só os itens cinza. Você pode incluir brancos e verdes baratos, escolhendo o valor máximo." },
		{ title = "Proteções", text = "Equipamento não vinculado (BoE) e de nível alto nunca é vendido. Nas listas, arraste um item para protegê-lo ou para vender sempre." },
		{ title = "Botão e chat", text = "A janela do vendedor ganha o botão |cffffd100Vender lixo|r, e o chat mostra o que foi vendido e quanto rendeu." },
	} },
	destruir = { title = "Tutorial: Destruir itens", steps = {
		{ title = "Bolsa cheia", text = "Quando a bolsa enche, abre uma janela com os itens mais baratos." },
		{ title = "Na janela", text = "Cada item tem botões para |cffffd100destruir|r, |cffffd100vender|r (no vendedor) ou |cffffd100ignorar|r. O addon pede confirmação antes de destruir.", action = A.destroy },
		{ title = "Item de missão", text = "Com a bolsa cheia, destrua um: o addon pega o item que não coube e fecha a janela sozinho." },
		{ title = "Ajustes", text = "Escolha quando a janela abre, quantos espaços livres contam como bolsa cheia e quais qualidades entram na lista." },
	} },
	leilao = { title = "Tutorial: Leilão", steps = {
		{ title = "Para mim", text = "Use Escanear tudo e espere terminar. Em Para mim, procure melhorias pelo nome ou espaço e marque Posso pagar para limitar pelo seu saldo. Use Escolher função para recalcular a lista. Os preços valem por até 24 horas." },
		{ title = "Preço na dica do item", text = "Passe o mouse num item: a dica mostra o menor preço do leilão por unidade, o total da pilha e há quanto tempo foi visto. Vale mesmo longe do leilão." },
		{ title = "Leilão ou vendedor?", text = "A dica mostra |cff40ff40Lucro no leilão|r quando anunciar paga mais que o vendedor, já sem a taxa de 5%, ou |cffff4040Prejuízo|r quando é melhor vender no vendedor. Em pilha, a conta é da pilha toda." },
		{ title = "Seus itens, sozinho", text = "Ao abrir o leilão, o addon consulta os itens equipados e das bolsas, sem mexer na sua busca. Use |cffffd100Meus itens|r para consultar de novo." },
		{ title = "Escanear tudo", text = "O botão embaixo da janela do leilão lê todos os preços. O jogo só libera a varredura completa a cada 15 minutos; antes disso o addon lê por páginas, mais devagar. Clique em Cancelar para parar." },
		{ title = "Vender meus itens", text = "Com o leilão aberto, clique em |cffffd100Vender meus itens|r: a lista mostra a bolsa já com o menor preço. Desmarque o que não quer vender; clique numa linha para mudar preço ou quantidade." },
		{ title = "Anunciar", text = "Cada clique em |cffffd100Anunciar próximo|r anuncia um item (o jogo exige um clique por anúncio). Item melhor que o seu, preço suspeito ou que o vendedor paga mais não entra sozinho." },
		{ title = "Anunciar todos", text = "Clique em |cffffd100Anunciar todos|r e gire a rodinha do mouse em cima da janela: cada toque anuncia um item marcado. Se o jogo pedir confirmação, o item é pulado e fica anotado na lista." },
		{ title = "Carrinho", text = "Clique em |cffffd100Carrinho|r embaixo da janela do leilão. Abra um item no leilão e clique em |cffffd100Pôr no carrinho|r, ou dê Shift + clique num item com a caixa do carrinho ativa. Clique numa linha para mudar a quantidade, pôr um preço máximo ou tirar." },
		{ title = "Comprar o carrinho", text = "Cada clique em |cffffd100Comprar|r compra o próximo item, sempre o mais barato (o jogo exige um clique por compra). Itens de pilha pedem dois cliques: o primeiro mostra o preço certo e o segundo confirma. Acima do preço máximo ou sem ouro, o item é pulado e avisado." },
	} },
	melhorias = { title = "Tutorial: Melhorias", steps = {
		{ title = "A setinha", text = "Um item melhor que o seu ganha uma setinha para cima. |cff40ff40Verde|r: dá para usar agora. |cffffd100Amarela|r: ainda falta nível.", action = A.bags },
		{ title = "Quanto melhora", text = "Passe o mouse no item: a dica diz quantos por cento ele é melhor que o que você usa naquele lugar." },
		{ title = "Sua função", text = "Escolha a função deste personagem ou use Automática para seguir os talentos. As setas e o leilão usam a função ativa. A dica pode comparar as outras funções da sua classe." },
		{ title = "Proteção", text = "Um item melhor que o seu não é vendido como lixo nem aparece para destruir. Dá para desligar nesta aba." },
	} },
	saque = { title = "Tutorial: Saque", steps = {
		{ title = "Saque rápido", text = "Pega todos os itens do corpo na hora, sem esperar a janela de saque." },
		{ title = "Tecla de saque", text = "Aperte a tecla escolhida (padrão |cffffd100G|r) perto de um corpo para saquear sem clicar nele. Troque a tecla nesta aba." },
	} },
	bolsas = { title = "Tutorial: Bolsas", steps = {
		{ title = "Poções em combate", text = "A bolsa unificada também funciona em combate: aperte B e use a poção com o botão direito." },
		{ title = "Bolsas unificadas", text = "Aperte |cffffd100B|r: todas as bolsas, inclusive as de profissão, numa janela só.", action = A.bags },
		{ title = "Buscar e organizar", text = "Digite na busca para achar um item. Os botões do topo organizam as bolsas." },
		{ title = "Banco", text = "No banco, os baús também aparecem numa janela única." },
		{ title = "Valores", text = "O rodapé mostra quanto o inventário vale, pelo leilão ou pelo vendedor (o que pagar mais), e se atualiza ao escanear. Passe o mouse no valor para os detalhes. A moedinha marca o que será vendido como lixo." },
		{ title = "GS e valor do equipamento", text = "No pé do personagem (e no Inspecionar), uma plaquinha mostra o GS, o nível médio dos itens e quanto o equipamento vale pelo leilão. O valor se atualiza sozinho ao escanear o leilão. Passe o mouse em cima para os detalhes." },
		{ title = "Ajustes", text = "Colunas, escala, borda pela qualidade e nível dos equipamentos: tudo nesta aba." },
	} },
	janelas = { title = "Tutorial: Janelas", steps = {
		{ title = "Mover", text = "Abra uma janela do jogo, como o personagem (|cffffd100C|r) ou o Inspecionar, clique na barra do título dela (onde aparece o nome) e arraste para onde quiser. Ela lembra o lugar." },
		{ title = "Aumentar e diminuir", text = "Gire a rodinha do mouse em cima do título da janela, ou arraste o cantinho de baixo à direita, para aumentar ou diminuir. Botão direito no cantinho volta ao tamanho normal." },
		{ title = "Ajustes", text = "Nesta aba: só mover segurando Shift, esconder o cantinho e voltar todas as janelas ao normal. Em combate, janelas protegidas do jogo não se movem." },
	} },
	treino = { title = "Tutorial: Treino", steps = {
		{ title = "Custo do treino", text = "O sinal ~ indica uma estimativa e ? indica preço desconhecido. Fale com o treinador de classe para conferir o valor de cada posto disponível." },
		{ title = "Aprender todas", text = "No treinador de classe, clique em Aprender todas e confirme o total. Se liberar novos postos, repita para comprá-los." },
		{ title = "Atualizar barras", text = "Fora de combate, clique em Atualizar barras para trocar todos os postos baixos pelo maior aprendido. Para fazer isso a cada treino, ligue a atualização automática nesta aba." },
		{ title = "O que treinar?", text = "No grimório (tecla |cffffd100P|r) aparece a aba |cffffd100O que treinar?|r, com as magias que você já pode aprender e o preço.", action = A.training },
		{ title = "Próximos níveis", text = "A lista mostra as magias de todos os níveis até o máximo, com o preço. Vire as páginas pelas setas ou pela roda do mouse." },
		{ title = "Aviso", text = "Ao subir de nível, o chat avisa se há magias novas no treinador." },
	} },
	missoes = { title = "Tutorial: Missões", steps = {
		{ title = "Missões automáticas", text = "O addon aceita e entrega missões sozinho. Com uma guia ativa, só mexe nas missões da guia." },
		{ title = "Recompensa", text = "Quando a missão dá escolha, o addon pode pegar a recompensa de maior valor de venda." },
		{ title = "Voo", text = "Com uma guia ativa, o addon voa sozinho para o destino ao falar com o mestre de voo." },
		{ title = "Avisos ao grupo", text = "Escolha o canal e o que avisar: missão aceita, progresso, objetivo concluído, missão pronta e missão entregue." },
		{ title = "Abandonar missões", text = "Ligue |cffffd100Permitir abandonar várias missões de uma vez|r nesta aba: um botão no mapa deixa escolher por cor ou todas. As prontas ou só de entregar nunca saem." },
	} },
	experiencia = { title = "Tutorial: Experiência", steps = {
		{ title = "Barra de XP", text = "O pedaço verde na barra de experiência é o XP das missões prontas para entregar." },
		{ title = "Lista de XP", text = "Clique na barra (ou digite |cffffd100/xp|r) para ver cada missão, quanto XP ela dá e quanto falta para upar. Clique numa missão para marcar a entrega.", action = A.xp },
	} },
	tempo = { title = "Tutorial: Tempo", steps = {
		{ title = "Cronômetro", text = "Digite |cffffd100/tempo|r para abrir a janelinha. Use Iniciar, Pausar e Zerar para marcar o tempo do que quiser. Arraste para mover.", action = { label = "Abrir a janelinha", func = function() if M.ToggleTime then M.ToggleTime(true) end end } },
		{ title = "Relógio no minimapa", text = "Clique no relógio ao lado do minimapa para ver as opções de tempo. Com o botão direito você inicia ou pausa o cronômetro. Arraste para mudar de lugar." },
		{ title = "Tempo de up", text = "Na mesma janelinha: há quanto tempo você está neste nível, seu XP por hora, quanto falta para o próximo nível e o total jogado." },
		{ title = "Ao passar de nível", text = "O addon diz quanto tempo você levou entre um nível e outro e o total de horas jogadas. |cffffd100/tempo niveis|r mostra todos os níveis já marcados." },
	} },
	guias = { title = "Tutorial: Guias", steps = {
		{ title = "Guias de up", text = "Guias da Horda do 1 ao 60, do começo de cada raça até as Terras Pestilentas, Silithus e Hibérnia." },
		{ title = "Escolher uma guia", text = "Clique em |cffffd100Escolher guia|r e escolha pela sua raça e nível. |cffffd100/magrao guia|r mostra ou esconde a janela da guia.", action = A.guides },
		{ title = "Já tem nível?", text = "Digite |cffffd100/magrao guia analisar|r: o addon vê as missões que você já fez e diz qual guia serve e em que passo entrar. |cffffd100/magrao guia entrar|r começa por ela." },
		{ title = "Seguir os passos", text = "A janela da guia mostra o passo atual. Clique no passo para marcar no mapa: a seta verde aponta para lá." },
		{ title = "Lista de passos", text = "O botão de passos mostra todos eles: clique e a guia vai para aquele passo; Shift + clique só marca no mapa." },
		{ title = "Modo hardcore", text = "Liga uma rota mais segura, para quem joga com uma vida só." },
	} },
	sobre = { title = "Tutorial: Sobre", steps = {
		{ title = "Boas-vindas", text = "A janela de boas-vindas mostra quem criou o addon, o Discord da comunidade, as novidades de cada versão e tudo que o addon tem.", action = A.welcome },
		{ title = "Rever os tutoriais", text = "Para rever um tutorial, use o botão |cffffd100Tutorial|r de cada aba ou digite |cffffd100/magrao tutorial|r." },
	} },
}
M.Tutorials = TUTORIALS

---------------------------------------------------------------------------
-- Estado salvo: tutoriais já vistos e a opção de não abrir sozinho
---------------------------------------------------------------------------
local function State()
	MagraoDB = MagraoDB or {}
	local s = MagraoDB.tutorial
	if type(s) ~= "table" then s = { vistos = {} }; MagraoDB.tutorial = s end
	if type(s.vistos) ~= "table" then s.vistos = {} end
	return s
end

function M.TutorialAuto()
	return not State().desligado
end
function M.SetTutorialAuto(on)
	State().desligado = not on
end
function M.TutorialPending(key)
	local s = State()
	return TUTORIALS[key] ~= nil and not s.desligado and not s.vistos[key]
end
function M.ResetTutorials()
	State().vistos = {}
	M.Print("os tutoriais vão abrir de novo na primeira vez de cada aba.")
end

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local win
local cur = { key = nil, index = 1 }

local function MarkSeen()
	if cur.key then State().vistos[cur.key] = true end
end

local function Fill()
	local tut = TUTORIALS[cur.key]
	if not tut then return end
	local n = #tut.steps
	local step = tut.steps[cur.index]
	win.title:SetText(M.COLOR .. "Magrão|r  ·  " .. T(tut.title))
	win.count:SetText((T("Passo %d de %d")):format(cur.index, n))
	win.head:SetText(T(step.title))
	win.body:SetText(T(step.text))
	-- bolinhas do progresso
	for i, d in ipairs(win.dots) do
		if i <= n then
			d:Show()
			if i == cur.index then d:SetVertexColor(1, 0.5, 0) else d:SetVertexColor(0.45, 0.45, 0.45) end
		else
			d:Hide()
		end
	end
	local dw = math.min(n, #win.dots) * 14
	for i, d in ipairs(win.dots) do d:ClearAllPoints(); d:SetPoint("TOP", win, "TOP", -dw / 2 + (i - 1) * 14 + 7, -54) end
	if step.action then
		win.action:SetText(T(step.action.label))
		win.action:SetWidth(math.max(140, (win.action:GetTextWidth() or 100) + 30))
		win.action:Show()
	else
		win.action:Hide()
	end
	win.prev:SetEnabled(cur.index > 1)
	win.next:SetText(cur.index < n and T("Próximo >") or T("Concluir"))
	win.skip:SetShown(cur.index < n)
	-- altura do texto: a janela cresce para caber
	local h = (win.body:GetStringHeight() or 40)
	win:SetHeight(math.max(230, 160 + h + (step.action and 38 or 0)))
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoTutorial", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(560, 250)
	-- no alto da tela: o mapa e as janelas de que o passo fala continuam à vista
	win:SetPoint("TOP", UIParent, "TOP", 0, -90)
	win:SetFrameStrata("FULLSCREEN_DIALOG")
	win:SetToplevel(true)
	win:SetClampedToScreen(true)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local bg = win:CreateTexture(nil, "BACKGROUND", nil, -8)
	bg:SetPoint("TOPLEFT", 3, -3)
	bg:SetPoint("BOTTOMRIGHT", -3, 3)
	bg:SetColorTexture(0.06, 0.06, 0.07, 0.97)
	win.title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then win.title:SetPoint("TOP", 0, -5) end

	win.count = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.count:SetPoint("TOPRIGHT", -16, -32)
	win.dots = {}
	for i = 1, 14 do
		local d = win:CreateTexture(nil, "ARTWORK")
		d:SetSize(9, 9)
		d:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
		win.dots[i] = d
	end
	win.head = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	win.head:SetPoint("TOPLEFT", 20, -70)
	win.head:SetPoint("RIGHT", -20, 0)
	win.head:SetJustifyH("LEFT")
	win.body = win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	win.body:SetPoint("TOPLEFT", win.head, "BOTTOMLEFT", 0, -10)
	win.body:SetWidth(520)
	win.body:SetJustifyH("LEFT")
	win.body:SetJustifyV("TOP")
	if win.body.SetSpacing then win.body:SetSpacing(3) end

	win.action = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.action:SetSize(160, 24)
	win.action:SetPoint("TOPLEFT", win.body, "BOTTOMLEFT", 0, -12)
	win.action:SetScript("OnClick", function()
		local step = TUTORIALS[cur.key] and TUTORIALS[cur.key].steps[cur.index]
		if step and step.action then pcall(step.action.func) end
	end)

	win.next = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.next:SetSize(110, 24)
	win.next:SetPoint("BOTTOMRIGHT", -16, 14)
	win.next:SetScript("OnClick", function()
		PlaySound(856)
		local n = #TUTORIALS[cur.key].steps
		if cur.index < n then cur.index = cur.index + 1; Fill()
		else MarkSeen(); win:Hide() end
	end)
	win.prev = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.prev:SetSize(100, 24)
	win.prev:SetPoint("RIGHT", win.next, "LEFT", -6, 0)
	win.prev:SetText(T("< Anterior"))
	win.prev:SetScript("OnClick", function()
		PlaySound(856)
		if cur.index > 1 then cur.index = cur.index - 1; Fill() end
	end)
	win.skip = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.skip:SetSize(80, 24)
	win.skip:SetPoint("RIGHT", win.prev, "LEFT", -6, 0)
	win.skip:SetText(T("Pular"))
	win.skip:SetScript("OnClick", function() MarkSeen(); win:Hide() end)

	-- não abrir sozinho (vale para todos os tutoriais)
	local never = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
	never:SetSize(22, 22)
	never:SetPoint("BOTTOMLEFT", 14, 14)
	never.text = never:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	never.text:SetPoint("LEFT", never, "RIGHT", 2, 0)
	never.text:SetText(T("Não abrir tutoriais sozinho"))
	never:SetScript("OnShow", function(self) self:SetChecked(not M.TutorialAuto()) end)
	never:SetScript("OnClick", function(self) M.SetTutorialAuto(not self:GetChecked()) end)
	never:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Os tutoriais continuam no botão Tutorial de cada aba e em /magrao tutorial."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	never:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.never = never

	-- fechar no X ou com Esc também conta como visto
	win:SetScript("OnHide", MarkSeen)
	tinsert(UISpecialFrames, "MagraoTutorial")
	win:Hide()
end

-- abre o tutorial (key = "inicio" ou a chave da aba)
function M.ShowTutorial(key, index)
	key = key or "inicio"
	if not TUTORIALS[key] then return false end
	if not win then CreateWindow() end
	if win:IsShown() and cur.key ~= key then MarkSeen() end
	cur.key, cur.index = key, index or 1
	win:Show()
	win.never:SetChecked(not M.TutorialAuto())
	Fill()
	return true
end

-- abre sozinho só na primeira vez (e se não foi desligado)
function M.ShowTutorialIfNew(key)
	if not M.TutorialPending(key) then return false end
	if win and win:IsShown() then return false end
	return M.ShowTutorial(key)
end

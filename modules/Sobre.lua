-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Boas-vindas, novidades e "tudo que o addon tem"
-- Abre ao entrar no jogo (e a cada /reload). Na primeira vez pergunta o idioma.
local _, M = ...
local T = M.T

local Mod = M:NewModule("sobre", T("Sobre"), {
	enabled = true,
	mostrarAoEntrar = true, novidadesAoAtualizar = true, avisarVersao = true,
})
Mod.description = T("Janela de boas-vindas com quem criou o addon, o Discord da comunidade, as novidades de cada versão e um resumo de tudo que o addon tem.")

Mod.options = {
	{ type = "check", key = "mostrarAoEntrar", label = "Mostrar a janela de boas-vindas ao entrar no jogo" },
	{ type = "check", key = "novidadesAoAtualizar", label = "Mostrar as novidades quando o addon atualizar", tip = "Uma telinha com o resumo do que mudou, uma vez só a cada versão nova." },
	{ type = "check", key = "avisarVersao", label = "Avisar no chat quando houver versão nova", tip = "Ao entrar no jogo. O addon fica sabendo pelos outros jogadores que o usam (guilda, grupo ou por perto)." },
	{ type = "button", label = "Ver as novidades desta versão", func = function() M.ShowNews() end },
	{ type = "button", label = "Abrir agora", func = function() M.ShowWelcome() end },
}

local INSTAGRAM = "@Oliveirareal7"
local DISCORD_USER = "magrao_."
local DISCORD_LINK = "https://discord.gg/BwWEpDnJC7"

---------------------------------------------------------------------------
-- Textos (cada linha é traduzida)
---------------------------------------------------------------------------
-- { "h", título } = cabeçalho; { "t", texto } = linha normal; { "s", texto } = linha menor
local INICIO = {
	{ "h", "Bem-vindo ao Magrão Community Addon!" },
	{ "t", "Um addon só que junta mapa, guias, missões, bolsas, vendas e muito mais, feito para a comunidade do WoW Forever." },
	{ "t", " " },
	{ "h", "Comunidade no Discord" },
	{ "t", "Tire dúvidas, mande sugestões e acompanhe as novidades. O link está logo abaixo: clique em \"Copiar link\" e cole no navegador." },
	{ "t", " " },
	{ "h", "Primeiros passos" },
	{ "t", "· |cffffd100/magrao|r abre as configurações (ou clique no ícone do minimapa)." },
	{ "t", "· |cffffd100/magrao guia|r escolhe uma guia de up da Horda." },
	{ "t", "· |cffffd100/xp|r mostra as missões e o XP que elas dão." },
	{ "t", "· Ctrl + clique no mapa marca o seu destino (seta amarela)." },
}

local NOVIDADES = {
	{ "h", "Versão 1.3.18" },
	{ "t", "· Em Melhorias, escolha sua função e compare os ganhos de cada função na dica do item." },
	{ "t", "· No leilão, use Escanear tudo e depois Para mim para ver melhorias que já pode equipar." },
	{ "t", "· Busque por nome, filtre por espaço ou marque Posso pagar para respeitar seu saldo." },
	{ "t", "· Os preços do leilão separam variantes e mercados e vencem em 24 horas." },
	{ "t", "· No Treino, o sinal ~ indica um preço estimado até você conferir com o treinador." },
	{ "t", "· O mapa acompanha sua chegada em outro continente e espera o fim do combate." },
	{ "t", "· Bolsas: a janela do Magrão continua aberta em combate. Aperte B e use a poção com o botão direito." },
	{ "t", "· Dungeon Journal: Rastrear agora liga a seta, e o mapa fica na zona que ele abre." },
	{ "h", "Versão 1.3.17" },
	{ "t", "· Leilão: carrinho de compras (novo). Clique em \"Carrinho\" embaixo da janela do leilão." },
	{ "t", "· Use Shift + clique para adicionar itens e clique em Comprar para pegar o mais barato." },
	{ "t", "· No treinador de classe, clique em Aprender todas e confirme o custo." },
	{ "t", "· Atualizar barras põe o maior posto aprendido em todos os atalhos da magia." },
	{ "t", "· Em combate, B abre as bolsas do WoW para usar poções." },
	{ "t", "· Passe o mouse na torre para ver o destino e clique para acompanhar a espera na seta." },
	{ "t", "· Em /magrao, abra um grupo e ligue ou desligue cada módulo na própria aba." },
	{ "t", "· Dentro das masmorras, use o mapa do DungeonJournal." },
	{ "t", " " },
	{ "h", "Versão 1.3.16" },
	{ "t", "· Rota de entrega (novo): abra o mapa e clique em \"Rota de entrega\" no canto do mapa, ou digite /entregar." },
	{ "t", "· A seta leva até a missão pronta mais perto e o chat diz com quem falar, onde e qual missão entregar." },
	{ "t", "· Entregou, a seta vai sozinha para a próxima mais perto, até acabar. Clique de novo para parar." },
	{ "t", "· Os ícones das missões no mapa voltaram a ter a bolinha de moldura (liga e desliga em /magrao > Missões no mapa)." },
	{ "t", "· Correção: acabaram os \"?\" duplicados no mapa. Várias missões no mesmo NPC viram um \"?\" só." },
	{ "t", "· Só entregas: agora é um botão no canto do mapa, e os (?) aparecem grandes e brilhando, até no continente." },
	{ "t", " " },
	{ "h", "Versão 1.3.15" },
	{ "t", "· Masmorras: o mapa do Magrão não cobre mais o mapa do DungeonJournal, que mostra a bolinha de onde você está." },
	{ "t", "· Missões no mapa (novo): aperte L e marque \"Só missões para entregar no mapa\" embaixo da lista. O mapa mostra só os (?) das prontas." },
	{ "t", "· Correção: a mensagem de erro da janela de Troca (TradeFrame) ao entrar no jogo não aparece mais." },
	{ "t", " " },
	{ "h", "Versão 1.3.14" },
	{ "t", "· Masmorras: aperte M dentro da masmorra para ver o mapa dela (com o addon DungeonJournal) e a setinha de onde você está." },
	{ "t", "· Saíram o cronômetro, a lista de chefes no canto do mapa e os avisos no chat da masmorra, que não funcionavam direito." },
	{ "t", "· Liga e desliga em /magrao > Masmorras. O /grupo e as entradas de masmorra no mapa continuam iguais." },
	{ "t", " " },
	{ "h", "Versão 1.3.13" },
	{ "t", "· Chat (novo): Linkar no chat. Clique no pergaminho no canto do chat ou digite /linkar." },
	{ "t", "· Aba Missões: todas as missões do diário. Aba Itens: tudo das bolsas e o que você está vestindo. Tem busca." },
	{ "t", "· Clique na missão ou no item e escolha o canal (Região, Comércio, LFG, Guilda, Grupo, Dizer). Shift + clique põe direto na caixa de digitar." },
	{ "t", "· Mensagens salvas (novo): guarde textos prontos e use com um clique. Botão de carta no canto do chat ou /mensagens." },
	{ "t", "· Nada é enviado sozinho: você escreve o resto e aperta Enter." },
	{ "t", "· Mapa: zepelim ou navio da outra facção aparece cinza e avermelhado, com aviso de que você não pode embarcar." },
	{ "t", "· Correção: abrir o mapa em combate não mostra mais \"A ação falhou devido a um AddOn\" no chat." },
	{ "t", " " },
	{ "h", "Versão 1.3.12" },
	{ "t", "· Janelas: gire a rodinha do mouse em cima do título para aumentar ou diminuir a janela." },
	{ "t", "· Janelas: o cantinho de aumentar não fica mais escondido na janela do personagem." },
	{ "t", " " },
	{ "h", "Versão 1.3.11" },
	{ "t", "· Janelas: para mover, clique na barra do título (onde aparece o nome) e arraste. Funciona até na janela do personagem." },
	{ "t", "· Janelas: depois de atualizar, saia do jogo e entre de novo para a aba Janelas carregar." },
	{ "t", " " },
	{ "h", "Versão 1.3.10" },
	{ "t", "· Janelas (novo): arraste as janelas do jogo, como o personagem e o Inspecionar, para onde quiser. Elas lembram o lugar." },
	{ "t", "· Janelas: o cantinho de baixo à direita aumenta ou diminui a janela. Botão direito nele volta ao normal. Ajuste na aba Janelas." },
	{ "t", " " },
	{ "h", "Versão 1.3.9" },
	{ "t", "· Bolsas: o Valor do rodapé agora usa o preço do leilão e muda ao escanear. Passe o mouse nele para ver os detalhes." },
	{ "t", "· Guias: os textos diziam 1 ao 38, mas as guias da Horda já vão do 1 ao 60. Escolha a sua em /magrao guia." },
	{ "t", "· Guias: tiramos dos arquivos o nome e as marcas do addon de guias antigo. Os passos e a seta continuam iguais." },
	{ "t", "· Leilão: a dica do item mostra o lucro ou o prejuízo contra o vendedor e onde é melhor vender. Ajuste em Leilão." },
	{ "t", "· Leilão: a barra de baixo não fica mais por cima das abas da janela." },
	{ "t", "· Mapa: masmorras e lugares novos (como a escavação do Pantanal) não aparecem mais em inglês." },
	{ "t", "· Idioma: todo o addon segue o idioma escolhido, inclusive tipos na busca do mapa, zonas, chefes e mensagens do chat." },
	{ "t", "· Créditos: de onde vem cada guia e os dados agora está no CREDITOS.txt do addon." },
	{ "t", " " },
	{ "h", "Versão 1.3.8" },
	{ "t", "· Equipamento: o valor na janela do personagem e no Inspecionar agora é o do leilão, e se atualiza ao escanear." },
	{ "t", "· GS (GearScore): o seu na janela do personagem e o dos outros ao inspecionar. Ajuste em Bolsas." },
	{ "t", " " },
	{ "h", "Versão 1.3.7" },
	{ "t", "· Leilão: botão Anunciar todos. Clique nele e gire a rodinha em cima da janela: cada toque anuncia um item." },
	{ "t", "· Mapa: aberto em combate ele não fica mais sem ícones e nomes. Quando o combate acaba, volta sozinho ao continente." },
	{ "t", "· Digite /magraobloqueio para saber qual addon causou \"A ação falhou devido a um AddOn\"." },
	{ "t", " " },
	{ "h", "Versão 1.3.6" },
	{ "t", "· Guias: /magrao guia analisar mostra qual guia serve para o que você já fez, e /magrao guia entrar começa no ponto certo." },
	{ "t", "· Mapa: botão novo troca entre o mapa todo visto e \"onde passei\", que escurece o que falta visitar. Ajuste em Mapa, Áreas não exploradas." },
	{ "t", "· Correções: o jogo não congela mais em grupo com o mapa aberto, o mapa não troca em combate e a guia avança mesmo sem a posição exata." },
	{ "t", "· Minimapa: os ícones das missões aparecem no lugar certo, em vez da área azul. Ajuste em Missões no mapa." },
	{ "t", " " },
	{ "h", "Versão 1.3.5" },
	{ "t", "· Mapa: nomes repetidos (\"Encruzilhada\" e \"A Encruzilhada\") viram um só, e nomes de teste do jogo (zzOLD...) sumiram." },
	{ "t", "· Bolsa cheia: destruiu um item, o addon pega na hora o que não coube e fecha a janelinha." },
	{ "t", "· Linkar item: Alt + botão direito num item abre um menu para pôr ele no chat, no canal que você escolher." },
	{ "t", "· Mapa: nome pequeno embaixo do ícone de cada um do seu grupo, na cor da classe." },
	{ "t", "· Mapa: mais zoom (até 2,5 vezes mais perto no continente). Ajuste em Mapa, Zoom máximo." },
	{ "t", "· Mapa: os botões foram para o canto esquerdo e não cobrem mais o nome da zona." },
	{ "t", "· Mapa: dica dos botões curta e ao lado, só parando o mouse; e o nome da zona embaixo sem a faixa preta." },
	{ "t", " " },
	{ "h", "Versão 1.3.4" },
	{ "t", "· Chat (novo): no próprio chat, aparência, copiar texto e links, e aviso quando falam de você." },
	{ "t", "· Falar sem comandos (novo): botões em cima do chat para Região, Comércio, LFG, Guilda, Grupo e Dizer." },
	{ "t", "· Anúncio (novo): escreva a mensagem, o addon lembra e você dá um clique. Com proteção contra spam. Comando /anuncio." },
	{ "t", "· Guilda (novo): a janela da guilda do jogo ganhou busca, filtros, ordenação, função pela nota e quem está sumido." },
	{ "t", "· Retirada a caveira automática em grupo: o jogo não deixa addon marcar o alvo, e ela abria a janela \"ação bloqueada\"." },
	{ "t", "· Aviso no chat, no seu idioma, quando houver uma versão nova do addon." },
	{ "t", "· Destino em outro continente: a seta leva até o zepelim ou navio certo e diz qual pegar, com o tempo quando ela souber." },
	{ "t", " " },
	{ "h", "Versão 1.3.3" },
	{ "t", "· Leilão (novo): o preço de cada item aparece na dica, e a bolsa é consultada sozinha com o leilão aberto." },
	{ "t", "· \"Vender meus itens\": no leilão, anuncia a bolsa pelo menor preço, um clique por item." },
	{ "t", "· Melhorias (novo): setinha nos itens melhores que os seus. Verde: use já. Amarela: falta nível. Eles não são vendidos como lixo." },
	{ "t", "· Configurações novas: menu em grupos, seções que abrem e fecham, e uma cartinha com as novidades." },
	{ "t", "· Missões: opção (desligada) para abandonar várias de uma vez, por cor ou todas. Prontas ou só de entregar nunca saem." },
	{ "t", "· Zepelins e navios (novo): viaje uma vez e o ícone passa a andar no mapa, com o tempo até o próximo na torre." },
	{ "t", "· Mapa: ícones de missão menores e agrupados, tamanho por tipo, animações suaves, e caveira automática em grupo (opção)." },
	{ "t", "· Guias: clicar num passo vai para ele; setas e guia nascem em lugares melhores. Relógio no minimapa e treino completo." },
	{ "t", " " },
	{ "h", "Versão 1.3.2" },
	{ "t", "· Novo: Tempo." },
	{ "t", "· Melhorias em: Configurações, Núcleo, Tutoriais, Dados, Traduções, Bolsas, Destruir itens, Experiência, Proc..." },
	{ "t", " " },
	{ "h", "Versão 1.3.1" },
	{ "t", "· Guias novas da Horda do 22 ao 60 e Ilha de Zefras (Skyborne), só do WoW Forever." },
	{ "t", "· Guias: a próxima começa sozinha quando você termina, e a recomendada fica no topo da lista." },
	{ "t", "· Guias: sem nível para aprender ou aceitar algo, a guia volta para a parte de upar e retorna sozinha." },
	{ "t", "· Ícone nos monstros da missão: voltou a aparecer de forma confiável, também em missões novas." },
	{ "t", "· Guias: destinos corrigidos em todas as guias (Mulgore inteira estava sem) e passos que não se perdem mais." },
	{ "t", "· Mapa da masmorra: sem tela preta e com botão para escolher a ala." },
	{ "t", " " },
	{ "h", "Versão 1.3.0" },
	{ "t", "· Tutoriais passo a passo: o do addon abre depois das boas-vindas e cada aba das configurações tem o seu." },
	{ "t", "· Masmorras: cronômetro, chefes com X quando derrotados, mapa da masmorra lá dentro e \"você está perto de...\"." },
	{ "t", "· Raros: aviso com som e botão para mirar o raro e pôr a seta até ele." },
	{ "t", "· Procurar grupo (/grupo): os pedidos de grupo do chat numa janela, com filtros e botões." },
	{ "t", "· Mapa: clique duplo marca e desmarca, um clique num ícone; busca acha masmorras e centraliza com zoom." },
	{ "t", "· Mapa de voo com o nome de cada voo e das zonas; caveira onde alguém do grupo morreu." },
	{ "t", "· Compartilhar missões por região." },
	{ "t", " " },
	{ "h", "Versão 1.2.2" },
	{ "t", "· Janela própria de detalhes da missão, com ícones; o mapa não se mexe." },
	{ "t", "· \"Seguir esta missão\": a seta vai sozinha de objetivo em objetivo e depois para a entrega." },
	{ "t", "· Clicar numa missão já põe a seta nela; compartilhar todas as missões num clique." },
	{ "t", "· Ícones de leiloeiro, banco, mercadores e voos no minimapa." },
	{ "t", "· Marcar e desmarcar no mapa corrigidos; o mapa não troca de zona em combate." },
	{ "t", " " },
	{ "h", "Versão 1.2.1" },
	{ "t", "· Nomes de vilas e cidades (Encruzilhada, Vila Catraca etc.) sempre visíveis no mapa." },
	{ "t", "· Busca de locais: encontra vilas e cidades em português ou inglês e vai até elas suavemente." },
	{ "t", "· Clique nos ícones do mapa (loja, banco, mestre de voo) marca a seta até lá." },
	{ "t", "· Correção: a bolsa de herbalismo, mineração ou reagentes abre a janela unificada." },
	{ "t", "· Bolsas de profissão e reagentes agora aparecem com as outras; só os baús do banco abrem a janela do banco." },
	{ "t", "· Créditos centralizados: apenas a Magrão Community aparece nos arquivos, nas traduções e na janela de configurações." },
	{ "t", "· Guias e textos atualizados, sem menções a outros projetos." },
	{ "t", " " },
	{ "h", "Versão 1.2.0" },
	{ "t", "· Mapa único: tudo no continente, sem trocar de mapa." },
	{ "t", "· Terreno realista (visto de cima) em todas as zonas, com o mar azul." },
	{ "t", "· Nomes e níveis das zonas, mestres de voo e zepelins no continente." },
	{ "t", "· Botão \"Onde estou\": o mapa vai até você e acompanha." },
	{ "t", "· O mapa abre onde você parou; arrastar passa para as regiões vizinhas." },
	{ "t", "· Ícones das missões no mapa: objetivos, onde entregar (?) e missões novas (!)." },
	{ "t", "· Seta amarela só sua (lugar marcado, missão ou membro do grupo); a da guia fica na guia." },
	{ "t", "· Com o Dungeon Journal instalado, clicar em Rastrear numa masmorra liga a seta." },
	{ "t", "· Distâncias em metros e quilômetros." },
	{ "t", "· Barra de XP com o XP das missões prontas em verde; clique para ver a lista." },
	{ "t", "· Bússola no minimapa e valor do equipamento na janela do personagem." },
	{ "t", "· Destruir item com um clique e pegar o item de missão que não cabia." },
	{ "t", "· Janela de boas-vindas, novidades e escolha de idioma na primeira vez." },
	{ "t", " " },
	{ "h", "Versão 1.1.0" },
	{ "t", "· Módulo Missões: aceitar e entregar sozinho, voo automático da guia, avisos ao grupo." },
	{ "t", "· Navegação com seta, linha pontilhada no mapa e \"Ir até...\" alguém do grupo." },
	{ "t", "· Aba de treino no grimório." },
	{ "t", "· Idiomas: português, inglês e espanhol." },
	{ "t", " " },
	{ "h", "Versão 1.0.0" },
	{ "t", "· Primeira versão: busca no mapa, vendas, destruir itens, bolsas unificadas e guias da Horda 1-38." },
}

local TUDO = {
	{ "h", "Mapa" },
	{ "t", "· Busca de locais: digite o nome e o mapa vai até lá." },
	{ "t", "· Mapa único com terreno realista, zoom suave que segue o mouse e mar azul." },
	{ "t", "· Nomes e níveis das zonas, voos, zepelins, navios, masmorras, serviços das cidades." },
	{ "t", "· Mapa todo visto ou só onde você passou, com a sombra na força que quiser." },
	{ "t", "· Revela as áreas não exploradas. Botão \"Onde estou\" que acompanha você." },
	{ "t", "· Bússola (N, S, L, O) no minimapa." },
	{ "h", "Missões no mapa" },
	{ "t", "· Onde ficam os objetivos que faltam, onde entregar (?) e quem tem missão nova (!)." },
	{ "t", "· Clique num ícone para marcar o caminho até ele." },
	{ "t", "· Botão \"Só entregas\" no canto do mapa: só os (?) das missões prontas, grandes e brilhando." },
	{ "t", "· Rota de entrega: a seta leva às missões prontas, da mais perto para a mais longe (botão no canto do mapa ou /entregar)." },
	{ "t", "· Os ícones das missões também no minimapa, sem a área azul." },
	{ "t", "· /magraobloqueio mostra qual addon causou uma ação bloqueada." },
	{ "h", "Navegação" },
	{ "t", "· Seta verde da guia e seta amarela só sua, com distância em metros/km." },
	{ "t", "· Já tem nível? /magrao guia analisar, entrar e desfazer acham a guia e o passo certos para você." },
	{ "t", "· Ctrl + clique em qualquer lugar do mapa marca; botão direito na seta apaga." },
	{ "t", "· \"Ir até...\" segue alguém do grupo. Linha pontilhada no mapa até o destino." },
	{ "h", "Guias" },
	{ "t", "· Guias de up da Horda do 1 ao 60, passo a passo." },
	{ "t", "· Clique num passo para marcar no mapa." },
	{ "h", "Missões" },
	{ "t", "· Aceitar e entregar sozinho (com guia: só as missões da guia)." },
	{ "t", "· Voo automático para o destino da guia. Avisos ao grupo." },
	{ "h", "Experiência" },
	{ "t", "· Pedaço verde na barra de XP com o XP das missões prontas." },
	{ "t", "· Clique na barra (ou |cffffd100/xp|r) para ver cada missão e quanto falta para upar." },
	{ "h", "Tempo" },
	{ "t", "· |cffffd100/tempo|r: cronômetro, XP por hora e quanto falta para o próximo nível. Ao upar, diz o tempo do nível e o total jogado." },
	{ "t", "· Relógio ao lado do minimapa: clique para as opções de tempo, botão direito inicia ou pausa o cronômetro." },
	{ "h", "Bolsas, vendas e itens" },
	{ "t", "· Bolsas e banco unificados, com busca e valor de venda." },
	{ "t", "· A bolsa unificada continua em combate: B abre e o botão direito usa poções." },
	{ "t", "· Valor das bolsas e do banco pelo preço do leilão, no rodapé da janela." },
	{ "t", "· Vende o lixo e conserta sozinho no vendedor." },
	{ "t", "· Destruir os itens mais baratos com um clique quando a bolsa enche." },
	{ "t", "· Saque rápido e tecla para saquear o corpo mais perto." },
	{ "t", "· GS (GearScore), nível médio e valor do equipamento pelo leilão: seus e de quem você inspecionar." },
	{ "h", "Janelas" },
	{ "t", "· Arraste as janelas do jogo (personagem, Inspecionar, grimório, missões...) e aumente ou diminua pelo cantinho." },
	{ "h", "Melhorias" },
	{ "t", "· Setinha verde nos itens melhores que os seus (bolsas, vendedor, missão e saque) e quanto melhoram, pela sua função." },
	{ "t", "· Em Melhorias, escolha sua função e compare os ganhos de cada função na dica do item." },
	{ "t", "· No leilão, use Escanear tudo e depois Para mim para ver melhorias que já pode equipar." },
	{ "t", "· Busque por nome, filtre por espaço ou marque Posso pagar para respeitar seu saldo." },
	{ "t", "· Os preços do leilão separam variantes e mercados e vencem em 24 horas." },
	{ "t", "· No Treino, o sinal ~ indica um preço estimado até você conferir com o treinador." },
	{ "t", "· O mapa acompanha sua chegada em outro continente e espera o fim do combate." },
	{ "h", "Leilão" },
	{ "t", "· Preço do leilão na dica de cada item, por unidade e por pilha, com há quanto tempo foi visto." },
	{ "t", "· Lucro ou prejuízo na dica do item: mostra se é melhor vender no leilão ou no vendedor." },
	{ "t", "· Ao abrir o leilão, consulta sozinho seus itens; o botão \"Escanear tudo\" lê o leilão inteiro." },
	{ "t", "· \"Vender meus itens\": anuncia a bolsa pelo menor preço do leilão, um clique por item." },
	{ "t", "· \"Anunciar todos\" no leilão: gire a rodinha e cada toque anuncia um item marcado." },
	{ "t", "· Carrinho do leilão: junte o que quer comprar e compre em sequência, sempre o mais barato, com preço máximo." },
	{ "h", "Treino" },
	{ "t", "· Aba no grimório com as magias que você já pode aprender e todas as próximas, até o nível máximo." },
	{ "t", "· No treinador de classe, clique em Aprender todas e confirme o custo." },
	{ "t", "· Atualizar barras põe o maior posto aprendido em todos os atalhos da magia." },
	{ "h", "Raros e grupo" },
	{ "t", "· Aviso de raros e tesouros perto de você, com botão para mirar." },
	{ "t", "· |cffffd100/grupo|r: pedidos de grupo do chat numa janela, com filtros." },
	{ "t", "· Caveira no mapa e no minimapa onde alguém do grupo morreu." },
	{ "t", "· Zepelins e navios andando no mapa, depois de uma viagem. |cffffd100/magrao partiu|r acerta o horário." },
	{ "t", "· Passe o mouse na torre para ver o destino e clique para acompanhar a espera na seta." },
	{ "t", "· Chat: aparência, copiar (|cffffd100/copiar|r), aviso quando falam de você e anúncio com lembrete (|cffffd100/anuncio|r)." },
	{ "t", "· |cffffd100/linkar|r: escolha uma missão do diário ou um item das bolsas e mande o link no canal que quiser." },
	{ "t", "· |cffffd100/mensagens|r: textos prontos salvos para mandar no chat com um clique, em qualquer personagem." },
	{ "t", "· Guilda: a janela da guilda do jogo com busca, filtros, notas e quem está sumido." },
	{ "h", "Tutoriais" },
	{ "t", "· Em /magrao, abra um grupo e ligue ou desligue cada módulo na própria aba." },
	{ "t", "· |cffffd100/magrao tutorial|r e o botão Tutorial de cada aba das configurações." },
	{ "h", "Comandos" },
	{ "s", "/magrao  ·  /magrao guia  ·  /magrao tutorial  ·  /grupo  ·  /mapa <lugar>  ·  /caminho 45 60  ·  /xp" },
}

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local win
local NewsSeen
local TABS = { { "Início", INICIO }, { "Novidades", NOVIDADES }, { "Tudo que o addon tem", TUDO } }

local Solid = M.Solid

local function Fill(lines)
	local content = win.content
	content.used = 0
	local y = -4
	local w = win.scroll:GetWidth() - 8
	for _, l in ipairs(lines) do
		content.used = content.used + 1
		local fs = content.lines[content.used]
		if not fs then
			fs = content:CreateFontString(nil, "OVERLAY")
			fs:SetJustifyH("LEFT")
			content.lines[content.used] = fs
		end
		fs:SetFontObject(l[1] == "h" and "GameFontNormalLarge" or (l[1] == "s" and "GameFontHighlightSmall" or "GameFontHighlight"))
		fs:SetWidth(w)
		fs:ClearAllPoints()
		if l[1] == "h" and content.used > 1 then y = y - 6 end
		fs:SetPoint("TOPLEFT", 4, y)
		fs:SetText(T(l[2]))
		fs:Show()
		y = y - (fs:GetStringHeight() or 14) - 3
	end
	for i = content.used + 1, #content.lines do content.lines[i]:Hide() end
	content:SetHeight(-y + 8)
	win.scroll:SetVerticalScroll(0)
end

local function SelectTab(i)
	for j, b in ipairs(win.tabs) do
		if j == i then b:LockHighlight() else b:UnlockHighlight() end
	end
	Fill(TABS[i][2])
end

local function CreateWelcome()
	win = CreateFrame("Frame", "MagraoWelcome", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(560, 470)
	win:SetPoint("CENTER", 0, 30)
	win:SetFrameStrata("FULLSCREEN_DIALOG")
	win:SetToplevel(true)
	Solid(win)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText("|cffff8000Magrão|r Community Addon  " .. M.VERSION_TEXT)

	-- abas
	win.tabs = {}
	local x = 14
	for i, tab in ipairs(TABS) do
		local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		b:SetText(T(tab[1]))
		b:SetSize(math.max(110, (b:GetTextWidth() or 80) + 30), 24)
		b:SetPoint("TOPLEFT", x, -30)
		x = x + b:GetWidth() + 6
		b:SetScript("OnClick", function() SelectTab(i) end)
		win.tabs[i] = b
	end

	-- texto com rolagem
	win.scroll = CreateFrame("ScrollFrame", nil, win, "UIPanelScrollFrameTemplate")
	win.scroll:SetPoint("TOPLEFT", 16, -62)
	win.scroll:SetPoint("BOTTOMRIGHT", -34, 116)
	win.content = CreateFrame("Frame", nil, win.scroll)
	win.content:SetSize(500, 10)
	win.content.lines = {}
	win.scroll:SetScrollChild(win.content)

	-- rodapé: contatos e Discord
	local sep = win:CreateTexture(nil, "ARTWORK")
	sep:SetColorTexture(1, 0.82, 0, 0.35)
	sep:SetHeight(1)
	sep:SetPoint("BOTTOMLEFT", 14, 110)
	sep:SetPoint("BOTTOMRIGHT", -14, 110)
	local who = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	who:SetPoint("BOTTOMLEFT", 18, 88)
	who:SetText((T("Criado por Magrão  ·  Instagram %s  ·  Discord %s")):format("|cffffffff" .. INSTAGRAM .. "|r", "|cffffffff" .. DISCORD_USER .. "|r"))

	local box = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
	box:SetSize(300, 22)
	box:SetPoint("BOTTOMLEFT", 24, 58)
	box:SetAutoFocus(false)
	box:SetText(DISCORD_LINK)
	box:SetCursorPosition(0)
	-- o link não pode ser apagado: qualquer edição volta ao original
	box:SetScript("OnTextChanged", function(self, user) if user and self:GetText() ~= DISCORD_LINK then self:SetText(DISCORD_LINK); self:HighlightText() end end)
	box:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
	box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	box:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
	win.box = box

	local hint = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	hint:SetPoint("TOPLEFT", box, "BOTTOMLEFT", -4, -4)
	hint:SetText(T("Clique em \"Copiar link\" e aperte Ctrl + C. Depois cole no navegador."))

	local copy = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	copy:SetSize(110, 24)
	copy:SetPoint("LEFT", box, "RIGHT", 10, 0)
	copy:SetText(T("Copiar link"))
	copy:SetScript("OnClick", function()
		box:SetFocus()
		box:HighlightText()
		M.Print("link do Discord selecionado: aperte |cffffd100Ctrl + C|r para copiar.")
	end)

	local close = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	close:SetSize(90, 22)
	close:SetPoint("BOTTOMRIGHT", -16, 12)
	close:SetText(T("Fechar"))
	close:SetScript("OnClick", function() win:Hide() end)

	local tut = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	tut:SetSize(110, 22)
	tut:SetPoint("RIGHT", close, "LEFT", -6, 0)
	tut:SetText(T("Tutorial"))
	tut:SetScript("OnClick", function() if M.ShowTutorial then win:Hide(); M.ShowTutorial("inicio") end end)

	local never = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
	never:SetSize(22, 22)
	never:SetPoint("BOTTOMLEFT", 14, 10)
	never.text = never:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	never.text:SetPoint("LEFT", never, "RIGHT", 2, 0)
	never.text:SetText(T("Mostrar ao entrar no jogo"))
	never:SetScript("OnShow", function(self) self:SetChecked(Mod.db.mostrarAoEntrar) end)
	never:SetScript("OnClick", function(self) Mod.db.mostrarAoEntrar = self:GetChecked() and true or false end)

	tinsert(UISpecialFrames, "MagraoWelcome")
	-- primeira vez: ao fechar as boas-vindas (botão, X ou Esc), abre o tutorial
	win:SetScript("OnHide", function()
		if not win.thenTutorial then return end
		win.thenTutorial = nil
		C_Timer.After(0.3, function()
			if M.ShowTutorialIfNew and not win:IsShown() then M.ShowTutorialIfNew("inicio") end
		end)
	end)
	win:Hide()
end

-- thenTutorial: depois de fechar, abre o tutorial do addon (se ainda não foi visto)
function M.ShowWelcome(tab, thenTutorial)
	if not win then CreateWelcome() end
	if thenTutorial then win.thenTutorial = true; NewsSeen() end
	win:Show()
	if tab == 2 then NewsSeen() end
	SelectTab(tab or 1)
end

---------------------------------------------------------------------------
-- Telinha de novidades: uma vez a cada atualização, só o resumo da versão
---------------------------------------------------------------------------
-- o primeiro bloco de NOVIDADES é sempre a versão atual; o título dele diz se
-- esta versão já foi vista (conta inteira, todos os personagens)
local function NewsKey() return NOVIDADES[1] and NOVIDADES[1][2] or "" end
function M.NewsVersion() return NewsKey():match("%d+%.%d+%.%d+") end
function NewsSeen()
	MagraoDB.novidadesVista = NewsKey()
	if M.UpdateNewsIcon then M.UpdateNewsIcon() end -- apaga o "!" da janela de opções
end
function M.NewsUnseen() return MagraoDB.novidadesVista ~= NewsKey() end

local function NewsLines()
	local out = {}
	for i = 2, #NOVIDADES do
		local l = NOVIDADES[i]
		if l[1] == "h" then break end
		if l[2]:match("%S") then out[#out + 1] = T(l[2]) end
	end
	return out
end

-- atualizou e ainda não viu (na instalação nova quem aparece são as boas-vindas)
function M.NewsPending()
	if not Mod.db.novidadesAoAtualizar or MagraoDB.novidadesVista == NewsKey() then return false end
	if MagraoDB.novidadesVista == nil and M.TutorialPending and M.TutorialPending("inicio") then return false end
	return true
end

local news
local MAX_NEWS = 8
function M.ShowNews()
	if not news then
		news = CreateFrame("Frame", "MagraoNovidades", UIParent, "BasicFrameTemplateWithInset")
		news:SetSize(420, 200)
		news:SetPoint("CENTER", 0, 80)
		news:SetFrameStrata("FULLSCREEN_DIALOG")
		news:SetToplevel(true)
		news:SetClampedToScreen(true)
		Solid(news)
		news:SetMovable(true)
		news:EnableMouse(true)
		news:RegisterForDrag("LeftButton")
		news:SetScript("OnDragStart", news.StartMoving)
		news:SetScript("OnDragStop", news.StopMovingOrSizing)
		local title = news.TitleText or news:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		if not news.TitleText then title:SetPoint("TOP", 0, -5) end
		title:SetText(M.COLOR .. "Magrão|r  ·  " .. T("O que há de novo"))
		news.head = news:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
		news.head:SetPoint("TOPLEFT", 18, -36)
		news.body = news:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		news.body:SetPoint("TOPLEFT", news.head, "BOTTOMLEFT", 0, -10)
		news.body:SetWidth(384)
		news.body:SetJustifyH("LEFT")
		news.body:SetJustifyV("TOP")
		if news.body.SetSpacing then news.body:SetSpacing(4) end
		news.ok = CreateFrame("Button", nil, news, "UIPanelButtonTemplate")
		news.ok:SetSize(120, 24)
		news.ok:SetPoint("BOTTOMRIGHT", -16, 14)
		news.ok:SetText(T("Entendi"))
		news.ok:SetScript("OnClick", function() PlaySound(856); news:Hide() end)
		local all = CreateFrame("Button", nil, news, "UIPanelButtonTemplate")
		all:SetSize(190, 24)
		all:SetPoint("BOTTOMLEFT", 16, 14)
		all:SetText(T("Todas as novidades"))
		all:SetScript("OnClick", function() PlaySound(856); news:Hide(); M.ShowWelcome(2) end)
		-- botão, X ou Esc: conta como visto
		news:SetScript("OnHide", NewsSeen)
		tinsert(UISpecialFrames, "MagraoNovidades")
	end
	local lines = NewsLines()
	local extra = #lines - MAX_NEWS
	if extra > 0 then
		for i = #lines, MAX_NEWS + 1, -1 do lines[i] = nil end
		lines[#lines + 1] = "|cff999999" .. (T("e mais %d...")):format(extra) .. "|r"
	end
	news.head:SetText(T(NewsKey()))
	news.body:SetText(table.concat(lines, "\n"))
	news:Show()
	news:SetHeight(math.max(150, 36 + 18 + 10 + (news.body:GetStringHeight() or 60) + 56))
end

---------------------------------------------------------------------------
-- Primeira vez: escolher o idioma
---------------------------------------------------------------------------
local function LanguagePicker()
	local f = CreateFrame("Frame", "MagraoLanguagePicker", UIParent, "BasicFrameTemplateWithInset")
	f:SetSize(360, 230)
	f:SetPoint("CENTER", 0, 60)
	f:SetFrameStrata("FULLSCREEN_DIALOG")
	f:SetToplevel(true)
	Solid(f)
	f:EnableMouse(true)
	local title = f.TitleText or f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not f.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText("|cffff8000Magrão|r Community Addon")
	local q = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	q:SetPoint("TOP", 0, -36)
	q:SetText("Idioma  ·  Language")
	local sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	sub:SetPoint("TOP", q, "BOTTOM", 0, -6)
	sub:SetWidth(330)
	sub:SetText("Escolha o idioma do addon  ·  Choose the addon language  ·  Elige el idioma")
	local y = -86
	for _, l in ipairs(M.LANGS) do
		local code, name = l[1], l[2]
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetSize(220, 28)
		b:SetPoint("TOP", 0, y)
		b:SetText(name)
		y = y - 34
		b:SetScript("OnClick", function()
			MagraoDB.idiomaEscolhido = true
			f:Hide()
			if code ~= (MagraoDB.idioma or "pt") then
				MagraoDB.idioma = code
				ReloadUI() -- os textos do addon são montados ao carregar
			else
				M.ShowWelcome(1, true)
			end
		end)
	end
	-- fechar sem escolher: fica o idioma atual e não pergunta de novo
	if type(f.CloseButton) == "table" then f.CloseButton:HookScript("OnClick", function() MagraoDB.idiomaEscolhido = true end) end
	f:Show()
end

function Mod:OnLogin()
	C_Timer.After(1.5, function()
		if not MagraoDB.idiomaEscolhido then
			LanguagePicker()
		-- atualizou: só a telinha de novidades (não empilha com as boas-vindas)
		elseif M.NewsPending() then
			M.ShowNews()
		-- primeiro as boas-vindas; ao fechar, o tutorial (na primeira vez)
		elseif Mod.db.mostrarAoEntrar or (M.TutorialPending and M.TutorialPending("inicio")) then
			M.ShowWelcome(1, true)
		end
	end)
end

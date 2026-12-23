-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Mapa
-- Busca de locais, coordenadas, níveis de zona, revelar áreas, mestres de voo,
-- escala/mover o mapa e coordenadas no minimapa.
local _, M = ...
local T = M.T

local Mod = M:NewModule("mapa", T("Mapa"), {
	semCoordsDuplicadas = false,
	enabled = true,
	busca = true, zoomBusca = true, seguirViagem = true,
	coords = true, niveis = true, nomesZonas = true, nomesVilas = true, botaoEu = true, bussola = true, esconderAreaAzul = true,
	revelar = true, corRevelar = "AZUL", modoMapa = "TUDO", sombraMapa = 0.65, botaoModo = true,
	voo = true, voosNomes = true, voosZonas = true, masmorras = true, portos = true, portosOutraFaccao = true, curandeiros = false, pedras = true,
	servicos = true, learned = {}, tamanhoIcones = 1,
	servicosTipo = { leilao = true, banco = true, estalagem = true, correio = true, reparo = true,
		treinadorClasse = true, treinadorProf = false, estabulo = false },
	rodinha = true, zoomRodinha = true, mapaUnico = true, terreno = true, terrenoSempre = true, trocaRapida = false, subirRodinha = false, arrastarZonas = true, lembrarVista = true, cliqueSeguro = true, mapaContinuo = true, manterNaMissao = true, janelaDetalhes = true, animar = true, zoomMax = 2.5, botaoCompartilhar = true, marcarAoClicar = true, cliqueIcones = true,
	escala = 1, mover = true, transparenciaAndando = 1,
	coordsMinimapa = true, iconesMinimapa = true,
	explored = {}, visited = {},
})
Mod.description = T("Melhorias no mapa-múndi, sem poluir a tela.")

-- animações (também usadas pelos ícones de missão e pela marcação)
function M.MapAnim() return Mod.active and Mod.db.animar or false end
-- aproxima v de goal; sem tempo ou com as animações desligadas, vai direto
function M.MapEase(v, goal, elapsed, speed)
	if not elapsed or not M.MapAnim() then return goal end
	v = v + (goal - v) * (1 - math.exp(-elapsed * (speed or 14)))
	if math.abs(goal - v) < 0.01 then return goal end
	return v
end

local TINTS = {
	AZUL = { 0.6, 0.6, 1, 1 }, CINZA = { 0.85, 0.85, 0.85, 1, true }, ESCURO = { 0.45, 0.45, 0.45, 1 },
	DOURADO = { 1, 0.85, 0.45, 1 }, NORMAL = { 1, 1, 1, 1 },
}

Mod.options = {
	{ type = "header", text = "Busca de locais" },
	{ type = "check", key = "busca", label = "Caixa de busca no mapa", tip = "Digite o nome da zona, vila ou cidade (em português ou inglês) e o mapa vai até lá suavemente. Alt + arrastar move a caixa.", reload = true },
	{ type = "check", key = "zoomBusca", label = "Ir suavemente até o local encontrado", indent = 20, tip = "O mapa desliza e aproxima até a vila, cidade ou ponto escolhido.", requires = function() return Mod.db.busca end },
	{ type = "header", text = "Nomes e informações" },
	{ type = "check", key = "nomesZonas", label = "Nome e nível de cada zona no mapa do continente" },
	{ type = "check", key = "nomesVilas", label = "Nomes das vilas e cidades (letra pequena)", tip = "Sempre visíveis, inclusive no mapa do continente. Vêm dos pontos de voo e dos pontos de área do próprio jogo." },
	{ type = "check", key = "niveis", label = "Mostrar nível das zonas", tip = "Mostra a faixa de nível da zona aberta e da zona sob o cursor no continente." },
	{ type = "check", key = "coords", label = "Coordenadas do jogador e do cursor no mapa" },
	{ type = "check", key = "botaoEu", label = "Botão \"Onde estou\" no mapa (segue você)", tip = "Clique no bonequinho no canto do mapa: o mapa vai até você e acompanha enquanto anda. Arrastar o mapa para de seguir." },
	{ type = "header", text = "Mapa único e terreno" },
	{ type = "check", key = "mapaContinuo", label = "Um mapa só: nunca trocar de mapa", tip = "O mapa fica sempre no continente, já com zoom na região que o jogo abriria. Arraste e use a rodinha à vontade: tudo aparece com terreno, ícones e nomes, sem trocar de mapa." },
	{ type = "check", key = "mapaUnico", label = "Mapa único: ver as zonas detalhadas direto no continente", tip = "Aproxime no continente e as zonas e cidades aparecem com todo o detalhe, sem precisar abrir cada uma." },
	{ type = "check", key = "lembrarVista", label = "Abrir o mapa onde você parou", tip = "Ao fechar e abrir o mapa, ele volta na mesma região, com o mesmo zoom e no mesmo lugar." },
	{ type = "check", key = "seguirViagem", label = "Centralizar o mapa ao mudar de continente ou chegar de zepelim ou navio" },
	{ type = "check", key = "arrastarZonas", label = "Arrastar o mapa passa para as regiões vizinhas", tip = "Arraste o mapa da zona para o lado: ele continua mostrando o terreno das regiões em volta, sem trocar de mapa." },
	{ type = "check", key = "terreno", label = "Terreno no zoom alto (texturas do minimapa)", tip = "Aproximando bastante, o mapa troca a imagem ampliada pelo terreno de verdade visto de cima, bem mais nítido." },
	{ type = "check", key = "terrenoSempre", label = "Terreno detalhado já no zoom normal das zonas", indent = 20, tip = "Nas zonas e cidades o terreno aparece desde o começo, sem precisar aproximar.", requires = function() return Mod.db.terreno end },
	{ type = "header", text = "Rodinha do mouse" },
	{ type = "check", key = "rodinha", label = "Rodinha troca entre os mapas", tip = "Rodinha para frente entra na zona sob o cursor. Para voltar ao continente, clique com o botão direito no mapa." },
	{ type = "check", key = "zoomRodinha", label = "Dar zoom antes de trocar de mapa", indent = 20, requires = function() return Mod.db.rodinha end },
	{ type = "check", key = "subirRodinha", label = "Rodinha para trás também volta ao continente", indent = 20, tip = "Desligado: afastando, o mapa para na zona inteira. Para ver o continente, clique com o botão direito no mapa.", requires = function() return Mod.db.rodinha end },
	{ type = "check", key = "trocaRapida", label = "Sair para o mapa de cima mais cedo", indent = 40, tip = "Desligado: afastando, o mapa só sobe depois de mostrar a zona inteira e você girar a rodinha de novo. Ligado: sobe assim que a borda da zona aparece.", requires = function() return Mod.db.rodinha and Mod.db.subirRodinha end },
	{ type = "header", text = "Animações" },
	{ type = "check", key = "animar", label = "Animações suaves no mapa", tip = "Ao soltar o arraste o mapa desliza um pouco, os ícones e nomes surgem aos poucos, crescem com o mouse em cima e a marcação aparece com um pequeno salto." },
	{ type = "slider", key = "zoomMax", label = "Zoom máximo do mapa", min = 1, max = 4, step = 0.5, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end, tip = "Até onde a rodinha aproxima. Muito perto, o terreno fica menos nítido: é o tamanho da imagem do jogo." },
	{ type = "header", text = "Cliques" },
	{ type = "check", key = "cliqueSeguro", label = "Clique esquerdo não troca de mapa sem querer", tip = "Clicar no mapa não abre outra zona: com o mapa único, o clique no continente marca a sua seta. No mapa do mundo inteiro, o clique abre o continente como sempre. Botão direito volta para o continente." },
	{ type = "check", key = "cliqueIcones", label = "Clique nos ícones do mapa marca o destino", tip = "Clique em qualquer ícone (loja, banco, mestre de voo, masmorra etc.) para marcar lá a sua seta amarela. Botão direito no ícone apaga a marcação." },
	{ type = "header", text = "Missões" },
	{ type = "check", key = "marcarAoClicar", label = "Clicar numa missão já põe a seta nela", tip = "Clicar numa missão na lista do mapa (ou no rastreador) segue a missão: a seta amarela vai para o próximo objetivo e depois para a entrega." },
	{ type = "check", key = "janelaDetalhes", label = "Detalhes da missão numa janela própria (o mapa não se mexe)", tip = "Clicar numa missão (na lista do mapa ou num ícone) abre uma janela com objetivos, texto e recompensas, e o mapa fica exatamente onde está. A janela tem um botão para abrir a página do jogo, se quiser." },
	{ type = "check", key = "manterNaMissao", label = "Ao sair dos detalhes da missão, o mapa volta para onde estava", tip = "Enquanto a página da missão está aberta, o mapa mostra a zona da missão (o jogo fecha a página se o mapa mudar). Ao voltar para a lista ou fechar, o mapa volta exatamente para onde você estava." },
	{ type = "check", key = "esconderAreaAzul", label = "Esconder a área azul das missões", tip = "O jogo pinta de azul a região dos objetivos. Desligue se quiser ver essa área (os ícones das missões continuam)." },
	{ type = "check", key = "botaoCompartilhar", label = "Botão \"Compartilhar missões\" no mapa", tip = "Compartilha com o grupo todas as missões que dá para compartilhar, da de nível mais alto para a mais baixa, sem abrir uma por uma." },
	{ type = "header", text = "Ícones no mapa" },
	{ type = "slider", key = "tamanhoIcones", label = "Tamanho dos ícones", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "check", key = "voo", label = "Mestres de voo no mapa", tip = "Mostra os mestres de voo da sua facção e neutros." },
	{ type = "check", key = "masmorras", label = "Entradas de masmorras (com faixa de nível)" },
	{ type = "check", key = "portos", label = "Zepelins e navios (com destino)" },
	{ type = "check", key = "portosOutraFaccao", label = "Mostrar os da outra facção, apagados e com aviso", indent = 20, requires = function() return Mod.db.portos end, tip = "O zepelim da Horda não leva Aliança, e o navio da Aliança não leva Horda. Ligado, eles aparecem cinza e avermelhados e a dica avisa. Desligado, somem do mapa." },
	{ type = "check", key = "pedras", label = "Pedras de encontro" },
	{ type = "check", key = "curandeiros", label = "Curandeiros espirituais" },
	{ type = "check", key = "servicos", label = "Serviços das cidades (da sua facção)", tip = "Posições reais dos NPCs de serviço. Passe o mouse no ícone para ver o nome do NPC." },
	{ type = "check", key = "servicosTipo.leilao", label = "Leiloeiro", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.banco", label = "Banqueiro", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.estalagem", label = "Estalajadeiro", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.correio", label = "Caixa de correio", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.reparo", label = "Vendedor (reparo)", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.treinadorClasse", label = "Treinador de classe", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.treinadorProf", label = "Treinador de profissão", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "check", key = "servicosTipo.estabulo", label = "Mestre dos estábulos", indent = 20, requires = function() return Mod.db.servicos end },
	{ type = "button", label = "Apagar serviços aprendidos", func = function() wipe(Mod.db.learned); if Mod.RefreshPOIs then Mod.RefreshPOIs() end end },
	{ type = "header", text = "Mapa de voo" },
	{ type = "check", key = "voosNomes", label = "Mapa de voo: nome de cada voo sempre visível", tip = "No mapa do mestre de voo, o nome aparece embaixo de cada ponto sem precisar passar o mouse. Verde: você está aqui. Branco: dá para voar. Cinza: ainda não dá." },
	{ type = "check", key = "voosZonas", label = "Mapa de voo: nomes e níveis das zonas", tip = "Mostra no mapa do mestre de voo o nome e a faixa de nível de cada zona, como no nosso mapa." },
	{ type = "header", text = "Minimapa" },
	{ type = "check", key = "coordsMinimapa", label = "Coordenadas embaixo do minimapa" },
	{ type = "check", key = "iconesMinimapa", label = "Ícones no minimapa (leiloeiro, banco, mercadores, voos...)", tip = "Os mesmos ícones do mapa aparecem no minimapa, em volta de você. Os tipos mostrados seguem as opções de \"Ícones no mapa\"." },
	{ type = "check", key = "bussola", label = "Bússola no minimapa (N, S, L, O)", tip = "Mostra os pontos cardeais na borda do minimapa. Se o minimapa girar com você, a bússola gira junto." },
	{ type = "header", text = "Áreas não exploradas" },
	{ type = "check", key = "revelar", label = "Revelar áreas não exploradas" },
	{ type = "cycle", key = "corRevelar", label = "Cor das áreas reveladas", indent = 20, requires = function() return Mod.db.revelar end,
		values = { { "AZUL", "|cff9999ffAzul|r" }, { "CINZA", T("Cinza") }, { "ESCURO", "|cff777777Escuro|r" }, { "DOURADO", "|cffffd973Dourado|r" }, { "NORMAL", T("Sem cor") } } },
	{ type = "cycle", key = "modoMapa", label = "Como mostrar o mapa", tip = "Todo visto: o mapa inteiro claro. Onde passei: os lugares em que este personagem ainda não esteve ficam escurecidos e clareiam conforme você anda.",
		values = { { "TUDO", T("Todo visto") }, { "PASSEI", T("Onde passei") } } },
	{ type = "slider", key = "sombraMapa", label = "Quanto escurecer onde não passei", indent = 20, min = 0.1, max = 1, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end, requires = function() return Mod.db.modoMapa == "PASSEI" end, tip = "10%: quase não muda. 100%: o lugar fica todo escondido até você passar por lá." },
	{ type = "check", key = "botaoModo", label = "Botão no mapa para trocar (tudo visto / onde passei)" },
	{ type = "header", text = "Janela do mapa" },
	{ type = "slider", key = "escala", label = "Escala do mapa", min = 0.5, max = 1.5, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "slider", key = "transparenciaAndando", label = "Opacidade do mapa enquanto anda", min = 0.2, max = 1, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "check", key = "mover", label = "Permitir mover o mapa (arraste pela borda de cima)" },
	{ type = "button", label = "Resetar posição do mapa e da busca", func = function() Mod.db.pos = nil; Mod.db.buscaPos = nil; Mod:ApplyWindow(); if Mod.ApplySearchPos then Mod.ApplySearchPos() end end },
}

local Map -- WorldMapFrame
local Zoom, GetScale, GetScroll -- definidos mais abaixo (rodinha)

-- o jogador está vendo os detalhes de uma missão no mapa: não mexe no mapa
-- (o jogo abre a zona da missão e fecharia os detalhes se o mapa mudasse)
local detailsUntil = 0 -- o jogo pode demorar um instante para mostrar a página
local function QuestDetailsOpen()
	if GetTime() < detailsUntil then return true end
	local q = QuestMapFrame
	if not q then return false end
	local d = q.DetailsFrame
	if d and d:IsShown() then return true end
	if QuestMapDetailsScrollFrame and QuestMapDetailsScrollFrame:IsVisible() then return true end
	return false
end
local function Child() return Map.ScrollContainer and Map.ScrollContainer.Child end

---------------------------------------------------------------------------
-- Pinos genéricos (busca e guias): projetados no mapa aberto
---------------------------------------------------------------------------
local function ProjectPoint(mapID, x, y, shownID)
	if mapID == shownID then return x, y end
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, mapID, shownID)
	if ok and l and r and r > l and b > t then
		return l + x * (r - l), t + y * (b - t)
	end
end

local function MakeCircle(parent, size, r, g, b, a, layer)
	local holder = CreateFrame("Frame", nil, parent)
	holder:SetSize(size, size)
	local mask = holder:CreateMaskTexture()
	mask:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
	mask:SetAllPoints()
	local tex = holder:CreateTexture(nil, layer or "ARTWORK")
	tex:SetAllPoints()
	tex:SetColorTexture(r, g, b, a)
	tex:AddMaskTexture(mask)
	holder.tex = tex
	return holder
end

local function Pulse(frame, minA)
	local ag = frame:CreateAnimationGroup()
	ag:SetLooping("BOUNCE")
	local a = ag:CreateAnimation("Alpha")
	a:SetFromAlpha(1)
	a:SetToAlpha(minA)
	a:SetDuration(0.6)
	a:SetSmoothing("IN_OUT")
	return ag
end

local pins = {}
local function CreatePin(name, r, g, b)
	local child = Child()
	local p = CreateFrame("Button", nil, child)
	p:SetSize(40, 40)
	p:SetFrameLevel(child:GetFrameLevel() + 900)
	p:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	-- o clique passa para o mapa (arrastar funciona por cima); ver M.MapPOIClick
	if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	local ring = MakeCircle(p, 40, r, g, b, 0.5)
	ring:SetPoint("CENTER")
	local dot = MakeCircle(p, 12, 1, 0.15, 0.1, 1, "OVERLAY")
	dot:SetPoint("CENTER")
	p.label = p:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	p.label:SetPoint("BOTTOM", p, "TOP", 0, 2)
	p.pulse = Pulse(ring, 0.35)
	p.area = CreateFrame("Frame", nil, child)
	p.area:SetFrameLevel(child:GetFrameLevel() + 899)
	local fill = p.area:CreateTexture(nil, "ARTWORK")
	fill:SetAllPoints()
	fill:SetColorTexture(r, g, b, 0.22)
	p.area.pulse = Pulse(p.area, 0.3)
	p.area:Hide()
	p:SetScript("OnClick", function(self, button)
		if button == "RightButton" then
			self.data = nil
			self:Hide(); self.area:Hide()
		else
			if Mod.db.cliqueIcones and M.NavMarkAtCursor then M.NavMarkAtCursor() end
			if not Mod.db.mapaContinuo and not InCombatLockdown() and self.data and self.data.target and self.data.target ~= Map:GetMapID() then
				Map:SetMapID(self.data.target)
			end
		end
	end)
	p:SetScript("OnEnter", function(self)
		if not self.data then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(self.data.label or "")
		if not Mod.db.mapaContinuo and self.data.target and self.data.target ~= Map:GetMapID() then GameTooltip:AddLine(T("Clique: abrir o mapa da zona"), 1, 1, 1) end
		GameTooltip:AddLine(T("Botão direito: esconder"), 1, 1, 1)
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	p:Hide()
	pins[name] = p
	return p
end

local function UpdatePin(p)
	local d = p.data
	if not d then p:Hide(); p.area:Hide(); return end
	local shown = Map:GetMapID()
	local x, y = ProjectPoint(d.mapID, d.x, d.y, shown)
	if not x or x < 0 or x > 1 or y < 0 or y > 1 then
		p:SetAlpha(0); p:EnableMouse(false); p.area:Hide()
		return
	end
	p:SetAlpha(1); p:EnableMouse(true)
	local c = Child()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	p:SetScale(1 / s)
	p:ClearAllPoints()
	p:SetPoint("CENTER", c, "TOPLEFT", x * w * s, -y * h * s)
	if d.rect and d.rectMap == shown then
		local l, r, t, b = unpack(d.rect)
		p.area:ClearAllPoints()
		p.area:SetPoint("TOPLEFT", c, "TOPLEFT", l * w, -t * h)
		p.area:SetPoint("BOTTOMRIGHT", c, "TOPLEFT", r * w, -b * h)
		p.area:Show()
	else
		p.area:Hide()
	end
end

local function SetPin(name, data, color)
	if not Map then return end
	local p = pins[name] or CreatePin(name, unpack(color or { 1, 0.82, 0 }))
	p.data = data
	if not data then p:Hide(); p.area:Hide(); return end
	p.label:SetText(data.noText and "" or data.label or "")
	p:Show()
	p.pulse:Play()
	p.area.pulse:Play()
	UpdatePin(p)
end

-- API para as guias
function M.SetGuideMapPin(mapID, x, y, label)
	if not Mod.active then return end
	if not mapID then SetPin("guia", nil) return end
	-- sem texto no mapa (o nome da guia já está na janela dela); a dica do mouse mostra
	SetPin("guia", { mapID = mapID, x = x, y = y, label = label, noText = true }, { 0.2, 1, 0.4 })
end

---------------------------------------------------------------------------
-- Níveis de zona
---------------------------------------------------------------------------
local function LevelText(mapID)
	local lv = M.ZoneLevels and M.ZoneLevels[mapID]
	if lv then
		if type(lv[1]) == "table" then
			local parts = {}
			for _, r in ipairs(lv) do parts[#parts + 1] = r[1] == r[2] and tostring(r[1]) or (r[1] .. "-" .. r[2]) end
			return table.concat(parts, ", ")
		end
		return lv[1] .. "-" .. lv[2]
	end
	if C_Map.GetMapLevels then
		local a, b = C_Map.GetMapLevels(mapID)
		if a and b and a > 0 then return a .. "-" .. b end
	end
end

local function LevelColor(text)
	local min = tonumber(text and text:match("^(%d+)"))
	if not min then return "|cffffffff" end
	local lvl = UnitLevel("player")
	local d = min - lvl
	if d >= 5 then return "|cffff4040" elseif d >= 3 then return "|cffff9020" elseif d >= -2 then return "|cffffff00"
	elseif d >= -8 then return "|cff40ff40" end
	return "|cff9d9d9d"
end

---------------------------------------------------------------------------
-- Barra de coordenadas
---------------------------------------------------------------------------
local bar
local function CreateCoordsBar()
	bar = CreateFrame("Frame", nil, Map.ScrollContainer)
	bar:SetFrameLevel(Map.ScrollContainer:GetFrameLevel() + 800)
	bar:SetPoint("BOTTOMLEFT", 6, 4)
	bar:SetPoint("BOTTOMRIGHT", -6, 4)
	bar:SetHeight(20)
	-- sem fundo: só o texto, com contorno para ler em cima de qualquer terreno
	bar.left = bar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	bar.left:SetPoint("CENTER", 0, 0) -- no meio: o canto esquerdo é das coordenadas do próprio jogo
	bar.right = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	bar.right:SetPoint("RIGHT", -8, 0)
	for _, t in ipairs({ bar.left, bar.right }) do
		M.OneLine(t)
		local file, size = t:GetFont()
		if file then t:SetFont(file, size, "OUTLINE") end
		t:SetShadowColor(0, 0, 0, 1)
		t:SetShadowOffset(1, -1)
	end
	local elapsed = 0
	bar:SetScript("OnUpdate", function(self, e)
		elapsed = elapsed + e
		if elapsed < 0.08 then return end
		elapsed = 0
		local mapID = Map:GetMapID()
		if not mapID then return end
		local db = Mod.db
		-- lado esquerdo: zona + nível (ou zona sob o cursor)
		local leftText = ""
		-- ponto real sob o cursor (também fora da zona aberta, nas regiões vizinhas)
		local place = Map.ScrollContainer:IsMouseOver() and Mod.CursorPlace and Mod.CursorPlace()
		local overMap = place ~= nil
		if db.niveis then
			local info = C_Map.GetMapInfo(mapID)
			local show = info
			if place and place.mapID ~= mapID then show = C_Map.GetMapInfo(place.mapID) or info end
			if show then
				local lv = LevelText(show.mapID)
				leftText = show.name .. (lv and ("  " .. LevelColor(lv) .. "(" .. lv .. ")|r") or "")
			end
		end
		self.left:SetText(leftText)
		-- lado direito: coordenadas
		local rightText = ""
		if db.coords then
			local pmap = mapID
			local pinfo = C_Map.GetMapInfo(mapID)
			if pinfo and pinfo.mapType == 2 then pmap = C_Map.GetBestMapForUnit("player") or mapID end
			local pos = C_Map.GetPlayerMapPosition(pmap, "player")
			local px, py
		px, py = M.SafeXY(pos)
			if px and px > 0 then
				rightText = (T("Você: |cffffd100%.1f, %.1f|r")):format(px * 100, py * 100)
			end
			if overMap then
				rightText = rightText .. (T("    Cursor: |cffffd100%.1f, %.1f|r")):format(place.x * 100, place.y * 100)
			end
		end
		self.right:SetText(rightText)
		-- mapa estreito: o nome da zona vai um pouco para a esquerda, sem encostar
		-- nas coordenadas da direita
		local W, rw = self:GetWidth() or 0, rightText ~= "" and (self.right:GetStringWidth() + 24) or 8
		local x = math.min(0, (W / 2 - rw) - (self.left:GetStringWidth() or 0) / 2)
		if self.lastX ~= x then
			self.lastX = x
			self.left:ClearAllPoints()
			self.left:SetPoint("CENTER", x, 0)
		end
		-- atualiza pinos
		for _, p in pairs(pins) do if p.data then UpdatePin(p) end end
	end)
end

---------------------------------------------------------------------------
-- Revelar áreas não exploradas
---------------------------------------------------------------------------
local overlayCache, pinState = {}, {}

local function Overlays(artID)
	if overlayCache[artID] ~= nil then return overlayCache[artID] end
	local data = M.RevealData and M.RevealData[artID]
	local list = false
	if data then
		list = {}
		for entry in data:gmatch("[^;]+") do
			local w, h, ox, oy, files = entry:match("^(%d+):(%d+):(%d+):(%d+)=(.+)$")
			if w then
				local ids = {}
				for id in files:gmatch("%d+") do ids[#ids + 1] = tonumber(id) end
				list[#list + 1] = { w = tonumber(w), h = tonumber(h), x = tonumber(ox), y = tonumber(oy), files = ids }
			end
		end
	end
	overlayCache[artID] = list
	return list
end

local function PotSize(px)
	local s = 16
	while s < px do s = s * 2 end
	return s
end

local function ClearReveal(pin)
	local st = pinState[pin]
	if not st then return end
	for i = 1, st.n do st.tex[i]:Hide() end
	st.n = 0
end

local function RefreshReveal(pin)
	local st = pinState[pin]
	if not st then st = { tex = {}, n = 0 }; pinState[pin] = st end
	ClearReveal(pin)
	if not Mod.db.revelar then return end
	local map = pin:GetMap()
	local mapID = map and map:GetMapID()
	if not mapID then return end
	local artID = C_Map.GetMapArtID(mapID)
	local overlays = artID and Overlays(artID)
	if not overlays then return end
	local container = map:GetCanvasContainer()
	-- antes do mapa abrir pela primeira vez o jogo ainda não tem os níveis de zoom
	local layerIndex = 1
	if container and container.GetCurrentLayerIndex then
		local ok, li = pcall(container.GetCurrentLayerIndex, container)
		if ok and li then layerIndex = li end
	end
	local layers = C_Map.GetMapArtLayers(mapID)
	local layer = layers and layers[layerIndex]
	if not layer then return end
	local explored = {}
	for _, info in ipairs(C_MapExplorationInfo.GetExploredMapTextures(mapID) or {}) do
		explored[info.offsetX .. ":" .. info.offsetY] = true
	end
	local info = C_Map.GetMapInfo(mapID)
	local tint = (info and info.mapType == 3) and (TINTS[Mod.db.corRevelar] or TINTS.AZUL) or TINTS.NORMAL
	-- se o jogo puser este pino acima da sombra de "onde passei", escurece a própria imagem
	local fog = Mod.Fog
	if fog and fog.On() and pin:GetFrameLevel() > fog.Level() then
		local k = 1 - (Mod.db.sombraMapa or 0.65)
		tint = { tint[1] * k, tint[2] * k, tint[3] * k, tint[4], tint[5] }
	end
	local drawLayer, sub = "ARTWORK", 0
	if pin.dataProvider and pin.dataProvider.GetDrawLayer then drawLayer, sub = pin.dataProvider:GetDrawLayer() end
	sub = math.max(-8, (sub or 0) - 1)
	local tw, th = layer.tileWidth, layer.tileHeight
	for _, o in ipairs(overlays) do
		if not explored[o.x .. ":" .. o.y] then
			local wide, tall = math.ceil(o.w / tw), math.ceil(o.h / th)
			for row = 1, tall do
				local ph = row < tall and th or ((o.h % th == 0) and th or o.h % th)
				local fh = row < tall and th or PotSize(ph)
				for col = 1, wide do
					local file = o.files[(row - 1) * wide + col]
					if file then
						local pw = col < wide and tw or ((o.w % tw == 0) and tw or o.w % tw)
						local fw = col < wide and tw or PotSize(pw)
						st.n = st.n + 1
						local t = st.tex[st.n]
						if not t then t = pin:CreateTexture(nil, "ARTWORK"); st.tex[st.n] = t end
						t:SetDrawLayer(drawLayer, sub)
						t:SetSize(pw, ph)
						t:SetTexCoord(0, pw / fw, 0, ph / fh)
						t:ClearAllPoints()
						t:SetPoint("TOPLEFT", pin, "TOPLEFT", o.x + tw * (col - 1), -(o.y + th * (row - 1)))
						t:SetTexture(file, nil, nil, "TRILINEAR")
						t:SetDesaturated(tint[5] == true)
						t:SetVertexColor(tint[1], tint[2], tint[3], tint[4])
						t:Show()
					end
				end
			end
		end
	end
end

local function HookReveal()
	if not Map.EnumeratePinsByTemplate then return end
	for pin in Map:EnumeratePinsByTemplate("MapExplorationPinTemplate") do
		if not pinState[pin] then
			pinState[pin] = { tex = {}, n = 0 }
			if type(pin.RefreshOverlays) == "function" then hooksecurefunc(pin, "RefreshOverlays", RefreshReveal) end
			if type(pin.RemoveAllData) == "function" then hooksecurefunc(pin, "RemoveAllData", ClearReveal) end
			RefreshReveal(pin)
		end
	end
end

function Mod:RefreshReveal()
	for pin in pairs(pinState) do RefreshReveal(pin) end
end

---------------------------------------------------------------------------
-- Ícones no mapa: mestres de voo, masmorras, portos, curandeiros,
-- pedras de encontro e serviços (leilão, banco, estalagem...)
---------------------------------------------------------------------------
local MEDIA = "Interface\\AddOns\\MagraoCommunityAddon\\media\\"
local Detail -- mapa único (definido mais abaixo)

local function IsAtlas(name)
	return name and C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(name) ~= nil
end

-- ícone = lista de candidatos (atlas ou arquivo), o primeiro que existir
local ICONS = {
	dungeon = { "Dungeon", "DungeonSkull", "questlog-questtypeicon-dungeon", "Interface\\Icons\\INV_Misc_Bone_Skull_02" },
	raid = { "Raid", "questlog-questtypeicon-raid", "Interface\\Icons\\INV_Misc_Bone_Skull_02" },
	zeppelin = { MEDIA .. "pier_zeppelin_orc" },
	zeppelin_undead = { MEDIA .. "pier_zeppelin_undead" },
	ship = { "ShipMissionIcon-Training-Map", MEDIA .. "vessel_ship" },
	tram = { MEDIA .. "vessel_ship" },
	spirithealer = { MEDIA .. "spirithealer" },
	meetingstone = { MEDIA .. "meetingstone" },
	leilao = { "Auctioneer", "Interface\\Minimap\\Tracking\\Auctioneer" },
	banco = { "Banker", "Interface\\Minimap\\Tracking\\Banker" },
	estalagem = { "Innkeeper", "Interface\\Minimap\\Tracking\\Innkeeper" },
	correio = { "Mailbox", "Interface\\Minimap\\Tracking\\Mailbox" },
	reparo = { "Repair", "Interface\\Minimap\\Tracking\\Repair" },
	vendedor = { "Food", "Interface\\Minimap\\Tracking\\Food", "Interface\\Icons\\INV_Misc_Bag_10" },
	treinadorClasse = { "Class", "Interface\\Minimap\\Tracking\\Class" },
	treinadorProf = { "Profession", "Interface\\Minimap\\Tracking\\Profession" },
	estabulo = { "StableMaster", "Interface\\Minimap\\Tracking\\StableMaster" },
	batalha = { "BattleMaster", "Interface\\Minimap\\Tracking\\BattleMaster" },
}
local resolved = {}
local function SetIcon(tex, kind, atlasOverride)
	if atlasOverride and IsAtlas(atlasOverride) then tex:SetAtlas(atlasOverride); return end
	local icon = resolved[kind]
	if icon == nil then
		for _, c in ipairs(ICONS[kind] or {}) do
			if c:find("\\", 1, true) or IsAtlas(c) then icon = c; break end
		end
		resolved[kind] = icon or false
	end
	if icon and not icon:find("\\", 1, true) then tex:SetAtlas(icon)
	else tex:SetTexture(icon or "Interface\\Icons\\INV_Misc_QuestionMark"); tex:SetTexCoord(0, 1, 0, 1) end
end

local SERVICE_NAMES = {
	leilao = "Leiloeiro", banco = "Banqueiro", estalagem = "Estalajadeiro", correio = "Caixa de correio",
	reparo = "Vendedor (reparo)", vendedor = "Vendedor", treinadorClasse = "Treinador de classe",
	treinadorProf = "Treinador de profissão", estabulo = "Mestre dos estábulos", batalha = "Mestre de batalha",
}

-- nome de teste ou abandonado que sobrou nos dados do jogo ("zzOLDPowderfuse Port").
-- Cuidado com nome de verdade: "Old Hillsbrad" não é lixo, "OLD" em maiúsculas é
function M.BadPlace(name)
	if type(name) ~= "string" then return false end
	return name:find("^[zZ][zZ]") ~= nil or name:find("^OLD") ~= nil or name:find("%f[%a]OLD%f[%A]") ~= nil or name:find("UNUSED", 1, true) ~= nil
		or name:find("[Uu]nused") ~= nil or name:find("%[PH%]") ~= nil or name:find("%f[%a]DND%f[%A]") ~= nil or name:find("%f[%a]NYI%f[%A]") ~= nil
		or name:find("^[Dd]eprecated") ~= nil or name:find("%f[%a]TEST%f[%A]") ~= nil
end

-- nome só com o que importa: sem artigo, acento e zona ("A Encruzilhada, Sertões" = "encruzilhada")
function M.PlaceCore(name)
	local s = M.Norm((name or ""):match("^([^,]+)") or "")
	for _, a in ipairs({ "the", "a", "o", "as", "os", "el", "la", "los", "las" }) do
		local cut = s:match("^" .. a .. " (.+)$")
		if cut then return cut end
	end
	return s
end

-- Masmorras e lugares novos do WoW Forever: o nome oficial vem do próprio jogo, quando ele
-- está no mesmo idioma do addon. Se o jogo não souber, vale a nossa tradução (PlaceNamesNew).
local CLIENT_LANG = { ptBR = "pt", ptPT = "pt", esES = "es", esMX = "es", enUS = "en", enGB = "en" }
local function SameLang() return CLIENT_LANG[GetLocale and GetLocale() or ""] == M.lang end

-- nome de um NPC no idioma do addon, dado pelo jogo (nil = não sabe ou está em outro idioma).
-- Na primeira vez o jogo pode ainda não ter o nome: por isso só o que veio fica guardado.
local npcNames = {}
function M.NpcName(id)
	if not id or not SameLang() then return nil end
	if npcNames[id] then return npcNames[id] end
	if not (C_TooltipInfo and C_TooltipInfo.GetHyperlink) then return nil end
	local ok, name = pcall(function()
		local d = C_TooltipInfo.GetHyperlink(("unit:Creature-0-0-0-0-%d-0000000000"):format(id))
		return d and d.lines and d.lines[1] and d.lines[1].leftText
	end)
	if ok and not M.IsSecret(name) and type(name) == "string" and name ~= "" and name ~= (UNKNOWN or "") and name ~= (RETRIEVING_DATA or "") then
		npcNames[id] = name
		return name
	end
end

-- nome em outro idioma (o que o jogo mostra) -> nome em inglês, para traduzir ao do addon
local toEnglish
local function English(name)
	if not toEnglish then
		toEnglish = {}
		for _, set in ipairs({ M.PlaceNames or {}, M.PlaceNamesNew or {} }) do
			for lang, names in pairs(set) do
				for en, v in pairs(names) do
					-- "Arathi" e "Arathi Highlands" viram o mesmo nome: vale o completo
					local old = toEnglish[v]
					if not old or #en > #old or (#en == #old and en < old) then toEnglish[v] = en end
				end
			end
		end
	end
	return toEnglish[name]
end
local newIDs
local function NewPlaceName(english)
	if not newIDs then
		newIDs = {}
		for _, kind in pairs(M.MapPOI or {}) do
			for _, list in pairs(type(kind) == "table" and kind or {}) do
				for _, e in ipairs(type(list) == "table" and list or {}) do
					if type(e) == "table" and e.name and (e.instance or e.nameMapID) then newIDs[e.name] = e end
				end
			end
		end
	end
	local e = newIDs[english]
	if e and SameLang() then
		local ok, name = pcall(function()
			if e.instance then return GetRealZoneText(e.instance) end
			return C_Map.GetMapInfo(e.nameMapID).name
		end)
		if ok and not M.IsSecret(name) and type(name) == "string" and name ~= "" and name ~= english then return name end
	end
	local extra = M.PlaceNamesNew and M.PlaceNamesNew[M.lang]
	return extra and extra[english]
end

function M.PlaceName(english)
	if not english then return nil end
	-- o jogo pode estar em outro idioma: volta o nome ao inglês antes de traduzir
	if not SameLang() then english = English(english) or english end
	local names = M.PlaceNames and M.PlaceNames[M.lang]
	if not names then return english end
	if names[english] then return names[english] end
	local new = NewPlaceName(english)
	if new then return new end
	if not english:find(", ", 1, true) then return english end
	local parts = {}
	for part in (english .. ", "):gmatch("(.-), ") do parts[#parts + 1] = names[part] or NewPlaceName(part) or part end
	return table.concat(parts, ", ")
end

local myFaction = UnitFactionGroup("player")
-- a facção pode não estar pronta quando o arquivo carrega: pergunta de novo
local function MyFaction()
	local f = UnitFactionGroup("player")
	if not M.IsSecret(f) and f then myFaction = f end
	return myFaction
end
local playerClassFile = select(2, UnitClass("player"))
local function FactionOK(f) return f == nil or f == "Neutral" or f == MyFaction() end

-- porto da outra facção: aparece apagado e avisa, porque o jogador chega lá e não
-- pode embarcar (o zepelim da Horda não leva Aliança, e o navio da Aliança não leva Horda)
local function EnemyWarning(f)
	if f == "Alliance" then return T("Só da Aliança: a Horda não pode embarcar.") end
	return T("Só da Horda: a Aliança não pode embarcar.")
end
Mod.EnemyWarning = EnemyWarning

-- junta as entradas que devem aparecer no mapa aberto
local function CollectPOIs(mapID)
	local out = {}
	local info = C_Map.GetMapInfo(mapID)
	if not info then return out end
	local db = Mod.db
	local data = M.MapPOI or {}
	local function addFrom(sourceID, list, project, build)
		for _, e in ipairs(list or {}) do
			local x, y = e.x, e.y
			if x and project then x, y = M.MapProject(sourceID, x, y, mapID) end
			if x and (wide or x >= 0 and x <= 1 and y >= 0 and y <= 1) then
				local p = build(e)
				if p then
					p.x, p.y = x, y
					p.srcID, p.sx, p.sy = sourceID, e.x, e.y -- ponto real, antes de projetar
					out[#out + 1] = p
				end
			end
		end
	end
	-- mapas que contribuem: o próprio e, em continentes, as zonas filhas
	local sources = { [mapID] = false }
	-- mapa preso na zona (combate): as vizinhas também aparecem ao arrastar
	local wide = M.WideMaps(mapID)
	for id in pairs(wide or {}) do sources[id] = true end
	if info.mapType == 2 and C_Map.GetMapChildrenInfo then
		for _, child in ipairs(C_Map.GetMapChildrenInfo(mapID, 3) or {}) do sources[child.mapID] = true end
	end
	for src, project in pairs(sources) do
		if db.masmorras then
			addFrom(src, data.dungeons and data.dungeons[src], project, function(e)
				local lv = e.minLevel and (e.minLevel .. "-" .. (e.maxLevel or e.minLevel)) or nil
				return { kind = e.entrance == "raid" and "raid" or "dungeon", size = project and 18 or 24,
					title = M.PlaceName(e.name), sub = lv and (T("Masmorra") .. " · " .. LevelColor(lv) .. lv .. "|r") or T("Masmorra") }
			end)
		end
		if db.portos then
			addFrom(src, data.piers and data.piers[src], project, function(e)
				local enemy = not FactionOK(e.faction) and e.faction or nil
				if enemy and not db.portosOutraFaccao then return nil end
				local dest = {}
				for _, r in ipairs(e.routes or {}) do dest[#dest + 1] = M.PlaceName(r.dest) end
				local kind = e.transport or "ship"
				if e.iconStyle and ICONS[kind .. "_" .. e.iconStyle] then kind = kind .. "_" .. e.iconStyle end
				local first = e.routes and e.routes[1]
				return { kind = kind, pierMap = src, pierDest = not enemy and first and first.mapID or nil, size = project and 18 or 24, title = M.PlaceName(e.name),
					enemy = enemy, warn = enemy and EnemyWarning(enemy) or nil,
					sub = #dest > 0 and ((kind:find("zeppelin") and T("Zepelim para") or T("Navio para")) .. " " .. table.concat(dest, ", ")) or nil }
			end)
		end
		local detailed = project and Detail and Detail.on and Detail.mapID == mapID
		if not project or detailed or wide then
			if db.curandeiros then
				addFrom(src, data.spirit and data.spirit[src], project, function()
					return { kind = "spirithealer", size = 18, title = T("Curandeiro Espiritual") }
				end)
			end
			if db.pedras then
				addFrom(src, data.stones and data.stones[src], project, function(e)
					return { kind = "meetingstone", size = 20, title = T("Pedra de Encontro"), sub = M.PlaceName(e.name) }
				end)
			end
			if db.servicos then
				local letter = myFaction == "Horde" and "H" or "A"
				local fromDB = {}
				local names = M.TownNPCNames and M.TownNPCNames[M.lang]
				for _, sv in ipairs(M.TownData and M.TownData[src] or {}) do
					local ok = db.servicosTipo[sv.k] and (not sv.f or sv.f:find(letter, 1, true))
					if ok and sv.k == "treinadorClasse" and sv.c ~= playerClassFile then ok = false end
					if ok and sv.k == "correio" then
						-- a base repete caixas de correio quase no mesmo ponto
						for _, d in ipairs(fromDB) do
							if d.k == "correio" and math.abs(d.x - sv.x) < 0.012 and math.abs(d.y - sv.y) < 0.012 then ok = false; break end
						end
					end
					if ok then
						local loc = names and sv.id and names[sv.id]
						local base = sv.id and M.TownNPC and M.TownNPC[sv.id]
						-- sem nome no idioma do addon: pergunta ao jogo ou mostra só o serviço
						if M.lang ~= "en" then base = nil end
						local npc = (loc and loc[1]) or (base and base[1]) or M.NpcName(sv.id)
						local title = (loc and loc[2]) or (base and base[2])
						local px, py = sv.x, sv.y
						if project then px, py = M.MapProject(src, sv.x, sv.y, mapID) end
						if px then out[#out + 1] = { kind = sv.k, size = project and 14 or 18, x = px, y = py,
							srcID = src, sx = sv.x, sy = sv.y,
							title = npc or T(SERVICE_NAMES[sv.k] or ""),
							sub = (title and title ~= "" and (title .. " · ") or "") .. T(SERVICE_NAMES[sv.k] or "") } end
						fromDB[#fromDB + 1] = sv
					end
				end
				-- serviços aprendidos jogando (só os que a base não tem)
				for _, sv in pairs((not project) and db.learned[src] or {}) do
					local dup = false
					for _, d in ipairs(fromDB) do
						if d.k == sv.t and math.abs(d.x - sv.x) < 0.015 and math.abs(d.y - sv.y) < 0.015 then dup = true; break end
					end
					if not dup and db.servicosTipo[sv.t] then
						out[#out + 1] = { kind = sv.t, size = 18, x = sv.x, y = sv.y, srcID = src, sx = sv.x, sy = sv.y,
							title = sv.n or T(SERVICE_NAMES[sv.t] or ""), sub = T(SERVICE_NAMES[sv.t] or "") }
					end
				end
			end
		end
	end
	-- mestres de voo (API do jogo). No continente, se o jogo não der nada,
	-- junta os das zonas filhas e projeta.
	if db.voo and C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap and info.mapType >= 2 then
		local my = myFaction == "Horde" and 1 or 2
		local seen = {}
		local function addNodes(fromID, project)
			local ok, nodes = pcall(C_TaxiMap.GetTaxiNodesForMap, fromID)
			local n = 0
			for _, node in ipairs(ok and nodes or {}) do
				local fac = node.faction
				if (fac == nil or fac == 0 or fac == my) and node.position and not seen[node.name or ""] and not M.BadPlace(node.name) then
					local sx, sy = node.position:GetXY()
					local x, y = sx, sy
					-- da zona vizinha só entra o que é dela mesma
					if project and wide and not (x and x >= 0 and x <= 1 and y >= 0 and y <= 1) then x = nil end
					if x and project then x, y = M.MapProject(fromID, x, y, mapID) end
					if x and wide and project then
						seen[node.name or ""] = true
						out[#out + 1] = { kind = "voo", atlas = node.atlasName, size = 18,
							x = x, y = y, srcID = fromID, sx = sx, sy = sy, title = node.name, sub = T("Mestre de voo") }
					elseif x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
						seen[node.name or ""] = true
						n = n + 1
						out[#out + 1] = { kind = "voo", atlas = node.atlasName, size = info.mapType == 2 and 16 or 18,
							x = x, y = y, srcID = fromID, sx = sx, sy = sy, title = node.name, sub = T("Mestre de voo") }
					end
				end
			end
			return n
		end
		local got = addNodes(mapID, false)
		for id in pairs(wide or {}) do addNodes(id, true) end
		if info.mapType == 2 and got == 0 and C_Map.GetMapChildrenInfo then
			for _, child in ipairs(C_Map.GetMapChildrenInfo(mapID, 3) or {}) do addNodes(child.mapID, true) end
		end
	end
	return out
end

local poiPins = {}
local function AcquirePOI(i)
	local p = poiPins[i]
	if p then return p end
	p = CreateFrame("Button", nil, Child())
	p.icon = p:CreateTexture(nil, "OVERLAY")
	p.icon:SetAllPoints()
	p:EnableMouse(true)
	p:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	-- só a dica fica no ícone: o clique passa para o mapa (assim dá para arrastar
	-- começando em cima dele) e o mapa decide marcar/desmarcar (M.MapPOIClick)
	if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	p:SetScript("OnClick", function(self, button)
		if button == "RightButton" then
			if M.NavClear then M.NavClear("manual") end
		else
			Mod.TogglePOI(self)
		end
	end)
	p:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		local title, sub = self.data.title, self.data.sub
		if self.data.pierMap and sub then title, sub = sub, title end
		GameTooltip:AddLine(title or "")
		if sub and sub ~= title then GameTooltip:AddLine(sub, 0.85, 0.85, 0.85, true) end
		if self.data.warn then GameTooltip:AddLine(self.data.warn, 1, 0.3, 0.3, true) end
		self.hover = true
		if self.data.pierDest and M.TransportPierLines then
			M.TransportPierLines(GameTooltip, self.data.pierMap, self.data.pierDest)
			self.nextTip = GetTime() + 0.5
		end
		if Mod.db.cliqueIcones and M.NavSet then
			GameTooltip:AddLine(T("Clique: marcar destino · Botão direito: apagar"), 0.75, 0.9, 1)
		end
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function(self) self.hover, self.nextTip = nil, nil; GameTooltip:Hide() end)
	poiPins[i] = p
	return p
end

-- um clique no ícone: marca ali (ou desmarca, se a marcação já é ele)
function Mod.TogglePOI(p)
	local d = p and p.data
	if not (d and Mod.db.cliqueIcones and M.NavToggle) then return false end
	local wp
	if d.srcID and d.sx then wp = { mapID = d.srcID, x = d.sx, y = d.sy, label = d.title or T("Ponto no mapa") } end
	if wp and d.pierMap and d.sub then
		wp.label = d.sub .. " (" .. d.title .. ")"
		wp.pierDest = d.pierDest
	end
	local r = M.NavToggle(wp)
	if r == "mark" and wp then M.Print("destino marcado: %s", wp.label) end
	if r == "mark" and d.warn then M.Print("|cffff4d4d%s|r", d.warn) end
	return true
end

-- ícone do addon (serviço, masmorra, voo, porto ou o pino da busca) sob o cursor
local function POIUnderMouse()
	for _, p in ipairs(poiPins) do
		if p:IsShown() and p.data and p:IsMouseOver() then return p, "poi" end
	end
	for _, p in pairs(pins) do
		if p:IsShown() and p.data and p:IsMouseOver() then return p, "pin" end
	end
end
Mod.POIUnderMouse = POIUnderMouse

function M.MapPOIClick()
	local p, kind = POIUnderMouse()
	if not p then return false end
	if kind == "poi" then return Mod.TogglePOI(p) end
	if Mod.db.cliqueIcones and M.NavToggle then M.NavToggle() end
	return true
end

function M.MapPOIRightClick()
	local p, kind = POIUnderMouse()
	if not p then return false end
	if kind == "pin" then p.data = nil; p:Hide(); p.area:Hide()
	elseif M.NavClear then M.NavClear("manual") end
	return true
end

local function RefreshPOIs()
	for _, p in ipairs(poiPins) do p:Hide() end
	if not Map or not Map:IsShown() then return end
	local mapID = Map:GetMapID()
	if not mapID then return end
	local c = Child()
	local towers = {}
	for i, d in ipairs(CollectPOIs(mapID)) do
		local p = AcquirePOI(i)
		p:SetParent(c)
		p:SetFrameLevel(c:GetFrameLevel() + 700)
		p.data = d
		p.hover, p.nextTip = nil, nil
		-- Duas plataformas na mesma torre ficam quase no mesmo pixel no
		-- continente. Separe só o desenho, mantendo o ponto real para a seta.
		if d.pierMap and d.kind:find("zeppelin", 1, true) then
			local other = towers[d.pierMap]
			if other then
				other.neighbor, d.neighbor = d, other
				other.direction = other.x <= d.x and -1 or 1
				d.direction = -other.direction
			end
			towers[d.pierMap] = d
		end
		p:SetSize(d.size or 20, d.size or 20)
		if d.kind == "voo" then
			if not (d.atlas and IsAtlas(d.atlas)) then p.icon:SetTexture("Interface\\TaxiFrame\\UI-Taxi-Icon-Green") else p.icon:SetAtlas(d.atlas) end
		else
			SetIcon(p.icon, d.kind)
		end
		-- outra facção: cinza e avermelhado
		p.icon:SetDesaturated(d.enemy and true or false)
		if d.enemy then p.icon:SetVertexColor(1, 0.45, 0.45) else p.icon:SetVertexColor(1, 1, 1) end
		p:Show()
	end
end
Mod.RefreshPOIs = RefreshPOIs

local poiFade = 0 -- hora em que o mapa abriu ou trocou
local function PositionPOIs(elapsed)
	local c = Child()
	if not c then return end
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	local iconScale = Mod.db.tamanhoIcones or 1
	local anim = M.MapAnim()
	local fade = anim and math.min(1, (GetTime() - poiFade) / 0.2) or 1
	for _, p in ipairs(poiPins) do
		if p:IsShown() then
			p.grow = M.MapEase(p.grow or 1, anim and p.hover and 1.2 or 1, elapsed, 18)
			local z = iconScale * p.grow
			p:SetAlpha(fade)
			p:SetScale(z / s)
			p:ClearAllPoints()
			local d, dx = p.data, 0
			if d.neighbor then
				local gap = (d.size * 1.2 + 2) * iconScale
				if math.abs(d.y - d.neighbor.y) * h * s < gap then
					dx = d.direction * math.max(0, gap - math.abs(d.x - d.neighbor.x) * w * s) / 2
				end
			end
			p:SetPoint("CENTER", c, "TOPLEFT", (d.x * w * s + dx) / z, -d.y * h * s / z)
			if p.nextTip then M.RefreshTransportTip(p) end
		end
	end
end

---------------------------------------------------------------------------
-- Nomes das zonas no continente (com a faixa de nível)
---------------------------------------------------------------------------
local labelHolder
local zoneLabels = {}
local function RefreshLabels()
	Mod.labelGen = (Mod.labelGen or 0) + 1
	for _, l in ipairs(zoneLabels) do l:Hide() end
	if Map and Map:IsShown() and not labelHolder then
		labelHolder = CreateFrame("Frame", nil, Child())
		labelHolder:SetSize(1, 1)
		labelHolder:SetPoint("TOPLEFT", Child(), "TOPLEFT")
		labelHolder:SetFrameLevel(Child():GetFrameLevel() + 650)
	end
	if Mod.RefreshTowns then Mod.RefreshTowns() end
	if not (Map and Map:IsShown() and Mod.db.nomesZonas) then return end
	local mapID = Map:GetMapID()
	local info = mapID and C_Map.GetMapInfo(mapID)
	local wide = M.WideMaps(mapID)
	if not info or (info.mapType ~= 2 and not wide) or not C_Map.GetMapChildrenInfo then return end
	local c = Child()
	if not labelHolder then
		labelHolder = CreateFrame("Frame", nil, c)
		labelHolder:SetSize(1, 1)
	end
	labelHolder:SetParent(c)
	labelHolder:SetFrameLevel(c:GetFrameLevel() + 650)
	labelHolder:ClearAllPoints()
	labelHolder:SetPoint("TOPLEFT", c, "TOPLEFT")
	local i = 0
	-- preso na zona: os nomes das vizinhas, calculados no continente
	local base = wide and M.ContinentOf(mapID) or mapID
	local rl, rr, rt, rb = 0, 1, 0, 1
	if wide then
		local okR
		okR, rl, rr, rt, rb = pcall(C_Map.GetMapRectOnMap, mapID, base)
		if not okR then return end
	end
	for _, z in ipairs(C_Map.GetMapChildrenInfo(base, 3) or {}) do
		local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, z.mapID, base)
		if ok and l and r > l and b > t and not M.BadPlace(z.name) and (not wide or wide[z.mapID]) then
			-- ponto de referência: centro do retângulo; se cair fora da zona,
			-- procura um ponto da zona perto do centro
			local x, y = (l + r) / 2, (t + b) / 2
			local at = C_Map.GetMapInfoAtPosition and C_Map.GetMapInfoAtPosition(base, x, y)
			if at and at.mapID ~= z.mapID then
				local best
				for gy = 1, 5 do for gx = 1, 5 do
					local px, py = l + (r - l) * gx / 6, t + (b - t) * gy / 6
					local hit = C_Map.GetMapInfoAtPosition(base, px, py)
					if hit and hit.mapID == z.mapID then
						local d = (px - x) ^ 2 + (py - y) ^ 2
						if not best or d < best[3] then best = { px, py, d } end
					end
				end end
				if best then x, y = best[1], best[2] end
			end
			i = i + 1
			local lab = zoneLabels[i]
			if not lab then
				lab = labelHolder:CreateFontString(nil, "OVERLAY", "GameFontNormal")
				lab:SetJustifyH("CENTER")
				lab:SetShadowOffset(1, -1)
				lab:SetShadowColor(0, 0, 0, 1)
				zoneLabels[i] = lab
			end
			local lv = Mod.db.niveis and LevelText(z.mapID)
			lab:SetText("|cffffe8a0" .. (M.PlaceName(z.name) or "") .. "|r" .. (lv and ("\n" .. LevelColor(lv) .. lv .. "|r") or ""))
			lab.x, lab.y = (x - rl) / (rr - rl), (y - rt) / (rb - rt)
			lab:Show()
		end
	end
end
Mod.RefreshLabels = RefreshLabels

-- vilas e cidades: nome pequeno, sem ícone
local townLabels, townsUsed = {}, 0
local function AddTown(name, mapID, x, y, shown, out, static)
	if not name or name == "" or not x or not y or M.BadPlace(name) then return end
	if mapID ~= shown then
		local wide = M.WideMaps(shown)
		if wide and (x < 0 or x > 1 or y < 0 or y > 1) then return end -- é de outra zona
		x, y = M.MapProject(mapID, x, y, shown)
		if x and wide then
			out[#out + 1] = { M.PlaceName(name) or name, x, y, name, static }
			return
		end
	end
	if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
		local shown = M.PlaceName(name) or name
		out[#out + 1] = { shown, x, y, name, static }
	end
end

local function TownsOf(mapID, out, shown)
	-- pontos de área do jogo (quando o cliente os fornece)
	if C_AreaPoiInfo and C_AreaPoiInfo.GetAreaPOIForMap and C_AreaPoiInfo.GetAreaPOIInfo then
		local ok, ids = pcall(C_AreaPoiInfo.GetAreaPOIForMap, mapID)
		for _, id in ipairs(ok and ids or {}) do
			local info = C_AreaPoiInfo.GetAreaPOIInfo(mapID, id)
			if info and info.name and info.name ~= "" and info.position then
				local x, y = info.position:GetXY()
				AddTown(info.name, mapID, x, y, shown, out)
			end
		end
	end
	-- no Forever as cidades/vilas vêm como pontos de voo: C_AreaPoiInfo não as lista
	if C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap then
		local ok, nodes = pcall(C_TaxiMap.GetTaxiNodesForMap, mapID)
		for _, node in ipairs(ok and nodes or {}) do
			if node.name and node.name ~= "" and node.position then
				local x, y = node.position:GetXY()
				AddTown(node.name, mapID, x, y, shown, out)
			end
		end
	end
	-- assentamentos que não são ponto de voo (as coordenadas das guias)
	for _, t in ipairs(M.StaticTowns and M.StaticTowns[mapID] or {}) do
		AddTown(t[1], mapID, t[2], t[3], shown, out, true)
	end
end

local function RefreshTowns()
	for i = 1, #townLabels do townLabels[i]:Hide() end
	townsUsed = 0
	if not (Map and Map:IsShown() and Mod.db.nomesVilas and labelHolder) then return end
	local mapID = Map:GetMapID()
	local info = mapID and C_Map.GetMapInfo(mapID)
	if not info or (info.mapType or 0) < 2 then return end
	local list = {}
	TownsOf(mapID, list, mapID)
	for id in pairs(M.WideMaps(mapID) or {}) do TownsOf(id, list, mapID) end
	if info.mapType == 2 and C_Map.GetMapChildrenInfo then
		for _, z in ipairs(C_Map.GetMapChildrenInfo(mapID, 3) or {}) do TownsOf(z.mapID, list, mapID) end
	end
	Mod.labelGen = (Mod.labelGen or 0) + 1
	-- o nome que o jogo dá vem primeiro; o nosso só entra onde ele não tem nenhum
	local ordered = {}
	for _, t in ipairs(list) do if not t[5] then ordered[#ordered + 1] = t end end
	for _, t in ipairs(list) do if t[5] then ordered[#ordered + 1] = t end end
	-- perto o bastante para ser o mesmo lugar (umas 300 jardas)
	local near = info.mapType == 2 and 0.009 or 0.03
	local seen, kept = {}, {}
	local function Same(t, core)
		if seen[core] or seen[M.PlaceCore(t[4])] then return true end
		for _, k in ipairs(kept) do
			if math.abs(k[2] - t[2]) < near and math.abs(k[3] - t[3]) < near then
				-- colado num nome do jogo: o nosso é o mesmo lugar escrito de outro jeito
				if t[5] and not k[5] then return true end
				local a, b = M.PlaceCore(k[1]), core
				if a ~= "" and b ~= "" and (a:find(b, 1, true) or b:find(a, 1, true)) then return true end
			end
		end
	end
	for _, t in ipairs(ordered) do
		-- "The Crossroads", "A Encruzilhada" e "Encruzilhada, Sertões" são o mesmo lugar
		local short = t[1]:match("^([^,]+)") or t[1]
		local core = M.PlaceCore(short)
		if not Same(t, core) then
			seen[core], seen[M.PlaceCore(t[4])] = true, true
			kept[#kept + 1] = t
			townsUsed = townsUsed + 1
			local lab = townLabels[townsUsed]
			if not lab then
				lab = labelHolder:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
				local font = lab:GetFont()
				if font then lab:SetFont(font, 10, "OUTLINE") end
				lab:SetTextColor(0.96, 0.93, 0.82)
				townLabels[townsUsed] = lab
			end
			lab:SetText(short)
			lab.x, lab.y = t[2], t[3]
			lab:Show()
		end
	end
end

Mod.RefreshTowns = function() RefreshTowns() end

-- nome que some ou aparece: aos poucos (o primeiro valor é direto)
local fading = {}
local function LabelAlpha(lab, a)
	lab.goal = a
	if lab.cur == nil or not M.MapAnim() then lab.cur = a; lab:SetAlpha(a); fading[lab] = nil
	elseif lab.cur ~= a then fading[lab] = true end
end
local function FadeLabels(elapsed)
	for lab in pairs(fading) do
		lab.cur = M.MapEase(lab.cur, lab.goal, elapsed, 16)
		lab:SetAlpha(lab.cur)
		if lab.cur == lab.goal then fading[lab] = nil end
	end
end
Mod.FadeLabels = FadeLabels

local function PositionLabels()
	if not labelHolder then return end
	local c = Child()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	labelHolder:SetScale(1 / s)
	-- nomes de zona aparecem de longe; vilas/cidades ficam sempre visíveis
	local sc = Map.ScrollContainer
	local minS = sc.GetScaleForMinZoom and sc:GetScaleForMinZoom() or 1
	local ratio = s / minS
	local info = C_Map.GetMapInfo(Map:GetMapID())
	local onCont = info and info.mapType == 2
	local function cl(v, a, b) return math.max(a, math.min(b, v)) end
	-- de perto o nome da zona fica apagado e só onde sobra lugar: a vez é das vilas
	local zoneA = onCont and cl((7 - ratio) / 3, 0.25, 1) or 1
	-- só refaz quando algo mudou (zoom, tamanho ou os próprios nomes)
	local icon = Mod.db.tamanhoIcones or 1
	local L = labelHolder
	if L.s == s and L.w == w and L.h == h and L.minS == minS and L.icon == icon and L.gen == Mod.labelGen then return end
	L.s, L.w, L.h, L.minS, L.icon, L.gen = s, w, h, minS, icon, Mod.labelGen
	local placer = M.NewPlacer()
	-- um nome não fica em cima do outro: tenta um pouco acima ou abaixo; se não
	-- couber, espera você aproximar o mapa
	local function Put(lab, x, y, alpha, steps)
		local lw, lh = (lab:GetStringWidth() or 0) + 4, lab:GetStringHeight() or 12
		for _, k in ipairs(steps) do
			local cy = y + k * lh
			if placer.Add(x, cy, lw, lh) then
				lab:ClearAllPoints()
				lab:SetPoint("CENTER", labelHolder, "TOPLEFT", x, cy)
				LabelAlpha(lab, alpha)
				return
			end
		end
		-- sumindo: acompanha o lugar dele até apagar
		lab:ClearAllPoints()
		lab:SetPoint("CENTER", labelHolder, "TOPLEFT", x, y)
		LabelAlpha(lab, 0)
	end
	local function Zones()
		if not Mod.db.nomesZonas then return end
		for _, lab in ipairs(zoneLabels) do
			if lab:IsShown() then Put(lab, lab.x * w * s, -lab.y * h * s, zoneA, { 0, 0.5, -0.5, 1, -1 }) end
		end
	end
	if zoneA > 0.5 then Zones() end
	for i = 1, townsUsed do
		local lab = townLabels[i]
		-- embaixo do ícone (mestre de voo, loja), para não cobrir
		Put(lab, lab.x * w * s, -lab.y * h * s - (9 * icon + 5), 0.95, { 0, -1 })
	end
	if zoneA <= 0.5 then Zones() end
end
Mod.PositionLabels = PositionLabels
Mod.zoneLabels, Mod.townLabels = zoneLabels, townLabels

---------------------------------------------------------------------------
-- Mapa de voo: nome de cada voo sempre visível e nomes/níveis das zonas
-- (igual ao nosso mapa). Funciona no mapa de voo novo (FlightMapFrame, um
-- mapa com zoom) e no antigo (TaxiFrame, botões sobre a imagem do continente).
---------------------------------------------------------------------------
local Flight = { nodeLabels = {}, zoneLabels = {} }
Mod.Flight = Flight

local function FlightName(name)
	if type(name) ~= "string" or name == "" or M.BadPlace(name) then return nil end
	local shown = M.PlaceName(name) or name
	return shown:match("^([^,]+)") or shown
end

-- cor pelo estado: verde = você está aqui, branco = dá para voar, cinza = não dá
local FLIGHT_COLOR = { current = "|cff40ff40", reachable = "|cffffffff", none = "|cff8a8a8a" }

local function NodeLabel(i, parent)
	local lab = Flight.nodeLabels[i]
	if not lab then
		lab = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		local font = lab:GetFont()
		if font then lab:SetFont(font, 9, "OUTLINE") end
		lab:SetJustifyH("CENTER")
		Flight.nodeLabels[i] = lab
	end
	if lab:GetParent() ~= parent then lab:SetParent(parent) end
	return lab
end

local function ZoneLabel(i, parent)
	local lab = Flight.zoneLabels[i]
	if not lab then
		lab = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		lab:SetJustifyH("CENTER")
		lab:SetShadowOffset(1, -1)
		lab:SetShadowColor(0, 0, 0, 1)
		Flight.zoneLabels[i] = lab
	end
	if lab:GetParent() ~= parent then lab:SetParent(parent) end
	return lab
end

local function HideFlightLabels()
	for _, l in ipairs(Flight.nodeLabels) do l:Hide() end
	for _, l in ipairs(Flight.zoneLabels) do l:Hide() end
end

-- zonas do continente (centro de cada uma, como no nosso mapa)
local function ZonePoints(contID)
	local out = {}
	if not (contID and C_Map.GetMapChildrenInfo) then return out end
	for _, z in ipairs(C_Map.GetMapChildrenInfo(contID, 3) or {}) do
		local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, z.mapID, contID)
		if ok and l and r > l and b > t and (r - l) < 0.9 then
			local lv = Mod.db.niveis and LevelText(z.mapID)
			out[#out + 1] = { x = (l + r) / 2, y = (t + b) / 2,
				text = "|cffffe8a0" .. (M.PlaceName(z.name) or z.name or "") .. "|r" .. (lv and ("\n" .. LevelColor(lv) .. lv .. "|r") or "") }
		end
	end
	return out
end

-- mapa de voo novo: é um mapa com zoom, os pontos já estão no mapa do continente
function Flight.UpdateCanvas(f)
	local sc = f.ScrollContainer
	local c = sc and sc.Child
	if not c then return end
	if not Flight.canvasHolder then
		-- dentro da área do mapa (que corta o que sai da borda), sem escala
		Flight.canvasHolder = CreateFrame("Frame", nil, sc)
		Flight.canvasHolder:SetAllPoints(sc)
		Flight.zoneHolder = CreateFrame("Frame", nil, c)
		Flight.zoneHolder:SetSize(1, 1)
	end
	local holder, zh = Flight.canvasHolder, Flight.zoneHolder
	holder:SetFrameLevel(sc:GetFrameLevel() + 900)
	zh:SetFrameLevel(c:GetFrameLevel() + 600)
	zh:ClearAllPoints()
	zh:SetPoint("TOPLEFT", c, "TOPLEFT")
	HideFlightLabels()
	local n = 0
	local placer = M.NewPlacer()
	if Mod.db.voosNomes and f.EnumeratePinsByTemplate then
		for _, template in ipairs({ "FlightMap_FlightPointPinTemplate", "FlightPointPinTemplate" }) do
			local ok, iter = pcall(f.EnumeratePinsByTemplate, f, template)
			if ok and iter then
				for pin in iter do
					local d = pin.taxiNodeData
					local name = d and FlightName(d.name)
					if name and pin:IsShown() then
						n = n + 1
						local st = Enum and Enum.FlightPathState
						local col = FLIGHT_COLOR.reachable
						if st and d.state == st.Current then col = FLIGHT_COLOR.current
						elseif st and d.state == st.Unreachable then col = FLIGHT_COLOR.none end
						local lab = NodeLabel(n, holder)
						lab:SetText(col .. name .. "|r")
						M.PlaceLabel(placer, lab, pin)
					end
				end
			end
		end
	end
	if Mod.db.voosZonas then
		local mapID = f.GetMapID and f:GetMapID()
		local info = mapID and C_Map.GetMapInfo(mapID)
		if info and info.mapType == 2 then
			local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
			if not s or s <= 0 then s = 1 end
			zh:SetScale(1 / s)
			for i, z in ipairs(ZonePoints(mapID)) do
				local lab = ZoneLabel(i, zh)
				lab:SetText(z.text)
				lab:ClearAllPoints()
				lab:SetPoint("CENTER", zh, "TOPLEFT", z.x * w * s, -z.y * h * s)
				lab:SetAlpha(0.8)
				lab:Show()
				-- o nome dos voos vem primeiro: zona que bate em um deles não aparece
				if not placer.AddText(lab) then lab:Hide() end
			end
		end
	end
	return n
end

-- mapa de voo antigo: um botão por voo (TaxiButtonN) sobre a imagem do continente
function Flight.UpdateTaxi(f)
	if not Flight.taxiHolder then
		Flight.taxiHolder = CreateFrame("Frame", nil, f)
		Flight.taxiHolder:SetAllPoints(f)
	end
	local holder = Flight.taxiHolder
	holder:SetFrameLevel(f:GetFrameLevel() + 20)
	HideFlightLabels()
	local num = NumTaxiNodes and NumTaxiNodes() or 0
	local n = 0
	local placer = M.NewPlacer()
	-- posição dos voos no mapa de voo x no mapa do continente: se baterem, os
	-- nomes das zonas podem ir na mesma imagem
	local mapID = GetTaxiMapID and GetTaxiMapID()
	local byName = {}
	if mapID and C_TaxiMap and C_TaxiMap.GetTaxiNodesForMap then
		local ok, nodes = pcall(C_TaxiMap.GetTaxiNodesForMap, mapID)
		for _, node in ipairs(ok and nodes or {}) do
			if node.name and node.position and not M.BadPlace(node.name) then byName[node.name] = { node.position:GetXY() } end
		end
	end
	local match, tried = 0, 0
	for i = 1, num do
		local b = _G["TaxiButton" .. i]
		local name = TaxiNodeName and TaxiNodeName(i)
		if b and b:IsShown() and name then
			local kind = TaxiNodeGetType and TaxiNodeGetType(i)
			if Mod.db.voosNomes then
				n = n + 1
				local col = (kind == "CURRENT" and FLIGHT_COLOR.current) or (kind == "REACHABLE" and FLIGHT_COLOR.reachable) or FLIGHT_COLOR.none
				local lab = NodeLabel(n, holder)
				lab:SetText(col .. (FlightName(name) or (M.BadPlace(name) and "" or name)) .. "|r")
				M.PlaceLabel(placer, lab, b)
			end
			local p = byName[name]
			if p and TaxiNodePosition then
				local tx, ty = TaxiNodePosition(i)
				if tx and ty then
					tried = tried + 1
					if math.abs(tx - p[1]) < 0.02 and math.abs(ty - p[2]) < 0.02 then match = match + 1 end
				end
			end
		end
	end
	-- nomes e níveis das zonas, só se as posições conferem (senão ficariam no lugar errado)
	local art = _G.TaxiMap or _G.TaxiRouteMap
	Flight.taxiAligned = tried >= 2 and match >= tried * 0.8
	if Mod.db.voosZonas and Flight.taxiAligned and art and art.GetWidth then
		local w, h = art:GetWidth(), art:GetHeight()
		for i, z in ipairs(ZonePoints(mapID)) do
			local lab = ZoneLabel(i, holder)
			lab:SetText(z.text)
			lab:ClearAllPoints()
			lab:SetPoint("CENTER", art, "TOPLEFT", z.x * w, -z.y * h)
			lab:SetAlpha(0.8)
			lab:Show()
			if not placer.AddText(lab) then lab:Hide() end
		end
	end
	return n
end

function Flight.Update()
	local f = _G.FlightMapFrame
	if f and f:IsShown() then return Flight.UpdateCanvas(f) end
	f = _G.TaxiFrame
	if f and f:IsShown() then return Flight.UpdateTaxi(f) end
	HideFlightLabels()
end

-- enquanto o mapa de voo está aberto, acompanha zoom e arraste
function Flight.Setup()
	if Flight.ready then return end
	Flight.ready = true
	local acc = 0
	local ticker = CreateFrame("Frame")
	ticker:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.1 then return end
		acc = 0
		local open = (_G.FlightMapFrame and _G.FlightMapFrame:IsShown()) or (_G.TaxiFrame and _G.TaxiFrame:IsShown())
		if open or Flight.wasOpen then
			Flight.wasOpen = open
			pcall(Flight.Update)
		end
	end)
end

---------------------------------------------------------------------------
-- "Onde estou": bonequinho que leva o mapa até você e acompanha
---------------------------------------------------------------------------
local Follow = { on = false }
Mod.Follow = Follow

local function PlayerXY(mapID)
	local pos = mapID and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(mapID, "player")
	local x, y
	x, y = M.SafeXY(pos)
	if x and (x ~= 0 or y ~= 0) then return x, y end
end

function Follow.SetOn(on)
	Follow.on = on and true or false
	if Follow.button then
		if Follow.on then Follow.button.glow:Show() else Follow.button.glow:Hide() end
	end
end

-- centraliza no jogador; troca para o mapa onde ele está se precisar
function Follow.Center(force)
	if not (Map and Map:IsShown()) then return end
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not here then return end
	local c = Map.ScrollContainer
	local shown = Map:GetMapID()
	local x, y = PlayerXY(shown)
	-- em combate não troca de mapa: só centraliza no que está aberto
	if force and shown ~= here and not InCombatLockdown() then
		Follow.switching = true
		Map:SetMapID(here)
		Follow.switching = false
		shown = Map:GetMapID()
		x, y = PlayerXY(shown)
		-- chegou agora: aproxima um pouco para ver a região em volta
		local minS = c.GetScaleForMinZoom and c:GetScaleForMinZoom() or 1
		local mi = C_Map.GetMapInfo(shown)
		if x then Zoom.Apply(c, minS * ((mi and mi.mapType == 2) and 14 or 3), x, y) end
		return
	end
	if not x then
		if not force then return end
		return
	end
	local s = GetScale(c)
	if force then
		local minS = c.GetScaleForMinZoom and c:GetScaleForMinZoom() or 1
		local mi = C_Map.GetMapInfo(shown)
		local want = (mi and mi.mapType == 2) and 14 or 3
		if s < minS * (want * 0.66) then s = minS * want end
	end
	local cx, cy = GetScroll(c)
	if force or math.abs(cx - x) > 1e-4 or math.abs(cy - y) > 1e-4 then Zoom.Apply(c, s, x, y) end
end

function Follow.Tick()
	if not Follow.on or QuestDetailsOpen() then return end
	if not (Map and Map:IsShown()) then return end
	local c = Map.ScrollContainer
	local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
	if btn and btn.down then Follow.SetOn(false); return end
	-- mudou de zona andando: o mapa acompanha
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if here and here ~= Map:GetMapID() and not PlayerXY(Map:GetMapID()) then Follow.Center(true); return end
	Follow.Center(false)
end

local function CreateFollowButton()
	local sc = Map.ScrollContainer
	local b = CreateFrame("Button", "MagraoMapaEuBotao", Map, "UIPanelButtonTemplate")
	b:SetSize(104, 22)
	b:SetFrameStrata("HIGH")
	b:SetFrameLevel(sc:GetFrameLevel() + 1000)
	b:SetPoint("TOPLEFT", sc, "TOPLEFT", 342, -8)
	b:SetText(T("Onde estou"))
	b.icon = b:CreateTexture(nil, "OVERLAY")
	b.icon:SetSize(14, 14)
	b.icon:SetPoint("LEFT", 6, 0)
	b.icon:SetTexture("Interface\\WorldMap\\WorldMapArrow")
	b.glow = b:CreateTexture(nil, "OVERLAY")
	b.glow:SetAllPoints()
	b.glow:SetColorTexture(0.3, 1, 0.4, 0.25)
	b.glow:SetBlendMode("ADD")
	b.glow:Hide()
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, button)
		if button == "RightButton" then Follow.SetOn(false); return end
		if Follow.on then Follow.SetOn(false); return end
		Follow.Center(true)
		Follow.SetOn(true)
	end)
	M.MapTip(b, T("Vai até você e acompanha. Arraste o mapa para parar."))
	b:SetShown(Mod.db.botaoEu)
	Follow.button = b
	Map:HookScript("OnShow", M.LayoutMapButtons)
end

---------------------------------------------------------------------------
-- Aprender serviços: ao falar com um NPC (ou passar o mouse perto dele)
-- a posição fica salva e o ícone aparece no mapa para todos os personagens.
---------------------------------------------------------------------------
local function Learn(kind, name)
	if not Mod.db.servicos or not kind then return end
	local mapID = C_Map.GetBestMapForUnit("player")
	local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
	local x, y
		x, y = M.SafeXY(pos)
	if not x or x == 0 then return end
	local list = Mod.db.learned[mapID] or {}
	Mod.db.learned[mapID] = list
	-- mesmo tipo e nome perto (até ~2% do mapa): atualiza em vez de duplicar
	for k, sv in pairs(list) do
		if sv.t == kind and (sv.n == name or not name) and math.abs(sv.x - x) < 0.02 and math.abs(sv.y - y) < 0.02 then
			if sv.exact and not name then return end
			sv.x, sv.y = (sv.x + x) / 2, (sv.y + y) / 2
			return
		end
	end
	list[#list + 1] = { t = kind, n = name, x = x, y = y, exact = name ~= nil }
	if Map and Map:IsShown() then RefreshPOIs() end
end

local function NPCName()
	local n = UnitName("npc")
	return n
end

-- palavras do subtítulo do NPC (tooltip linha 2) em pt / en / es
local TITLE_WORDS = {
	{ "leilao", { "leiloeir", "auctioneer", "subastador" } },
	{ "banco", { "banqueir", "banker", "banquer" } },
	{ "estalagem", { "estalajadeir", "innkeeper", "tabernero", "posadero" } },
	{ "estabulo", { "estabulo", "stable master", "establo" } },
	{ "batalha", { "mestre de batalha", "battlemaster", "maestro de batalla" } },
}

local function CheckMouseover()
	if not Mod.db.servicos or InCombatLockdown() or not UnitExists("mouseover") or UnitIsPlayer("mouseover") then return end
	if not CheckInteractDistance or not CheckInteractDistance("mouseover", 3) then return end
	local line = _G["GameTooltipTextLeft2"]
	local sub = line and line:GetText()
	if not sub or M.IsSecret(sub) then return end
	local who = UnitName("mouseover")
	if not who or M.IsSecret(who) then return end
	local n = M.Norm(sub)
	for _, entry in ipairs(TITLE_WORDS) do
		for _, w in ipairs(entry[2]) do
			if n:find(w, 1, true) then Learn(entry[1], who); return end
		end
	end
end

local function SetupLearning()
	M:On("AUCTION_HOUSE_SHOW", function() Learn("leilao", NPCName()) end)
	M:On("BANKFRAME_OPENED", function() Learn("banco", NPCName()) end)
	M:On("MAIL_SHOW", function() Learn("correio", nil) end)
	M:On("PET_STABLE_SHOW", function() Learn("estabulo", NPCName()) end)
	M:On("CONFIRM_BINDER", function() Learn("estalagem", NPCName()) end)
	M:On("HEARTHSTONE_BOUND", function() Learn("estalagem", NPCName()) end)
	M:On("BATTLEFIELDS_SHOW", function() Learn("batalha", NPCName()) end)
	M:On("MERCHANT_SHOW", function()
		Learn(CanMerchantRepair and CanMerchantRepair() and "reparo" or "vendedor", NPCName())
	end)
	M:On("TRAINER_SHOW", function()
		local prof = IsTradeskillTrainer and IsTradeskillTrainer()
		Learn(prof and "treinadorProf" or "treinadorClasse", NPCName())
	end)
	M:On("GOSSIP_SHOW", function()
		if not C_GossipInfo or not C_GossipInfo.GetOptions then return end
		for _, o in ipairs(C_GossipInfo.GetOptions() or {}) do
			if o.icon == 132052 or o.type == "binder" then Learn("estalagem", NPCName()); return end
		end
	end)
	M:On("UPDATE_MOUSEOVER_UNIT", function() C_Timer.After(0.1, CheckMouseover) end)
end

---------------------------------------------------------------------------
-- Rodinha do mouse: zoom suave preso ao cursor e troca contínua entre
---------------------------------------------------------------------------
Zoom = {
	factor = 1.22,     -- quanto cada clique da rodinha aproxima
	speed = 13,        -- velocidade da animação
	zoneDeep = 8,      -- zonas/cidades: até 8x além do mapa inteiro
	snap = 0.002,
	anim = nil,
	lastSwitch = 0,
}
local Fly, FlyStep -- vôo suave até o lugar buscado

local function clamp(v, lo, hi) if v < lo then return lo elseif v > hi then return hi end return v end

function GetScale(c) return (c.GetCanvasScale and c:GetCanvasScale()) or c.Child:GetScale() or 1 end
function GetScroll(c)
	if c.GetCurrentScrollX then return c:GetCurrentScrollX(), c:GetCurrentScrollY() end
	return c.currentScrollX or 0.5, c.currentScrollY or 0.5
end

Mod.Zoom = Zoom
function Zoom.Limits(c, mapID)
	local minS = c:GetScaleForMinZoom()
	local maxS = c:GetScaleForMaxZoom()
	local info = C_Map.GetMapInfo(mapID)
	-- aproximar além do padrão da Blizzard: zonas para ver detalhes; continente e mundo
	-- para chegar até o tamanho de uma zona e trocar de mapa sem pular
	local t = info and info.mapType or 0
	-- opção "Zoom máximo" (1 = como era; 2,5 = padrão). A zona já chega mais perto
	local k = clamp(tonumber(Mod.db.zoomMax) or 2.5, 1, 4)
	local deep = (t >= 3 and Zoom.zoneDeep * (1 + (k - 1) * 0.7)) or (t == 2 and 24 * k) or (t == 1 and 8) or 1
	maxS = math.max(maxS, minS * deep)
	return minS, maxS
end

-- deslocamento do cursor até o centro da vista (em fração do mapa x escala)
-- mapa único ligado num continente: o zoom fica no continente (as zonas aparecem nele)
function Zoom.OneMap(mapID)
	if not Mod.db.mapaUnico then return false end
	local info = mapID and C_Map.GetMapInfo(mapID)
	return info and info.mapType == 2 or false
end

function Zoom.CursorOffset(c)
	local w, h = c.Child:GetSize()
	local left, bottom, vw, vh = c:GetRect()
	local eff = c:GetEffectiveScale()
	if not w or w <= 0 or not h or h <= 0 or not left or not eff or eff <= 0 then return nil end
	local cx, cy = GetCursorPosition()
	cx, cy = cx / eff, cy / eff
	return (cx - (left + vw / 2)) / w, ((bottom + vh / 2) - cy) / h
end

-- aplica escala + centro sem passar pelo zoom em degraus da Blizzard
function Zoom.Apply(c, scale, x, y)
	if not (c.CalculateScrollExtents and c.SetNormalizedHorizontalScroll) then
		if c.InstantPanAndZoom then c:InstantPanAndZoom(scale, x, y) end
		return
	end
	c.currentScale, c.targetScale, c.zoomTarget = scale, scale, scale
	c.Child:SetScale(scale)
	c:CalculateScrollExtents()
	if c.scrollXExtentsMin then
		x = clamp(x, c.scrollXExtentsMin, c.scrollXExtentsMax)
		y = clamp(y, c.scrollYExtentsMin, c.scrollYExtentsMax)
	end
	c.currentScrollX, c.currentScrollY = x, y
	c.targetScrollX, c.targetScrollY = x, y
	c:SetNormalizedHorizontalScroll(x)
	c:SetNormalizedVerticalScroll(y)
	local map = c.GetMap and c:GetMap()
	if map and map.OnCanvasScaleChanged then map:OnCanvasScaleChanged() end
	if c.MarkAreaTriggersDirty then c:MarkAreaTriggersDirty() end
	if c.MarkViewRectDirty then c:MarkViewRectDirty() end
end

local function ArtSize(mapID)
	local layers = C_Map.GetMapArtLayers and C_Map.GetMapArtLayers(mapID)
	local l = layers and layers[1]
	if l and l.layerWidth and l.layerWidth > 0 then return l.layerWidth, l.layerHeight end
end

local function Rect(child, parent)
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, child, parent)
	if ok and l and r and r > l and b and t and b > t then return l, r, t, b end
end

-- Troca de mapa mantendo exatamente o que está na tela
-- toChild=true: entra no mapa 'target' (que fica dentro do atual)
function Zoom.Switch(c, target, toChild)
	if InCombatLockdown() then return false end
	local from = Map:GetMapID()
	local l, r, t, b
	if toChild then l, r, t, b = Rect(target, from) else l, r, t, b = Rect(from, target) end
	local wA = c.Child:GetWidth()
	local s = GetScale(c)
	local sx, sy = GetScroll(c)
	local anim = Zoom.anim
	Zoom.lastSwitch = GetTime()
	Map:SetMapID(target)
	if Map:GetMapID() ~= target then return false end
	if not l or not wA or wA <= 0 then Zoom.anim = nil; return true end
	local wB = c.Child:GetWidth()
	if not wB or wB <= 0 then wB = ArtSize(target) or wA end
	local k, conv
	if toChild then
		k = (r - l) * wA / wB
		conv = function(x, y) return (x - l) / (r - l), (y - t) / (b - t) end
	else
		k = wA / ((r - l) * wB)
		conv = function(x, y) return l + x * (r - l), t + y * (b - t) end
	end
	local minS, maxS = Zoom.Limits(c, target)
	local nx, ny = conv(sx, sy)
	Zoom.Apply(c, clamp(s * k, minS, maxS), nx, ny)
	if anim then
		local ax, ay = conv(anim.anchorX, anim.anchorY)
		Zoom.anim = {
			mapID = target, target = clamp(anim.target * k, minS, maxS),
			anchorX = ax, anchorY = ay,
			offsetX = anim.offsetX * wA / wB, offsetY = anim.offsetY * wA / wB,
		}
	end
	if RefreshPOIs then RefreshPOIs() end
	return true
end

-- zona sob o ponto (x, y) do mapa atual e se TODA a área visível já está dentro
-- dela (assim a troca não precisa recentralizar e a imagem não pula)
function Zoom.ChildFilling(c, mapID, x, y, scale)
	local info = C_Map.GetMapInfoAtPosition(mapID, x, y)
	if not info or info.mapID == mapID then return nil end
	local l, r, t, b = Rect(info.mapID, mapID)
	local wA, hA = c.Child:GetSize()
	if not l or not wA or wA <= 0 or not hA or hA <= 0 then return nil end
	local vw, vh = c:GetSize()
	local cx, cy = GetScroll(c)
	local hw, hh = (vw / 2) / (wA * scale), (vh / 2) / (hA * scale)
	local tol = 0.001 * (r - l)
	local inside = cx - hw >= l - tol and cx + hw <= r + tol and cy - hh >= t - tol and cy + hh <= b + tol
	return info.mapID, inside
end

function Zoom.Step(c, elapsed)
	local a = Zoom.anim
	if not a then return end
	if a.mapID ~= Map:GetMapID() or not c:IsVisible() then Zoom.anim = nil; return end
	-- arrastando o mapa: cancela a animação para não brigar com o mouse
	local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
	if btn and btn.down then Zoom.anim = nil; return end
	local scale = GetScale(c)
	local share = 1 - math.exp(-(elapsed or 0) * Zoom.speed)
	local nextScale = math.exp(math.log(scale) + (math.log(a.target) - math.log(scale)) * share)
	if math.abs(math.log(a.target / nextScale)) < Zoom.snap then nextScale = a.target; Zoom.anim = nil; Zoom.animEnd = GetTime() end
	local x, y = a.anchorX - a.offsetX / nextScale, a.anchorY - a.offsetY / nextScale
	Zoom.Apply(c, nextScale, x, y)
	-- afastando: se a borda do mapa começou a prender a vista (o ponto sairia do cursor),
	-- sobe já para o mapa de cima, que ainda tem espaço para seguir o cursor
	if Mod.db.subirRodinha and Mod.db.trocaRapida and a.target < scale and Mod.db.rodinha and not InCombatLockdown() and GetTime() - Zoom.lastSwitch > 0.15 then
		local cx, cy = GetScroll(c)
		local info = C_Map.GetMapInfo(a.mapID)
		local parent = info and info.parentMapID
		local pinfo = parent and parent > 0 and C_Map.GetMapInfo(parent)
		local stuck = math.abs(cx - x) * c.Child:GetWidth() * nextScale > 1 or math.abs(cy - y) * select(2, c.Child:GetSize()) * nextScale > 1
		if stuck and pinfo and pinfo.mapType and pinfo.mapType >= 1 and Rect(a.mapID, parent) then
			if not Zoom.anim then Zoom.anim = a end
			-- converte a vista desejada (não a presa) para o mapa de cima
			c.currentScrollX, c.currentScrollY = x, y
			Zoom.Switch(c, parent, false)
			return
		end
	end
	-- aproximando: entra na zona sob o cursor quando ela já ocupa a tela
	if a.target > scale and Mod.db.rodinha and not Zoom.OneMap(a.mapID) and not InCombatLockdown() and GetTime() - Zoom.lastSwitch > 0.15 then
		local child, fills = Zoom.ChildFilling(c, a.mapID, a.anchorX, a.anchorY, nextScale)
		if child and fills then
			if not Zoom.anim then Zoom.anim = a end
			Zoom.Switch(c, child, true)
		end
	end
end

-- Vôo até um ponto da busca: interpola zoom e centro ao mesmo tempo, sem
-- trocar de mapa no meio do caminho (ao contrário da animação da rodinha).
FlyStep = function(c, elapsed)
	local f = Fly
	if not f then return end
	if not c:IsVisible() or GetTime() > (f.untilTime or 0) then Fly = nil; return end
	-- o mapa trocou no meio do voo: continua até o mesmo lugar no mapa novo
	if Map:GetMapID() ~= f.mapID then
		if not (f.src and Mod.FlyTo(f.src)) then Fly = nil; return end
		Fly.untilTime = f.untilTime
		f = Fly
	end
	-- arrastou o mapa: para de voar
	local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
	if btn and btn.down then Fly = nil; return end
	local s, x, y = GetScale(c), GetScroll(c)
	local k = 1 - math.exp(-(elapsed or 0) * 7)
	local ns = math.exp(math.log(s) + (math.log(f.scale) - math.log(s)) * k)
	local nx, ny = x + (f.x - x) * k, y + (f.y - y) * k
	if math.abs(math.log(f.scale / ns)) < 0.003 and math.abs(f.x - nx) < 2e-4 and math.abs(f.y - ny) < 2e-4 then
		ns, nx, ny, Fly = f.scale, f.x, f.y, nil
	end
	Zoom.Apply(c, ns, nx, ny)
end

-- Arraste com inércia: ao soltar, o mapa continua um pouco e para macio
local Glide = {}
Mod.Glide = Glide
function Glide.Stop() Glide.vx, Glide.vy = nil, nil end
function Glide.Step(c, elapsed)
	local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
	local id = Map:GetMapID()
	if not M.MapAnim() or not elapsed or elapsed <= 0 or not c:IsVisible() or Mod.db.trocarAoSoltar or Glide.mapID ~= id or Fly or Zoom.anim or Mod.restoreView then
		Glide.Stop()
		Glide.mapID, Glide.x, Glide.y, Glide.sx, Glide.sy, Glide.down = id, nil, nil, 0, 0, btn and btn.down
		return
	end
	local x, y = GetScroll(c)
	if btn and btn.down then
		Glide.vx, Glide.vy = nil, nil
		if Glide.down and Glide.x then
			-- velocidade recente da mão (média curta)
			local k = 1 - math.exp(-elapsed * 25)
			Glide.sx = (Glide.sx or 0) + ((x - Glide.x) / elapsed - (Glide.sx or 0)) * k
			Glide.sy = (Glide.sy or 0) + ((y - Glide.y) / elapsed - (Glide.sy or 0)) * k
		else
			Glide.sx, Glide.sy = 0, 0
		end
		Glide.down, Glide.x, Glide.y = true, x, y
		return
	end
	if Glide.down then
		Glide.down = nil
		local w = (c.Child:GetWidth() or 0) * GetScale(c)
		local speed = math.sqrt((Glide.sx or 0) ^ 2 + (Glide.sy or 0) ^ 2) * w -- pixels por segundo
		-- mão parada antes de soltar: não desliza
		if speed > 60 then
			local cap = math.min(1, 2500 / speed)
			Glide.vx, Glide.vy = Glide.sx * cap, Glide.sy * cap
		end
	end
	if not Glide.vx then return end
	Zoom.Apply(c, GetScale(c), x + Glide.vx * elapsed, y + Glide.vy * elapsed)
	local keep = math.exp(-elapsed * 9) -- para em cerca de um quarto de segundo
	Glide.vx, Glide.vy = Glide.vx * keep, Glide.vy * keep
	local w = (c.Child:GetWidth() or 0) * GetScale(c)
	if math.sqrt(Glide.vx ^ 2 + Glide.vy ^ 2) * w < 12 then Glide.Stop() end
end

local function OnWheel(c, delta)
	Glide.Stop()
	if not Mod.db.zoomRodinha and not Mod.db.rodinha then return end
	Fly = nil
	local mapID = Map:GetMapID()
	if not mapID or not c.GetScaleForMinZoom then return end
	local scale = GetScale(c)
	local sx, sy = GetScroll(c)
	local offX, offY = Zoom.CursorOffset(c)
	if not offX then return end
	local a = Zoom.anim
	if a and a.mapID ~= mapID then a = nil end
	local base = a and a.target or scale
	local minS, maxS = Zoom.Limits(c, mapID)
	local anchorX, anchorY = sx + offX / scale, sy + offY / scale
	local canSwitch = Mod.db.rodinha and not InCombatLockdown() and GetTime() - Zoom.lastSwitch > 0.15
	if not Mod.db.zoomRodinha then minS, maxS = scale, scale end
	if delta < 0 and base <= minS * 1.002 then
		-- já está no mapa inteiro: sobe para o mapa de cima, continuando o movimento.
		-- Só depois que o afastamento terminou e parou um instante no mapa inteiro,
		-- para não pular de mapa no meio de um giro rápido da rodinha.
		-- por padrão a rodinha não sobe de mapa: o continente abre com o botão direito
		if not canSwitch or not Mod.db.subirRodinha then return end
		if not Mod.db.trocaRapida and (Zoom.anim or GetTime() - (Zoom.animEnd or 0) < 0.25) then return end
		local info = C_Map.GetMapInfo(mapID)
		local parent = info and info.parentMapID
		local pinfo = parent and parent > 0 and C_Map.GetMapInfo(parent)
		if pinfo and pinfo.mapType and pinfo.mapType >= 1 then
			Zoom.anim = { mapID = mapID, target = base / Zoom.factor, anchorX = anchorX, anchorY = anchorY, offsetX = offX, offsetY = offY }
			if not Mod.db.zoomRodinha then Zoom.anim = nil end
			Zoom.Switch(c, parent, false)
		end
		return
	end
	if delta > 0 and base >= maxS * 0.998 then
		-- no zoom máximo: entra na zona sob o cursor
		if not canSwitch or Zoom.OneMap(mapID) then return end
		local info = C_Map.GetMapInfoAtPosition(mapID, clamp(anchorX, 0, 1), clamp(anchorY, 0, 1))
		if info and info.mapID ~= mapID then
			Zoom.anim = nil
			Zoom.Switch(c, info.mapID, true)
		end
		return
	end
	Zoom.anim = {
		mapID = mapID, target = clamp(base * Zoom.factor ^ delta, minS, maxS),
		anchorX = anchorX, anchorY = anchorY, offsetX = offX, offsetY = offY,
	}
end

---------------------------------------------------------------------------
-- Arrastar entre regiões: no mapa de uma zona o arraste não para na borda;
-- ao soltar fora da zona, o mapa troca para a região vizinha sem pular.
---------------------------------------------------------------------------
local Drag = { margin = 1.5 }
Mod.Drag = Drag

local function ZoneAndContinent(mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	if not info or (info.mapType or 0) < 3 then return nil end
	local id, guard = info.parentMapID, 0
	while id and id > 0 and guard < 6 do
		local pi = C_Map.GetMapInfo(id)
		if not pi then return nil end
		if pi.mapType == 2 then return mapID, id end
		id, guard = pi.parentMapID, guard + 1
	end
end

function M.ContinentOf(mapID)
	local zone, cont = ZoneAndContinent(mapID)
	return zone and cont or nil
end

-- ponto de um mapa em outro. Entre duas zonas passa pelo continente: direto de uma
-- zona para a vizinha o jogo não responde
function M.MapProject(src, x, y, shown)
	if src == shown then return x, y end
	local c1, c2 = M.ContinentOf(src), M.ContinentOf(shown)
	if c1 and c1 == c2 then
		local u, v = ProjectPoint(src, x, y, c1)
		local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, shown, c1)
		if u and ok and l and r and r > l and b and t and b > t then return (u - l) / (r - l), (v - t) / (b - t) end
		return nil
	end
	return ProjectPoint(src, x, y, shown)
end

-- zonas vizinhas que o arraste alcança a partir do mapa de uma zona: { [mapID] = true }
-- ou nil (continente, masmorra, arraste desligado). Guardado: não muda.
local wideCache = {}
function M.WideMaps(mapID)
	if not (Mod.active and Mod.db.arrastarZonas and mapID and C_Map.GetMapChildrenInfo) then return nil end
	local info = C_Map.GetMapInfo(mapID)
	if not info or info.mapType ~= 3 then return nil end
	if wideCache[mapID] then return wideCache[mapID] end
	local cont = M.ContinentOf(mapID)
	if not cont then return nil end
	local out, n, m = {}, 0, Drag.margin
	for _, z in ipairs(C_Map.GetMapChildrenInfo(cont, 3) or {}) do
		if z.mapID ~= mapID then
			local x1, y1 = M.MapProject(z.mapID, 0, 0, mapID)
			local x2, y2 = M.MapProject(z.mapID, 1, 1, mapID)
			if x1 and x2 and x2 > -m and x1 < 1 + m and y2 > -m and y1 < 1 + m then out[z.mapID] = true; n = n + 1 end
		end
	end
	if n > 0 then wideCache[mapID] = out end -- vazio pode ser o jogo ainda carregando
	return n > 0 and out or nil
end

-- "Um mapa só": o mapa preso numa zona volta ao continente sem mudar o que se vê.
-- Em combate (ou lendo uma missão) não dá para trocar: antes, quem abria o mapa nessa
-- hora ficava na zona para sempre, e fora dela só havia o terreno.
function Mod.BackToContinent()
	if not (Mod.active and Mod.db.mapaContinuo and Map and Map:IsShown()) then return false end
	if InCombatLockdown() or Zoom.converting or Zoom.anim or Fly or Mod.restoreView or QuestDetailsOpen() then return false end
	local c = Map.ScrollContainer
	local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
	if btn and btn.down then return false end
	local id = Map:GetMapID()
	local info = id and C_Map.GetMapInfo(id)
	if not info or info.mapType ~= 3 or id == Mod.PlayerCaveMap() or id == Mod.otherMap then return false end
	local cont = M.ContinentOf(id)
	if not (cont and Rect(id, cont)) then return false end
	Zoom.converting = true
	local ok, done = pcall(Zoom.Switch, c, cont, false)
	Zoom.converting = false
	return ok and done or false
end

-- vista guardada de uma zona, escrita no continente (senão, ao reabrir, o "um mapa só"
-- e a vista guardada ficavam trocando o mapa um contra o outro)
local function OnContinent(v)
	if not (v and Mod.db.mapaContinuo) then return v end
	local info = v.mapID and C_Map.GetMapInfo(v.mapID)
	if not info or info.mapType ~= 3 or v.mapID == Mod.PlayerCaveMap() then return v end
	local cont = M.ContinentOf(v.mapID)
	if not cont then return v end
	local l, r, t, b = Rect(v.mapID, cont)
	local wA, wB = ArtSize(v.mapID), ArtSize(cont)
	if not (l and wA and wB) then return v end
	return { mapID = cont, scale = v.scale * wA / ((r - l) * wB), x = l + v.x * (r - l), y = t + v.y * (b - t) }
end
Mod.OnContinent = OnContinent

-- onde o cursor está de verdade: mapa (zona vizinha também), x, y (0-1)
function Mod.CursorPlace()
	if not Map then return nil end
	local c = Map.ScrollContainer
	local child = c and c.Child
	if not child or not child:GetLeft() then return nil end
	local mapID = Map:GetMapID()
	local cx, cy = GetCursorPosition()
	local es = child:GetEffectiveScale()
	if not es or es <= 0 then return nil end
	local x = (cx / es - child:GetLeft()) / child:GetWidth()
	local y = (child:GetTop() - cy / es) / child:GetHeight()
	if x ~= x or y ~= y then return nil end
	local zone, cont = ZoneAndContinent(mapID)
	if zone then
		local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, zone, cont)
		if ok and l and r > l and b > t then
			local u, v = l + x * (r - l), t + y * (b - t)
			local hit = u >= 0 and u <= 1 and v >= 0 and v <= 1 and C_Map.GetMapInfoAtPosition(cont, u, v)
			if hit and hit.mapID ~= zone then
				local hi = C_Map.GetMapInfo(hit.mapID)
				local ok2, l2, r2, t2, b2 = pcall(C_Map.GetMapRectOnMap, hit.mapID, cont)
				if hi and hi.mapType and hi.mapType >= 3 and ok2 and l2 and r2 > l2 and b2 > t2 then
					return { mapID = hit.mapID, x = (u - l2) / (r2 - l2), y = (v - t2) / (b2 - t2), outside = true }
				end
			end
		end
	end
	if x < 0 or x > 1 or y < 0 or y > 1 then return nil end
	local info = C_Map.GetMapInfo(mapID)
	if info and info.mapType == 2 then
		local hit = C_Map.GetMapInfoAtPosition(mapID, x, y)
		if hit and hit.mapID ~= mapID then
			local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, hit.mapID, mapID)
			if ok and l and r > l and b > t then
				return { mapID = hit.mapID, x = (x - l) / (r - l), y = (y - t) / (b - t), outside = true }
			end
		end
	end
	return { mapID = mapID, x = x, y = y }
end
M.MapCursorPlace = Mod.CursorPlace

function Drag.Active(mapID)
	return Mod.db.arrastarZonas and ZoneAndContinent(mapID) ~= nil
end

-- deixa a vista sair da zona (o terreno em volta aparece)
function Drag.Widen(c)
	if not (Map and c.scrollXExtentsMin and Drag.Active(Map:GetMapID())) then return end
	local m = Drag.margin
	c.scrollXExtentsMin, c.scrollXExtentsMax = c.scrollXExtentsMin - m, c.scrollXExtentsMax + m
	c.scrollYExtentsMin, c.scrollYExtentsMax = c.scrollYExtentsMin - m, c.scrollYExtentsMax + m
end

-- soltou o mapa: se o centro da vista está em outra região, troca para ela
function Drag.Settle(c)
	if not Map or InCombatLockdown() then return end
	local from = Map:GetMapID()
	local zone, cont = ZoneAndContinent(from)
	if not zone or not Mod.db.arrastarZonas then return end
	local cx, cy = GetScroll(c)
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, zone, cont)
	if not (ok and l and r > l and b > t) then return end
	local u, v = l + cx * (r - l), t + cy * (b - t)
	if u < 0 or u > 1 or v < 0 or v > 1 then return end
	local hit = C_Map.GetMapInfoAtPosition(cont, u, v)
	if not hit or hit.mapID == zone then return end
	local hinfo = C_Map.GetMapInfo(hit.mapID)
	if not hinfo or hinfo.mapType ~= 3 then return end
	-- a escala da nova zona: se ela ficaria menor que o mapa inteiro dela, não troca
	local ok2, l2, r2 = pcall(C_Map.GetMapRectOnMap, hit.mapID, cont)
	if not (ok2 and l2 and r2 > l2) then return end
	Zoom.anim = nil
	if Zoom.Switch(c, cont, false) then Zoom.Switch(c, hit.mapID, true) end
end

local function SetupDrag(c)
	if c.magraoDrag then return end
	c.magraoDrag = true
	if c.CalculateScrollExtents then hooksecurefunc(c, "CalculateScrollExtents", Drag.Widen) end
	-- no mapa inteiro da zona o jogo não deixa arrastar: libera quando a opção está ligada
	if c.CanPan then
		local orig = c.CanPan
		c.CanPan = function(self, ...)
			if Map and Drag.Active(Map:GetMapID()) then return true end
			return orig(self, ...)
		end
	end
	c:HookScript("OnMouseUp", function(self, button)
		if button == "LeftButton" and not IsControlKeyDown() and Mod.db.trocarAoSoltar then C_Timer.After(0, function() Drag.Settle(self) end) end
	end)
end

local function SetupWheel()
	local c = Map.ScrollContainer
	if not c or c.magraoWheel then return end
	c.magraoWheel = true
	SetupDrag(c)
	-- desliga o zoom em degraus da Blizzard (quando existir) para não somar com o nosso
	if c.SetMouseWheelZoomMode and MAP_CANVAS_MOUSE_WHEEL_ZOOM_BEHAVIOR_NONE then
		pcall(c.SetMouseWheelZoomMode, c, MAP_CANVAS_MOUSE_WHEEL_ZOOM_BEHAVIOR_NONE)
	end
	c:EnableMouseWheel(true)
	c:HookScript("OnMouseWheel", OnWheel)
	local driver = CreateFrame("Frame", nil, c)
	driver:SetScript("OnUpdate", function(_, e)
		if Follow.arrival then Follow.Arrive() end
		if not QuestDetailsOpen() and Map:GetMapID() then
			local lx, ly = GetScroll(c)
			Mod.liveView = { mapID = Map:GetMapID(), scale = GetScale(c), x = lx, y = ly }
		end
		if Mod.restoreView and QuestDetailsOpen() then Mod.restoreView = nil end
		if Mod.restoreView then
			local v = Mod.restoreView
			local btn = c.mouseButtonInfo and c.mouseButtonInfo.LeftButton
			if GetTime() > (Mod.restoreUntil or 0) or Zoom.anim or (btn and btn.down) then
				Mod.restoreView = nil
			else
				if Map:GetMapID() ~= v.mapID and not InCombatLockdown() then Map:SetMapID(v.mapID) end
				if Map:GetMapID() == v.mapID then
					local x, y = GetScroll(c)
					if math.abs(GetScale(c) / v.scale - 1) > 0.002 or math.abs(x - v.x) > 1e-4 or math.abs(y - v.y) > 1e-4 then
						Zoom.Apply(c, v.scale, v.x, v.y)
					end
				end
			end
		end
		if Fly then FlyStep(c, e) elseif Zoom.anim then Zoom.Step(c, e) end
		Glide.Step(c, e)
		Follow.Tick()
		Mod.backAcc = (Mod.backAcc or 0) + (e or 0)
		if Mod.backAcc > 0.3 then Mod.backAcc = 0; Mod.BackToContinent() end
		if Detail and Detail.mapID then Detail.Fade() end
		Zoom.terrainAcc = (Zoom.terrainAcc or 0) + (e or 0)
		if Zoom.terrainAcc > 0.05 then Zoom.terrainAcc = 0; Mod.Terrain.Update() end
	end)
	Map:HookScript("OnHide", function() Zoom.anim = nil; Fly = nil end)
end

---------------------------------------------------------------------------
-- cidade aparece no lugar dela ao aproximar, recortada no formato da zona.
---------------------------------------------------------------------------
local MASKS = MEDIA .. "zonemasks\\"
local CITY_MASK = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true, [1947] = true, [1954] = true, [1955] = true }
Detail = { arts = {}, mapID = nil, alpha = -1, built = {} }
Mod.Detail = Detail

local function MaskName(fileID)
	local files = M.ZoneMaskFiles and M.ZoneMaskFiles.forever
	if files and files[fileID] then return files[fileID] end
	if M.ZoneMaskIDs and M.ZoneMaskIDs[fileID] then return tostring(fileID) end
end

local function TileSize(total, tile, index, count)
	if index < count then return tile, tile end
	local px = total % tile
	if px == 0 then px = tile end
	return px, PotSize(px)
end

-- formato da zona: a máscara de destaque que o próprio jogo usa no continente
local function FindHighlight(continent, zoneID, l, r, t, b)
	local N = 9
	for i = 0, N * N - 1 do
		local x = l + (r - l) * ((i % N) + 0.5) / N
		local y = t + (b - t) * (math.floor(i / N) + 0.5) / N
		local info = C_Map.GetMapInfoAtPosition(continent, x, y)
		if info and info.mapID == zoneID then
			local fileID, _, pctX, pctY, texX, texY, sx, sy = C_Map.GetMapHighlightInfoAtPosition(continent, x, y)
			local file = fileID and MaskName(fileID)
			if file and texX and texX > 0 and texY > 0 and pctX > 0 and pctY > 0 then
				return { file = file, x = sx, y = sy, w = texX / pctX, h = texY / pctY }
			end
			return nil
		end
	end
end

local function Art(zoneID)
	local a = Detail.arts[zoneID]
	if a then return a end
	a = { frame = CreateFrame("Frame", nil, Child()), tex = {}, n = 0, masks = {} }
	a.frame:SetFrameLevel(Child():GetFrameLevel() + 2)
	local edge = a.frame:CreateMaskTexture()
	edge:SetTexture(MASKS .. "edge", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
	edge:SetAllPoints(a.frame)
	a.masks[1] = edge
	Detail.arts[zoneID] = a
	return a
end

local function ArtTexture(a)
	a.n = a.n + 1
	local t = a.tex[a.n]
	if not t then
		t = a.frame:CreateTexture(nil, "ARTWORK")
		for _, m in ipairs(a.masks) do t:AddMaskTexture(m) end
		a.tex[a.n] = t
	end
	return t
end

local function Tile(a, file, x, y, pw, ph, fw, fh, layer, tint)
	local t = ArtTexture(a)
	t:SetDrawLayer(layer, 0)
	t:SetTexture(file, nil, nil, "TRILINEAR")
	t:SetTexCoord(0, pw / fw, 0, ph / fh)
	t:SetSize(pw * a.sx, ph * a.sy)
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", a.frame, "TOPLEFT", x * a.sx, -y * a.sy)
	t:SetVertexColor(tint[1], tint[2], tint[3], tint[4])
	t:SetDesaturated(tint[5] == true)
	t:Show()
end

local function DrawZoneArt(continent, zoneID, W, H)
	local l, r, t, b = Rect(zoneID, continent)
	if not l then return end
	local layers = C_Map.GetMapArtLayers(zoneID)
	local layer = layers and layers[1]
	if not layer or not layer.layerWidth or layer.layerWidth <= 0 then return end
	local a = Art(zoneID)
	-- recorte: máscara da arte, da cidade ou do destaque do continente
	if not a.shape then
		local artID = C_Map.GetMapArtID(zoneID)
		local artMask = M.ZoneArtMasks and M.ZoneArtMasks.forever and artID and M.ZoneArtMasks.forever[artID]
		local m
		if CITY_MASK[zoneID] or artMask then
			m = a.frame:CreateMaskTexture()
			m:SetTexture(MASKS .. (artMask or ("city_" .. zoneID)), "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
			m:SetAllPoints(a.frame)
		else
			local hl = FindHighlight(continent, zoneID, l, r, t, b)
			if not hl then a.shape = false; return end
			m = a.frame:CreateMaskTexture()
			m:SetTexture(MASKS .. hl.file, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
			a.hl = hl
		end
		a.shape = m
		a.masks[#a.masks + 1] = m
		for _, tex in ipairs(a.tex) do tex:AddMaskTexture(m) end
		a.city = CITY_MASK[zoneID] or false
	end
	if a.shape == false then return end
	for i = 1, a.n do a.tex[i]:Hide() end
	a.n = 0
	local fw, fh = (r - l) * W, (b - t) * H
	a.sx, a.sy = fw / layer.layerWidth, fh / layer.layerHeight
	a.frame:ClearAllPoints()
	a.frame:SetPoint("TOPLEFT", Child(), "TOPLEFT", l * W, -t * H)
	a.frame:SetSize(fw, fh)
	a.frame:SetFrameLevel(Child():GetFrameLevel() + (a.city and 3 or 2))
	if a.hl then
		a.shape:ClearAllPoints()
		a.shape:SetSize(a.hl.w * W, a.hl.h * H)
		a.shape:SetPoint("TOPLEFT", a.frame, "TOPLEFT", (a.hl.x - l) * W, -(a.hl.y - t) * H)
	end
	-- arte base da zona
	local files = C_Map.GetMapArtLayerTextures(zoneID, 1)
	if files then
		local cols, rows = math.ceil(layer.layerWidth / layer.tileWidth), math.ceil(layer.layerHeight / layer.tileHeight)
		for row = 1, rows do
			local ph, fhh = TileSize(layer.layerHeight, layer.tileHeight, row, rows)
			for col = 1, cols do
				local file = files[(row - 1) * cols + col]
				if file then
					local pw, fww = TileSize(layer.layerWidth, layer.tileWidth, col, cols)
					Tile(a, file, layer.tileWidth * (col - 1), layer.tileHeight * (row - 1), pw, ph, fww, fhh, "BACKGROUND", TINTS.NORMAL)
				end
			end
		end
	end
	-- áreas exploradas (e não exploradas, se "revelar" estiver ligado)
	local explored = {}
	for _, e in ipairs(C_MapExplorationInfo.GetExploredMapTextures(zoneID) or {}) do
		explored[e.offsetX .. ":" .. e.offsetY] = true
		local wide, tall = e.numTexturesWide or math.ceil(e.textureWidth / layer.tileWidth), e.numTexturesTall or math.ceil(e.textureHeight / layer.tileHeight)
		for row = 1, tall do
			local ph, fhh = TileSize(e.textureHeight, layer.tileHeight, row, tall)
			for col = 1, wide do
				local file = e.fileDataIDs and e.fileDataIDs[(row - 1) * wide + col]
				if file then
					local pw, fww = TileSize(e.textureWidth, layer.tileWidth, col, wide)
					Tile(a, file, e.offsetX + layer.tileWidth * (col - 1), e.offsetY + layer.tileHeight * (row - 1), pw, ph, fww, fhh, "ARTWORK", TINTS.NORMAL)
				end
			end
		end
	end
	if Mod.db.revelar then
		local artID = C_Map.GetMapArtID(zoneID)
		local tint = TINTS[Mod.db.corRevelar] or TINTS.AZUL
		for _, o in ipairs((artID and Overlays(artID)) or {}) do
			if not explored[o.x .. ":" .. o.y] then
				local wide, tall = math.ceil(o.w / layer.tileWidth), math.ceil(o.h / layer.tileHeight)
				for row = 1, tall do
					local ph, fhh = TileSize(o.h, layer.tileHeight, row, tall)
					for col = 1, wide do
						local file = o.files[(row - 1) * wide + col]
						if file then
							local pw, fww = TileSize(o.w, layer.tileWidth, col, wide)
							Tile(a, file, o.x + layer.tileWidth * (col - 1), o.y + layer.tileHeight * (row - 1), pw, ph, fww, fhh, "ARTWORK", tint)
						end
					end
				end
			end
		end
	end
	a.frame:Show()
	return true
end

function Detail.Hide()
	for _, a in pairs(Detail.arts) do a.frame:Hide() end
	Detail.mapID, Detail.alpha = nil, -1
	Detail.on = false
end

function Detail.Build()
	Detail.Hide()
	if not Mod.db.mapaUnico or not Map:IsShown() then return end
	local mapID = Map:GetMapID()
	local info = mapID and C_Map.GetMapInfo(mapID)
	if not info or info.mapType ~= 2 or not C_Map.GetMapChildrenInfo then return end
	local W, H = Child():GetSize()
	if not W or W <= 0 then return end
	local list = {}
	for _, z in ipairs(C_Map.GetMapChildrenInfo(mapID, nil, false) or {}) do
		if z.mapType == 3 or z.mapType == 5 then list[#list + 1] = z.mapID end
	end
	for _, id in ipairs(list) do pcall(DrawZoneArt, mapID, id, W, H) end
	Detail.mapID = mapID
	Detail.Fade(true)
end

-- some aos poucos: no continente inteiro fica o mapa normal; aproximando, entram as zonas
function Detail.Fade(force)
	if not Detail.mapID or Detail.mapID ~= Map:GetMapID() then return end
	local c = Map.ScrollContainer
	local ratio = GetScale(c) / c:GetScaleForMinZoom()
	local alpha = clamp((ratio - 1.35) / 1.4, 0, 1)
	if not force and math.abs(alpha - Detail.alpha) < 0.01 then return end
	Detail.alpha = alpha
	for _, a in pairs(Detail.arts) do
		if a.frame:IsShown() then a.frame:SetAlpha(alpha) end
	end
	local on = alpha > 0.5
	if on ~= Detail.on then
		Detail.on = on
		RefreshPOIs() -- com as zonas visíveis, mostra também os serviços delas
	end
end

---------------------------------------------------------------------------
-- Terreno: no zoom alto, troca a arte do mapa ampliada
-- (que fica pixelada) pelas texturas do minimapa, que são o terreno de
-- verdade visto de cima. Cada bloco cobre 533 jardas do mundo.
---------------------------------------------------------------------------
local Terrain = { tile = 1600 / 3, parsed = {}, transforms = {}, failed = {}, active = {}, pool = {}, sig = nil,
	start = 150, finish = 260, maxTiles = 140, maxZoneTiles = 400, sea = { 0.16, 0.31, 0.43 }, desat = 0.35, tint = { 1, 0.93, 0.8 } }
Mod.Terrain = Terrain

local MASKS_LOD = "Interface\\AddOns\\MagraoCommunityAddon\\media\\minimaplod\\"
Terrain.masks, Terrain.maskData = {}, {}
function Terrain.WaterMaskName(inst, tx, ty)
	local d = Terrain.maskData[inst]
	if d == nil then
		d = {}
		for k, name in ((M.MinimapWaterMasks and M.MinimapWaterMasks[inst]) or ""):gmatch("(%d+)=([%w_]+)") do d[tonumber(k)] = name end
		Terrain.maskData[inst] = d
	end
	return d[math.floor(tx / 8) * 64 + math.floor(ty / 8)], math.floor(tx / 8), math.floor(ty / 8)
end

function Terrain.Tiles(inst)
	if Terrain.parsed[inst] ~= nil then return Terrain.parsed[inst] or nil end
	local data = M.MinimapTiles and M.MinimapTiles[inst]
	if not data then Terrain.parsed[inst] = false; return nil end
	local t = {}
	for k, f in data:gmatch("(%d+)=(%d+)") do t[tonumber(k)] = tonumber(f) end
	Terrain.parsed[inst] = t
	return t
end

-- jardas (norte, oeste) <-> posição no mapa (u, v): transformação afim.
-- não são confiáveis) e depois converte para a zona pelo retângulo dela.
local CONT_INSTANCE = { [1414] = 1, [1415] = 0 }
local SAMPLES = { { 0.25, 0.25 }, { 0.75, 0.25 }, { 0.25, 0.75 }, { 0.75, 0.75 }, { 0.5, 0.5 }, { 0.5, 0.9 }, { 0.9, 0.5 }, { 0.1, 0.5 }, { 0.5, 0.1 } }

local function ContinentTransform(contID)
	local inst = CONT_INSTANCE[contID]
	if not inst or not (C_Map.GetWorldPosFromMapPos and CreateVector2D) then return nil end
	local pts = {}
	local seenInst
	for _, p in ipairs(SAMPLES) do
		local ok, i, pos = pcall(C_Map.GetWorldPosFromMapPos, contID, CreateVector2D(p[1], p[2]))
		seenInst = seenInst or (ok and i)
		-- aceita a instância que o jogo informar, desde que tenhamos as texturas dela
		if ok and pos and i ~= inst and #pts == 0 and M.MinimapTiles and M.MinimapTiles[i] then inst = i end
		if ok and pos and i == inst then
			local usable = #pts < 2
			if #pts == 2 then
				usable = (pts[2][3] - pts[1][3]) * (p[2] - pts[1][4]) - (pts[2][4] - pts[1][4]) * (p[1] - pts[1][3]) ~= 0
			end
			if usable then
				local X, Y = pos:GetXY()
				pts[#pts + 1] = { X, Y, p[1], p[2] }
				if #pts == 3 then break end
			end
		end
	end
	Terrain.lastInst = seenInst
	if #pts < 3 then return nil end
	local dX1, dY1 = pts[2][1] - pts[1][1], pts[2][2] - pts[1][2]
	local dX2, dY2 = pts[3][1] - pts[1][1], pts[3][2] - pts[1][2]
	local den = dX1 * dY2 - dY1 * dX2
	if den == 0 then return nil end
	local du1, du2 = pts[2][3] - pts[1][3], pts[3][3] - pts[1][3]
	local dv1, dv2 = pts[2][4] - pts[1][4], pts[3][4] - pts[1][4]
	local a, b = (du1 * dY2 - dY1 * du2) / den, (dX1 * du2 - du1 * dX2) / den
	local c, d = (dv1 * dY2 - dY1 * dv2) / den, (dX1 * dv2 - dv1 * dX2) / den
	return { pts[1][3] - a * pts[1][1] - b * pts[1][2], pts[1][4] - c * pts[1][1] - d * pts[1][2], a, b, c, d, inst = inst }
end

local function ContinentOf(mapID)
	local id, guard = mapID, 0
	while id and id > 0 and guard < 10 do
		if CONT_INSTANCE[id] then return id end
		local info = C_Map.GetMapInfo(id)
		id = info and info.parentMapID
		guard = guard + 1
	end
end

function Terrain.Transform(mapID)
	local tr = Terrain.transforms[mapID]
	if tr then return tr end
	-- logo ao entrar o jogo pode ainda não ter os dados: tenta de novo a cada 2 segundos
	local failed = Terrain.failed[mapID]
	if failed and GetTime() - failed < 2 then return nil end
	Terrain.failed[mapID] = GetTime()
	local cont = ContinentOf(mapID)
	local base = cont and ContinentTransform(cont)
	if not base then return nil end
	local l, r, t, b = 0, 1, 0, 1
	if mapID ~= cont then
		if not C_Map.GetMapRectOnMap then return nil end
		l, r, t, b = C_Map.GetMapRectOnMap(mapID, cont)
		if not l or r <= l or b <= t then return nil end
	end
	local sx, sy = 1 / (r - l), 1 / (b - t)
	tr = { (base[1] - l) * sx, (base[2] - t) * sy, base[3] * sx, base[4] * sx, base[5] * sy, base[6] * sy, inst = base.inst }
	tr[7] = tr[3] * tr[6] - tr[4] * tr[5]
	if tr[7] == 0 then return nil end
	Terrain.transforms[mapID] = tr
	Terrain.failed[mapID] = nil
	return tr
end

local function ToMap(tr, X, Y) return tr[1] + tr[3] * X + tr[4] * Y, tr[2] + tr[5] * X + tr[6] * Y end
local function ToYards(tr, u, v)
	local du, dv = u - tr[1], v - tr[2]
	return (tr[6] * du - tr[4] * dv) / tr[7], (tr[3] * dv - tr[5] * du) / tr[7]
end

function Terrain.Frame()
	if not Terrain.frame then
		Terrain.frame = CreateFrame("Frame", nil, Child())
		Terrain.frame:SetAllPoints(Child())
		-- mar: onde não há bloco de terreno (oceano) e fora do mapa fica água azul
		Terrain.water = Terrain.frame:CreateTexture(nil, "BACKGROUND", nil, -8)
		Terrain.water:SetColorTexture(Terrain.sea[1], Terrain.sea[2], Terrain.sea[3], 1)
		Terrain.water:Hide()
	end
	-- acima das partes exploradas e do fundo do mapa, abaixo dos ícones
	local lvl = Child():GetFrameLevel() + 5
	if Terrain.coverLevel and Terrain.coverLevel + 1 > lvl then lvl = Terrain.coverLevel + 1 end
	-- nunca por cima dos ícones, nomes e linhas do addon (que ficam a partir de +650)
	local cap = Child():GetFrameLevel() + 600
	if lvl > cap then lvl = cap end
	if Terrain.frame:GetFrameLevel() ~= lvl then Terrain.frame:SetFrameLevel(lvl) end
	return Terrain.frame
end

-- as partes exploradas do mapa (desenhadas pelo jogo por cima) somem onde o
-- terreno aparece; senão a imagem pixelada fica na frente do terreno
function Terrain.FadeExploration(a)
	if not (Map and Map.EnumeratePinsByTemplate) then return 0 end
	local top = 0
	local ok, iter = pcall(Map.EnumeratePinsByTemplate, Map, "MapExplorationPinTemplate")
	if ok and iter then
		for pin in iter do
			-- o jogo recria/reajusta esses pinos ao trocar de mapa: confere sempre
			if math.abs(pin:GetAlpha() - a) > 0.01 then pin:SetAlpha(a) end
			top = math.max(top, pin:GetFrameLevel() or 0)
		end
	end
	return top
end

function Terrain.HideAll()
	for key, tex in pairs(Terrain.active) do tex:Hide(); Terrain.pool[#Terrain.pool + 1] = tex; Terrain.active[key] = nil end
	Terrain.sig = nil
	if Terrain.water then Terrain.water:Hide() end
	Terrain.FadeExploration(1)
end

-- /terreno: mostra por que o terreno aparece ou não
function Terrain.Debug()
	local mapID = Map and Map:GetMapID()
	if not mapID then M.Print("abra o mapa primeiro."); return end
	Terrain.transforms[mapID], Terrain.failed[mapID] = nil, nil
	local tr = Terrain.Transform(mapID)
	local tiles = tr and Terrain.Tiles(tr.inst)
	local n = 0
	for _ in pairs(Terrain.active) do n = n + 1 end
	local info = C_Map.GetMapInfo(mapID)
	M.Print("terreno: mapa %s (tipo %s) | opção %s | transformação %s | instância %s (jogo: %s) | blocos na base %s | na tela %d | opacidade %.2f",
		tostring(mapID), tostring(info and info.mapType), tostring(Mod.db.terreno), tr and "ok" or T("FALHOU"),
		tostring(tr and tr.inst), tostring(Terrain.lastInst), tiles and "ok" or T("não"), n, Terrain.frame and Terrain.frame:GetAlpha() or -1)
	Terrain.sig = nil
	Terrain.Update()
end

function Terrain.Update()
	if not Mod.db.terreno or not Map:IsShown() then Terrain.HideAll(); return end
	local c = Map.ScrollContainer
	local mapID = Map:GetMapID()
	local tr = mapID and Terrain.Transform(mapID)
	local tiles = tr and Terrain.Tiles(tr.inst)
	if not tiles then Terrain.HideAll(); return end
	local W, H = Child():GetSize()
	local scale = GetScale(c)
	if not W or W <= 0 then return end
	-- tamanho de um bloco na tela (px): decide se o terreno aparece
	local u1 = ToMap(tr, 0, 0)
	local u2 = ToMap(tr, 0, Terrain.tile)
	local u3 = ToMap(tr, Terrain.tile, 0)
	local tilePx = math.max(math.abs(u2 - u1), math.abs(u3 - u1)) * W * scale
	local share = clamp((tilePx - Terrain.start) / (Terrain.finish - Terrain.start), 0, 1)
	local minfo = C_Map.GetMapInfo(mapID)
	local isZone = minfo and minfo.mapType and minfo.mapType >= 3
	local limit = Terrain.maxTiles
	if isZone and Mod.db.terrenoSempre then share = 1; limit = Terrain.maxZoneTiles end
	if not isZone and Mod.db.terrenoSempre and minfo and minfo.mapType == 2 then
		-- continente com zoom: quantos blocos a vista pega? poucos o bastante = terreno
		local cx0, cy0 = GetScroll(c)
		local vw0, vh0 = c:GetSize()
		local hw0, hh0 = (vw0 / 2) / (W * scale), (vh0 / 2) / (H * scale)
		local ax, ay = ToYards(tr, cx0 - hw0, cy0 - hh0)
		local bx, by = ToYards(tr, cx0 + hw0, cy0 + hh0)
		local n = (math.abs(ay - by) / Terrain.tile + 2) * (math.abs(ax - bx) / Terrain.tile + 2)
		if n <= Terrain.maxZoneTiles then
			-- entra suave quando a vista chega perto do tamanho de uma zona
			share = math.max(share, clamp((Terrain.maxZoneTiles - n) / 120, 0, 1))
			limit = Terrain.maxZoneTiles
		end
	end
	Terrain.coverLevel = Terrain.FadeExploration(1 - share)
	local f = Terrain.Frame()
	f:SetAlpha(share)
	if share <= 0 then Terrain.HideAll(); return end
	-- água por baixo de tudo, cobrindo também a área além da borda do mapa
	local m = 3
	Terrain.water:ClearAllPoints()
	Terrain.water:SetPoint("TOPLEFT", f, "TOPLEFT", -m * W, m * H)
	Terrain.water:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", m * W, -m * H)
	Terrain.water:Show()
	-- área visível em jardas -> blocos
	local cx, cy = GetScroll(c)
	local vw, vh = c:GetSize()
	local hw, hh = (vw / 2) / (W * scale), (vh / 2) / (H * scale)
	local minX, maxX, minY, maxY
	for _, k in ipairs({ { -1, -1 }, { 1, -1 }, { -1, 1 }, { 1, 1 } }) do
		local X, Y = ToYards(tr, cx + k[1] * hw, cy + k[2] * hh)
		minX, maxX = math.min(minX or X, X), math.max(maxX or X, X)
		minY, maxY = math.min(minY or Y, Y), math.max(maxY or Y, Y)
	end
	local T = Terrain.tile
	local x0, x1 = math.max(0, math.floor(32 - maxY / T)), math.min(63, math.floor(32 - minY / T))
	local y0, y1 = math.max(0, math.floor(32 - maxX / T)), math.min(63, math.floor(32 - minX / T))
	if (x1 - x0 + 1) * (y1 - y0 + 1) > limit then Terrain.HideAll(); f:SetAlpha(0); return end
	local sig = mapID .. ":" .. x0 .. ":" .. x1 .. ":" .. y0 .. ":" .. y1 .. ":" .. math.floor(W) .. ":" .. math.floor(H)
	if sig == Terrain.sig then return end
	Terrain.sig = sig
	local wanted = {}
	for tx = x0, x1 do
		for ty = y0, y1 do
			local file = tiles[tx * 64 + ty]
			if file then
				local key = tx * 64 + ty
				wanted[key] = true
				local tex = Terrain.active[key]
				if not tex then
					tex = table.remove(Terrain.pool) or f:CreateTexture(nil, "ARTWORK")
					if tex.SetSnapToPixelGrid then tex:SetSnapToPixelGrid(false) end
					if tex.SetTexelSnappingBias then tex:SetTexelSnappingBias(0) end
					tex:SetTexture(file, "CLAMP", "CLAMP", "LINEAR")
					if tex.SetDesaturation then tex:SetDesaturation(Terrain.desat) end
					tex:SetVertexColor(Terrain.tint[1], Terrain.tint[2], Terrain.tint[3], 1)
					Terrain.active[key] = tex
				end
				-- máscara de água do grupo de 8x8 blocos
				local mname, col, row = Terrain.WaterMaskName(tr.inst, tx, ty)
				local mask
				if mname and f.CreateMaskTexture then
					local mkey = mapID .. ":" .. col .. ":" .. row
					mask = Terrain.masks[mkey]
					if not mask then
						mask = f:CreateMaskTexture()
						mask:SetTexture(MASKS_LOD .. mname, "CLAMP", "CLAMP")
						Terrain.masks[mkey] = mask
					end
					local mn, mw = (32 - row * 8) * T, (32 - col * 8) * T
					local ma, mb = ToMap(tr, mn, mw)
					local mc, md = ToMap(tr, mn - 8 * T, mw - 8 * T)
					mask:ClearAllPoints()
					mask:SetPoint("TOPLEFT", f, "TOPLEFT", math.min(ma, mc) * W, -math.min(mb, md) * H)
					mask:SetSize(math.abs(mc - ma) * W, math.abs(md - mb) * H)
				end
				if tex.waterMask ~= mask then
					if tex.waterMask and tex.RemoveMaskTexture then tex:RemoveMaskTexture(tex.waterMask) end
					if mask and tex.AddMaskTexture then tex:AddMaskTexture(mask) end
					tex.waterMask = mask
				end
				local north, west = (32 - ty) * T, (32 - tx) * T
				local ua, va = ToMap(tr, north, west)
				local ub, vb = ToMap(tr, north - T, west - T)
				local l, r, t, b = math.min(ua, ub), math.max(ua, ub), math.min(va, vb), math.max(va, vb)
				tex:ClearAllPoints()
				tex:SetPoint("TOPLEFT", f, "TOPLEFT", l * W, -t * H)
				tex:SetSize((r - l) * W, (b - t) * H)
				tex:Show()
			end
		end
	end
	for key, tex in pairs(Terrain.active) do
		if not wanted[key] then tex:Hide(); Terrain.pool[#Terrain.pool + 1] = tex; Terrain.active[key] = nil end
	end
end

---------------------------------------------------------------------------
-- Janela do mapa: escala, mover e transparência
---------------------------------------------------------------------------
function Mod:ApplyWindow()
	if not Map or InCombatLockdown() then return end
	Map:SetScale(self.db.escala or 1)
	if self.db.mover and self.db.pos then
		local p = self.db.pos
		Map:ClearAllPoints()
		Map:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	end
end

local function SetupWindow()
	Map:SetMovable(true)
	Map:SetClampedToScreen(true)
	-- arrastar pela borda/título do próprio mapa (não cobre os botões do topo)
	Map:RegisterForDrag("LeftButton")
	Map:HookScript("OnDragStart", function()
		if Mod.db.mover and not InCombatLockdown() then Map:StartMoving() end
	end)
	Map:HookScript("OnDragStop", function()
		Map:StopMovingOrSizing()
		if not Mod.db.mover then return end
		local point, _, rel, x, y = Map:GetPoint()
		Mod.db.pos = { point, rel, x, y }
	end)
	Map:HookScript("OnShow", function()
		C_Timer.After(0, function() Mod:ApplyWindow() end)
	end)
	local fade = CreateFrame("Frame", nil, Map)
	fade:SetScript("OnUpdate", function()
		local a = Mod.db.transparenciaAndando or 1
		if a < 1 and IsPlayerMoving() and not Map:IsMouseOver() then
			Map:SetAlpha(a)
		else
			Map:SetAlpha(1)
		end
	end)
end

---------------------------------------------------------------------------
-- Coordenadas no minimapa
---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- Bússola no minimapa
---------------------------------------------------------------------------
local COMPASS = {
	pt = { "N", "NL", "L", "SL", "S", "SO", "O", "NO" },
	en = { "N", "NE", "E", "SE", "S", "SW", "W", "NW" },
	es = { "N", "NE", "E", "SE", "S", "SO", "O", "NO" },
}
local compass
local function SetupCompass()
	compass = CreateFrame("Frame", "MagraoBussola", Minimap)
	compass:SetAllPoints(Minimap)
	compass:SetFrameLevel(Minimap:GetFrameLevel() + 6)
	compass.letters = {}
	local names = COMPASS[M.lang] or COMPASS.pt
	for i = 1, 8 do
		local big = i % 2 == 1
		local t = compass:CreateFontString(nil, "OVERLAY", big and "GameFontNormal" or "GameFontNormalSmall")
		local font, size = t:GetFont()
		if font then t:SetFont(font, big and 13 or 9, "OUTLINE") end
		t:SetText(names[i])
		if i == 1 then t:SetTextColor(1, 0.25, 0.2) elseif big then t:SetTextColor(1, 0.85, 0.3) else t:SetTextColor(0.85, 0.85, 0.85, 0.85) end
		t.angle = (i - 1) * math.pi / 4
		compass.letters[i] = t
	end
	local GetCV = (C_CVar and C_CVar.GetCVar) or GetCVar
	local last
	local function Place()
		local rot = 0
		if GetCV and GetCV("rotateMinimap") == "1" then rot = M.SafeFacing() or 0 end
		local w = Minimap:GetWidth() or 140
		if last and math.abs(last[1] - rot) < 0.002 and last[2] == w then return end
		last = { rot, w }
		local r = w / 2 - 9
		for _, t in ipairs(compass.letters) do
			local a = t.angle + rot
			t:ClearAllPoints()
			-- 0 = norte (para cima); sentido horário
			t:SetPoint("CENTER", compass, "CENTER", math.sin(a) * r, math.cos(a) * r)
		end
	end
	compass:SetScript("OnUpdate", Place)
	Place()
	compass:SetShown(Mod.db.bussola)
end
Mod.SetupCompass = SetupCompass

-- o cliente mostra as próprias coordenadas do cursor no mapa: esconde para não repetir
local function HideNativeCoords()
	if not (Mod.db.coords and Map) then return end
	local function scan(frame, depth)
		if depth > 5 or not frame or not frame.GetRegions then return end
		for _, r in ipairs({ frame:GetRegions() }) do
			if r.GetObjectType and r:GetObjectType() == "FontString" and r:IsShown() and (not bar or r:GetParent() ~= bar) then
				local txt = r:GetText()
				local plain = type(txt) == "string" and txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
				if plain and plain:find("^%s*Cursor%s*:") then
					-- esconde o bloco inteiro do jogo (linhas do jogador e do cursor)
					local holder = r:GetParent()
					for _, rr in ipairs({ holder:GetRegions() }) do
						if rr.GetObjectType and rr:GetObjectType() == "FontString" then
							rr:SetAlpha(0)
							if not rr.magraoHooked then
								rr.magraoHooked = true
								hooksecurefunc(rr, "SetText", function(self) if Mod.db.coords and self:GetAlpha() > 0 then self:SetAlpha(0) end end)
							end
						end
					end
					Mod.nativeFound = true
				end
			end
		end
		for _, ch in ipairs({ frame:GetChildren() }) do
			if ch ~= bar then scan(ch, depth + 1) end
		end
	end
	scan(Map, 0)
	-- não achou dentro do mapa: procura nos quadros presos ao mapa (uma vez a cada 2 s)
	if not Mod.nativeFound and EnumerateFrames and GetTime() - (Mod.nativeScanAt or 0) > 2 then
		Mod.nativeScanAt = GetTime()
		local f = EnumerateFrames()
		local n = 0
		while f and n < 6000 do
			n = n + 1
			if f ~= bar and f.IsVisible and f:IsVisible() and f.GetRegions and f:GetNumRegions() > 0 and f:GetNumRegions() < 8 then
				local ok, isOver = pcall(f.IsObjectType, f, "Frame")
				if ok and isOver then scan(f, 5) end
			end
			f = EnumerateFrames(f)
		end
	end
end
Mod.HideNativeCoords = HideNativeCoords

-- área azul dos objetivos (pino da Blizzard)
local function HideQuestBlobs()
	if not (Map and Map.EnumeratePinsByTemplate) then return end
	local want = Mod.db.esconderAreaAzul and 0 or 1
	for _, tpl in ipairs({ "QuestBlobPinTemplate", "WorldQuestBlobPinTemplate" }) do
		local ok, iter = pcall(Map.EnumeratePinsByTemplate, Map, tpl)
		if ok and iter then
			for pin in iter do if pin:GetAlpha() ~= want then pin:SetAlpha(want) end end
		end
	end
end
Mod.HideQuestBlobs = HideQuestBlobs

---------------------------------------------------------------------------
-- Ícones no minimapa: os serviços e pontos da zona onde você está
---------------------------------------------------------------------------
local MiniPins = { list = {}, pins = {}, zone = nil }
Mod.MiniPins = MiniPins
-- diâmetro do minimapa em jardas, por nível de zoom (fora / dentro de prédios)
local MINI_OUT = { [0] = 466 + 2 / 3, 400, 333 + 1 / 3, 266 + 2 / 3, 200, 133 + 1 / 3 }
local MINI_IN = { [0] = 300, 240, 180, 120, 80, 50 }
local GetCV = (C_CVar and C_CVar.GetCVar) or GetCVar
local function Secret(v) return issecretvalue and issecretvalue(v) end
-- o jogo diz o raio exato quando pode; senão vale a tabela
local function Diameter(zoom, inside)
	local ok, r = pcall(C_Minimap and C_Minimap.GetViewRadius or function() end)
	if ok and not Secret(r) and type(r) == "number" and r > 0 then return r * 2 end
	return (inside and MINI_IN or MINI_OUT)[zoom] or 466
end

local function WorldOf(mapID, x, y)
	if not (C_Map.GetWorldPosFromMapPos and CreateVector2D) then return nil end
	local ok, inst, v = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
	if ok and v then return v.y, v.x, inst end -- oeste, norte (como a navegação)
end

local function PlayerWorldPos()
	return M.SafeWorld("player")
end

-- junta os pontos da zona atual (com posição no mundo)
function MiniPins.Build()
	wipe(MiniPins.list)
	local zone = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	MiniPins.zone = zone
	if not (zone and Mod.db.iconesMinimapa) then return end
	local ok, pois = pcall(CollectPOIs, zone)
	if not ok then return end
	for _, d in ipairs(pois or {}) do
		local wx, wy, inst = WorldOf(zone, d.x, d.y)
		if wx then MiniPins.list[#MiniPins.list + 1] = { d = d, wx = wx, wy = wy, inst = inst } end
	end
end

local function MiniPin(i)
	local p = MiniPins.pins[i]
	if p then return p end
	p = CreateFrame("Frame", nil, Minimap)
	p:SetSize(12, 12)
	p:SetFrameLevel(Minimap:GetFrameLevel() + 4)
	p.icon = p:CreateTexture(nil, "OVERLAY")
	p.icon:SetAllPoints()
	p:EnableMouse(true)
	p:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(self.d.title or "")
		if self.d.sub and self.d.sub ~= self.d.title then GameTooltip:AddLine(self.d.sub, 0.85, 0.85, 0.85, true) end
		if self.d.warn then GameTooltip:AddLine(self.d.warn, 1, 0.3, 0.3, true) end
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	MiniPins.pins[i] = p
	return p
end

function MiniPins.Update()
	local shown = 0
	if Mod.db.iconesMinimapa and Minimap:IsVisible() and #MiniPins.list > 0 then
		local px, py, pinst = PlayerWorldPos()
		if px then
			local zoom = Minimap:GetZoom() or 0
			local inside = GetCV and tonumber(GetCV("minimapInsideZoom") or "") == zoom and tonumber(GetCV("minimapZoom") or "") ~= zoom
			local diameter = Diameter(zoom, inside)
			local half = (Minimap:GetWidth() or 140) / 2
			local scale = half / (diameter / 2)
			local rot = 0
			if GetCV and GetCV("rotateMinimap") == "1" and GetPlayerFacing then
				local f = GetPlayerFacing()
				if f and not Secret(f) then rot = f end
			end
			local cs, sn = math.cos(rot), math.sin(rot)
			local size = 12 * (Mod.db.tamanhoIcones or 1)
			for _, e in ipairs(MiniPins.list) do
				if not (e.inst and pinst and e.inst ~= pinst) then
					-- tela: x para a direita (leste = -oeste), y para cima (norte)
					local sx, sy = -(e.wx - px) * scale, (e.wy - py) * scale
					if rot ~= 0 then sx, sy = sx * cs + sy * sn, sy * cs - sx * sn end
					if sx * sx + sy * sy <= (half - 5) ^ 2 then
						shown = shown + 1
						local p = MiniPin(shown)
						if p.d ~= e.d then
							p.d = e.d
							if e.d.kind == "voo" then
								if e.d.atlas and IsAtlas(e.d.atlas) then p.icon:SetAtlas(e.d.atlas) else p.icon:SetTexture("Interface\\TaxiFrame\\UI-Taxi-Icon-Green") end
							else
								SetIcon(p.icon, e.d.kind)
							end
							p.icon:SetDesaturated(e.d.enemy and true or false)
							if e.d.enemy then p.icon:SetVertexColor(1, 0.45, 0.45) else p.icon:SetVertexColor(1, 1, 1) end
						end
						p:SetSize(size, size)
						p:ClearAllPoints()
						p:SetPoint("CENTER", Minimap, "CENTER", sx, sy)
						p:Show()
					end
				end
			end
		end
	end
	for i = shown + 1, #MiniPins.pins do MiniPins.pins[i]:Hide() end
end

-- onde um ponto do mundo cai no minimapa (deslocamento do centro), ou nil se
-- está fora do minimapa. Para os outros módulos (ex.: mortes do grupo).
M.MapToWorld = WorldOf
function M.MinimapPoint(mapID, x, y)
	if not (Minimap and Minimap:IsVisible() and mapID and x) then return nil end
	local wx, wy, inst = WorldOf(mapID, x, y)
	local project = wx and M.MinimapProjector()
	if project then return project(wx, wy, inst) end
end
-- a mesma conta para vários pontos: devolve a função que leva do mundo ao minimapa
function M.MinimapProjector()
	if not (Minimap and Minimap:IsVisible()) then return nil end
	local px, py, pinst = PlayerWorldPos()
	if not px then return nil end
	local zoom = Minimap:GetZoom() or 0
	local inside = GetCV and tonumber(GetCV("minimapInsideZoom") or "") == zoom and tonumber(GetCV("minimapZoom") or "") ~= zoom
	local diameter = Diameter(zoom, inside)
	local half = (Minimap:GetWidth() or 140) / 2
	local scale = half / (diameter / 2)
	local rot = GetCV and GetCV("rotateMinimap") == "1" and M.SafeFacing() or 0
	local cs, sn = math.cos(rot), math.sin(rot)
	return function(wx, wy, inst)
		if inst and pinst and inst ~= pinst then return nil end
		local x, y = -(wx - px) * scale, (wy - py) * scale
		-- o mapa gira com você: a direção cresce para o oeste (sentido anti-horário)
		x, y = x * cs + y * sn, y * cs - x * sn
		return x, y, x * x + y * y <= (half - 5) ^ 2, half
	end
end

local function SetupMinimapPins()
	if not Minimap then return end
	local f = CreateFrame("Frame", nil, Minimap)
	local acc, rebuild = 0, 0
	f:SetScript("OnUpdate", function(_, e)
		acc, rebuild = acc + (e or 0), rebuild + (e or 0)
		if acc < 0.05 then return end
		acc = 0
		local zone = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		if zone ~= MiniPins.zone or rebuild > 10 then rebuild = 0; MiniPins.Build() end
		MiniPins.Update()
	end)
	M:On("ZONE_CHANGED_NEW_AREA", function() MiniPins.zone = nil end)
	M:On("ZONE_CHANGED", function() MiniPins.zone = nil end)
	M:On("ZONE_CHANGED_INDOORS", function() MiniPins.zone = nil end)
end

local function SetupMinimapCoords()
	local f = CreateFrame("Frame", nil, Minimap)
	f:SetSize(80, 16)
	-- o relógio do jogo fica nesse lugar quando está embaixo do minimapa
	local clock = TimeManagerClockButton
	local ct, mb = clock and clock:IsShown() and clock:GetTop(), Minimap:GetBottom()
	local low = ct and mb and math.abs(ct - mb) < 25
	f:SetPoint("TOP", low and clock or Minimap, "BOTTOM", 0, -2)
	f:SetFrameLevel(Minimap:GetFrameLevel() + 5)
	local t = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	t:SetPoint("CENTER")
	local elapsed = 0
	f:SetScript("OnUpdate", function(_, e)
		elapsed = elapsed + e
		if elapsed < 0.2 then return end
		elapsed = 0
		if not Mod.db.coordsMinimapa then t:SetText(""); return end
		local mapID = C_Map.GetBestMapForUnit("player")
		local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
		local x, y
		x, y = M.SafeXY(pos)
		if x and x > 0 then t:SetText((T("%.1f, %.1f")):format(x * 100, y * 100)) else t:SetText("") end
	end)
end

---------------------------------------------------------------------------
-- Busca de locais
---------------------------------------------------------------------------
-- sem T() aqui: o arquivo carrega antes de o idioma escolhido ser lido
local KIND = { [2] = "Continente", [3] = "Zona", [4] = "Masmorra", [5] = "Área", [6] = "Área" }
local mapEntries, zoneIDs, mapsBuilt, townsBuilt = {}, {}, false, false
local allEntries, dirty = {}, true

-- o cliente do Forever vem em inglês: indexa o nome traduzido E o original,
-- com e sem artigo, para "encruzilhada" e "crossroads" acharem o mesmo lugar
local function Keys(shown, english)
	local keys, seen = {}, {}
	local function put(s)
		if not s then return end
		local k = M.Norm(s)
		if k == "" or seen[k] then return end
		seen[k] = true
		keys[#keys + 1] = k
		local short = k:gsub("^(the|a|el|la) ", "")
		if short ~= "" and not seen[short] then seen[short] = true; keys[#keys + 1] = short end
	end
	put(shown)
	if english and english ~= shown then put(english) end
	return keys
end

local function MapName(id)
	local info = id and C_Map.GetMapInfo(id)
	if not info then return "?" end
	return M.PlaceName(info.name) or info.name
end

local function RawMapName(id)
	local info = id and C_Map.GetMapInfo(id)
	return info and info.name or nil
end

local function BuildMaps()
	if mapsBuilt then return end
	mapsBuilt = true
	local seen = {}
	for id = 1, 4000 do
		local info = C_Map.GetMapInfo(id)
		if info and info.name and info.name ~= "" and info.mapType and info.mapType >= 2 then
			local shown = M.PlaceName(info.name) or info.name
			local e = { name = shown, english = info.name, keys = Keys(shown, info.name), key = M.Norm(shown),
				kind = T(KIND[info.mapType] or "Mapa"),
				prio = (info.mapType == 3 and 0) or (info.mapType == 2 and 1) or 2, target = id, mapID = id }
			local parent = info.parentMapID
			if parent and parent > 0 and info.mapType ~= 2 then
				local pinfo = C_Map.GetMapInfo(parent)
				if pinfo then
					e.where = M.PlaceName(pinfo.name) or pinfo.name
					local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, id, parent)
					if ok and l and r > l and b > t and (r - l) < 0.999 then
						e.mapID, e.x, e.y = parent, (l + r) / 2, (t + b) / 2
						e.rect, e.rectMap = { l, r, t, b }, parent
					end
				end
			end
			local dk = e.key .. "|" .. (e.where or "")
			if not seen[dk] then seen[dk] = true; mapEntries[#mapEntries + 1] = e end
			if info.mapType == 3 then zoneIDs[#zoneIDs + 1] = id end
		end
	end
	dirty = true
end

local function Entries()
	BuildMaps()
	if not dirty then return allEntries end
	dirty = false
	wipe(allEntries)
	for _, e in ipairs(mapEntries) do allEntries[#allEntries + 1] = e end
	local seen = {}
	local function add(name, mapID, x, y, kind, prio, english)
		if M.BadPlace(name) or M.BadPlace(english) then return end
		local keys = Keys(name, english)
		-- sem o artigo: "A Encruzilhada" e "Encruzilhada" são um resultado só
		local dk = M.PlaceCore(name) .. "|" .. mapID
		if seen[dk] or keys[1] == "" then return end
		seen[dk] = true
		allEntries[#allEntries + 1] = { name = name, english = english, keys = keys, key = keys[1], kind = kind,
			prio = prio, mapID = mapID, target = mapID, x = x, y = y, where = MapName(mapID), sub = true }
	end
	-- vilas e cidades: pontos de voo e pontos de área do cliente, sem exigir visita
	if not townsBuilt then
		townsBuilt = true
		for _, mapID in ipairs(zoneIDs) do
			local list = {}
			TownsOf(mapID, list, mapID)
			for _, t in ipairs(list) do add(t[1], mapID, t[2], t[3], T("Vila/Cidade"), 0, t[4]) end
		end
	end
	-- masmorras e raides pelo nome (português ou inglês)
	local dungeons = M.MapPOI and M.MapPOI.dungeons
	if dungeons then
		for mapID, list in pairs(dungeons) do
			for _, d in ipairs(list) do
				if d.name and d.x and d.y then
					local raid = d.kind == "raid" or d.entrance == "raid"
					local kind = raid and T("Raide") or T("Masmorra")
					if d.minLevel then kind = kind .. " " .. d.minLevel .. "-" .. (d.maxLevel or d.minLevel) end
					add(M.PlaceName(d.name) or d.name, mapID, d.x, d.y, kind, 0, d.name)
				end
			end
		end
	end
	for k, v in pairs(Mod.db.explored) do
		local id = tonumber(k:match("^(%d+):"))
		if id then add(M.PlaceName(v[1]) or v[1], id, v[2], v[3], T("Sub-zona"), 0, v[1]) end
	end
	for k, v in pairs(Mod.db.visited) do
		local id = tonumber(k:match("^(%d+):"))
		if id then add(M.PlaceName(v[1]) or v[1], id, v[2], v[3], T("Visitado"), 1, v[1]) end
	end
	return allEntries
end

local scanning, scanDone = false, false
local function StartScan()
	if scanning or scanDone or not (C_MapExplorationInfo and C_MapExplorationInfo.GetExploredAreaIDsAtPosition and CreateVector2D) then return end
	BuildMaps()
	scanning = true
	local co = coroutine.create(function()
		local vec, calls, N = CreateVector2D(0, 0), 0, 40
		for _, mapID in ipairs(zoneIDs) do
			local zoneKey = M.Norm(MapName(mapID))
			local hits = {}
			for i = 0, N - 1 do
				for j = 0, N - 1 do
					local x, y = (i + 0.5) / N, (j + 0.5) / N
					vec:SetXY(x, y)
					local ids = C_MapExplorationInfo.GetExploredAreaIDsAtPosition(mapID, vec)
					if ids then
						for _, a in ipairs(ids) do
							local h = hits[a]
							if not h then h = { n = 0, sx = 0, sy = 0, pts = {} }; hits[a] = h end
							h.n, h.sx, h.sy = h.n + 1, h.sx + x, h.sy + y
							h.pts[#h.pts + 1] = x; h.pts[#h.pts + 1] = y
						end
					end
					calls = calls + 1
					if calls % 250 == 0 then coroutine.yield() end
				end
			end
			for a, h in pairs(hits) do
				local name = C_Map.GetAreaInfo(a)
				if name and name ~= "" and M.Norm(name) ~= zoneKey then
					local cx, cy = h.sx / h.n, h.sy / h.n
					local bx, by, bd = cx, cy, math.huge
					for p = 1, #h.pts, 2 do
						local d = (h.pts[p] - cx) ^ 2 + (h.pts[p + 1] - cy) ^ 2
						if d < bd then bx, by, bd = h.pts[p], h.pts[p + 1], d end
					end
					Mod.db.explored[mapID .. ":" .. a] = { name, bx, by }
				end
			end
			dirty = true
		end
	end)
	local f = CreateFrame("Frame")
	f:SetScript("OnUpdate", function(self)
		local ok = coroutine.resume(co)
		if not ok or coroutine.status(co) == "dead" then
			self:SetScript("OnUpdate", nil)
			scanning, scanDone, dirty = false, true, true
		end
	end)
end

local function RecordVisit()
	local sub = GetSubZoneText()
	if not sub or sub == "" then return end
	local mapID = C_Map.GetBestMapForUnit("player")
	local pos = mapID and C_Map.GetPlayerMapPosition(mapID, "player")
	local x, y
		x, y = M.SafeXY(pos)
	if not x or x == 0 then return end
	local k = mapID .. ":" .. sub
	if not Mod.db.visited[k] then
		Mod.db.visited[k] = { sub, x, y }
		dirty = true
	end
end

local function ScoreKey(k, q, spaced)
	if k == q then return 0 end
	if k:sub(1, #q) == q then return 1 end
	if k:find(spaced, 1, true) then return 2 end
	if k:find(q, 1, true) then return 3 end
end

local function Search(q)
	q = M.Norm(q)
	local res = {}
	if #q < 2 then return res end
	local spaced = " " .. q
	for _, e in ipairs(Entries()) do
		local best
		for _, k in ipairs(e.keys or { e.key }) do
			local s = ScoreKey(k, q, spaced)
			if s and (not best or s < best) then best = s end
		end
		if best then res[#res + 1] = { e = e, s = best } end
	end
	table.sort(res, function(a, b)
		if a.s ~= b.s then return a.s < b.s end
		if a.e.prio ~= b.e.prio then return a.e.prio < b.e.prio end
		return #a.e.name < #b.e.name
	end)
	return res
end

local function OpenMap()
	if not Map:IsShown() then
		if InCombatLockdown() then M.Print("saia do combate para abrir o mapa.") return end
		if ToggleWorldMap then ToggleWorldMap() else ShowUIPanel(Map) end
	end
end

local function IsAncestor(ancestor, child)
	local id = child
	for _ = 1, 8 do
		if not id or id <= 0 then return false end
		if id == ancestor then return true end
		local info = C_Map.GetMapInfo(id)
		id = info and info.parentMapID
	end
	return false
end

local function WantScale(c, mapID, e)
	local minS, maxS = Zoom.Limits(c, mapID)
	local info = C_Map.GetMapInfo(mapID)
	local t = info and info.mapType or 0
	-- continente/mundo sem ponto específico: mostra inteiro, não amplia
	if not e or not e.x then return minS end
	local mult = (t == 2 and 16) or (t >= 3 and 7) or 4
	if e.rect and e.rectMap == mapID and e.rect[2] > e.rect[1] then
		mult = math.max(mult, 0.85 / (e.rect[2] - e.rect[1]))
	end
	return clamp(minS * mult, minS, maxS)
end

local function Go(e)
	OpenMap()
	local c = Map.ScrollContainer
	if not c then return end
	Fly, Zoom.anim, Mod.restoreView = nil, nil, nil
	if Follow and Follow.SetOn then Follow.SetOn(false) end

	local shown = Map:GetMapID()
	local dest, x, y = e.mapID, e.x, e.y
	if not x then
		dest = e.target or e.mapID
		local info = C_Map.GetMapInfo(dest)
		if info then x, y = 0.5, 0.5 end
	end
	-- "um mapa só": se o mapa aberto já contém o lugar, voa dentro dele
	if Mod.db.mapaUnico and shown and shown ~= dest and IsAncestor(shown, dest) then
		local px, py = ProjectPoint(dest, x or 0.5, y or 0.5, shown)
		if px then dest, x, y = shown, px, py end
	end
	-- (não troca de mapa em combate: só voa dentro do mapa aberto)
	if shown and shown ~= dest and not InCombatLockdown() then
		local dinfo = C_Map.GetMapInfo(dest)
		local toChild = dinfo and dinfo.parentMapID == shown
		if not Zoom.Switch(c, dest, toChild) and Map:GetMapID() ~= dest then Map:SetMapID(dest) end
	end
	if e.x then
		SetPin("busca", { mapID = e.mapID, x = e.x, y = e.y, label = e.name, target = e.target, rect = e.rect, rectMap = e.rectMap })
	else
		SetPin("busca", nil)
	end
	if not x then return end
	-- o ponto fica guardado no mapa de origem: se o mapa aberto acabar sendo outro
	-- (mapa único, combate, o jogo trocou), ele é projetado no mapa que aparece
	local src = { mapID = dest, x = x, y = y, e = e, zoom = Mod.db.zoomBusca }
	Mod.FlyTo(src)
	-- o jogo às vezes mexe na vista logo depois de abrir/trocar: confirma de novo
	C_Timer.After(0.05, function() if Map:IsShown() then Mod.FlyTo(src) end end)
end

-- voa até o ponto (centro do mapa, com zoom no lugar)
function Mod.FlyTo(src)
	local c = Map.ScrollContainer
	local now = Map:GetMapID()
	if not (c and now and src) then return false end
	local x, y = ProjectPoint(src.mapID, src.x, src.y, now)
	if not x then return false end
	local scale = src.zoom and WantScale(c, now, src.e) or GetScale(c)
	Fly = { mapID = now, x = clamp(x, 0, 1), y = clamp(y, 0, 1), scale = scale, untilTime = GetTime() + 2.5, src = src }
	return true
end

local holder, box, list
local buttons, results, selected = {}, {}, 1

local function Highlight()
	for i, b in ipairs(buttons) do if i == selected then b:LockHighlight() else b:UnlockHighlight() end end
end

local function Choose(i)
	local r = results[i]
	if not r then return end
	list:Hide()
	box:ClearFocus()
	Go(r.e)
end

local function GetButton(i)
	if buttons[i] then return buttons[i] end
	local b = CreateFrame("Button", nil, list)
	b:SetHeight(18)
	b:SetPoint("TOPLEFT", 6, -6 - (i - 1) * 18)
	b:SetPoint("RIGHT", -6, 0)
	b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	b.info = b:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	b.info:SetPoint("RIGHT", -4, 0)
	b.name = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	b.name:SetPoint("LEFT", 4, 0)
	b.name:SetPoint("RIGHT", b.info, "LEFT", -6, 0)
	M.OneLine(b.name)
	b.name:SetJustifyH("LEFT")
	b:SetScript("OnClick", function() Choose(i) end)
	b:SetScript("OnEnter", function() selected = i; Highlight() end)
	buttons[i] = b
	return b
end

local function UpdateList()
	local text = box:GetText() or ""
	local all = Search(text)
	wipe(results)
	for i = 1, math.min(#all, 12) do results[i] = all[i] end
	if #results == 0 then
		for _, b in ipairs(buttons) do b:Hide() end
		if #M.Norm(text) >= 2 then list.empty:Show(); list:SetHeight(30); list:Show() else list:Hide() end
		return
	end
	list.empty:Hide()
	for i, r in ipairs(results) do
		local b = GetButton(i)
		b.name:SetText(r.e.name)
		b.info:SetText(r.e.where and (r.e.kind .. " · " .. r.e.where) or r.e.kind)
		b:Show()
	end
	for i = #results + 1, #buttons do buttons[i]:Hide() end
	selected = 1
	Highlight()
	list:SetHeight(12 + #results * 18)
	list:Show()
end

-- a lista abre para cima quando a caixa está na metade de baixo do mapa
local function PlaceList()
	if not (list and box) then return end
	local sc = Map.ScrollContainer
	local hb, st, sb = holder:GetBottom(), sc:GetTop(), sc:GetBottom()
	local up = not Mod.db.buscaPos
	if hb and st and sb then
		local ratio = holder:GetEffectiveScale() / sc:GetEffectiveScale()
		up = hb * ratio < (st + sb) / 2
	end
	list:ClearAllPoints()
	if up then list:SetPoint("BOTTOMLEFT", box, "TOPLEFT", -6, 2)
	else list:SetPoint("TOPLEFT", box, "BOTTOMLEFT", -6, -2) end
end

function Mod.ApplySearchPos()
	if not holder then return end
	holder:ClearAllPoints()
	local p = Mod.db.buscaPos
	if p then
		holder:SetPoint("TOPLEFT", Map.ScrollContainer, "TOPLEFT", p[1], p[2])
	else
		-- canto de baixo à esquerda, acima das coordenadas do jogo e da barra de
		-- baixo (em cima ficam as opções do mapa e os botões)
		holder:SetPoint("BOTTOMLEFT", Map.ScrollContainer, "BOTTOMLEFT", 12, 56)
	end
	PlaceList()
end

local function CreateSearch()
	local sc = Map.ScrollContainer
	holder = CreateFrame("Frame", "MagraoMapSearch", Map)
	holder:SetSize(230, 22)
	holder:SetFrameStrata("HIGH")
	holder:SetFrameLevel(sc:GetFrameLevel() + 1000)
	holder:SetMovable(true)
	-- posição antiga (em cima, sobre uma opção do mapa): volta para o novo lugar uma vez
	if not Mod.db.buscaPosV3 then Mod.db.buscaPosV3 = true; Mod.db.buscaPos = nil end
	-- fundo escuro: a caixa fica legível em cima do terreno claro
	local bg = holder:CreateTexture(nil, "BACKGROUND")
	bg:SetPoint("TOPLEFT", -6, 3)
	bg:SetPoint("BOTTOMRIGHT", 3, -3)
	bg:SetColorTexture(0, 0, 0, 0.75)
	box = CreateFrame("EditBox", "MagraoMapSearchBox", holder, "SearchBoxTemplate")
	box:SetAllPoints()
	box:SetAutoFocus(false)
	box:SetMaxLetters(60)
	if box.Instructions then box.Instructions:SetText(T("Buscar local ou masmorra...")) end
	list = CreateFrame("Frame", nil, holder, "BackdropTemplate")
	list:SetWidth(340)
	Mod.ApplySearchPos()
	list:SetFrameLevel(holder:GetFrameLevel() + 10)
	list:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	list:SetBackdropColor(0, 0, 0, 0.92)
	list.empty = list:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	list.empty:SetPoint("LEFT", 10, 0)
	list.empty:SetText(T("Nada encontrado"))
	list:Hide()
	box:HookScript("OnTextChanged", UpdateList)
	box:HookScript("OnEditFocusGained", function() StartScan(); PlaceList(); UpdateList() end)
	box:HookScript("OnEscapePressed", function() list:Hide() end)
	box:SetScript("OnEnterPressed", function() Choose(selected) end)
	box:SetScript("OnArrowPressed", function(_, key)
		if #results == 0 then return end
		if key == "DOWN" then selected = selected % #results + 1 elseif key == "UP" then selected = (selected - 2) % #results + 1 end
		Highlight()
	end)
	box:RegisterForDrag("LeftButton")
	box:SetScript("OnDragStart", function() if IsAltKeyDown() then holder:StartMoving() end end)
	box:SetScript("OnDragStop", function()
		holder:StopMovingOrSizing()
		local l, t, sl, st = holder:GetLeft(), holder:GetTop(), sc:GetLeft(), sc:GetTop()
		if l and sl then
			local ratio = holder:GetEffectiveScale() / sc:GetEffectiveScale()
			Mod.db.buscaPos = { l * ratio - sl, t * ratio - st }
		end
		Mod.ApplySearchPos()
	end)
	Map:HookScript("OnHide", function() list:Hide(); box:ClearFocus() end)
end

function M.MapSearchCommand(text)
	if not Mod.active or not Map then return end
	OpenMap()
	if not text or text == "" then
		if box then box:SetFocus() end
		return
	end
	local res = Search(text)
	if res[1] then Go(res[1].e) else M.Print("nenhum local encontrado para \"%s\".", text) end
end

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
function Mod:OnOptionChanged(key)
	MiniPins.zone = nil -- ícones do minimapa refeitos com as opções novas
	if key == "botaoCompartilhar" and Mod.UpdateShareButton then Mod.UpdateShareButton() end
	if key == "revelar" or key == "corRevelar" then self:RefreshReveal(); if Map and Map:IsShown() then Detail.Build() end
	elseif key == "modoMapa" or key == "sombraMapa" or key == "botaoModo" then if Mod.Fog then Mod.Fog.Refresh() end
	elseif key == "terreno" or key == "terrenoSempre" then Terrain.HideAll(); Terrain.Update()
	elseif key == "mapaUnico" then if Map and Map:IsShown() then Detail.Build() end; RefreshPOIs()
	elseif key == "escala" then self:ApplyWindow()
	elseif key == "nomesZonas" or key == "niveis" or key == "nomesVilas" then RefreshLabels(); RefreshPOIs()
	elseif key == "arrastarZonas" then if Map and Map.ScrollContainer.CalculateScrollExtents then Map.ScrollContainer:CalculateScrollExtents() end
	elseif key == "bussola" then if compass then compass:SetShown(self.db.bussola) end
	elseif key == "esconderAreaAzul" then HideQuestBlobs()
	elseif key == "botaoEu" then if Follow.button then Follow.button:SetShown(self.db.botaoEu); M.LayoutMapButtons() end
	else RefreshPOIs() end
end

-- mapa de caverna/masmorra onde você está (tipo 4 = masmorra, 6 = mapa solto),
-- ou nil quando o jogo não tem mapa próprio para o lugar
function Mod.PlayerCaveMap()
	local id = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local info = id and C_Map.GetMapInfo(id)
	if info and (info.mapType == 4 or info.mapType == 6) then return id end
end

-- Dentro da instância, o DungeonJournal cuida do mapa e dos andares.
local function InDungeon()
	if not GetInstanceInfo then return false end
	local _, kind = GetInstanceInfo()
	return kind == "party" or kind == "raid"
end

-- Só acompanha uma vez na chegada. O jogador continua livre para explorar
-- o mapa depois, mesmo com a opção de lembrar a vista ligada.
function Follow.Arrive()
	if not Mod.db.seguirViagem then Follow.arrival = nil; return end
	if not Follow.arrival or not Map or not Map:IsShown() or InCombatLockdown() or InDungeon() or QuestDetailsOpen() then return end
	local here = C_Map.GetBestMapForUnit("player")
	if M.IsSecret(here) or not here or not PlayerXY(here) then return end
	Follow.arrival = nil
	Mod.restoreView, Mod.lastView, Mod.beforeDetails, Fly, Zoom.anim = nil, nil, nil, nil, nil
	Follow.Center(true)
end

function M.MapArrival()
	if not Mod.active or not Mod.db.seguirViagem then return end
	Mod.lastView, Mod.restoreView, Mod.beforeDetails = nil, nil, nil
	Follow.arrival = true
end

local function CheckTravel()
	if InDungeon() then return end
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if M.IsSecret(here) or not here then return end
	local _, cont = ZoneAndContinent(here)
	local info = not cont and C_Map.GetMapInfo(here)
	if info and info.mapType == 2 then cont = here end
	if not cont then return end
	if Follow.continent and Follow.continent ~= cont then M.MapArrival() end
	Follow.continent = cont
end

-- Ícones do mapa em combate. O addon troca o mapa (SetMapID, mapa único, zoom) fora
-- de combate e isso deixa os ícones do jogo "marcados" (taint). Abrindo o mapa em
-- combate, o jogo prepara os ícones com SetPassThroughButtons e SetPropagateMouseClicks,
-- que são proibidas para addon em combate: aparecia "A ação falhou devido a um AddOn"
-- (visto pelo /magraobloqueio). Só durante o combate essas duas viram "não faz nada"
-- em cada ícone; quando o combate acaba voltam a ser as do jogo. Elas só decidem se o
-- clique no ícone passa para o mapa, então nada some da tela.
local PinGuard = { patched = setmetatable({}, { __mode = "k" }) }
local GUARDED = { "SetPassThroughButtons", "SetPropagateMouseClicks" }
local function Noop() end
local function Guard(pin)
	if type(pin) ~= "table" or PinGuard.patched[pin] then return end
	PinGuard.patched[pin] = true
	for _, name in ipairs(GUARDED) do pin[name] = Noop end
end
function PinGuard.EachPin(fn)
	if not (Map and type(Map.pinPools) == "table") then return end
	for _, pool in pairs(Map.pinPools) do
		if type(pool) == "table" then
			-- ativos e guardados: o jogo reaproveita os guardados ao abrir o mapa
			if pool.EnumerateActive then pcall(function() for a, b in pool:EnumerateActive() do fn(type(a) == "table" and a or b) end end) end
			if pool.EnumerateInactive then pcall(function() for a, b in pool:EnumerateInactive() do fn(type(a) == "table" and a or b) end end) end
			if type(pool.inactiveObjects) == "table" then
				for a, b in pairs(pool.inactiveObjects) do fn(type(a) == "table" and a or b) end
			end
		end
	end
end
function PinGuard.On() PinGuard.EachPin(Guard) end
function PinGuard.Off()
	for pin in pairs(PinGuard.patched) do
		for _, name in ipairs(GUARDED) do pin[name] = nil end -- volta a função do jogo
	end
	wipe(PinGuard.patched)
end
function PinGuard.Setup()
	M:On("PLAYER_REGEN_DISABLED", PinGuard.On)
	M:On("PLAYER_REGEN_ENABLED", PinGuard.Off)
	-- ícone novo criado em combate: protegido para as próximas vezes que for usado
	if type(Map.AcquirePin) == "function" then
		hooksecurefunc(Map, "AcquirePin", function() if InCombatLockdown() then PinGuard.On() end end)
	end
	-- o AcquirePin já chama as funções proibidas antes de terminar, então o gancho acima
	-- chega tarde para um ícone recém-criado. O jogo chama MarkCanvasDirty no meio dele,
	-- depois de pegar o ícone e antes de OnAcquired: é ali que o ícone novo é protegido.
	local canvas = Map.ScrollContainer
	if canvas and type(canvas.MarkCanvasDirty) == "function" then
		hooksecurefunc(canvas, "MarkCanvasDirty", function() if InCombatLockdown() then PinGuard.On() end end)
	end
	if InCombatLockdown() then PinGuard.On() end
end
Mod.PinGuard = PinGuard

-- Mapa pedido por outro addon (Dungeon Journal, raros...): a marca dele só existe na
-- zona pedida, então o "um mapa só" e a vista guardada não podem tirar o mapa de lá.
-- O pedido é reconhecido pela pilha de chamadas (um addon que não é o Magrão).
local function AskedByOther()
	if not debugstack then return false end
	local ok, stack = pcall(debugstack, 2)
	if not ok or type(stack) ~= "string" then return false end
	for name in stack:gmatch("AddOns[/\\]([^/\\%]:]+)") do
		if name ~= "MagraoCommunityAddon" and not name:find("^Blizzard_") then return true end
	end
	return false
end

local function WatchOtherAddons()
	hooksecurefunc(Map, "SetMapID", function(_, id)
		if Zoom.converting or not AskedByOther() then return end
		Mod.otherMap = id
		Mod.restoreView, Mod.restoreUntil, Follow.arrival, Zoom.anim, Fly = nil, nil, nil, nil, nil
	end)
end

local initialized = false
local function InitMap()
	if initialized then return true end
	Map = WorldMapFrame
	if not Map or not Map.ScrollContainer then return false end
	initialized = true
	-- cada parte isolada: se uma falhar, as outras continuam (e o erro aparece uma vez no chat)
	local function Safe(name, fn, ...)
		local ok, err = pcall(fn, ...)
		if not ok then M.Print("|cffff4040mapa: falha em %s:|r %s", name, tostring(err)) end
	end
	Safe("icones em combate", PinGuard.Setup)
	Safe("outros addons", WatchOtherAddons)
	Safe("barra", CreateCoordsBar)
	if Mod.db.busca then Safe("busca", CreateSearch) end
	Safe("janela", SetupWindow)
	Safe("minimapa", SetupMinimapCoords)
	Safe("icones do minimapa", SetupMinimapPins)
	if Minimap and not compass then Safe("bussola", SetupCompass) end
	Safe("rodinha", SetupWheel)
	if Map:IsShown() then Safe("revelar", HookReveal) end -- senão é feito ao abrir o mapa
	if Map.OnMapChanged then
		hooksecurefunc(Map, "OnMapChanged", function()
			if Mod.otherMap and Map:GetMapID() ~= Mod.otherMap then Mod.otherMap = nil end
			if Mod.db.mapaContinuo and not InDungeon() and not Zoom.converting and not QuestDetailsOpen() and not InCombatLockdown() then
				local id = Map:GetMapID()
				local info = id and C_Map.GetMapInfo(id)
				local t = info and info.mapType or 0
				if t == 3 or t == 5 then
					local _, cont = ZoneAndContinent(id)
					if cont then
						C_Timer.After(0, function()
							if Map:GetMapID() ~= id or Mod.otherMap == id or InDungeon() or Zoom.converting or QuestDetailsOpen() or InCombatLockdown() then return end
							Zoom.converting = true
							Zoom.anim = nil
							pcall(Zoom.Switch, Map.ScrollContainer, cont, false)
							Zoom.converting = false
						end)
					end
				end
			end
			poiFade = GetTime()
			pcall(HookReveal)
			Terrain.HideAll()
			Detail.Build()
			RefreshPOIs()
			RefreshLabels()
		end)
	end
	local updater = CreateFrame("Frame", nil, Map.ScrollContainer)
	updater:SetScript("OnUpdate", function(_, e) PositionPOIs(e); PositionLabels(); FadeLabels(e) end)
	Map:HookScript("OnShow", function() poiFade = GetTime() end)
	Safe("onde estou", CreateFollowButton)
	if Mod.Fog then Safe("onde passei", Mod.Fog.Setup) end
	Safe("compartilhar missoes", function()
		local sc = Map.ScrollContainer
		local b = CreateFrame("Button", "MagraoMapaCompartilhar", Map, "UIPanelButtonTemplate")
		b:SetSize(150, 22)
		b:SetFrameStrata("HIGH")
		b:SetFrameLevel(sc:GetFrameLevel() + 1000)
		local eu = _G.MagraoMapaEuBotao
		if eu then b:SetPoint("LEFT", eu, "RIGHT", 4, 0) else b:SetPoint("TOPLEFT", sc, "TOPLEFT", 450, -8) end
		b:SetText(T("Compartilhar missões"))
		b:SetScript("OnClick", function(self) if M.ShowShareMenu then M.ShowShareMenu(self) elseif M.ShareAllQuests then M.ShareAllQuests() end end)
		M.MapTip(b, T("Manda as missões para o grupo. Você escolhe a região."))
		-- sozinho o botão não serve para nada: só aparece em grupo
		local function Upd()
			b:SetShown(Mod.db.botaoCompartilhar and IsInGroup and IsInGroup() and true or false)
			M.LayoutMapButtons()
		end
		Mod.UpdateShareButton = Upd
		-- abandonar várias missões: só com a opção ligada (aba Missões)
		local ab = CreateFrame("Button", "MagraoMapaAbandonar", Map, "UIPanelButtonTemplate")
		ab:SetHeight(22)
		ab:SetFrameStrata("HIGH")
		ab:SetFrameLevel(b:GetFrameLevel())
		ab:SetText(T("Abandonar missões"))
		ab:SetScript("OnClick", function() if M.ShowAbandon then M.ShowAbandon() end end)
		function M.UpdateAbandonButton()
			local q = M.byKey.missoes
			ab:SetShown(q and q.active and q.db.abandonar and true or false)
			M.LayoutMapButtons()
		end
		Map:HookScript("OnShow", M.UpdateAbandonButton)
		M.UpdateAbandonButton()
		M:On("GROUP_ROSTER_UPDATE", Upd)
		Map:HookScript("OnShow", Upd)
		Upd()
	end)
	-- detalhes da missão: o jogo leva o mapa até a zona da missão e FECHA a página
	-- se o mapa mudar de novo. Então, com a página aberta, o addon não mexe no mapa;
	-- quando a pessoa volta para a lista (ou fecha o mapa), devolve a vista de antes.
	local function RestoreView(v, onlyIfMoved)
		local c = Map.ScrollContainer
		if Map:GetMapID() ~= v.mapID and not InCombatLockdown() then
			Zoom.converting = true
			pcall(Map.SetMapID, Map, v.mapID)
			Zoom.converting = false
		end
		if Map:GetMapID() == v.mapID then
			local x, y = GetScroll(c)
			if onlyIfMoved and math.abs(GetScale(c) / v.scale - 1) < 0.002 and math.abs(x - v.x) < 1e-4 and math.abs(y - v.y) < 1e-4 then return end
			Zoom.anim = nil
			pcall(Zoom.Apply, c, v.scale, v.x, v.y)
		end
	end
	local function KeepView(id)
		-- clicar na missão já põe a seta nela (uma vez por clique)
		if Mod.db.marcarAoClicar and M.FollowQuest and type(id) == "number" and not (M.QuestFollowing and M.QuestFollowing() == id) then
			pcall(M.FollowQuest, id)
		end
		-- janela própria: fecha a página do jogo, o mapa volta e os detalhes vão para a janela
		if Mod.db.janelaDetalhes and M.ShowQuestWindow and type(id) == "number" and not InCombatLockdown()
			and not (M.questWindowNative and GetTime() < M.questWindowNative) then
			-- tudo na mesma hora do clique (antes de a tela ser desenhada): o mapa
			-- não chega a aparecer na zona da missão, então não pisca
			local v = Mod.beforeDetails or Mod.liveView
			Mod.beforeDetails = nil
			local qf = QuestMapFrame
			if qf and qf.DetailsFrame and qf.DetailsFrame:IsShown() then
				if type(QuestMapFrame_ReturnFromQuestDetails) == "function" then pcall(QuestMapFrame_ReturnFromQuestDetails)
				elseif type(QuestMapFrame_CloseQuestDetails) == "function" then pcall(QuestMapFrame_CloseQuestDetails)
				elseif type(qf.DetailsFrame.BackButton) == "table" and qf.DetailsFrame.BackButton.Click then pcall(qf.DetailsFrame.BackButton.Click, qf.DetailsFrame.BackButton) end
			end
			detailsUntil = 0
			if v and Map:IsShown() then
				RestoreView(v)
				-- se o jogo ainda mexer no zoom logo depois, devolve de novo
				C_Timer.After(0, function() if not QuestDetailsOpen() then RestoreView(v, true) end end)
			end
			M.ShowQuestWindow(id)
			return
		end
		detailsUntil = GetTime() + 1.5
		if not Mod.beforeDetails and Mod.liveView then Mod.beforeDetails = Mod.liveView end
	end
	local back = CreateFrame("Frame", nil, Map.ScrollContainer)
	back:SetScript("OnUpdate", function()
		local v = Mod.beforeDetails
		if not v or QuestDetailsOpen() then return end
		Mod.beforeDetails = nil
		if not (Mod.db.manterNaMissao and Map:IsShown()) or InCombatLockdown() then return end
		RestoreView(v)
	end)
	for _, fn in ipairs({ "QuestMapFrame_ShowQuestDetails", "QuestMapFrame_OpenToQuestDetails" }) do
		if type(_G[fn]) == "function" then hooksecurefunc(fn, KeepView) end
	end
	-- bolinha da missão na lista do mapa (o botão que destaca a missão): segue também
	local function FollowFromPOI(id)
		if not (Mod.db.marcarAoClicar and M.FollowQuest and type(id) == "number" and id > 0) then return end
		if M.QuestFollowing and M.QuestFollowing() == id then return end
		pcall(M.FollowQuest, id)
	end
	if type(QuestPOIButton_OnClick) == "function" then
		hooksecurefunc("QuestPOIButton_OnClick", function(self) FollowFromPOI(self and self.questID) end)
	end
	-- cliente novo: a bolinha troca a missão destacada; vale só se o clique foi na
	-- lista de missões do mapa (destaque trocado por outro motivo não segue nada)
	M:On("SUPER_TRACKING_CHANGED", function()
		local qf = QuestMapFrame
		if not (qf and qf:IsVisible() and qf:IsMouseOver()) then return end
		local id = C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID and C_SuperTrack.GetSuperTrackedQuestID()
		FollowFromPOI(id)
	end)
	-- clique esquerdo: o jogo abre a região sob o cursor; com zoom ou dentro de
	-- uma zona isso leva para onde você não quer. Bloqueia nesses casos.
	if Map.AddCanvasClickHandler then
		Map:AddCanvasClickHandler(function(_, button)
			-- botão direito em cima da sua marcação: só apaga, o mapa não sobe
			if button == "RightButton" and ((M.NavMarkerUnderMouse and M.NavMarkerUnderMouse()) or POIUnderMouse()) then return true end
			-- clique num ícone do addon: marca, não troca de mapa
			if button == "LeftButton" and Mod.db.cliqueIcones and POIUnderMouse() then return true end
			if button ~= "LeftButton" or not Mod.db.cliqueSeguro then return false end
			if IsControlKeyDown() or IsShiftKeyDown() or IsAltKeyDown() then return false end
			local info = C_Map.GetMapInfo(Map:GetMapID())
			if info and (info.mapType or 0) >= 3 then return true end
			if Mod.db.mapaContinuo and info and info.mapType == 2 then return true end
			local c = Map.ScrollContainer
			local minS = c.GetScaleForMinZoom and c:GetScaleForMinZoom() or 1
			if GetScale(c) > minS * 1.15 then return true end
			return false
		end, 10000)
	end
	local scanAcc = 0
	local scanner = CreateFrame("Frame", nil, Map.ScrollContainer)
	scanner:SetScript("OnUpdate", function(_, e)
		scanAcc = scanAcc + (e or 0)
		if scanAcc < 0.25 then return end
		scanAcc = 0
		HideQuestBlobs()
		if Map.ScrollContainer:IsMouseOver() then HideNativeCoords() end
	end)
	Map:HookScript("OnShow", function()
		pcall(HookReveal); Detail.Build(); RefreshPOIs(); RefreshLabels()
		-- volta para onde o mapa estava quando foi fechado
		local v = Mod.lastView
		if InDungeon() then Mod.restoreUntil, Mod.restoreView = nil, nil; return end
		CheckTravel()
		if Follow.arrival and Mod.db.seguirViagem then return end
		local cave = Mod.PlayerCaveMap()
		if cave then
			C_Timer.After(0, function()
				if Map:IsShown() and Map:GetMapID() ~= cave and not Mod.otherMap and not InDungeon() and not InCombatLockdown() then
					Zoom.converting = true
					pcall(Map.SetMapID, Map, cave)
					Zoom.converting = false
				end
			end)
		end
		if Mod.db.lembrarVista and v and not cave and not InCombatLockdown() then
			-- o jogo zera o zoom logo depois de abrir (e anima até lá): por meio
			-- segundo, reaplica a vista guardada se ele mexer
			Mod.restoreUntil = GetTime() + 0.6
			Mod.restoreView = v
		end
	end)
	Map:HookScript("OnHide", function()
		local c = Map.ScrollContainer
		local id = Map:GetMapID()
		local info = id and C_Map.GetMapInfo(id)
		if Mod.beforeDetails then
			-- fechou com a página da missão aberta: reabre onde estava antes dela
			Mod.lastView, Mod.beforeDetails = OnContinent(Mod.beforeDetails), nil
		elseif InDungeon() or (info and (info.mapType == 4 or info.mapType == 6)) then
			-- mapa de masmorra: não vira a "vista guardada" de lá de fora
		elseif Mod.otherMap then
			-- zona aberta por outro addon: reabre onde você tinha parado
		elseif id and c then
			local x, y = GetScroll(c)
			Mod.lastView = OnContinent({ mapID = id, scale = GetScale(c), x = x, y = y })
		end
		Mod.otherMap = nil
	end)
	Map:HookScript("OnHide", function() Follow.SetOn(false) end)
	Map:HookScript("OnHide", function() Detail.Hide(); Terrain.HideAll() end)
	M:On("MAP_EXPLORATION_UPDATED", function() if Map:IsShown() then Detail.Build() end end)
	return true
end

function Mod:OnLoad()
	-- o jogo já mostra coordenadas no mapa e embaixo do minimapa: as nossas ficam
	-- desligadas para não repetir (dá para ligar de novo nas opções)
	if not self.db.semCoordsDuplicadas then
		self.db.semCoordsDuplicadas = true
		self.db.coords = false
		self.db.coordsMinimapa = false
	end
	-- /magraodiag: mostra no chat o que o addon está achando (para corrigir no jogo)
	SLASH_MAGRAODIAG1 = "/magraodiag"
	SlashCmdList.MAGRAODIAG = function()
		local mapID = Map and Map:GetMapID()
		local list = {}
		if mapID then
			TownsOf(mapID, list, mapID)
			local info = C_Map.GetMapInfo(mapID)
			if info and info.mapType == 2 and C_Map.GetMapChildrenInfo then
				for _, z in ipairs(C_Map.GetMapChildrenInfo(mapID, 3) or {}) do TownsOf(z.mapID, list, mapID) end
			end
		end
		-- todos os pontos de área do mapa aberto, com o tipo de ícone de cada um
		local raw, kinds = 0, {}
		if mapID and C_AreaPoiInfo and C_AreaPoiInfo.GetAreaPOIForMap then
			local ok, ids = pcall(C_AreaPoiInfo.GetAreaPOIForMap, mapID)
			for _, id in ipairs(ok and ids or {}) do
				raw = raw + 1
				local i = C_AreaPoiInfo.GetAreaPOIInfo(mapID, id)
				if i and #kinds < 6 then kinds[#kinds + 1] = tostring(i.name) .. "=" .. tostring(i.textureIndex) .. "/" .. tostring(i.atlasName) end
			end
		end
		M.Print("diag mapa %s: vilas achadas %d, pontos de área %d (%s), rótulos ativos %d", tostring(mapID), #list, raw, table.concat(kinds, "; "), townsUsed)
		M.Print("diag mapa de voo: novo %s, antigo %s, nomes %d, posições do antigo conferem %s",
			tostring(_G.FlightMapFrame ~= nil), tostring(_G.TaxiFrame ~= nil), #Flight.nodeLabels, tostring(Flight.taxiAligned))
		-- onde você está: o jogo tem mapa próprio para este lugar (caverna, masmorra)?
		local best = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		local bi = best and C_Map.GetMapInfo(best)
		local art = best and C_Map.GetMapArtID and C_Map.GetMapArtID(best)
		M.Print("diag lugar: %s / %s, mapa do jogo %s (%s, tipo %s, arte %s), mapa aberto %s",
			tostring(GetZoneText and GetZoneText()), tostring(GetSubZoneText and GetSubZoneText()), tostring(best),
			tostring(bi and bi.name), tostring(bi and bi.mapType), tostring(art), tostring(mapID))
		local mm = M.byKey and M.byKey.mapaMissoes
		if mm and mm.wanted then
			local n = 0
			for _ in pairs(mm.wanted) do n = n + 1 end
			local plates = C_NamePlate and C_NamePlate.GetNamePlates and #C_NamePlate.GetNamePlates() or -1
			local marked, ids = 0, {}
			for _, plate in ipairs(C_NamePlate and C_NamePlate.GetNamePlates and C_NamePlate.GetNamePlates() or {}) do
				if plate.magraoQuest and plate.magraoQuest:IsShown() then marked = marked + 1 end
				local unit = plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit)
				local id = unit and mm.NpcID(unit)
				if id and #ids < 5 then ids[#ids + 1] = id .. (mm.wanted[id] and "*" or "") end
			end
			local tgt = UnitExists("target") and mm.NpcID and mm.NpcID("target")
			M.Print("diag missões: procurados %d, placas %d, com ícone %d, ids nas placas %s, alvo %s", n, plates, marked, table.concat(ids, ","), tgt and (tgt .. (mm.wanted[tgt] and T(" (da missão)") or T(" (não é da missão)"))) or T("nenhum"))
		end
		if M.DiagLeilao then pcall(M.DiagLeilao) end
	end
	SLASH_MAGRAOTERRENO1 = "/terreno"
	SlashCmdList.MAGRAOTERRENO = function() Terrain.Debug() end
	SLASH_MAGRAOMAPA1 = "/mapa"
	SlashCmdList.MAGRAOMAPA = M.MapSearchCommand
	SetupLearning()
	-- mapa de voo: nomes sempre visíveis e zonas com nível
	Flight.Setup()
	if not InitMap() then
		-- o mapa da Blizzard ainda não carregou: tenta de novo quando carregar
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then InitMap() end end)
		M:On("PLAYER_LOGIN", InitMap)
	end
end

function Mod:OnLogin()
	CheckTravel()
	local function Travel()
		CheckTravel()
		-- O mapa e a posição podem demorar a chegar após a tela de carga.
		C_Timer.After(0.5, CheckTravel)
		C_Timer.After(2, CheckTravel)
	end
	M:On("PLAYER_ENTERING_WORLD", Travel)
	M:On("ZONE_CHANGED_NEW_AREA", Travel)
	M:On("PLAYER_REGEN_ENABLED", function() CheckTravel(); Follow.Arrive() end)
	-- a Blizzard pode trocar o script da rodinha depois do login: reforça
	C_Timer.After(3, function() if Map and Map.ScrollContainer then Map.ScrollContainer:EnableMouseWheel(true) end end)
	M:On("ZONE_CHANGED", RecordVisit)
	M:On("ZONE_CHANGED_INDOORS", RecordVisit)
	M:On("ZONE_CHANGED_NEW_AREA", RecordVisit)
	C_Timer.After(10, StartScan)
	C_Timer.After(2, RecordVisit)
end

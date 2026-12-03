-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Chat e anúncio
-- De propósito não troca funções do chat, não filtra mensagens e não prende teclas:
-- mexer nelas "contamina" o chat do jogo. Só usa ajustes do próprio jogo e lê o que
-- já está na tela. O anúncio nunca sai sozinho: cada envio é um clique do jogador.
local _, M = ...
local T = M.T

local Mod = M:NewModule("chat", T("Chat"), {
	enabled = true,
	hora = "manter", classe = "manter", rodinha = "manter", fonte = 0, sumir = "manter",
	nome = false, nomeSom = true, palavras = "",
	linkar = true, mensagens = {}, botoes = true, canais = true, canaisVer = { geral = true, comercio = true, grupoProcura = true, guilda = true, grupo = true, dizer = true, gritar = false }, lembrar = false, texto = "", canal = "grupoProcura", minutos = 10,
})
Mod.description = T("Aparência do chat, copiar texto, aviso quando falam de você e um anúncio com lembrete, sempre com o seu clique.")

local KEEP = { "manter", "Como está no jogo" }
local CHANNELS = {
	{ "grupoProcura", "Procurar grupo" }, { "geral", "Geral" }, { "comercio", "Comércio" },
	{ "guilda", "Guilda" }, { "grupo", "Grupo" },
}

Mod.options = {
	{ type = "header", text = "Aparência" },
	{ type = "cycle", key = "hora", label = "Hora nas mensagens", values = { KEEP, { "none", "Sem hora" }, { "%H:%M ", "18:30" }, { "%H:%M:%S ", "18:30:15" } } },
	{ type = "cycle", key = "classe", label = "Nome na cor da classe", values = { { "manter", "Como está no jogo" }, { "0", "Ligado" }, { "1", "Desligado" } } },
	{ type = "cycle", key = "sumir", label = "Texto some com o tempo", values = { { "manter", "Como está no jogo" }, { "sim", "Ligado" }, { "nao", "Desligado" } } },
	{ type = "cycle", key = "rodinha", label = "Rolar o chat com a rodinha", values = { { "manter", "Como está no jogo" }, { "1", "Ligado" }, { "0", "Desligado" } } },
	{ type = "slider", key = "fonte", label = "Tamanho da letra", min = 0, max = 24, step = 1, format = function(v) return v < 8 and T("do jogo") or tostring(v) end },
	{ type = "header", text = "Falar sem comandos" },
	{ type = "check", key = "canais", label = "Botões de canal em cima do chat", tip = "Clique em Região, Guilda, Grupo... e a caixa de digitar abre já no canal certo. Escreva e aperte Enter." },
	{ type = "check", key = "canaisVer.geral", label = "Região", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.comercio", label = "Comércio", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.grupoProcura", label = "Procurar grupo", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.guilda", label = "Guilda", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.grupo", label = "Grupo", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.dizer", label = "Dizer", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "canaisVer.gritar", label = "Gritar", half = true, requires = function() return Mod.db.canais end },
	{ type = "check", key = "linkar", label = "Linkar item no chat: Alt + botão direito no item", tip = "Abre um menu para pôr o item na caixa de digitar ou direto num canal. Vale em bolsa, banco, equipamento e vendedor. O botão direito sozinho continua usando o item." },
	{ type = "button", label = "Linkar missão ou item", func = function() Mod.ShowLinkWindow() end, tip = "Lista as missões do seu diário e os itens das bolsas e do equipamento, com busca. Clique num deles e escolha o canal. Também: /linkar ou o botão de pergaminho no canto do chat." },
	{ type = "button", label = "Mensagens salvas", func = function() Mod.ShowLinkWindow("msg") end, tip = "Guarde textos que você usa sempre e mande com um clique, escolhendo o canal. Valem em todos os seus personagens. Também: /mensagens ou o botão de carta no canto do chat." },
	{ type = "header", text = "Copiar" },
	{ type = "check", key = "botoes", label = "Botões de copiar, linkar, mensagens e anunciar no canto do chat" },
	{ type = "button", label = "Copiar o texto do chat", func = function() Mod.ShowCopy() end, tip = "Mostra o texto por cima do próprio chat, com os links no fim, para selecionar e copiar com Ctrl + C. Também: /copiar." },
	{ type = "header", text = "Quando falam de você" },
	{ type = "check", key = "nome", label = "Avisar quando escreverem o meu nome" },
	{ type = "check", key = "nomeSom", label = "Com som", indent = 20, requires = function() return Mod.db.nome end },
	{ type = "input", key = "palavras", label = "Outras palavras (separe com vírgula)", max = 120, requires = function() return Mod.db.nome end },
	{ type = "header", text = "Anúncio" },
	{ type = "text", text = "O jogo não deixa addon anunciar sozinho nos canais, e repetir mensagem pode dar punição. Aqui o addon lembra na hora certa e você dá um clique: sem ação proibida e sem spam." },
	{ type = "input", key = "texto", label = "Mensagem", max = 255 },
	{ type = "cycle", key = "canal", label = "Canal", values = CHANNELS },
	{ type = "check", key = "lembrar", label = "Lembrar de anunciar", tip = "Mostra, em cima do chat, o botão Anunciar. Não aparece em combate, em masmorra nem se você estiver ausente." },
	{ type = "slider", key = "minutos", label = "Lembrar a cada (minutos)", min = 5, max = 60, step = 5, indent = 20, requires = function() return Mod.db.lembrar end },
	{ type = "button", label = "Mostrar o anúncio agora", func = function() Mod.ShowAnnounce() end, tip = "Também: /anuncio." },
	{ type = "text", text = "Limites de segurança: 5 minutos entre dois anúncios no mesmo canal, 1 minuto entre canais diferentes e no máximo 6 por hora, somando todos os seus personagens." },
}

---------------------------------------------------------------------------
-- Aparência (só ajustes do próprio jogo)
---------------------------------------------------------------------------
local GetCV = (C_CVar and C_CVar.GetCVar) or GetCVar
local SetCV = (C_CVar and C_CVar.SetCVar) or SetCVar

local function CVar(name, value)
	if value == "manter" or not (GetCV and SetCV) then return end
	local cur = GetCV(name)
	if cur == nil or cur == value then return end
	pcall(SetCV, name, value)
end

local function Frames()
	local out = {}
	for i = 1, NUM_CHAT_WINDOWS or 10 do
		local f = _G["ChatFrame" .. i]
		if f then out[#out + 1] = f end
	end
	return out
end

function Mod:ApplyLook()
	local db = self.db
	if InCombatLockdown() then self.lookPending = true return end
	self.lookPending = nil
	CVar("showTimestamps", db.hora)
	CVar("chatClassColorOverride", db.classe)
	CVar("chatMouseScroll", db.rodinha)
	for _, f in ipairs(Frames()) do
		if db.sumir ~= "manter" and f.SetFading then pcall(f.SetFading, f, db.sumir == "sim") end
		if (db.fonte or 0) >= 8 and f.GetFont and f.SetFont then
			local ok, file, size, flags = pcall(f.GetFont, f)
			if ok and file and size ~= db.fonte then
				pcall(f.SetFont, f, file, db.fonte, flags or "")
			end
		end
	end
end

function Mod:OnOptionChanged(key)
	if key == "lembrar" or key == "minutos" then Mod.ResetReminder() end
	if type(key) == "string" and key:find("^canais") then Mod.UpdateTalk() end
	if key == "botoes" then Mod.UpdateBar() end
	if key == "hora" or key == "classe" or key == "rodinha" or key == "fonte" or key == "sumir" then self:ApplyLook() end
	if Mod.RefreshAnnounce then Mod.RefreshAnnounce() end
end

---------------------------------------------------------------------------
-- Copiar
---------------------------------------------------------------------------
-- cores, imagens e links do jogo fora: sobra o texto que dá para colar
local function Plain(s)
	s = s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", "")
	s = s:gsub("|H.-|h(.-)|h", "%1"):gsub("|T.-|t", ""):gsub("|A.-|a", ""):gsub("|K.-|k", "?")
	return s
end

-- linhas do chat e os endereços de internet que aparecem nelas
function Mod.ChatLines(frame, limit)
	local lines, urls, seen = {}, {}, {}
	if not frame or not frame.GetNumMessages or not frame.GetMessageInfo then return lines, urls end
	local n = frame:GetNumMessages() or 0
	for i = math.max(1, n - (limit or 200) + 1), n do
		local ok, text = pcall(frame.GetMessageInfo, frame, i)
		-- em combate ou masmorra o jogo esconde o texto dos addons
		if ok and not M.IsSecret(text) and type(text) == "string" then
			text = Plain(text)
			lines[#lines + 1] = text
			for u in text:gmatch("[%w]+://[%w%-%._~:/%?#%[%]@!%$&'%(%)%*%+,;=%%]+") do
				if not seen[u] then seen[u] = true; urls[#urls + 1] = u end
			end
			for u in text:gmatch("discord%.gg/[%w%-]+") do
				if not seen["https://" .. u] and not seen[u] then seen[u] = true; urls[#urls + 1] = u end
			end
		end
	end
	return lines, urls
end

-- o texto fica por cima do próprio chat, no mesmo lugar, para selecionar e copiar
local copy
local function ChatFrame() return SELECTED_CHAT_FRAME or DEFAULT_CHAT_FRAME end
function Mod.ShowCopy()
	if copy and copy:IsShown() then copy:Hide() return end
	local frame = ChatFrame()
	if not copy then
		copy = CreateFrame("Frame", "MagraoChatCopiar", UIParent)
		copy:SetFrameStrata("HIGH")
		copy:EnableMouse(true)
		local bg = copy:CreateTexture(nil, "BACKGROUND")
		bg:SetAllPoints()
		bg:SetColorTexture(0.05, 0.05, 0.06, 0.97)
		local hint = copy:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		hint:SetPoint("TOPLEFT", 6, -5)
		hint:SetPoint("RIGHT", -26, 0)
		hint:SetJustifyH("LEFT")
		M.OneLine(hint)
		hint:SetText(T("Selecione com o mouse (ou Ctrl + A) e copie com Ctrl + C."))
		local close = CreateFrame("Button", nil, copy, "UIPanelCloseButton")
		close:SetSize(22, 22)
		close:SetPoint("TOPRIGHT", 2, 2)
		close:SetScript("OnClick", function() copy:Hide() end)
		local scroll = CreateFrame("ScrollFrame", "MagraoChatCopiarScroll", copy, "UIPanelScrollFrameTemplate")
		scroll:SetPoint("TOPLEFT", 6, -22)
		scroll:SetPoint("BOTTOMRIGHT", -26, 4)
		local box = CreateFrame("EditBox", nil, scroll)
		box:SetMultiLine(true)
		box:SetFontObject("ChatFontNormal")
		box:SetAutoFocus(false)
		box:SetScript("OnEscapePressed", function(self) self:ClearFocus(); copy:Hide() end)
		scroll:SetScrollChild(box)
		copy.box, copy.scroll = box, scroll
		copy:Hide()
	end
	copy:ClearAllPoints()
	copy:SetPoint("TOPLEFT", frame, "TOPLEFT", -4, 4)
	copy:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", 4, -6)
	copy.box:SetWidth(math.max(120, ((frame.GetWidth and frame:GetWidth()) or 400) - 40))
	local lines, urls = Mod.ChatLines(frame)
	local text = table.concat(lines, "\n")
	if #urls > 0 then text = text .. "\n\n" .. T("Links:") .. "\n" .. table.concat(urls, "\n") end
	if text == "" then text = T("Nada para copiar: o chat está vazio ou o jogo escondeu o texto agora.") end
	copy.box:SetText(text)
	copy:Show()
	-- começa no fim, como o chat
	C_Timer.After(0.05, function()
		local range = copy.scroll.GetVerticalScrollRange and copy.scroll:GetVerticalScrollRange()
		if type(range) == "number" then copy.scroll:SetVerticalScroll(range) end
	end)
end

-- dois botõezinhos no canto do chat: copiar e anunciar. Soltos no UIParent e só
-- ancorados nele, para não mexer nos quadros do jogo
local bar
function Mod.UpdateBar()
	local f = _G.ChatFrame1
	if not f or not f.GetNumMessages then return end
	if not Mod.db.botoes then
		if bar then bar:Hide() end
		return
	end
	if not bar then
		bar = CreateFrame("Frame", "MagraoChatBotoes", UIParent)
		bar:SetSize(88, 20)
		bar:SetPoint("BOTTOMRIGHT", f, "TOPRIGHT", 0, 4)
		bar:SetFrameStrata("LOW")
		local function Icon(n, tex, title, tip, fn)
			local b = CreateFrame("Button", nil, bar)
			b:SetSize(18, 18)
			b:SetPoint("LEFT", (n - 1) * 22, 0)
			b:SetAlpha(0.35)
			local t = b:CreateTexture(nil, "ARTWORK")
			t:SetAllPoints()
			t:SetTexture(tex)
			t:SetTexCoord(0.08, 0.92, 0.08, 0.92)
			b:SetScript("OnClick", function() PlaySound(856); fn() end)
			b:SetScript("OnEnter", function(self)
				self:SetAlpha(1)
				GameTooltip:SetOwner(self, "ANCHOR_TOP")
				GameTooltip:AddLine(T(title))
				GameTooltip:AddLine(T(tip), 1, 1, 1, true)
				GameTooltip:Show()
			end)
			b:SetScript("OnLeave", function(self) self:SetAlpha(0.35); GameTooltip:Hide() end)
			return b
		end
		bar.copy = Icon(1, "Interface\\Icons\\INV_Misc_Note_01", "Copiar o texto do chat", "Também: /copiar.", function() Mod.ShowCopy() end)
		bar.link = Icon(2, "Interface\\Icons\\INV_Scroll_03", "Linkar missão ou item", "Escolha uma missão do diário ou um item e o canal. Também: /linkar.", function() Mod.ShowLinkWindow() end)
		bar.msgs = Icon(3, "Interface\\Icons\\INV_Letter_15", "Mensagens salvas", "Seus textos prontos: clique num deles e escolha o canal. Também: /mensagens.", function() Mod.ShowLinkWindow("msg") end)
		bar.say = Icon(4, "Interface\\Icons\\INV_Misc_Horn_01", "Anúncio", "Também: /anuncio.", function()
			if Mod.win and Mod.win:IsShown() then Mod.win:Hide() else Mod.ShowAnnounce() end
		end)
	end
	bar:Show()
end

---------------------------------------------------------------------------
-- Quando falam de você
---------------------------------------------------------------------------
local function Words()
	local out = {}
	local me = UnitName("player")
	if not M.IsSecret(me) and type(me) == "string" then out[1] = M.Norm(me) end
	for w in ((Mod.db.palavras or "") .. ","):gmatch("([^,]*),") do
		w = M.Norm(w)
		if #w >= 2 then out[#out + 1] = w end
	end
	return out
end

-- /magrao chat: o que o jogo deixa saber de quem fala (só conta, não muda o chat).
-- Serve para decidir se dá para mostrar nível e função ao lado do nome
local seen = { read = 0, hidden = 0, level = 0, role = 0 }
local function Known(author)
	local short = author:match("^[^%-]+")
	if IsInGuild and IsInGuild() and GetNumGuildMembers and GetGuildRosterInfo then
		local n = GetNumGuildMembers()
		for i = 1, (not M.IsSecret(n) and type(n) == "number") and n or 0 do
			local ok, name, _, _, level = pcall(GetGuildRosterInfo, i)
			if ok and not M.IsSecret(name) and type(name) == "string" and name:match("^[^%-]+") == short then
				return not M.IsSecret(level) and type(level) == "number", false
			end
		end
	end
	for i = 1, 4 do
		local ok, name = pcall(UnitName, "party" .. i)
		if ok and not M.IsSecret(name) and name == short then
			local okR, role = pcall(UnitGroupRolesAssigned or function() end, "party" .. i)
			local okL, level = pcall(UnitLevel, "party" .. i)
			return okL and not M.IsSecret(level) and type(level) == "number", okR and not M.IsSecret(role) and type(role) == "string" and role ~= "NONE"
		end
	end
	return false, false
end
local function Probe(text, author)
	if M.IsSecret(text) or M.IsSecret(author) then seen.hidden = seen.hidden + 1 return end
	if type(author) ~= "string" then return end
	seen.read = seen.read + 1
	local level, role = Known(author)
	if level then seen.level = seen.level + 1 end
	if role then seen.role = seen.role + 1 end
end
function Mod.Report()
	local api = (ChatFrameUtil and ChatFrameUtil.AddMessageEventFilter and "ChatFrameUtil") or (ChatFrame_AddMessageEventFilter and "ChatFrame") or "-"
	M.Print("chat: mensagens lidas: %d · escondidas: %d · nível conhecido: %d · função conhecida: %d · filtro do jogo: %s", seen.read, seen.hidden, seen.level, seen.role, api)
end

local lastPing = -100
function Mod.OnMessage(text, author)
	if not Mod.active or not Mod.db.nome then return end
	if M.IsSecret(text) or M.IsSecret(author) or type(text) ~= "string" then return end
	local me = UnitName("player")
	if type(author) == "string" and not M.IsSecret(me) and author:match("^[^%-]+") == me then return end
	local s = " " .. M.Norm(text) .. " "
	for _, w in ipairs(Words()) do
		-- palavra inteira: "mama" não vale dentro de "mamada"
		if s:find(" " .. w .. " ", 1, true) then
			if GetTime() - lastPing < 5 then return end
			lastPing = GetTime()
			if Mod.db.nomeSom then PlaySound(3081) end
			M.Print("|cffffd100%s|r falou de você.", type(author) == "string" and author:match("^[^%-]+") or "?")
			return
		end
	end
end

---------------------------------------------------------------------------
-- Anúncio
---------------------------------------------------------------------------
local GAP, GAP_ANY, PER_HOUR = 300, 60, 6

-- guardado para a conta toda: trocar de personagem não burla o limite
local function Log()
	if type(MagraoDB.anuncios) ~= "table" then MagraoDB.anuncios = {} end
	local now, keep = time(), {}
	for _, e in ipairs(MagraoDB.anuncios) do
		if type(e) == "table" and type(e.t) == "number" and e.t <= now and now - e.t < 3600 then keep[#keep + 1] = e end
	end
	MagraoDB.anuncios = keep
	return keep
end

-- segundos até poder anunciar de novo neste canal
function Mod.WaitLeft(canal)
	local now, left = time(), 0
	local list = Log()
	for _, e in ipairs(list) do
		left = math.max(left, (e.c == canal and GAP or GAP_ANY) - (now - e.t))
	end
	if #list >= PER_HOUR then
		local oldest = now
		for _, e in ipairs(list) do oldest = math.min(oldest, e.t) end
		left = math.max(left, 3600 - (now - oldest))
	end
	return left
end

-- o texto que sai: uma linha, sem códigos do jogo, até 255 letras
function Mod.CleanText(s)
	s = tostring(s or ""):gsub("[%c]+", " "):gsub("|", ""):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
	while #s > 255 do
		s = s:sub(1, -2)
		while s:byte(-1) and s:byte(-1) >= 128 and #s > 255 do s = s:sub(1, -2) end
	end
	-- não deixa meia letra com acento no fim
	local lead = s:match("[\194-\244][\128-\191]*$")
	if lead then
		local b = lead:byte(1)
		local need = b >= 240 and 4 or b >= 224 and 3 or 2
		if #lead < need then s = s:sub(1, #s - #lead) end
	end
	return s
end

local NAMES = {
	geral = { "general", "geral" },
	comercio = { "trade", "comercio" },
}
local function FindChannel(kind)
	if kind == "grupoProcura" then return M.byKey.grupo and M.byKey.grupo.LFGChannel and M.byKey.grupo.LFGChannel() end
	-- o número da zona não depende do idioma: 1 = geral da região, 2 = comércio
	local zone = kind == "geral" and 1 or kind == "comercio" and 2
	if zone and C_ChatInfo and C_ChatInfo.GetChannelInfoFromIdentifier then
		for i = 1, 20 do
			local ok, info = pcall(C_ChatInfo.GetChannelInfoFromIdentifier, tostring(i))
			local z = ok and type(info) == "table" and info.zoneChannelID
			if z and not M.IsSecret(z) and z == zone then return i end
		end
	end
	if not GetChannelList then return nil end
	local list = { GetChannelList() }
	for i = 1, #list, 3 do
		local id, name, off = list[i], list[i + 1], list[i + 2]
		if not M.IsSecret(name) and type(name) == "string" and not off then
			local n = M.Norm(name)
			for _, want in ipairs(NAMES[kind] or {}) do
				if n:find("^" .. want .. "%f[%A]") and not n:find("servic") then return id end
			end
		end
	end
end

---------------------------------------------------------------------------
-- Falar sem comandos: botões de canal em cima do chat
---------------------------------------------------------------------------
-- só abrem a caixa de digitar do jogo no canal certo: quem escreve e envia é o jogador
local TALK = {
	{ key = "geral", label = "Região", color = { 1, 0.75, 0.75 } },
	{ key = "comercio", label = "Comércio", color = { 1, 0.75, 0.75 } },
	{ key = "grupoProcura", label = "LFG", color = { 1, 0.75, 0.75 } },
	{ key = "guilda", label = "Guilda", color = { 0.25, 1, 0.25 } },
	{ key = "grupo", label = "Grupo", color = { 0.67, 0.67, 1 } },
	{ key = "dizer", label = "Dizer", color = { 1, 1, 1 } },
	{ key = "gritar", label = "Gritar", color = { 1, 0.3, 0.3 } },
}
-- comando do canal no idioma do jogo; nil = não dá agora
local function Prefix(key)
	if key == "dizer" then return (SLASH_SAY1 or "/s") .. " " end
	if key == "gritar" then return (SLASH_YELL1 or "/y") .. " " end
	if key == "guilda" then return IsInGuild and IsInGuild() and (SLASH_GUILD1 or "/g") .. " " or nil end
	if key == "grupo" then
		if not (IsInGroup and IsInGroup()) then return nil end
		if LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return (SLASH_INSTANCE_CHAT1 or "/i") .. " " end
		if IsInRaid and IsInRaid() then return (SLASH_RAID1 or "/raid") .. " " end
		return (SLASH_PARTY1 or "/p") .. " "
	end
	local id = FindChannel(key)
	if M.IsSecret(id) or type(id) ~= "number" or id <= 0 then return nil end
	return "/" .. id .. " "
end
Mod.Prefix = Prefix

local WHY = {
	geral = "Você não está no canal da região. Clique com o botão direito na aba do chat e ligue o canal Geral.",
	comercio = "O canal de comércio só funciona nas cidades.",
	grupoProcura = "Você não está no canal de procurar grupo.",
	guilda = "Você não está numa guilda.",
	grupo = "Você não está em grupo.",
}

function Mod.Talk(key)
	local p = Prefix(key)
	if not p then M.Print(WHY[key] or "não deu para abrir o chat.") return end
	if not M.OpenChat(p) then M.Print("não deu para abrir o chat.") end
end

local talk
function Mod.UpdateTalk()
	local f = _G.ChatFrame1
	if not f or not f.GetNumMessages then return end
	if not Mod.active or not Mod.db.canais then
		if talk then talk:Hide() end
		return
	end
	if not talk then
		talk = CreateFrame("Frame", "MagraoChatCanais", UIParent)
		talk:SetSize(10, 18)
		-- acima das abas do chat, para não cobrir nenhuma
		talk:SetPoint("BOTTOMLEFT", f, "TOPLEFT", -2, 28)
		talk:SetFrameStrata("LOW")
		talk.b = {}
		for _, c in ipairs(TALK) do
			local b = CreateFrame("Button", nil, talk)
			b:SetHeight(18)
			b.bg = b:CreateTexture(nil, "BACKGROUND")
			b.bg:SetAllPoints()
			b.bg:SetColorTexture(0.05, 0.05, 0.06, 0.65)
			local line = b:CreateTexture(nil, "ARTWORK")
			line:SetPoint("BOTTOMLEFT")
			line:SetPoint("BOTTOMRIGHT")
			line:SetHeight(2)
			line:SetColorTexture(c.color[1], c.color[2], c.color[3], 0.8)
			local hl = b:CreateTexture(nil, "HIGHLIGHT")
			hl:SetAllPoints()
			hl:SetColorTexture(1, 1, 1, 0.12)
			b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			b.text:SetPoint("CENTER", 0, 1)
			b.text:SetText(T(c.label))
			b.text:SetTextColor(c.color[1], c.color[2], c.color[3])
			b:SetWidth(math.max(40, (b.text:GetStringWidth() or 30) + 14))
			b:SetScript("OnClick", function() PlaySound(856); Mod.Talk(c.key) end)
			b:SetScript("OnEnter", function(self)
				GameTooltip:SetOwner(self, "ANCHOR_TOP")
				GameTooltip:AddLine(T(c.label))
				GameTooltip:AddLine(Prefix(c.key) and T("Clique, escreva e aperte Enter.") or T(WHY[c.key] or ""), 1, 1, 1, true)
				GameTooltip:Show()
			end)
			b:SetScript("OnLeave", function() GameTooltip:Hide() end)
			talk.b[c.key] = b
		end
	end
	local x = 0
	for _, c in ipairs(TALK) do
		local b = talk.b[c.key]
		local show = Mod.db.canaisVer[c.key] or false
		b:SetShown(show)
		if show then
			b:ClearAllPoints()
			b:SetPoint("LEFT", talk, "LEFT", x, 0)
			b:SetAlpha(Prefix(c.key) and 0.85 or 0.35) -- apagado: agora não dá
			x = x + (b:GetWidth() or 40) + 3
		end
	end
	talk:SetWidth(math.max(10, x))
	talk:Show()
end

-- tipo e número do canal, ou nil e o motivo
local function Target()
	local c = Mod.db.canal
	if c == "guilda" then
		if IsInGuild and IsInGuild() then return "GUILD" end
		return nil, T("Você não está numa guilda.")
	elseif c == "grupo" then
		if IsInGroup and IsInGroup() then return (IsInRaid and IsInRaid()) and "RAID" or "PARTY" end
		return nil, T("Você não está em grupo.")
	end
	local id = FindChannel(c)
	if not id or id == 0 then return nil, T("Você não está nesse canal agora.") end
	return "CHANNEL", id
end

local function Locked()
	if not (C_ChatInfo and C_ChatInfo.InChatMessagingLockdown) then return false end
	local ok, v = pcall(C_ChatInfo.InChatMessagingLockdown)
	return ok and not M.IsSecret(v) and v and true or false
end

-- por que não dá para anunciar agora (nil = dá)
function Mod.Blocked()
	if Mod.CleanText(Mod.db.texto) == "" then return T("Escreva a mensagem nas configurações, aba Chat.") end
	if InCombatLockdown() then return T("Em combate não dá.") end
	if Locked() then return T("O jogo bloqueou o chat dos addons agora.") end
	local kind, why = Target()
	if not kind then return why end
	local left = Mod.WaitLeft(Mod.db.canal)
	if left > 0 then return (T("Espere %d:%02d (proteção contra spam).")):format(math.floor(left / 60), left % 60) end
end

-- só é chamada pelo clique no botão Anunciar
function Mod.Announce()
	if not Mod.active then return end
	local why = Mod.Blocked()
	if why then M.Print(why) return end
	local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
	if not send then return end
	local kind, id = Target()
	-- conta antes de enviar: se o jogo recusar, não fica tentando
	local log = Log()
	log[#log + 1] = { c = Mod.db.canal, t = time() }
	if kind == "CHANNEL" then send(Mod.CleanText(Mod.db.texto), kind, nil, id) else send(Mod.CleanText(Mod.db.texto), kind) end
	Mod.ResetReminder()
	if Mod.win then Mod.win:Hide() end
	return true
end

local function ChannelName()
	for _, c in ipairs(CHANNELS) do if c[1] == Mod.db.canal then return T(c[2]) end end
	return "?"
end

function Mod.RefreshAnnounce()
	local w = Mod.win
	if not w or not w:IsShown() then return end
	local why = Mod.Blocked()
	w.head:SetText((T("Anunciar em: %s")):format("|cffffd100" .. ChannelName() .. "|r"))
	w.text:SetText(Mod.CleanText(Mod.db.texto))
	w.why:SetText(why or "")
	w.go:SetEnabled(not why)
end

function Mod.ShowAnnounce()
	if not Mod.win then
		-- faixa em cima do chat, no estilo dele
		local w = CreateFrame("Frame", "MagraoAnuncio", UIParent, "BackdropTemplate")
		Mod.win = w
		w:SetSize(360, 92)
		w:SetFrameStrata("MEDIUM")
		w:SetClampedToScreen(true)
		w:EnableMouse(true)
		w:SetPoint("BOTTOMLEFT", _G.ChatFrame1 or UIParent, _G.ChatFrame1 and "TOPLEFT" or "BOTTOMLEFT", -2, 50)
		if w.SetBackdrop then
			w:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
			w:SetBackdropColor(0.05, 0.05, 0.06, 0.9)
		end
		w.head = w:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		w.head:SetPoint("TOPLEFT", 10, -8)
		w.text = w:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		w.text:SetPoint("TOPLEFT", 10, -22)
		w.text:SetSize(340, 26)
		w.text:SetJustifyH("LEFT")
		w.text:SetJustifyV("TOP")
		w.why = w:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		w.why:SetPoint("TOPLEFT", 10, -48)
		w.why:SetWidth(340)
		w.why:SetJustifyH("LEFT")
		M.OneLine(w.why)
		local function B(text, x, width, fn)
			local b = CreateFrame("Button", nil, w, "UIPanelButtonTemplate")
			b:SetSize(width, 20)
			b:SetPoint("BOTTOMLEFT", x, 8)
			b:SetText(T(text))
			b:SetScript("OnClick", fn)
			return b
		end
		w.go = B("Anunciar", 12, 130, function() Mod.Announce() end)
		w.later = B("Depois", 148, 90, function() Mod.ResetReminder(); w:Hide() end)
		w.stop = B("Não lembrar", 244, 104, function() Mod.db.lembrar = false; w:Hide() end)
		local acc = 0
		w:SetScript("OnUpdate", function(_, e)
			acc = acc + (e or 0)
			if acc < 0.5 then return end
			acc = 0
			Mod.RefreshAnnounce()
		end)
		w:Hide()
	end
	Mod.win:Show()
	Mod.RefreshAnnounce()
end

-- lembrete: só mostra a janelinha, não envia nada
local nextAt
function Mod.ResetReminder()
	nextAt = Mod.active and Mod.db.lembrar and GetTime() + math.max(5, Mod.db.minutos or 10) * 60 or nil
end

local function Away()
	local ok, afk = pcall(UnitIsAFK or function() end, "player")
	return ok and not M.IsSecret(afk) and afk and true or false
end

function Mod.CheckReminder()
	if not nextAt or GetTime() < nextAt or not Mod.active or not Mod.db.lembrar then return end
	-- hora ruim: espera, sem insistir
	if InCombatLockdown() or Away() or (IsInInstance and IsInInstance()) or Mod.Blocked() then return end
	Mod.ResetReminder()
	Mod.ShowAnnounce()
	PlaySound(3081)
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Mod:OnLoad()
	for _, ev in ipairs({ "CHAT_MSG_CHANNEL", "CHAT_MSG_SAY", "CHAT_MSG_YELL", "CHAT_MSG_GUILD", "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER", "CHAT_MSG_INSTANCE_CHAT" }) do
		M:On(ev, function(_, text, author)
			Mod.OnMessage(text, author)
			pcall(Probe, text, author)
		end)
	end
	M:On("PLAYER_REGEN_ENABLED", function() if Mod.lookPending then Mod:ApplyLook() end end)
	SLASH_MAGRAOCOPIAR1 = "/copiar"
	SlashCmdList.MAGRAOCOPIAR = function() Mod.ShowCopy() end
	SLASH_MAGRAOANUNCIO1 = "/anuncio"
	SlashCmdList.MAGRAOANUNCIO = function() Mod.ShowAnnounce() end
end

function Mod:OnLogin()
	-- as janelas do chat terminam de carregar um pouco depois
	C_Timer.After(3, function() Mod:ApplyLook(); Mod.UpdateBar(); Mod.UpdateTalk() end)
	Mod.ResetReminder()
	C_Timer.NewTicker(5, Mod.CheckReminder)
	-- entrou ou saiu de grupo, guilda, cidade: acende ou apaga os botões
	for _, ev in ipairs({ "CHANNEL_UI_UPDATE", "CHAT_MSG_CHANNEL_NOTICE", "GROUP_ROSTER_UPDATE", "PLAYER_GUILD_UPDATE", "ZONE_CHANGED_NEW_AREA" }) do
		M:On(ev, function() if Mod.active then Mod.UpdateTalk() end end)
	end
end

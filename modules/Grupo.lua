-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Procurar grupo
-- Lê os pedidos de grupo nos canais do chat (LFG, LFM, "procurando", "precisa
-- de tank"...) e mostra numa janela: masmorra, função que falta, quem pediu e
-- há quanto tempo, com filtros e botões para sussurrar, pedir convite e
-- convidar. Nada é enviado sozinho: os botões só abrem o chat com o texto.
local _, M = ...
local T = M.T

local Mod = M:NewModule("grupo", T("Procurar grupo"), {
	enabled = true,
	gritos = false, minutos = 15, soMeuNivel = true, funcao = "todas", avisarNovo = false,
	pedido = "", marcarCaveira = false, marcarTroca = true,
})
Mod.description = T("Junta numa janela os pedidos de grupo do chat (masmorra, função que falta, quem pediu), com filtros e botões para sussurrar, pedir convite e convidar. Digite /grupo.")

Mod.options = {
	{ type = "button", label = "Abrir a janela (/grupo)", func = function() Mod.Toggle(true) end },
	{ type = "header", text = "Marcar o alvo do grupo" },
	{ type = "check", key = "marcarCaveira", label = "Em grupo, pôr a caveira no monstro que eu bater", tip = "Vale para monstros e animais, nunca para jogadores. Se ele já tem uma marca de alguém, não mexe. Em raide só funciona se você for líder ou assistente." },
	{ type = "check", key = "marcarTroca", label = "Mudar a caveira quando eu bater em outro", indent = 20, tip = "Desligado: a caveira fica no primeiro até ele morrer ou a luta acabar.", requires = function() return Mod.db.marcarCaveira end },
	{ type = "header", text = "O que ler" },
	{ type = "check", key = "gritos", label = "Ler também os gritos (/gritar) e o /dizer" },
	{ type = "slider", key = "minutos", label = "Esconder pedidos com mais de (minutos)", min = 5, max = 60, step = 5 },
	{ type = "header", text = "Filtros" },
	{ type = "check", key = "soMeuNivel", label = "Só masmorras do meu nível" },
	{ type = "cycle", key = "funcao", label = "Função", values = { { "todas", "Todas" }, { "tank", "Tanque" }, { "heal", "Cura" }, { "dps", "Dano" } } },
	{ type = "check", key = "avisarNovo", label = "Avisar no chat (com som) quando chegar um pedido que serve para mim" },
}

-- masmorras: nome em inglês (o mostrado vem traduzido), níveis e apelidos do chat
local DUNGEONS = {
	{ "Ragefire Chasm", 13, 18, { "rfc", "ragefire" } },
	{ "Wailing Caverns", 17, 24, { "wc", "wailing" } },
	{ "The Deadmines", 17, 26, { "vc", "deadmines", "deadmine" } },
	{ "Shadowfang Keep", 22, 30, { "sfk", "shadowfang" } },
	{ "Blackfathom Deeps", 24, 32, { "bfd", "blackfathom" } },
	{ "The Stockade", 24, 32, { "stocks", "stockade", "stock" } },
	{ "Gnomeregan", 29, 38, { "gnomer", "gnomeregan", "gnome" } },
	{ "Razorfen Kraul", 29, 38, { "rfk", "kraul" } },
	{ "Scarlet Monastery", 28, 45, { "sm", "smgy", "gy", "lib", "library", "arm", "armory", "cath", "cathedral", "scarlet" } },
	{ "Razorfen Downs", 37, 46, { "rfd", "downs" } },
	{ "Uldaman", 41, 51, { "ulda", "uld", "uldaman" } },
	{ "Zul'Farrak", 44, 54, { "zf", "zulfarrak" } },
	{ "Maraudon", 46, 55, { "mara", "maraudon" } },
	{ "The Temple of Atal'Hakkar", 50, 56, { "st", "sunken", "atalhakkar" } },
	{ "Blackrock Depths", 52, 60, { "brd" } },
	{ "Lower Blackrock Spire", 55, 60, { "lbrs" } },
	{ "Upper Blackrock Spire", 58, 60, { "ubrs" } },
	{ "Dire Maul", 55, 60, { "dme", "dmw", "dmn", "diremaul" } },
	{ "Scholomance", 58, 60, { "scholo", "scholomance" } },
	{ "Stratholme", 58, 60, { "strat", "strath", "stratholme" } },
}
Mod.DUNGEONS = DUNGEONS

local function Norm(s)
	s = (M.Norm and M.Norm(s or "")) or (s or ""):lower()
	return s
end

local index -- apelido/nome normalizado -> masmorra
local function Index()
	if index then return index end
	index = {}
	for _, d in ipairs(DUNGEONS) do
		for _, k in ipairs(d[4]) do index[k] = d end
		index[Norm(d[1]):gsub("[^%w]", "")] = d
		local pt = M.PlaceName and M.PlaceName(d[1])
		if pt then index[Norm(pt):gsub("[^%w]", "")] = d end
	end
	return index
end

local ROLE = {
	tank = "tank", tanque = "tank", tankar = "tank", tanker = "tank",
	heal = "heal", healer = "heal", heals = "heal", cura = "heal", curador = "heal", healar = "heal",
	dps = "dps", dano = "dps", damage = "dps", dd = "dps",
}
local INTENT = { lfg = true, lfm = true, lf = true, lf1m = true, lf2m = true, lf3m = true, lf4m = true, need = true, looking = true,
	procurando = true, procuro = true, precisa = true, preciso = true, precisamos = true, grupo = true, pt = true, group = true, ["1m"] = true }

-- entende um pedido: masmorra, funções, "grupo procurando" ou "jogador procurando"
function Mod.Parse(text)
	if type(text) ~= "string" or text == "" then return nil end
	local plain = Norm(text):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|H.-|h(.-)|h", "%1")
	local idx = Index()
	local dungeon, roles, intent, player = nil, {}, false, false
	local squashed = plain:gsub("[^%w]", "")
	for word in plain:gmatch("[%w']+") do
		local w = word:gsub("'", "")
		if not dungeon and idx[w] then dungeon = idx[w] end
		if ROLE[w] then roles[ROLE[w]] = true end
		if INTENT[w] or w:match("^lf%d*m$") then intent = true end
		if w == "lfg" then player = true end
	end
	-- nomes compridos escritos por extenso ("Profundezas Negras", "Wailing Caverns")
	if not dungeon then
		for k, d in pairs(idx) do
			if #k >= 6 and squashed:find(k, 1, true) then dungeon = d; break end
		end
	end
	if plain:find("procurando grupo", 1, true) or plain:find("procuro grupo", 1, true) or plain:find("looking for group", 1, true) then player = true end
	if not (dungeon and (intent or next(roles))) then return nil end
	return { dungeon = dungeon, roles = roles, player = player }
end

---------------------------------------------------------------------------
-- Pedidos recebidos
---------------------------------------------------------------------------
local posts = {} -- [autor] = { name, text, dungeon, roles, player, t, class }
Mod.posts = posts

local function MyRole()
	local f = Mod.db.funcao
	if f and f ~= "todas" then return f end
end

local function Fits(p)
	local lvl = UnitLevel("player") or 1
	local d = p.dungeon
	if Mod.db.soMeuNivel and (lvl < d[2] - 2 or lvl > d[3] + 2) then return false end
	local r = MyRole()
	if r and not p.player and next(p.roles) and not p.roles[r] then return false end
	return true
end
Mod.Fits = Fits

local function OnChat(text, author, guid)
	if M.IsSecret(text) or M.IsSecret(author) or type(author) ~= "string" then return end
	local me = UnitName("player")
	local short = author:match("^([^%-]+)") or author
	if short == me then return end
	local p = Mod.Parse(text)
	if not p then return end
	p.name, p.text, p.t = author, text, time()
	if guid and GetPlayerInfoByGUID then
		local ok, _, class = pcall(GetPlayerInfoByGUID, guid)
		if ok and type(class) == "string" and not M.IsSecret(class) then p.class = class end
	end
	local old = posts[author]
	posts[author] = p
	if Mod.db.avisarNovo and Fits(p) and not (old and old.dungeon == p.dungeon) then
		pcall(PlaySound, SOUNDKIT and SOUNDKIT.TELL_MESSAGE or 3081, "Master")
		M.Print("grupo: |cffffd100%s|r %s — %s", short, M.PlaceName and M.PlaceName(p.dungeon[1]) or p.dungeon[1], text)
	end
	if Mod.Refresh then Mod.Refresh() end
end
Mod.OnChat = OnChat

local function Sorted()
	local list, limit = {}, (Mod.db.minutos or 15) * 60
	local q = Mod.search and Norm(Mod.search) or ""
	for author, p in pairs(posts) do
		if time() - p.t > limit then
			posts[author] = nil
		elseif Fits(p) and (q == "" or Norm(p.text):find(q, 1, true) or Norm(author):find(q, 1, true)) then
			list[#list + 1] = p
		end
	end
	table.sort(list, function(a, b) return a.t > b.t end)
	return list
end
Mod.Sorted = Sorted

---------------------------------------------------------------------------
-- Ações (só abrem o chat ou chamam o convite do jogo)
---------------------------------------------------------------------------
local ROLE_TEXT = { tank = "Tanque", heal = "Cura", dps = "Dano" }

local function OpenChat(text)
	if ChatFrame_OpenChat then ChatFrame_OpenChat(text) end
end

function Mod.Whisper(p) OpenChat("/w " .. p.name .. " ") end

function Mod.AskInvite(p)
	local _, class = UnitClass("player")
	local cname = class and LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class] or ""
	local role = MyRole() and (" " .. T(ROLE_TEXT[MyRole()])) or ""
	local d = M.PlaceName and M.PlaceName(p.dungeon[1]) or p.dungeon[1]
	OpenChat(("/w %s %s"):format(p.name, (T("Oi! Posso ir na %s? Sou %s%s, nível %d.")):format(d, cname, role, UnitLevel("player") or 1)))
end

function Mod.Invite(p)
	if C_PartyInfo and C_PartyInfo.InviteUnit then pcall(C_PartyInfo.InviteUnit, p.name)
	elseif InviteUnit then pcall(InviteUnit, p.name) end
end

-- canal de procurar grupo (o nome muda com o idioma do jogo)
local function LFGChannel()
	if not GetChannelList then return nil end
	local list = { GetChannelList() }
	for i = 1, #list, 3 do
		local id, name = list[i], list[i + 1]
		local n = Norm(name or ""):gsub("[^%w]", "")
		if n:find("lookingforgroup") or n:find("procurandogrupo") or n:find("procurargrupo") or n:find("buscargrupo") or n == "lfg" then return id, name end
	end
end
Mod.LFGChannel = LFGChannel

function Mod.Post(text)
	if not text or text:match("^%s*$") then return end
	local id = LFGChannel()
	if not id then M.Print("você não está no canal de procurar grupo. Entre nele (ex.: /join LookingForGroup) e tente de novo.") return end
	Mod.db.pedido = text
	-- o clique no botão é seu: a mensagem vai uma vez, só quando você aperta
	SendChatMessage(text, "CHANNEL", nil, id)
end

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local win, rows, offset = nil, {}, 0
local ROWS = 12

local function Ago(t)
	local s = math.max(0, time() - t)
	if s < 60 then return T("agora") end
	return ("%d min"):format(math.floor(s / 60))
end

local function RoleLine(p)
	local parts = {}
	for _, r in ipairs({ "tank", "heal", "dps" }) do if p.roles[r] then parts[#parts + 1] = T(ROLE_TEXT[r]) end end
	return table.concat(parts, ", ")
end

local function LevelColor(d)
	local lvl = UnitLevel("player") or 1
	if lvl < d[2] then return "|cffff8040" elseif lvl > d[3] then return "|cff9d9d9d" end
	return "|cff40ff40"
end

local function Row(i)
	local r = rows[i]
	if r then return r end
	r = CreateFrame("Frame", nil, win)
	r:SetSize(600, 24)
	r:SetPoint("TOPLEFT", 14, -96 - (i - 1) * 25)
	r:EnableMouse(true)
	r.bg = r:CreateTexture(nil, "BACKGROUND")
	r.bg:SetAllPoints()
	r.bg:SetColorTexture(1, 1, 1, i % 2 == 0 and 0.04 or 0.08)
	r.ago = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.ago:SetPoint("LEFT", 4, 0)
	r.ago:SetWidth(42)
	r.ago:SetJustifyH("LEFT")
	M.OneLine(r.ago)
	r.kind = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.kind:SetPoint("LEFT", 48, 0)
	r.kind:SetWidth(52)
	r.kind:SetJustifyH("LEFT")
	M.OneLine(r.kind)
	r.dungeon = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	r.dungeon:SetPoint("LEFT", 102, 0)
	r.dungeon:SetWidth(140)
	r.dungeon:SetJustifyH("LEFT")
	M.OneLine(r.dungeon)
	r.roles = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.roles:SetPoint("LEFT", 244, 0)
	r.roles:SetWidth(92)
	r.roles:SetJustifyH("LEFT")
	M.OneLine(r.roles)
	r.who = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.who:SetPoint("LEFT", 338, 0)
	r.who:SetWidth(96)
	r.who:SetJustifyH("LEFT")
	M.OneLine(r.who)
	local function B(label, x, w, fn)
		local b = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
		b:SetSize(w, 20)
		b:SetPoint("LEFT", x, 0)
		b:SetText(T(label))
		b:SetScript("OnClick", function() if r.p then fn(r.p) end end)
		return b
	end
	r.w = B("Sussurrar", 436, 70, Mod.Whisper)
	r.a = B("Pedir convite", 508, 92, Mod.AskInvite)
	r.i = B("Convidar", 508, 92, Mod.Invite)
	r:SetScript("OnEnter", function(self)
		if not self.p then return end
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(self.p.name)
		GameTooltip:AddLine(self.p.text, 1, 1, 1, true)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	rows[i] = r
	return r
end

function Mod.Refresh()
	if not (win and win:IsShown()) then return end
	local list = Sorted()
	if offset > math.max(0, #list - ROWS) then offset = math.max(0, #list - ROWS) end
	for i = 1, ROWS do
		local r = Row(i)
		local p = list[i + offset]
		r.p = p
		if p then
			local cc = p.class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[p.class]
			local short = p.name:match("^([^%-]+)") or p.name
			r.ago:SetText(Ago(p.t))
			r.kind:SetText(p.player and ("|cff80c0ff" .. T("Jogador") .. "|r") or ("|cffffd100" .. T("Grupo") .. "|r"))
			r.dungeon:SetText(LevelColor(p.dungeon) .. (M.PlaceName and M.PlaceName(p.dungeon[1]) or p.dungeon[1]) .. "|r")
			r.roles:SetText(p.player and "" or RoleLine(p))
			r.who:SetText(cc and ("|c" .. (cc.colorStr or "ffffffff") .. short .. "|r") or short)
			-- grupo procurando gente: você pede convite; jogador procurando grupo: você convida
			r.a:SetShown(not p.player)
			r.i:SetShown(p.player)
			r:Show()
		else
			r:Hide()
		end
	end
	win.empty:SetShown(#list == 0)
	win.count:SetText((T("%d pedidos")):format(#list))
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoGrupo", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(630, 470)
	win:SetPoint("CENTER", 0, 40)
	win:SetFrameStrata("HIGH")
	win:SetMovable(true)
	win:EnableMouse(true)
	win:SetClampedToScreen(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(M.COLOR .. "Magrão|r  ·  " .. T("Procurar grupo"))
	-- filtros
	local search = CreateFrame("EditBox", nil, win, "SearchBoxTemplate")
	search:SetSize(170, 20)
	search:SetPoint("TOPLEFT", 18, -32)
	search:SetAutoFocus(false)
	if search.Instructions then search.Instructions:SetText(T("Buscar no pedido...")) end
	search:HookScript("OnTextChanged", function(self) Mod.search = self:GetText(); offset = 0; Mod.Refresh() end)
	local lvl = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
	lvl:SetSize(22, 22)
	lvl:SetPoint("LEFT", search, "RIGHT", 10, 0)
	lvl.text = lvl:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	lvl.text:SetPoint("LEFT", lvl, "RIGHT", 2, 0)
	lvl.text:SetText(T("Só do meu nível"))
	lvl:SetScript("OnShow", function(self) self:SetChecked(Mod.db.soMeuNivel) end)
	lvl:SetScript("OnClick", function(self) Mod.db.soMeuNivel = self:GetChecked() and true or false; Mod.Refresh() end)
	local roleB = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	roleB:SetSize(130, 22)
	roleB:SetPoint("LEFT", lvl.text, "RIGHT", 14, 0)
	local ORDER = { "todas", "tank", "heal", "dps" }
	local function RoleLabel()
		local f = Mod.db.funcao or "todas"
		roleB:SetText(T("Função: ") .. (f == "todas" and T("Todas") or T(ROLE_TEXT[f])))
	end
	roleB:SetScript("OnShow", RoleLabel)
	roleB:SetScript("OnClick", function()
		local cur = Mod.db.funcao or "todas"
		for i, k in ipairs(ORDER) do if k == cur then Mod.db.funcao = ORDER[i % #ORDER + 1]; break end end
		RoleLabel(); Mod.Refresh()
	end)
	win.count = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.count:SetPoint("TOPRIGHT", -18, -36)
	-- cabeçalho da lista
	-- um título por coluna, alinhado com ela
	local function Head(text, x)
		local h = win:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		h:SetPoint("TOPLEFT", 14 + x, -76)
		h:SetText(text)
	end
	Head(T("Quando"), 4); Head(T("Tipo"), 48); Head(T("Masmorra"), 102); Head(T("Falta"), 244); Head(T("Quem"), 338)
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	win.empty:SetPoint("TOP", 0, -150)
	win.empty:SetWidth(560)
	win.empty:SetText(T("Nenhum pedido de grupo ainda. Os pedidos do chat (LFG, LFM, \"procurando\", \"precisa de tank\"...) aparecem aqui sozinhos."))
	win:EnableMouseWheel(true)
	win:SetScript("OnMouseWheel", function(_, d) offset = math.max(0, offset - d); Mod.Refresh() end)
	-- seu pedido
	local box = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
	box:SetSize(440, 22)
	box:SetPoint("BOTTOMLEFT", 22, 16)
	box:SetAutoFocus(false)
	box:SetMaxLetters(240)
	box:SetScript("OnShow", function(self) if self:GetText() == "" then self:SetText(Mod.db.pedido or "") end end)
	box:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	hint:SetPoint("BOTTOMLEFT", box, "TOPLEFT", -4, 4)
	hint:SetText(T("Seu pedido (ex.: LFM BFD precisa de tank e cura):"))
	local post = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	post:SetSize(140, 22)
	post:SetPoint("LEFT", box, "RIGHT", 8, 0)
	post:SetText(T("Publicar no canal"))
	post:SetScript("OnClick", function() Mod.Post(box:GetText()); box:ClearFocus() end)
	local acc = 0
	win:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 5 then return end
		acc = 0
		Mod.Refresh()
	end)
	M.Solid(win)
	tinsert(UISpecialFrames, "MagraoGrupo")
	win:Hide()
end

function Mod.Toggle(show)
	if not win then CreateWindow() end
	if show == nil then show = not win:IsShown() end
	if show then win:Show(); Mod.Refresh() else win:Hide() end
end

function Mod:OnLoad()
	M:On("CHAT_MSG_CHANNEL", function(_, text, author, _, _, _, _, _, _, _, _, _, guid) OnChat(text, author, guid) end)
	for _, ev in ipairs({ "CHAT_MSG_YELL", "CHAT_MSG_SAY" }) do
		M:On(ev, function(_, text, author, _, _, _, _, _, _, _, _, _, guid) if Mod.db.gritos then OnChat(text, author, guid) end end)
	end
	SLASH_MAGRAOGRUPO1 = "/grupo"
	SLASH_MAGRAOGRUPO2 = "/mgrupo"
	SlashCmdList.MAGRAOGRUPO = function() Mod.Toggle() end
end

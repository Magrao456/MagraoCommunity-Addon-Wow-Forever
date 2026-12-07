-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - núcleo
local ADDON, M = ...
_G.MagraoCommunity = M

M.NAME = "Magrão Community Addon"
M.COLOR = "|cffff8000"
M.modules = {}
M.byKey = {}

local GetMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
M.VERSION = GetMeta and GetMeta(ADDON, "Version") or "1.0"
-- cópia de desenvolvimento (sem passar pelo empacotador): mostra "dev"
if type(M.VERSION) ~= "string" or M.VERSION:find("@", 1, true) then M.VERSION = "dev" end
-- a tag já vem com "v" (v1.3.1): tira, para não aparecer "vv1.3.1"
M.VERSION = M.VERSION:gsub("^[vV]", "")
-- para mostrar nas janelas: a cópia de desenvolvimento não tem número
M.VERSION_TEXT = M.VERSION == "dev" and "" or "v" .. M.VERSION

---------------------------------------------------------------------------
-- Aparência: fundo das janelas e textos que não ficam um em cima do outro
---------------------------------------------------------------------------
-- fundo sólido (o do modelo de janela é transparente neste cliente)
function M.Solid(f)
	local t = f:CreateTexture(nil, "BACKGROUND", nil, -8)
	t:SetPoint("TOPLEFT", 3, -3)
	t:SetPoint("BOTTOMRIGHT", -3, 3)
	t:SetColorTexture(0.06, 0.06, 0.07, 0.97)
	return t
end

-- uma linha só: o que não cabe termina em "..." em vez de invadir a linha de baixo
function M.OneLine(fs)
	if fs.SetWordWrap then fs:SetWordWrap(false) end
	if fs.SetMaxLines then fs:SetMaxLines(1) end
	return fs
end

-- guarda os retângulos já ocupados; Add devolve false se o novo bate em algum
function M.NewPlacer()
	local used, P = {}, {}
	function P.Add(cx, cy, w, h)
		local l, r, b, t = cx - w / 2, cx + w / 2, cy - h / 2, cy + h / 2
		-- só compara com as faixas de altura que ele toca (o mapa refaz isto a cada
		-- quadro do zoom, com mais de cem nomes)
		local f1, f2 = math.floor(b / 32), math.floor(t / 32)
		for f = f1, f2 do
			local row = used[f]
			for i = 1, row and #row or 0 do
				local u = row[i]
				if l < u[2] and r > u[1] and b < u[4] and t > u[3] then return false end
			end
		end
		local rect = { l, r, b, t }
		for f = f1, f2 do
			used[f] = used[f] or {}
			table.insert(used[f], rect)
		end
		return true
	end
	-- texto já posicionado; sem como medir, deixa passar
	function P.AddText(fs)
		local ok, res = pcall(function()
			local cx, cy = fs:GetCenter()
			local w, h = fs:GetStringWidth(), fs:GetStringHeight()
			if M.IsSecret and (M.IsSecret(cx) or M.IsSecret(cy) or M.IsSecret(w) or M.IsSecret(h)) then return true end
			if not (cx and cy and w and h) then return true end
			local p = fs:GetParent()
			local s = p and p:GetEffectiveScale() or 1
			return P.Add(cx * s, cy * s, w * s + 2, h * s)
		end)
		if not ok then return true end
		return res
	end
	return P
end

-- nome de um ícone: embaixo; se bater em outro texto, em cima ou dos lados;
-- se não couber em lugar nenhum, some (a dica do mouse continua mostrando)
local SPOTS = { { "TOP", "BOTTOM", 0, -1 }, { "BOTTOM", "TOP", 0, 1 }, { "LEFT", "RIGHT", 2, 0 }, { "RIGHT", "LEFT", -2, 0 } }
function M.PlaceLabel(placer, fs, icon)
	fs:Show()
	for _, s in ipairs(SPOTS) do
		fs:ClearAllPoints()
		fs:SetPoint(s[1], icon, s[2], s[3], s[4])
		if placer.AddText(fs) then return true end
	end
	fs:Hide()
	return false
end

-- dica dos botões do mapa: ao lado (nunca por cima dos outros botões), uma frase só e
-- depois de parar o mouse um instante, para não aparecer só de passar por cima
function M.MapTip(b, text)
	local turn = 0
	b:SetScript("OnEnter", function(self)
		turn = turn + 1
		local mine = turn
		C_Timer.After(0.6, function()
			if mine ~= turn or not self:IsVisible() then return end
			GameTooltip:SetOwner(self, "ANCHOR_NONE")
			GameTooltip:ClearAllPoints()
			GameTooltip:SetPoint("LEFT", self, "RIGHT", 6, 0)
			GameTooltip:AddLine(type(text) == "function" and text() or text, 1, 1, 1, true)
			GameTooltip:Show()
		end)
	end)
	b:SetScript("OnLeave", function() turn = turn + 1; GameTooltip:Hide() end)
	b:HookScript("OnClick", function() turn = turn + 1; GameTooltip:Hide() end)
end

-- botões do mapa: em coluna no canto esquerdo, sem buracos e todos da mesma largura.
-- O meio do alto é do nome da zona que o jogo escreve (não cobrir); o canto de cima
-- fica livre para o menu de andares dele
function M.LayoutMapButtons()
	local sc = WorldMapFrame and WorldMapFrame.ScrollContainer
	if not sc then return end
	local list, width = {}, 80
	for _, name in ipairs({ "MagraoMapaEuBotao", "MagraoMapaModo", "MagraoNavGroupButton", "MagraoMapaEntregas", "MagraoMapaRota", "MagraoMapaCompartilhar", "MagraoMapaAbandonar" }) do
		local b = _G[name]
		if b and b:IsShown() then
			list[#list + 1] = b
			width = math.max(width, (b:GetTextWidth() or 60) + (b.icon and 48 or 26))
		end
	end
	for i, b in ipairs(list) do
		b:SetWidth(width)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", sc, "TOPLEFT", 8, -44 - (i - 1) * 25)
	end
end

---------------------------------------------------------------------------
-- Idiomas: os textos são escritos em pt-BR e traduzidos pelos dicionários
-- de locales/en.lua e locales/es.lua.
---------------------------------------------------------------------------
M.LANGS = { { "pt", "Português (Brasil)" }, { "en", "English" }, { "es", "Español" } }
M.Locales = { en = {}, es = {} }
M.lang = "pt"
function M.T(s)
	if M.lang == "pt" or type(s) ~= "string" then return s end
	local dict = M.Locales[M.lang]
	return dict and dict[s] or s
end
local T = M.T

---------------------------------------------------------------------------
-- Utilidades
---------------------------------------------------------------------------
function M.Print(msg, ...)
	msg = T(msg)
	if select("#", ...) > 0 then msg = msg:format(...) end
	DEFAULT_CHAT_FRAME:AddMessage(M.COLOR .. "Magrão|r: " .. tostring(msg))
end

local coinString = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or GetCoinTextureString
function M.Money(copper)
	copper = math.floor(tonumber(copper) or 0)
	if coinString then return coinString(copper) end
	return GetMoneyString(copper)
end

M.GetItemInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
M.GetItemCount = (C_Item and C_Item.GetItemCount) or GetItemCount
M.GetItemIcon = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
function M.GetItemLevel(link)
	if not link then return nil end
	if C_Item and C_Item.GetDetailedItemLevelInfo then return C_Item.GetDetailedItemLevelInfo(link) end
	if GetDetailedItemLevelInfo then return GetDetailedItemLevelInfo(link) end
	return select(4, M.GetItemInfo(link))
end

-- abre a caixa de digitar do jogo com um texto (neste cliente a função mudou de
-- lugar). Só chamar a partir de um clique
function M.OpenChat(text)
	local fn = (ChatFrameUtil and ChatFrameUtil.OpenChat) or ChatFrame_OpenChat
	if not fn then return false end
	return (pcall(fn, text))
end

function M.SpellInfo(id)
	if C_Spell and C_Spell.GetSpellInfo then
		local t = C_Spell.GetSpellInfo(id)
		if t then return t.name, t.iconID end
		return nil
	end
	local name, _, icon = GetSpellInfo(id)
	return name, icon
end

function M.SpellRank(id)
	if C_Spell and C_Spell.GetSpellSubtext then return C_Spell.GetSpellSubtext(id) end
	if GetSpellSubtext then return GetSpellSubtext(id) end
end

function M.IsSpellKnown(id)
	if IsPlayerSpell and IsPlayerSpell(id) then return true end
	if IsSpellKnown and IsSpellKnown(id) then return true end
	if C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(id) then return true end
	return false
end

-- Bolsas (inclui a bolsa de reagentes/profissão do WoW Forever)
M.BAGS = {}
local ultimaBolsa = NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4
for b = 0, ultimaBolsa do M.BAGS[#M.BAGS + 1] = b end
M.Container = C_Container or {}

function M.ContainerInfo(bag, slot)
	local C = M.Container
	if C.GetContainerItemInfo then return C.GetContainerItemInfo(bag, slot) end
	local icon, count, locked, quality, readable, lootable, link, filtered, noValue, itemID = GetContainerItemInfo(bag, slot)
	if not icon then return nil end
	return { iconFileID = icon, stackCount = count, isLocked = locked, quality = quality, hyperlink = link, hasNoValue = noValue, itemID = itemID }
end

function M.NumSlots(bag)
	local C = M.Container
	return (C.GetContainerNumSlots or GetContainerNumSlots)(bag) or 0
end

function M.FreeSlots()
	local free, total = 0, 0
	local C = M.Container
	for _, bag in ipairs(M.BAGS) do
		local n, family = (C.GetContainerNumFreeSlots or GetContainerNumFreeSlots)(bag)
		total = total + M.NumSlots(bag)
		if (family or 0) == 0 then free = free + (n or 0) end
	end
	return free, total
end

function M.IsQuestItem(bag, slot)
	local C = M.Container
	if C.GetContainerItemQuestInfo then
		local q = C.GetContainerItemQuestInfo(bag, slot)
		if q and (q.isQuestItem or q.questID) then return true end
	end
	return false
end

-- Normaliza texto (sem acentos/maiúsculas) para buscas
local ACCENTS = {}
do
	local groups = { a = "áàâãäÁÀÂÃÄ", e = "éèêëÉÈÊË", i = "íìîïÍÌÎÏ", o = "óòôõöÓÒÔÕÖ", u = "úùûüÚÙÛÜ", c = "çÇ", n = "ñÑ" }
	for base, chars in pairs(groups) do
		for ch in chars:gmatch("[\192-\255][\128-\191]*") do ACCENTS[ch] = base end
	end
end
function M.Norm(s)
	if not s then return "" end
	s = s:gsub("[\192-\255][\128-\191]*", function(ch) return ACCENTS[ch] end)
	s = s:lower():gsub("['`]", ""):gsub("[%-%.,:;!%?%(%)/]", " "):gsub("%s+", " "):gsub("^ ", ""):gsub(" $", "")
	return s
end

-- Tabela usada pelos dados de treino
M.ClassData = {}
function M.forClass(token)
	M.ClassData[token] = M.ClassData[token] or {}
	return M.ClassData[token]
end

---------------------------------------------------------------------------
-- Módulos e banco de dados
---------------------------------------------------------------------------
-- defaults: tabela de valores padrão. charDefaults: por personagem.
function M:NewModule(key, title, defaults, charDefaults)
	local mod = { key = key, title = title, defaults = defaults or {}, charDefaults = charDefaults }
	self.modules[#self.modules + 1] = mod
	self.byKey[key] = mod
	return mod
end

local function ApplyDefaults(db, defaults)
	for k, v in pairs(defaults) do
		if type(v) == "table" then
			if type(db[k]) ~= "table" then db[k] = {} end
			ApplyDefaults(db[k], v)
		elseif db[k] == nil then
			db[k] = v
		end
	end
end
M.ApplyDefaults = ApplyDefaults

local errorsShown = {}
function M:Call(mod, fname, ...)
	local fn = mod[fname]
	if not fn then return end
	local ok, err = pcall(fn, mod, ...)
	if not ok and not errorsShown[mod.key .. fname] then
		errorsShown[mod.key .. fname] = true
		M.Print("|cffff4040erro no módulo %s (%s):|r %s", T(mod.title), fname, tostring(err))
	end
end

function M:IsEnabled(key)
	local mod = self.byKey[key]
	return mod and mod.db and mod.db.enabled ~= false and mod.active
end

---------------------------------------------------------------------------
-- Eventos compartilhados
---------------------------------------------------------------------------
local eventFrame = CreateFrame("Frame")
local handlers = {}
-- valores "secretos" do cliente novo (posição, direção, GUID): não dá para fazer conta com eles
function M.IsSecret(v) return issecretvalue ~= nil and issecretvalue(v) and true or false end
-- posição de mundo segura de uma unidade: y, x, instância (como UnitPosition) ou nil
function M.SafeUnitPosition(unit)
	local ok, py, px, pz, inst = pcall(UnitPosition, unit)
	if not ok or not px or not py then return nil end
	if M.IsSecret(px) or M.IsSecret(py) or M.IsSecret(inst) then return nil end
	return py, px, pz, inst
end
-- coordenadas de um ponto do mapa, ou nil: comparar um valor secreto já dá erro,
-- então a conferência vem antes de qualquer conta
function M.SafeXY(pos)
	if not pos then return nil end
	local ok, x, y = pcall(pos.GetXY, pos)
	if not ok or M.IsSecret(x) or M.IsSecret(y) or type(x) ~= "number" or type(y) ~= "number" then return nil end
	return x, y
end
-- posição de mundo (oeste, norte, instância): se o jogo esconder a exata, usa a do mapa
function M.SafeWorld(unit)
	local py, px, _, inst = M.SafeUnitPosition(unit)
	if px then return px, py, inst end
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit(unit)
	if not mapID or M.IsSecret(mapID) or not (C_Map.GetPlayerMapPosition and C_Map.GetWorldPosFromMapPos) then return nil end
	local okP, pos = pcall(C_Map.GetPlayerMapPosition, mapID, unit)
	local x, y = M.SafeXY(okP and pos or nil)
	if not x or (x == 0 and y == 0) then return nil end
	local ok, cont, v = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
	if ok and v then return v.y, v.x, cont end
end
-- direção do jogador (radianos) ou nil
function M.SafeFacing()
	if not GetPlayerFacing then return nil end
	local ok, f = pcall(GetPlayerFacing)
	if ok and f and not M.IsSecret(f) then return f end
end

function M:On(event, fn)
	if not handlers[event] then
		handlers[event] = {}
		pcall(eventFrame.RegisterEvent, eventFrame, event)
	end
	table.insert(handlers[event], fn)
end
eventFrame:SetScript("OnEvent", function(_, event, ...)
	local list = handlers[event]
	if not list then return end
	for i = 1, #list do
		local ok, err = pcall(list[i], event, ...)
		if not ok and not errorsShown[event .. i] then
			errorsShown[event .. i] = true
			M.Print("|cffff4040erro em %s:|r %s", event, tostring(err))
		end
	end
end)

-- "A ação falhou devido a um AddOn": o chat não diz qual. O jogo conta aqui o addon e a
-- função; guardamos os últimos para /magraobloqueio (e para corrigir depois).
local function Blocked(event, addon, func)
	if not MagraoDB or M.IsSecret(addon) or M.IsSecret(func) then return end
	local list = type(MagraoDB.bloqueios) == "table" and MagraoDB.bloqueios or {}
	MagraoDB.bloqueios = list
	local e = { t = time(), addon = tostring(addon), func = tostring(func), ev = event,
		combate = InCombatLockdown() and true or false,
		mapa = WorldMapFrame and WorldMapFrame:IsShown() and true or false }
	local ok, stack = pcall(debugstack, 3, 12, 0)
	if ok and type(stack) == "string" and not M.IsSecret(stack) then e.pilha = stack:sub(1, 1200) end
	-- a mesma ação repetida conta, sem encher a lista
	local last = list[#list]
	if last and last.addon == e.addon and last.func == e.func and last.combate == e.combate then
		e.n = (last.n or 1) + 1
		list[#list] = e
	else
		list[#list + 1] = e
	end
	while #list > 20 do table.remove(list, 1) end
end
M:On("ADDON_ACTION_BLOCKED", Blocked)
M:On("ADDON_ACTION_FORBIDDEN", Blocked)
SLASH_MAGRAOBLOQUEIO1 = "/magraobloqueio"
SlashCmdList.MAGRAOBLOQUEIO = function()
	local list = MagraoDB and MagraoDB.bloqueios or {}
	if #list == 0 then M.Print("nenhuma ação bloqueada guardada.") return end
	for i = math.max(1, #list - 4), #list do
		local e = list[i]
		M.Print("%s: addon |cffffd100%s|r, ação |cffffd100%s|r%s%s", date("%d/%m %H:%M", e.t), e.addon, e.func,
			e.combate and T(" (em combate)") or "", e.mapa and T(" (mapa aberto)") or "")
	end
end

-- Tooltip de itens: callbacks fn(tooltip, itemID, link)
M.tooltipHooks = {}
function M:OnItemTooltip(fn) table.insert(self.tooltipHooks, fn) end
local function RunTooltip(tt, itemID, link)
	if not itemID then return end
	for _, fn in ipairs(M.tooltipHooks) do pcall(fn, tt, itemID, link) end
end
local function InstallTooltipHook()
	if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum.TooltipDataType then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tt, data)
			if tt ~= GameTooltip and tt ~= ItemRefTooltip then return end
			local link = tt.GetItem and select(2, tt:GetItem())
			RunTooltip(tt, data and data.id, link)
		end)
	else
		for _, tt in ipairs({ GameTooltip, ItemRefTooltip }) do
			tt:HookScript("OnTooltipSetItem", function(self)
				local _, link = self:GetItem()
				local id = link and tonumber(link:match("item:(%d+)"))
				RunTooltip(self, id, link)
			end)
		end
	end
end

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
M:On("ADDON_LOADED", function(_, name)
	if name ~= ADDON then return end
	MagraoDB = MagraoDB or {}
	MagraoCharDB = MagraoCharDB or {}
	MagraoDB.profile = MagraoDB.profile or {}
	ApplyDefaults(MagraoDB, { minimap = { hide = false, angle = 200 }, chars = {}, idioma = "pt" })
	M.db = MagraoDB
	M.char = MagraoCharDB
	M.lang = M.Locales[MagraoDB.idioma] and MagraoDB.idioma or "pt"
	M:SetBindingNames()
	for _, mod in ipairs(M.modules) do
		MagraoDB.profile[mod.key] = MagraoDB.profile[mod.key] or {}
		mod.db = MagraoDB.profile[mod.key]
		ApplyDefaults(mod.db, mod.defaults)
		if mod.charDefaults then
			MagraoCharDB[mod.key] = MagraoCharDB[mod.key] or {}
			mod.cdb = MagraoCharDB[mod.key]
			ApplyDefaults(mod.cdb, mod.charDefaults)
		end
		mod.active = mod.db.enabled ~= false
		if mod.active then M:Call(mod, "OnLoad") end
	end
	InstallTooltipHook()
end)

M:On("PLAYER_LOGIN", function()
	for _, mod in ipairs(M.modules) do
		if mod.active then M:Call(mod, "OnLogin") end
	end
	if M.CreateMinimapButton then M:CreateMinimapButton() end
	DEFAULT_CHAT_FRAME:AddMessage(M.COLOR .. "Magrão Community Tools|r " .. T("carregado. Digite |cffffd100/magrao|r para configurar."))
end)

---------------------------------------------------------------------------
-- Botão do minimapa
---------------------------------------------------------------------------
function M:UpdateMinimapButton()
	local b = self.minimapButton
	if not b then return end
	local angle = math.rad(self.db.minimap.angle or 200)
	local r = (Minimap:GetWidth() / 2) + 5
	b:ClearAllPoints()
	b:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
	b:SetShown(not self.db.minimap.hide)
	local tempo = self.byKey.tempo
	if tempo and tempo.UpdateClockButton then tempo.UpdateClockButton() end
end

function M:CreateMinimapButton()
	if self.minimapButton then return end
	local b = CreateFrame("Button", "MagraoMinimapButton", Minimap)
	b:SetSize(31, 31)
	b:SetFrameStrata("MEDIUM")
	b:SetFrameLevel(8)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:RegisterForDrag("LeftButton")
	b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
	local icon = b:CreateTexture(nil, "BACKGROUND")
	icon:SetTexture(134269)
	icon:SetSize(20, 20)
	icon:SetPoint("CENTER", 0, 1)
	local border = b:CreateTexture(nil, "OVERLAY")
	border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	border:SetSize(53, 53)
	border:SetPoint("TOPLEFT")
	b:SetScript("OnClick", function(_, button)
		if button == "RightButton" then
			if M.ToggleGuideWindow then M.ToggleGuideWindow() end
		else
			M:ToggleConfig()
		end
	end)
	b:SetScript("OnDragStart", function(self)
		self:SetScript("OnUpdate", function()
			local mx, my = Minimap:GetCenter()
			local cx, cy = GetCursorPosition()
			local s = Minimap:GetEffectiveScale()
			M.db.minimap.angle = math.deg(math.atan2(cy / s - my, cx / s - mx))
			M:UpdateMinimapButton()
		end)
	end)
	b:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine(M.NAME)
		GameTooltip:AddLine(T("Clique: configurações"), 1, 1, 1)
		GameTooltip:AddLine(T("Botão direito: guias"), 1, 1, 1)
		GameTooltip:AddLine(T("Arraste para mover"), 0.7, 0.7, 0.7)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	self.minimapButton = b
	self:UpdateMinimapButton()
end

---------------------------------------------------------------------------
-- Menu "AddOns" do minimapa (Addon Compartment)
---------------------------------------------------------------------------
function MagraoCommunity_OnCompartmentClick(_, button)
	if button == "RightButton" then
		if M.ToggleGuideWindow then M.ToggleGuideWindow() end
	elseif IsShiftKeyDown() then
		if M.ToggleTraining then M.ToggleTraining() end
	else
		M:ToggleConfig()
	end
end

function MagraoCommunity_OnCompartmentEnter(_, frame)
	local owner = type(frame) == "table" and frame or (MinimapCluster or UIParent)
	GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
	GameTooltip:AddLine(M.COLOR .. "Magrão|r Community Addon  |cff888888" .. M.VERSION_TEXT .. "|r")
	GameTooltip:AddLine(" ")
	for _, mod in ipairs(M.modules) do
		local on = mod.db and mod.db.enabled ~= false
		GameTooltip:AddDoubleLine(T(mod.title), on and ("|cff40ff40" .. T("ligado") .. "|r") or ("|cffff4040" .. T("desligado") .. "|r"), 1, 1, 1)
	end
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine(T("Clique: configurações"), 0.8, 0.8, 0.8)
	GameTooltip:AddLine(T("Botão direito: guias"), 0.8, 0.8, 0.8)
	GameTooltip:AddLine(T("Shift + clique: o que treinar"), 0.8, 0.8, 0.8)
	GameTooltip:Show()
end

function MagraoCommunity_OnCompartmentLeave()
	GameTooltip:Hide()
end

---------------------------------------------------------------------------
-- Comandos e atalhos
---------------------------------------------------------------------------
BINDING_HEADER_MAGRAO = "Magrão Community Addon"
function M:SetBindingNames()
	BINDING_NAME_MAGRAO_CONFIG = T("Abrir configurações")
	BINDING_NAME_MAGRAO_GUIDE = T("Mostrar/esconder guia")
	BINDING_NAME_MAGRAO_GUIDE_SKIP = T("Guia: pular passo")
	BINDING_NAME_MAGRAO_DESTROY = T("Destruir item mais barato")
	BINDING_NAME_MAGRAO_TRAINING = T("O que treinar?")
	BINDING_NAME_MAGRAO_SELLJUNK = T("Vender lixo (com vendedor aberto)")
end
M:SetBindingNames()

function MagraoBinding(what)
	if what == "config" then M:ToggleConfig()
	elseif what == "guide" then if M.ToggleGuideWindow then M.ToggleGuideWindow() end
	elseif what == "skip" then if M.GuideSkip then M.GuideSkip() end
	elseif what == "destroy" then if M.DestroyCheapest then M.DestroyCheapest() end
	elseif what == "training" then if M.ToggleTraining then M.ToggleTraining() end
	elseif what == "sell" then if M.SellJunk then M.SellJunk() end
	end
end

SLASH_MAGRAO1 = "/magrao"
SLASH_MAGRAO2 = "/mca"
SlashCmdList.MAGRAO = function(msg)
	local cmd, rest = (msg or ""):match("^%s*(%S*)%s*(.-)%s*$")
	cmd = (cmd or ""):lower()
	if cmd == "guia" or cmd == "guias" then
		local a = M.byKey.guias and M.byKey.guias.Analise
		if a and a.Command(rest:lower()) then return end
		if M.ToggleGuideWindow then M.ToggleGuideWindow() end
	elseif cmd == "treino" then
		if M.ToggleTraining then M.ToggleTraining() end
	elseif cmd == "destruir" then
		if M.ShowDestroyWindow then M.ShowDestroyWindow() end
	elseif cmd == "vender" then
		if M.SellJunk then M.SellJunk() end
	elseif cmd == "valor" then
		if M.PrintValues then M.PrintValues() else M.Print("ative o módulo Bolsas para ver os valores.") end
	elseif cmd == "bolsas" then
		if M.ToggleBags then M.ToggleBags() end
	elseif cmd == "mapa" then
		if M.MapSearchCommand then M.MapSearchCommand(rest) end
	elseif cmd == "tempo" then
		if M.byKey.tempo and M.byKey.tempo.active then M.byKey.tempo.Slash(rest) end
	elseif cmd == "abandonar" then
		if M.ShowAbandon then M.ShowAbandon() end
	elseif cmd == "partiu" then
		if M.byKey.transportes and M.byKey.transportes.active then M.byKey.transportes.ManualDeparture() end
	elseif cmd == "chat" then
		if M.byKey.chat and M.byKey.chat.active then M.byKey.chat.Report() end
	elseif cmd == "icones" then
		if M.QuestIconReport then M.QuestIconReport() end
	elseif cmd == "grupo" or cmd == "lfg" then
		if M.byKey.grupo and M.byKey.grupo.Toggle then M.byKey.grupo.Toggle() end
	elseif cmd == "tutorial" or cmd == "ajuda" or cmd == "help" then
		-- /magrao tutorial [aba]: o tutorial do addon ou o de uma aba (ex.: mapa)
		if M.ShowTutorial and not M.ShowTutorial(rest ~= "" and rest or "inicio") then M.ShowTutorial("inicio") end
	else
		M:ToggleConfig()
	end
end

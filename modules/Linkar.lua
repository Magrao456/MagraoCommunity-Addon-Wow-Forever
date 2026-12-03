-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Linkar no chat: item (Alt + botão direito no item) e a
-- janelinha "Linkar no chat" (/linkar ou botão no canto do chat) com as missões do
-- diário e os itens das bolsas e do equipamento.
-- O clique direito sozinho usa, equipa ou vende: não pode ser trocado. O jogo chama
-- HandleModifiedItemClick em qualquer item clicado com uma tecla segurada; aqui só
-- se escuta essa chamada, sem trocar nada.
local _, M = ...
local T = M.T
local Mod = M.byKey.chat

local menu, rows = nil, {}
local link

-- item, e nada além disso: o texto vai para a caixa de digitar
local function ItemLink(v)
	if M.IsSecret(v) or type(v) ~= "string" then return nil end
	return v:match("|c[^|]*|Hitem:[^|]+|h%[[^%]|]+%]|h|r")
end

-- missão: o link que o jogo monta (clicável para quem recebe)
local function QuestLinkOf(v)
	if M.IsSecret(v) or type(v) ~= "string" then return nil end
	return v:match("|c[^|]*|Hquest:[^|]+|h%[[^%]|]+%]|h|r")
end

local function Insert(v)
	local fn = (ChatFrameUtil and ChatFrameUtil.InsertLink) or ChatEdit_InsertLink
	local ok, done = pcall(fn or function() end, v)
	-- nenhuma caixa aberta: abre a do jogo já com o item
	if not (ok and done) and not M.OpenChat(v) then M.Print("não deu para abrir o chat.") end
end

local ITEMS = {
	{ label = "Na caixa de digitar", func = Insert },
	{ key = "geral", label = "Região" }, { key = "comercio", label = "Comércio" }, { key = "grupoProcura", label = "LFG" },
	{ key = "guilda", label = "Guilda" }, { key = "grupo", label = "Grupo" }, { key = "dizer", label = "Dizer" },
}

local function Pick(it)
	local v = link
	menu:Hide()
	if not v then return end
	if it.func then it.func(v) return end
	local p = Mod.Prefix(it.key)
	-- só abre a caixa no canal certo, com o item: quem envia é o jogador
	if not p or not M.OpenChat(p .. v .. " ") then M.Print("não deu para abrir o chat.") end
end

local function Create()
	menu = CreateFrame("Frame", "MagraoLinkarMenu", UIParent, "BackdropTemplate")
	menu:SetFrameStrata("TOOLTIP")
	menu:SetClampedToScreen(true)
	menu:EnableMouse(true)
	if menu.SetBackdrop then
		menu:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		menu:SetBackdropColor(0, 0, 0, 0.95)
	end
	menu.title = menu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	menu.title:SetPoint("TOPLEFT", 10, -8)
	menu.title:SetPoint("RIGHT", -10, 0)
	menu.title:SetJustifyH("LEFT")
	M.OneLine(menu.title)
	tinsert(UISpecialFrames, "MagraoLinkarMenu")
	-- some sozinho quando o mouse fica longe por um instante
	local away = 0
	menu:SetScript("OnShow", function() away = 0 end)
	menu:SetScript("OnUpdate", function(self, e)
		if self:IsMouseOver(20, -20, -20, 20) then away = 0 else away = away + (e or 0) end
		if away > 1.5 then self:Hide() end
	end)
	menu:Hide()
end

-- menu de canais para um texto (link ou mensagem salva); extra = linhas a mais no fim
local function ShowMenu(v, title, extra)
	link = v
	if not menu then Create() end
	menu.title:SetText(title)
	local n = 0
	local all = {}
	for _, it in ipairs(ITEMS) do all[#all + 1] = it end
	for _, it in ipairs(extra or {}) do all[#all + 1] = it end
	for _, it in ipairs(all) do
		-- canal que não está disponível agora não aparece
		if it.func or Mod.Prefix(it.key) then
			n = n + 1
			local b = rows[n]
			if not b then
				b = CreateFrame("Button", nil, menu)
				b:SetHeight(19)
				b:SetPoint("TOPLEFT", 6, -24 - (n - 1) * 19)
				b:SetPoint("RIGHT", -6, 0)
				b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
				b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
				b.text:SetPoint("LEFT", 6, 0)
				b:SetScript("OnClick", function(self) PlaySound(856); Pick(self.it) end)
				rows[n] = b
			end
			b.it = it
			b.text:SetText(T(it.label))
			b:Show()
		end
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	menu:SetSize(190, 32 + n * 19)
	local x, y = GetCursorPosition()
	local s = UIParent:GetEffectiveScale() or 1
	menu:ClearAllPoints()
	menu:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / s - 10, y / s + 10)
	GameTooltip:Hide()
	menu:Show()
end

function Mod.ShowLinkMenu(v)
	local l = ItemLink(v) or QuestLinkOf(v)
	if not l then return end
	ShowMenu(l, T("Linkar") .. " " .. l)
end
Mod.LinkRows = function() return rows end

local function OnClick(v)
	if not Mod.active or not Mod.db.linkar then return end
	if not IsAltKeyDown() or IsShiftKeyDown() or IsControlKeyDown() then return end
	local button = GetMouseButtonClicked and GetMouseButtonClicked()
	if button ~= "RightButton" then return end
	-- depois que o jogo terminar de tratar o clique
	C_Timer.After(0, function() pcall(Mod.ShowLinkMenu, v) end)
end
Mod.OnItemClick = OnClick

local hooked
M:On("PLAYER_LOGIN", function()
	if hooked or not HandleModifiedItemClick then return end
	hooked = true
	hooksecurefunc("HandleModifiedItemClick", OnClick)
end)

---------------------------------------------------------------------------
-- Janela "Linkar no chat": missões e itens, com busca
---------------------------------------------------------------------------
local ROWS, ROW_H = 14, 20
local MAX_MSG = 40
local win
local tab = "quest"
local list, offset = {}, 0

-- link da missão pelo jogo; se ele não der, monta igual ao do jogo
function Mod.QuestLink(id, title, level)
	for _, fn in ipairs({ C_QuestLog and C_QuestLog.GetQuestLink or false, GetQuestLink or false }) do
		if fn then
			local ok, l = pcall(fn, id)
			if ok and not M.IsSecret(l) and type(l) == "string" and l:find("|Hquest:", 1, true) then return l end
		end
	end
	if not title or title == "" then return nil end
	return ("|cffffff00|Hquest:%d:%d|h[%s]|h|r"):format(id, level or UnitLevel("player") or 1, (title:gsub("[%[%]|]", "")))
end

function Mod.QuestList()
	local out = {}
	local Q = C_QuestLog or {}
	local n = Q.GetNumQuestLogEntries and Q.GetNumQuestLogEntries() or 0
	if M.IsSecret(n) or type(n) ~= "number" then return out end
	for i = 1, n do
		local ok, info = pcall(Q.GetInfo, i)
		if ok and type(info) == "table" and not info.isHeader and not info.isHidden and info.questID and not M.IsSecret(info.title) then
			local l = Mod.QuestLink(info.questID, info.title, info.level)
			if l then
				local done = Q.IsComplete and Q.IsComplete(info.questID)
				out[#out + 1] = { link = l, name = info.title, extra = (info.level and ("[" .. info.level .. "] ") or "") .. (done and T("pronta") or ""), icon = done and "Interface\\GossipFrame\\ActiveQuestIcon" or "Interface\\GossipFrame\\AvailableQuestIcon" }
			end
		end
	end
	return out
end

-- bolsas primeiro, depois o que está vestido; o mesmo item aparece uma vez só
function Mod.ItemList()
	local out, seen = {}, {}
	local function Add(l, icon, count)
		l = ItemLink(l)
		if not l then return end
		local key = l:match("|Hitem:([^|]+)|h")
		if seen[key] then seen[key].count = seen[key].count + (count or 1) return end
		local id = tonumber(l:match("|Hitem:(%d+)"))
		local e = { link = l, name = l:match("%[(.-)%]") or "?", icon = icon or (id and M.GetItemIcon and M.GetItemIcon(id)), count = count or 1 }
		seen[key] = e
		out[#out + 1] = e
	end
	for _, bag in ipairs(M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local ok, info = pcall(M.ContainerInfo, bag, slot)
			if ok and type(info) == "table" then Add(info.hyperlink, info.iconFileID, info.stackCount) end
		end
	end
	for slot = 1, 19 do
		local ok, l = pcall(GetInventoryItemLink or function() end, "player", slot)
		if ok then Add(l, GetInventoryItemTexture and GetInventoryItemTexture("player", slot), 1) end
	end
	for _, e in ipairs(out) do e.extra = e.count > 1 and ("x" .. e.count) or "" end
	return out
end

-- Mensagens salvas: textos prontos guardados na conta (valem em todos os personagens).
-- Usar é um clique e a escolha do canal; o texto vai para a caixa de digitar e quem
-- envia (Enter) é o jogador, como no resto do chat: nada sai sozinho nem vira spam.
local editing -- número da mensagem sendo editada

local function Messages()
	if type(Mod.db.mensagens) ~= "table" then Mod.db.mensagens = {} end
	return Mod.db.mensagens
end

function Mod.MessageList()
	local out = {}
	for i, text in ipairs(Messages()) do
		out[#out + 1] = { link = text, name = text, msg = i, icon = "Interface\\Icons\\INV_Letter_15", extra = "" }
	end
	return out
end

-- guarda (ou troca, se estiver editando); devolve true se guardou
function Mod.SaveMessage(text)
	-- cores e links colados viram texto simples (o chat recusa código solto)
	text = tostring(text or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|H.-|h(.-)|h", "%1")
	text = Mod.CleanText and Mod.CleanText(text) or text
	if text == "" then return false end
	local list = Messages()
	if editing and list[editing] then
		list[editing] = text
	else
		if #list >= MAX_MSG then M.Print(T("limite de %d mensagens salvas: apague alguma antes."), MAX_MSG) return false end
		list[#list + 1] = text
	end
	editing = nil
	return true
end

function Mod.DeleteMessage(i)
	local list = Messages()
	if not list[i] then return end
	table.remove(list, i)
	if editing == i then editing = nil elseif editing and editing > i then editing = editing - 1 end
end

local Refresh
local function MessageMenu(e)
	local short = e.name
	if #short > 40 then short = short:sub(1, 38):gsub("[\192-\255][\128-\191]*$", "") .. "..." end
	ShowMenu(e.name, "|cffffd100" .. short .. "|r", {
		{ label = "Editar", func = function()
			editing = e.msg
			win.input:SetText(e.name)
			win.input:SetFocus()
			win.save:SetText(T("Trocar"))
		end },
		{ label = "Apagar", func = function() Mod.DeleteMessage(e.msg); Refresh() end },
	})
end

function Refresh()
	if not win or not win:IsShown() then return end
	local all = tab == "quest" and Mod.QuestList() or tab == "msg" and Mod.MessageList() or Mod.ItemList()
	local q = win.search:GetText()
	q = type(q) == "string" and M.Norm(q) or ""
	list = {}
	for _, e in ipairs(all) do
		if q == "" or M.Norm(e.name):find(q, 1, true) then list[#list + 1] = e end
	end
	offset = math.max(0, math.min(offset, #list - ROWS))
	for i = 1, ROWS do
		local r, e = win.rows[i], list[offset + i]
		r.e = e
		if e then
			r.icon:SetTexture(e.icon or 134400)
			r.text:SetText(e.link)
			r.extra:SetText(e.extra or "")
			r:Show()
		else
			r:Hide()
		end
	end
	local empty = tab == "quest" and "Nenhuma missão no diário." or tab == "msg" and "Nenhuma mensagem salva. Escreva embaixo e clique em Salvar." or "Nenhum item nas bolsas."
	win.empty:SetText(#list == 0 and T(empty) or "")
	win.input:SetShown(tab == "msg")
	win.save:SetShown(tab == "msg")
	if tab ~= "msg" then editing = nil end
	if not editing then win.save:SetText(T("Salvar")) end
	for k, b in pairs(win.tabs) do b:SetAlpha(k == tab and 1 or 0.55) end
end
Mod.RefreshLinkWindow = Refresh

local function Create()
	win = CreateFrame("Frame", "MagraoLinkarJanela", UIParent, "BackdropTemplate")
	win:SetSize(330, 120 + ROWS * ROW_H)
	win:SetFrameStrata("DIALOG")
	win:SetClampedToScreen(true)
	win:EnableMouse(true)
	win:SetMovable(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	win:SetPoint("BOTTOMLEFT", _G.ChatFrame1 or UIParent, _G.ChatFrame1 and "TOPLEFT" or "BOTTOMLEFT", -2, 50)
	if win.SetBackdrop then
		win:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		win:SetBackdropColor(0.05, 0.05, 0.06, 0.95)
	end
	tinsert(UISpecialFrames, "MagraoLinkarJanela")
	local title = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	title:SetPoint("TOPLEFT", 10, -9)
	title:SetText(T("Linkar no chat"))
	local close = CreateFrame("Button", nil, win, "UIPanelCloseButton")
	close:SetSize(24, 24)
	close:SetPoint("TOPRIGHT", 2, 2)
	close:SetScript("OnClick", function() win:Hide() end)
	-- abas
	win.tabs = {}
	for i, t in ipairs({ { "quest", "Missões" }, { "item", "Itens" }, { "msg", "Mensagens" } }) do
		local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		b:SetSize(74, 20)
		b:SetPoint("TOPLEFT", 8 + (i - 1) * 76, -28)
		b:SetText(T(t[2]))
		b:SetScript("OnClick", function() PlaySound(856); tab = t[1]; offset = 0; Refresh() end)
		win.tabs[t[1]] = b
	end
	local search = CreateFrame("EditBox", nil, win, "SearchBoxTemplate")
	search:SetSize(80, 20)
	search:SetPoint("TOPRIGHT", -10, -28)
	search:SetAutoFocus(false)
	if search.Instructions then search.Instructions:SetText(T("Buscar")) end
	search:HookScript("OnTextChanged", function() offset = 0; Refresh() end)
	win.search = search
	win.rows = {}
	for i = 1, ROWS do
		local r = CreateFrame("Button", nil, win)
		r:SetHeight(ROW_H)
		r:SetPoint("TOPLEFT", 8, -54 - (i - 1) * ROW_H)
		r:SetPoint("RIGHT", -8, 0)
		r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
		r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		r.icon = r:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(16, 16)
		r.icon:SetPoint("LEFT", 2, 0)
		r.extra = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		r.extra:SetPoint("RIGHT", -4, 0)
		r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.text:SetPoint("LEFT", 22, 0)
		r.text:SetPoint("RIGHT", r.extra, "LEFT", -4, 0)
		r.text:SetJustifyH("LEFT")
		M.OneLine(r.text)
		-- clique: menu de canais. Shift + clique: direto na caixa de digitar
		r:SetScript("OnClick", function(self)
			if not self.e then return end
			PlaySound(856)
			if IsShiftKeyDown() then Insert(self.e.link)
			elseif self.e.msg then MessageMenu(self.e)
			else Mod.ShowLinkMenu(self.e.link) end
		end)
		r:SetScript("OnEnter", function(self)
			if not self.e then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			if self.e.msg then GameTooltip:AddLine(self.e.name, 1, 1, 1, true)
			else pcall(GameTooltip.SetHyperlink, GameTooltip, self.e.link) end
			GameTooltip:AddLine(T("Clique: escolher o canal. Shift + clique: na caixa de digitar."), 0.6, 0.8, 1, true)
			GameTooltip:Show()
		end)
		r:SetScript("OnLeave", function() GameTooltip:Hide() end)
		win.rows[i] = r
	end
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.empty:SetPoint("TOP", 0, -70)
	local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	hint:SetPoint("BOTTOMLEFT", 10, 10)
	hint:SetPoint("RIGHT", -10, 0)
	hint:SetJustifyH("LEFT")
	M.OneLine(hint)
	hint:SetText(T("Clique para escolher o canal. Nada é enviado sozinho."))
	-- nova mensagem salva (só na aba Mensagens)
	local input = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
	input:SetHeight(20)
	input:SetPoint("BOTTOMLEFT", 16, 30)
	input:SetPoint("RIGHT", -92, 0)
	input:SetAutoFocus(false)
	input:SetMaxLetters(255)
	local function DoSave()
		local v = input:GetText()
		if Mod.SaveMessage(type(v) == "string" and v or "") then
			input:SetText("")
			input:ClearFocus()
			Refresh()
		end
	end
	input:SetScript("OnEnterPressed", DoSave)
	input:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
	win.input = input
	local save = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	save:SetSize(76, 20)
	save:SetPoint("BOTTOMRIGHT", -10, 30)
	save:SetText(T("Salvar"))
	save:SetScript("OnClick", function() PlaySound(856); DoSave() end)
	win.save = save
	win:EnableMouseWheel(true)
	win:SetScript("OnMouseWheel", function(_, d) offset = math.max(0, offset - d * 3); Refresh() end)
	-- missão nova, item novo: a lista acompanha com a janela aberta
	win:SetScript("OnShow", function() offset = 0; Refresh() end)
	win:Hide()
end

function Mod.ShowLinkWindow(which)
	if not win then Create() end
	if which == "quest" or which == "item" or which == "msg" then tab = which end
	if win:IsShown() and not which then win:Hide() return end
	win:Show()
	Refresh()
end
Mod.LinkWindowRows = function() return win and win.rows or {} end

for _, ev in ipairs({ "QUEST_LOG_UPDATE", "BAG_UPDATE_DELAYED", "PLAYER_EQUIPMENT_CHANGED" }) do
	M:On(ev, function() if win and win:IsShown() then Refresh() end end)
end

SLASH_MAGRAOLINKAR1 = "/linkar"
SlashCmdList.MAGRAOLINKAR = function(msg)
	msg = M.Norm(msg or "")
	Mod.ShowLinkWindow((msg:find("^miss") or msg:find("^quest")) and "quest" or (msg:find("^ite") and "item") or (msg:find("^mens") and "msg") or nil)
end
SLASH_MAGRAOMENSAGENS1 = "/mensagens"
SlashCmdList.MAGRAOMENSAGENS = function() Mod.ShowLinkWindow("msg") end

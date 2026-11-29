-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Treino 
-- Aba no grimório + janela avulsa com o que dá para aprender no treinador.
local _, M = ...
local T = M.T

local Mod = M:NewModule("treino", T("Treino"), {
	enabled = true, avisoNivel = true, botaoGrimorio = true, niveisAFrente = 60,
	mostrarRequisitos = true, mostrarAprendidas = false,
})
Mod.description = T("Mostra quais magias você pode aprender no treinador da sua classe e quanto custam.")

Mod.options = {
	{ type = "check", key = "botaoGrimorio", label = "Aba \"O que treinar?\" no grimório", reload = true, tip = "Uma aba nova no grimório (tecla P) com as magias que você já pode aprender e as que faltam nível." },
	{ type = "check", key = "avisoNivel", label = "Avisar no chat ao subir de nível quando houver magias novas" },
	{ type = "slider", key = "niveisAFrente", label = "Mostrar magias dos próximos níveis", min = 0, max = 60, step = 1,
		format = function(v) return v == 0 and T("não mostrar") or (v >= 60 and T("todos") or (v .. T(" níveis"))) end },
	{ type = "check", key = "mostrarRequisitos", label = "Mostrar magias que dependem de um posto anterior que você ainda não tem" },
	{ type = "check", key = "mostrarAprendidas", label = "Mostrar também as magias já aprendidas" },
	{ type = "button", label = "Abrir lista agora", func = function() M.ToggleTraining() end },
}

local _, playerClass = UnitClass("player")
local playerRace = select(3, UnitRace("player"))
local playerFaction = UnitFactionGroup("player")

local function Applies(spell)
	if spell.faction and spell.faction ~= playerFaction then return false end
	if spell.race and spell.race ~= playerRace then return false end
	if spell.races and spell.races[1] ~= playerRace and spell.races[2] ~= playerRace then return false end
	if spell.requiredTalentId and not M.IsSpellKnown(spell.requiredTalentId) then return false end
	return true
end

local function RequirementsMet(spell)
	if not spell.requiredIds then return true end
	for _, id in ipairs(spell.requiredIds) do
		if not M.IsSpellKnown(id) then return false end
	end
	return true
end

-- Magias da classe até 'maxLevel'. known=true inclui as já aprendidas.
local function Collect(maxLevel, includeKnown)
	local data = M.ClassData[playerClass]
	local out = {}
	if not data or not data.spellsByLevel then return out end
	for level, spells in pairs(data.spellsByLevel) do
		if level <= maxLevel then
			for _, s in ipairs(spells) do
				if Applies(s) then
					local known = M.IsSpellKnown(s.id)
					if includeKnown or not known then
						out[#out + 1] = { id = s.id, level = level, cost = s.cost or 0, ok = RequirementsMet(s), known = known }
					end
				end
			end
		end
	end
	table.sort(out, function(a, b) if a.level ~= b.level then return a.level < b.level end return a.id < b.id end)
	return out
end

function M.TrainingAvailable()
	local lvl = UnitLevel("player")
	local n, cost = 0, 0
	for _, s in ipairs(Collect(lvl)) do
		if s.ok then n = n + 1; cost = cost + s.cost end
	end
	return n, cost
end

-- Monta as seções: { {header = "..."}, {spell = s}, ... } e o resumo
local function Sections()
	local db = Mod.db
	local lvl = UnitLevel("player")
	local list = Collect(lvl + (db.niveisAFrente or 0), db.mostrarAprendidas)
	local now, blocked, future, known = {}, {}, {}, {}
	local nowCost = 0
	for _, s in ipairs(list) do
		if s.known then known[#known + 1] = s
		elseif s.level <= lvl and s.ok then now[#now + 1] = s; nowCost = nowCost + s.cost
		elseif s.level <= lvl then if db.mostrarRequisitos then blocked[#blocked + 1] = s end
		elseif s.ok or db.mostrarRequisitos then future[#future + 1] = s end
	end
	local out = {}
	if #now > 0 then
		out[#out + 1] = { header = "|cff40ff40" .. T("Disponível agora") .. "|r" } -- quantas e o total já aparecem no alto
		for _, s in ipairs(now) do out[#out + 1] = { spell = s } end
	end
	if #blocked > 0 then
		out[#out + 1] = { header = "|cffff9020" .. T("Falta o posto anterior") .. "|r" }
		for _, s in ipairs(blocked) do out[#out + 1] = { spell = s } end
	end
	local lastLevel
	for _, s in ipairs(future) do
		if s.level ~= lastLevel then
			lastLevel = s.level
			local diff = s.level - lvl
			out[#out + 1] = { header = T("Nível ") .. s.level .. "  |cff999999(" .. (T("faltam %d |4nível:níveis;")):format(diff) .. ")|r" }
		end
		out[#out + 1] = { spell = s }
	end
	if #known > 0 then
		out[#out + 1] = { header = "|cff999999" .. T("Já aprendidas") .. "|r" }
		for _, s in ipairs(known) do out[#out + 1] = { spell = s } end
	end
	local summary
	if #now > 0 then
		summary = (T("%d |4magia:magias; agora · total %s")):format(#now, M.Money(nowCost))
	elseif #out == 0 then
		summary = M.ClassData[playerClass] and T("Nada para treinar por enquanto.") or T("Sem dados para a sua classe.")
	else
		summary = T("Nada para treinar no seu nível agora.")
	end
	return out, summary
end

---------------------------------------------------------------------------
-- Lista com rolagem (usada na janela e na aba do grimório)
---------------------------------------------------------------------------
local function NewList(parent, name)
	local l = {}
	l.scroll = CreateFrame("ScrollFrame", name, parent, "UIPanelScrollFrameTemplate")
	l.content = CreateFrame("Frame", nil, l.scroll)
	l.content:SetSize(10, 10)
	l.scroll:SetScrollChild(l.content)
	l.rows = {}
	return l
end

local function Row(l, i)
	if l.rows[i] then return l.rows[i] end
	local r = CreateFrame("Button", nil, l.content)
	r:SetHeight(24)
	r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(20, 20)
	r.icon:SetPoint("LEFT", 4, 0)
	r.cost = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.cost:SetPoint("RIGHT", -4, 0)
	r.name = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	r.name:SetPoint("LEFT", r.icon, "RIGHT", 6, 0)
	r.name:SetPoint("RIGHT", r.cost, "LEFT", -6, 0)
	r.name:SetJustifyH("LEFT")
	r.name:SetWordWrap(false)
	r.header = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	r.header:SetPoint("LEFT", 4, 0)
	r.header:SetPoint("RIGHT", -4, 0)
	r.header:SetJustifyH("LEFT")
	M.OneLine(r.header)
	r:SetScript("OnEnter", function(self)
		if not self.spellID then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetSpellByID(self.spellID)
		if self.blocked then GameTooltip:AddLine(T("Aprenda o posto anterior primeiro."), 1, 0.4, 0.4) end
		if self.level then GameTooltip:AddLine(T("Nível ") .. self.level, 1, 0.82, 0) end
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	l.rows[i] = r
	return r
end

-- Desenha as seções em 'cols' colunas (cabeçalhos ocupam a linha inteira)
local function Fill(l, width, cols)
	local entries, summary = Sections()
	cols = math.max(1, cols or 1)
	local colW = math.floor(width / cols)
	local y, col, i = 0, 0, 0
	local lvl = UnitLevel("player")
	for _, e in ipairs(entries) do
		i = i + 1
		local r = Row(l, i)
		r:ClearAllPoints()
		if e.header then
			if col > 0 then y = y + 24; col = 0 end
			y = y + (y > 0 and 6 or 0)
			r.spellID, r.blocked, r.level = nil, nil, nil
			r.icon:Hide(); r.name:SetText(""); r.cost:SetText("")
			r.header:SetText(e.header)
			r:SetWidth(width)
			r:SetPoint("TOPLEFT", 0, -y)
			r:EnableMouse(false)
			y = y + 24
		else
			local s = e.spell
			local name, icon = M.SpellInfo(s.id)
			local rank = M.SpellRank(s.id)
			r.spellID, r.blocked, r.level = s.id, not s.ok and not s.known, s.level
			r.header:SetText("")
			r.icon:SetTexture(icon or 134400); r.icon:Show()
			r.icon:SetDesaturated(not s.ok or s.known or s.level > lvl)
			r.name:SetText((name or ("#" .. s.id)) .. ((rank and rank ~= "") and (" |cff999999(" .. rank .. ")|r") or ""))
			r.name:SetFontObject((s.ok and s.level <= lvl and not s.known) and "GameFontHighlight" or "GameFontDisable")
			if s.known then
				r.cost:SetText("|cff999999" .. T("aprendida") .. "|r")
			elseif s.cost > 0 then
				r.cost:SetText(((GetMoney() >= s.cost) and "" or "|cffff4040") .. M.Money(s.cost))
			else
				r.cost:SetText("|cff999999" .. T("grátis") .. "|r")
			end
			r:SetWidth(colW - 4)
			r:SetPoint("TOPLEFT", col * colW, -y)
			r:EnableMouse(true)
			col = col + 1
			if col >= cols then col = 0; y = y + 24 end
		end
		r:Show()
	end
	if col > 0 then y = y + 24 end
	for k = i + 1, #l.rows do l.rows[k]:Hide() end
	l.content:SetSize(width, math.max(10, y))
	return summary
end

---------------------------------------------------------------------------
-- Janela avulsa
---------------------------------------------------------------------------
local win
local function CreateWindow()
	win = CreateFrame("Frame", "MagraoTrainingFrame", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(400, 480)
	win:SetPoint("CENTER", 220, 0)
	win:SetFrameStrata("DIALOG")
	win:SetMovable(true)
	win:EnableMouse(true)
	win:SetClampedToScreen(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(T("O que treinar?"))
	win.summary = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	win.summary:SetPoint("TOPLEFT", 14, -32)
	win.list = NewList(win, "MagraoTrainingScroll")
	win.list.scroll:SetPoint("TOPLEFT", 10, -54)
	win.list.scroll:SetPoint("BOTTOMRIGHT", -30, 10)
	M.Solid(win)
	tinsert(UISpecialFrames, "MagraoTrainingFrame")
	win:SetScript("OnShow", function() Mod:Refresh() end)
	win:Hide()
end

---------------------------------------------------------------------------
-- Aba no grimório (grimório novo: PlayerSpellsFrame)
---------------------------------------------------------------------------
local book, tab, panel, active

local function IsAtlas(a) return a and C_Texture and C_Texture.GetAtlasInfo and C_Texture.GetAtlasInfo(a) ~= nil end

local function SetActive(on)
	if not panel then return end
	if on and InCombatLockdown() then return end
	active = on and true or false
	panel:SetShown(active)
	if tab.glow then tab.glow:SetShown(active) end
	local paged = book.PagedSpellsFrame
	if paged then paged:SetAlpha(active and 0 or 1) end
	if active then Mod:Refresh() end
end

local function AttachNewBook()
	book = PlayerSpellsFrame and PlayerSpellsFrame.SpellBookFrame
	if not book or tab then return end
	local tabs = type(book.CategoryTabSystem) == "table" and book.CategoryTabSystem or nil
	tab = CreateFrame("Button", "MagraoSpellbookTab", book)
	tab:SetSize(44, 32)
	tab:SetFrameLevel(book:GetFrameLevel() + 60)
	local bg = tab:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	if IsAtlas("spellbook-Tab-Frame-C60") then bg:SetAtlas("spellbook-Tab-Frame-C60") else bg:SetColorTexture(0.1, 0.08, 0.05, 0.9) end
	tab.icon = tab:CreateTexture(nil, "ARTWORK")
	tab.icon:SetSize(30, 28)
	tab.icon:SetPoint("BOTTOM", -1, 1)
	tab.icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
	tab.glow = tab:CreateTexture(nil, "OVERLAY")
	tab.glow:SetAllPoints()
	if IsAtlas("spellbook-Tab-Frame-Glow-C60") then tab.glow:SetAtlas("spellbook-Tab-Frame-Glow-C60") else tab.glow:SetColorTexture(1, 0.82, 0, 0.25) end
	tab.glow:Hide()
	tab:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	if tabs then
		tab:SetPoint("BOTTOMLEFT", tabs, "BOTTOMRIGHT", 8, 0)
	else
		tab:SetPoint("TOPLEFT", book, "TOPLEFT", 70, -26)
	end
	tab:SetScript("OnClick", function() PlaySound(856); SetActive(not active) end)
	tab:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(T("O que treinar?"))
		local n, cost = M.TrainingAvailable()
		GameTooltip:AddLine((T("%d |4magia:magias; agora · total %s")):format(n, M.Money(cost)), 1, 1, 1)
		GameTooltip:Show()
	end)
	tab:SetScript("OnLeave", function() GameTooltip:Hide() end)

	panel = CreateFrame("Frame", "MagraoSpellbookPanel", book)
	local area = book.PagedSpellsFrame or book
	panel:SetPoint("TOPLEFT", area, "TOPLEFT", 0, 0)
	panel:SetPoint("BOTTOMRIGHT", area, "BOTTOMRIGHT", 0, 0)
	panel:SetFrameLevel(book:GetFrameLevel() + 50)
	panel:EnableMouse(true)
	panel.title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	panel.title:SetPoint("TOPLEFT", 16, -6)
	panel.title:SetTextColor(0.25, 0.15, 0.05)
	panel.title:SetShadowOffset(0, 0)
	panel.summary = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	panel.summary:SetPoint("LEFT", panel.title, "RIGHT", 14, 0)
	panel.summary:SetPoint("RIGHT", panel, "RIGHT", -30, 0)
	panel.summary:SetJustifyH("LEFT")
	M.OneLine(panel.summary)
	panel.list = NewList(panel, "MagraoSpellbookScroll")
	panel.list.scroll:SetPoint("TOPLEFT", 12, -30)
	panel.list.scroll:SetPoint("BOTTOMRIGHT", -30, 8)
	-- fundo escuro discreto por trás da lista, para ler bem sobre o pergaminho
	local shade = panel:CreateTexture(nil, "BACKGROUND")
	shade:SetPoint("TOPLEFT", 6, -26)
	shade:SetPoint("BOTTOMRIGHT", -6, 4)
	shade:SetColorTexture(0, 0, 0, 0.55)
	panel:Hide()

	-- voltar ao grimório normal ao trocar de categoria ou fechar
	if EventRegistry then
		EventRegistry:RegisterCallback("PlayerSpellsFrame.SpellBookFrame.DisplayedSpellsChanged", function() if active then SetActive(false) end end, panel)
	end
	if tabs and type(tabs.tabs) == "table" then
		for _, b in ipairs(tabs.tabs) do b:HookScript("OnClick", function() SetActive(false) end) end
	end
	book:HookScript("OnHide", function() SetActive(false) end)
	panel:SetScript("OnSizeChanged", function() if active then Mod:Refresh() end end)
end

-- Grimório antigo (SpellBookFrame), se existir neste cliente
local function AttachOldBook()
	if not SpellBookFrame or SpellBookFrame.magraoButton then return end
	local b = CreateFrame("Button", "MagraoTrainingSpellbookButton", SpellBookFrame, "UIPanelButtonTemplate")
	b:SetSize(120, 22)
	b:SetText(T("O que treinar?"))
	b:SetPoint("TOPRIGHT", SpellBookFrame, "TOPRIGHT", -60, -40)
	b:SetFrameLevel(SpellBookFrame:GetFrameLevel() + 10)
	b:SetScript("OnClick", M.ToggleTraining)
	SpellBookFrame.magraoButton = b
end

function Mod:Refresh()
	if win and win:IsShown() then
		win.summary:SetText(Fill(win.list, 350, 1))
	end
	if panel and panel:IsShown() then
		local w = (panel:GetWidth() or 400) - 50
		local cols = w > 560 and 2 or 1
		panel.title:SetText(T("O que treinar?"))
		panel.summary:SetText(Fill(panel.list, w, cols))
	end
end

function M.ToggleTraining()
	if not Mod.active then return end
	if not win then CreateWindow() end
	win:SetShown(not win:IsShown())
end

function Mod:OnOptionChanged() self:Refresh() end

local IsLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
function Mod:OnLogin()
	if self.db.botaoGrimorio then
		AttachOldBook()
		if IsLoaded("Blizzard_PlayerSpells") then AttachNewBook() end
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_PlayerSpells" then AttachNewBook() end end)
	end
	M:On("PLAYER_LEVEL_UP", function()
		C_Timer.After(2, function()
			if not Mod.db.avisoNivel then return end
			local n, cost = M.TrainingAvailable()
			if n > 0 then
				M.Print("você pode aprender %d |4magia:magias; no treinador (%s). Digite |cffffd100/magrao treino|r.", n, M.Money(cost))
			end
			Mod:Refresh()
		end)
	end)
	M:On("LEARNED_SPELL_IN_TAB", function() Mod:Refresh() end)
	M:On("SPELLS_CHANGED", function() Mod:Refresh() end)
	M:On("PLAYER_MONEY", function() Mod:Refresh() end)
end

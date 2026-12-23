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
	enabled = true, avisoNivel = true, botaoGrimorio = true, proximosNiveis = 60,
	mostrarRequisitos = true, mostrarAprendidas = false, botoesTreinador = true, atualizarBarras = false,
})
Mod.description = T("Mostra quais magias você pode aprender no treinador da sua classe e quanto custam.")

Mod.options = {
	{ type = "header", text = "Treinador de classe" },
	{ type = "check", key = "botoesTreinador", label = "Mostrar os botões de treino e de atualização das barras" },
	{ type = "check", key = "atualizarBarras", label = "Atualizar as barras automaticamente ao aprender um posto novo",
		tip = "Substitui todos os atalhos de postos baixos, inclusive os repetidos. Deixe desligado se usa postos baixos de propósito." },
	{ type = "button", label = "Atualizar barras agora", func = function() Mod.UpdateBars() end },
	{ type = "header", text = "Grimório" },
	{ type = "check", key = "botaoGrimorio", label = "Aba \"O que treinar?\" no grimório", reload = true, tip = "Uma aba nova no grimório (tecla P) com as magias que você já pode aprender e as que faltam nível." },
	{ type = "check", key = "avisoNivel", label = "Avisar no chat ao subir de nível quando houver magias novas" },
	{ type = "slider", key = "proximosNiveis", label = "Mostrar magias dos próximos níveis", min = 0, max = 60, step = 1,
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
						local cost, estimate = Mod.TrainingCost(s)
						out[#out + 1] = { id = s.id, level = level, cost = cost, estimate = estimate, ok = RequirementsMet(s), known = known }
					end
				end
			end
		end
	end
	table.sort(out, function(a, b) if a.level ~= b.level then return a.level < b.level end return a.id < b.id end)
	return out
end

local function CostText(cost, estimate)
	if not cost then return "?" end
	return (estimate and "~" or "") .. (cost == 0 and T("grátis") or M.Money(cost))
end

local function Total(list)
	local n, cost, estimate = 0, 0, false
	for _, s in ipairs(list) do
		if s.ok then
			n = n + 1
			cost = cost and s.cost and cost + s.cost
			estimate = estimate or s.estimate
		end
	end
	return n, cost, estimate
end

function M.TrainingAvailable()
	return Total(Collect(UnitLevel("player")))
end

-- Monta as seções: { {header = "..."}, {spell = s}, ... } e o resumo
local function Sections()
	local db = Mod.db
	local lvl = UnitLevel("player")
	local list = Collect(lvl + (db.proximosNiveis or 60), db.mostrarAprendidas)
	local now, blocked, future, known = {}, {}, {}, {}
	for _, s in ipairs(list) do
		if s.known then known[#known + 1] = s
		elseif s.level <= lvl and s.ok then now[#now + 1] = s
		elseif s.level <= lvl then if db.mostrarRequisitos then blocked[#blocked + 1] = s end
		else future[#future + 1] = s end -- dos próximos níveis mostra todas: o posto anterior vem antes na própria lista
	end
	local out = {}
	if #now > 0 then
		out[#out + 1] = { titulo = T("Disponível agora"), header = "|cff40ff40" .. T("Disponível agora") .. "|r" } -- quantas e o total já aparecem no alto
		for _, s in ipairs(now) do out[#out + 1] = { spell = s } end
	end
	if #blocked > 0 then
		out[#out + 1] = { titulo = T("Falta o posto anterior"), header = "|cffff9020" .. T("Falta o posto anterior") .. "|r" }
		for _, s in ipairs(blocked) do out[#out + 1] = { spell = s } end
	end
	local lastLevel
	for _, s in ipairs(future) do
		if s.level ~= lastLevel then
			lastLevel = s.level
			local diff = s.level - lvl
			local falta = (T("faltam %d |4nível:níveis;")):format(diff)
			out[#out + 1] = { titulo = T("Nível ") .. s.level, sub = falta, header = T("Nível ") .. s.level .. "  |cff999999(" .. falta .. ")|r" }
		end
		out[#out + 1] = { spell = s }
	end
	if #known > 0 then
		out[#out + 1] = { titulo = T("Já aprendidas"), header = "|cff999999" .. T("Já aprendidas") .. "|r" }
		for _, s in ipairs(known) do out[#out + 1] = { spell = s } end
	end
	local summary
	if #now > 0 then
		local n, cost, estimate = Total(now)
		summary = (T("%d |4magia:magias; agora · total %s")):format(n, CostText(cost, estimate))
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

local function ShowTip(self)
	if not self.spellID then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetSpellByID(self.spellID)
	if self.estimate then GameTooltip:AddLine(T("~ Preço estimado. Confira no treinador da sua classe."), 1, 0.82, 0, true) end
	if self.blocked then GameTooltip:AddLine(T("Aprenda o posto anterior primeiro."), 1, 0.4, 0.4) end
	if self.level then GameTooltip:AddLine(T("Nível ") .. self.level, 1, 0.82, 0) end
	GameTooltip:Show()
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
	r:SetScript("OnEnter", ShowTip)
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
			else
				r.cost:SetText((s.cost and GetMoney() < s.cost and "|cffff4040" or "") .. CostText(s.cost, s.estimate))
			end
			r.estimate = not s.known and s.estimate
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

-- Páginas do grimório: mesmas texturas, letras e medidas do grimório do jogo
local VIEW_W, VIEW_H = 448, 520
local CELL_H, GAP_X, GAP_Y = 60, 15, 10
local ROWS = 7 -- linhas que cabem em cada página
local pageNow, askedText, waitingText = 1, {}, false

local function Atlas(tex, name)
	if IsAtlas(name) then tex:SetAtlas(name); return true end
	return false
end

local function Ink(fs)
	local c = SPELLBOOK_FONT_COLOR
	if type(c) == "table" and c.r then fs:SetTextColor(c.r, c.g, c.b) else fs:SetTextColor(0.25, 0.12, 0.01) end
	if fs.SetShadowOffset then fs:SetShadowOffset(0, 0) end
	return fs
end

-- o posto ("Posto 4") pode ainda não estar carregado; pede uma vez e redesenha
local function Rank(id)
	local rank = M.SpellRank(id)
	if rank and rank ~= "" then return rank end
	if not askedText[id] and C_Spell and C_Spell.RequestLoadSpellData then
		askedText[id] = true
		C_Spell.RequestLoadSpellData(id)
	end
	return ""
end

local function RefreshSoon()
	if waitingText or not active then return end
	waitingText = true
	C_Timer.After(0.2, function() waitingText = false; if active then Mod:Refresh() end end)
end

local function BookCell(i)
	local c = panel.cells[i]
	if c then return c end
	c = CreateFrame("Button", nil, panel)
	c.back = c:CreateTexture(nil, "BACKGROUND")
	c.back:SetPoint("CENTER", 5, -5)
	c.back:SetSize(236, 88)
	if IsAtlas("spellbook-item-backplate") then c.back:SetAtlas("spellbook-item-backplate", true) end
	c.box = CreateFrame("Frame", nil, c)
	c.box:SetSize(40, 40)
	c.box:SetPoint("LEFT")
	c.shadow = c.box:CreateTexture(nil, "BACKGROUND", nil, -1)
	c.shadow:SetSize(56, 56)
	c.shadow:SetPoint("CENTER")
	Atlas(c.shadow, "spellbook-item-needtrainer-shadow")
	c.train = c.box:CreateTexture(nil, "BACKGROUND", nil, 1)
	c.icon = c.box:CreateTexture(nil, "ARTWORK", nil, -1)
	c.icon:SetSize(36, 36)
	c.icon:SetPoint("CENTER")
	if IsAtlas("talents-node-circle-mask") and c.box.CreateMaskTexture then
		c.mask = c.box:CreateMaskTexture()
		c.mask:SetAtlas("talents-node-circle-mask")
		c.mask:SetAllPoints(c.icon)
		c.icon:AddMaskTexture(c.mask)
	end
	c.border = c.box:CreateTexture(nil, "OVERLAY", nil, 1)
	c.train:SetAllPoints(c.border)
	c.hover = c.box:CreateTexture(nil, "OVERLAY", nil, 2)
	c.hover:SetAllPoints()
	c.hover:SetBlendMode("ADD")
	c.hover:SetAlpha(0.35)
	c.hover:Hide()
	-- nome, posto e preço: um bloco centralizado na altura, como no grimório
	c.text = CreateFrame("Frame", nil, c)
	c.text:SetPoint("LEFT", 50, -1)
	c.text:SetPoint("RIGHT", 0, -1)
	c.name = Ink(c.text:CreateFontString(nil, "ARTWORK", "SystemFont_Large"))
	c.name:SetPoint("TOPLEFT")
	c.name:SetPoint("TOPRIGHT")
	c.rank = Ink(c.text:CreateFontString(nil, "ARTWORK", "SystemFont_Med1"))
	c.cost = Ink(c.text:CreateFontString(nil, "ARTWORK", "SystemFont_Med1"))
	for _, fs in ipairs({ c.name, c.rank, c.cost }) do fs:SetJustifyH("LEFT"); M.OneLine(fs) end
	c:SetScript("OnEnter", function(self)
		self.hover:Show()
		self.back:SetAlpha(1)
		ShowTip(self)
	end)
	c:SetScript("OnLeave", function(self)
		self.hover:Hide()
		self.back:SetAlpha(0.25)
		GameTooltip:Hide()
	end)
	panel.cells[i] = c
	return c
end

local function BookHeader(i)
	local h = panel.headers[i]
	if h then return h end
	h = CreateFrame("Frame", nil, panel)
	h.back = h:CreateTexture(nil, "BACKGROUND")
	h.back:SetSize(416, 106)
	h.back:SetAlpha(0.65)
	Atlas(h.back, "spellbook-list-backplate")
	h.text = Ink(h:CreateFontString(nil, "ARTWORK", "SystemFont_Huge2"))
	h.text:SetPoint("LEFT", -8, 14)
	h.back:SetPoint("LEFT", h.text, "LEFT", -77, -4)
	h.sub = Ink(h:CreateFontString(nil, "ARTWORK", "SystemFont_Med1"))
	h.sub:SetPoint("BOTTOMLEFT", h.text, "BOTTOMRIGHT", 10, 1)
	h.line = h:CreateTexture(nil, "ARTWORK")
	h.line:SetHeight(11)
	h.line:SetPoint("BOTTOMLEFT", -32, 0)
	h.line:SetPoint("BOTTOMRIGHT", -60, 0)
	if not Atlas(h.line, "spellbook-divider") then
		h.line:SetHeight(1)
		h.line:SetColorTexture(0.25, 0.12, 0.01, 0.5)
	end
	panel.headers[i] = h
	return h
end

local function FillCell(c, s)
	local lvl = UnitLevel("player")
	local name, icon = M.SpellInfo(s.id)
	local now = s.ok and s.level <= lvl and not s.known
	local passive = C_Spell and C_Spell.IsSpellPassive and C_Spell.IsSpellPassive(s.id) and c.mask and true or false
	local lit = now or s.known
	c.spellID, c.blocked, c.level = s.id, not s.ok and not s.known, s.level
	c.icon:SetTexture(icon or 134400)
	c.icon:SetDesaturated(not lit)
	c.icon:SetAlpha(lit and 1 or 0.6)
	if c.mask then c.mask:SetShown(passive) end
	c.border:ClearAllPoints()
	if passive then
		c.border:SetAllPoints(c.box)
		Atlas(c.border, lit and "talents-node-circle-gray" or "spellbook-item-iconframe-passive-inactive")
	elseif lit then
		c.border:SetPoint("TOPLEFT", -11, 1)
		c.border:SetPoint("BOTTOMRIGHT", 1, -7)
		Atlas(c.border, "spellbook-item-iconframe")
	else
		c.border:SetPoint("TOPLEFT", -10, 1)
		c.border:SetPoint("BOTTOMRIGHT", 2, -5)
		Atlas(c.border, "spellbook-item-iconframe-inactive")
	end
	local trainArt = Atlas(c.train, passive and "spellbook-item-needtrainer-passive-backplate" or "spellbook-item-needtrainer-iconframe-backplate")
	c.train:SetShown(now and trainArt)
	c.shadow:SetShown(now)
	Atlas(c.hover, passive and "spellbook-item-iconframe-passive-hover" or "spellbook-item-iconframe-hover")
	c.back:SetAlpha(0.25)
	c.hover:Hide()

	local rank = Rank(s.id)
	c.name:SetText(name or ("#" .. s.id))
	c.rank:SetText(rank)
	if s.known then
		c.cost:SetText(T("aprendida"))
	else
		c.cost:SetText((s.cost and GetMoney() < s.cost and "|cff9a1010" or "") .. CostText(s.cost, s.estimate))
	end
	c.estimate = not s.known and s.estimate
	c.text:SetAlpha(lit and 1 or 0.75)
	-- sem posto, o preço sobe para o lugar dele
	c.rank:ClearAllPoints()
	c.rank:SetPoint("TOPLEFT", c.name, "BOTTOMLEFT", 0, -2)
	c.rank:SetPoint("RIGHT", c.text, "RIGHT")
	c.cost:ClearAllPoints()
	c.cost:SetPoint("TOPLEFT", rank ~= "" and c.rank or c.name, "BOTTOMLEFT", 0, -2)
	c.cost:SetPoint("RIGHT", c.text, "RIGHT")
	local h = c.name:GetStringHeight() + 2 + c.cost:GetStringHeight()
	if rank ~= "" then h = h + 2 + c.rank:GetStringHeight() end
	c.text:SetHeight(math.max(1, h))
end

-- Distribui as seções: devolve cada item com a folha, a linha e a coluna
local function Paginate(entries)
	local placed, sheet, row, col = {}, 1, 1, 1
	for i, e in ipairs(entries) do
		if e.header then
			if col > 1 then row, col = row + 1, 1 end
			if row > ROWS - 1 and i > 1 then sheet, row = sheet + 1, 1 end -- título não fica sozinho no pé da página
			placed[#placed + 1] = { e = e, sheet = sheet, row = row, col = 1 }
			row = row + 1
		else
			if row > ROWS then sheet, row, col = sheet + 1, 1, 1 end
			placed[#placed + 1] = { e = e, sheet = sheet, row = row, col = col }
			col = col + 1
			if col > 2 then row, col = row + 1, 1 end
		end
	end
	return placed, sheet
end

local function FillBook()
	local entries, summary = Sections()
	local perPage = book.isMinimized == true and 1 or 2
	local placed, sheets = Paginate(entries)
	local pages = math.max(1, math.ceil(sheets / perPage))
	pageNow = math.max(1, math.min(pageNow, pages))
	local first = (pageNow - 1) * perPage
	local cellW = (VIEW_W - GAP_X) / 2
	local nc, nh = 0, 0
	for _, p in ipairs(placed) do
		local side = p.sheet - first
		if side >= 1 and side <= perPage then
			local f
			if p.e.header then
				nh = nh + 1
				f = BookHeader(nh)
				f:SetSize(VIEW_W, CELL_H)
				f.text:SetText(p.e.titulo)
				f.sub:SetText(p.e.sub or "")
			else
				nc = nc + 1
				f = BookCell(nc)
				f:SetSize(cellW, CELL_H)
				FillCell(f, p.e.spell)
			end
			f:ClearAllPoints()
			f:SetPoint("TOPLEFT", panel.views[side], "TOPLEFT", (p.col - 1) * (cellW + GAP_X), -(p.row - 1) * (CELL_H + GAP_Y))
			f:Show()
		end
	end
	for i = nc + 1, #panel.cells do panel.cells[i]:Hide() end
	for i = nh + 1, #panel.headers do panel.headers[i]:Hide() end
	panel.summary:SetText(summary)
	panel.pageText:SetText((PAGE_NUMBER_WITH_MAX or "%d / %d"):format(pageNow, pages))
	panel.prev:SetEnabled(pageNow > 1)
	panel.next:SetEnabled(pageNow < pages)
	panel.pages = pages
end

local function Turn(delta)
	local new = math.max(1, math.min(pageNow + delta, panel.pages or 1))
	if new == pageNow then return end
	pageNow = new
	GameTooltip:Hide()
	PlaySound((SOUNDKIT and SOUNDKIT.IG_ABILITY_PAGE_TURN) or 836)
	Mod:Refresh()
end

local function PageButton(kind, delta)
	local b = CreateFrame("Button", nil, panel)
	b:SetSize(32, 32)
	b:SetNormalTexture("Interface\\Buttons\\UI-SpellbookIcon-" .. kind .. "-Up")
	b:SetPushedTexture("Interface\\Buttons\\UI-SpellbookIcon-" .. kind .. "-Down")
	b:SetDisabledTexture("Interface\\Buttons\\UI-SpellbookIcon-" .. kind .. "-Disabled")
	b:SetHighlightTexture("Interface\\Buttons\\UI-Common-MouseHilight", "ADD")
	b:SetScript("OnClick", function() Turn(delta) end)
	return b
end

local function SetActive(on)
	if not panel then return end
	if on and InCombatLockdown() then return end
	active = on and true or false
	panel:SetShown(active)
	if tab.glow then tab.glow:SetShown(active) end
	local paged = book.PagedSpellsFrame
	if paged then paged:SetAlpha(active and 0 or 1) end
	if active then pageNow = 1; Mod:Refresh() end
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
		local n, cost, estimate = M.TrainingAvailable()
		GameTooltip:AddLine((T("%d |4magia:magias; agora · total %s")):format(n, CostText(cost, estimate)), 1, 1, 1)
		GameTooltip:Show()
	end)
	tab:SetScript("OnLeave", function() GameTooltip:Hide() end)

	panel = CreateFrame("Frame", "MagraoSpellbookPanel", book)
	local area = book.PagedSpellsFrame or book
	panel:SetPoint("TOPLEFT", area, "TOPLEFT", 0, 0)
	panel:SetPoint("BOTTOMRIGHT", area, "BOTTOMRIGHT", 0, 0)
	panel:SetFrameLevel(book:GetFrameLevel() + 50)
	panel:EnableMouse(true)
	panel.cells, panel.headers, panel.views = {}, {}, {}
	-- mesmas posições das duas páginas do grimório do jogo
	for i = 1, 2 do
		local view = CreateFrame("Frame", nil, panel)
		view:SetSize(VIEW_W, VIEW_H)
		if i == 1 then view:SetPoint("TOPLEFT", 85, -45) else view:SetPoint("TOPRIGHT", -50, -45) end
		panel.views[i] = view
	end
	panel.next = PageButton("NextPage", 1)
	panel.next:SetPoint("BOTTOMRIGHT", -75, 40)
	panel.prev = PageButton("PrevPage", -1)
	panel.prev:SetPoint("RIGHT", panel.next, "LEFT", -8, 0)
	panel.pageText = Ink(panel:CreateFontString(nil, "ARTWORK", "SystemFont_Med3"))
	panel.pageText:SetPoint("RIGHT", panel.prev, "LEFT", -8, 0)
	panel.summary = Ink(panel:CreateFontString(nil, "ARTWORK", "SystemFont_Med3"))
	panel.summary:SetPoint("LEFT", panel, "BOTTOMLEFT", 85, 56)
	panel.summary:SetPoint("RIGHT", panel.pageText, "LEFT", -12, 0)
	panel.summary:SetJustifyH("LEFT")
	M.OneLine(panel.summary)
	panel:EnableMouseWheel(true)
	panel:SetScript("OnMouseWheel", function(_, delta) Turn(-delta) end)
	panel:Hide()

	-- voltar ao grimório normal ao trocar de categoria ou fechar
	if EventRegistry then
		EventRegistry:RegisterCallback("PlayerSpellsFrame.SpellBookFrame.DisplayedSpellsChanged", function() if active then SetActive(false) end end, panel)
	end
	if tabs and type(tabs.tabs) == "table" then
		for _, b in ipairs(tabs.tabs) do b:HookScript("OnClick", function() SetActive(false) end) end
	end
	book:HookScript("OnHide", function() SetActive(false) end)
	panel:SetScript("OnSizeChanged", RefreshSoon)
	if type(book.SetMinimized) == "function" then hooksecurefunc(book, "SetMinimized", RefreshSoon) end
	M:On("SPELL_TEXT_UPDATE", RefreshSoon)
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
		FillBook()
	end
end

function M.ToggleTraining()
	if not Mod.active then return end
	if not win then CreateWindow() end
	win:SetShown(not win:IsShown())
end

function Mod:OnOptionChanged(key)
	if key == "botoesTreinador" then self.RefreshTrainer() end
	self:Refresh()
end

local IsLoaded = (C_AddOns and C_AddOns.IsAddOnLoaded) or IsAddOnLoaded
function Mod:OnLogin()
	self.InitTrainer()
	self.db.niveisAFrente = nil -- ajuste antigo, que podia estar em poucos níveis
	if self.db.botaoGrimorio then
		AttachOldBook()
		if IsLoaded("Blizzard_PlayerSpells") then AttachNewBook() end
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_PlayerSpells" then AttachNewBook() end end)
	end
	M:On("PLAYER_LEVEL_UP", function()
		C_Timer.After(2, function()
			if not Mod.db.avisoNivel then return end
			local n, cost, estimate = M.TrainingAvailable()
			if n > 0 then
				M.Print("você pode aprender %d |4magia:magias; no treinador (%s). Digite |cffffd100/magrao treino|r.", n, CostText(cost, estimate))
			end
			Mod:Refresh()
		end)
	end)
	M:On("LEARNED_SPELL_IN_TAB", function() Mod:Refresh() end)
	M:On("SPELLS_CHANGED", function() Mod:Refresh() end)
	M:On("PLAYER_MONEY", function() Mod:Refresh() end)
end

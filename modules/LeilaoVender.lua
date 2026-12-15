-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Leilão: vender os itens da bolsa
-- Lista o que pode ir a leilão com o menor preço atual. O jogo só deixa anunciar
-- dentro de um clique do jogador: cada clique no botão anuncia um item.
local _, M = ...
local T = M.T
local Mod = M.byKey.leilao
local unpack = unpack or table.unpack

local FRESH = 10      -- minutos: preço mais velho que isso é consultado de novo
local CUT = 0.95      -- o que sobra depois da taxa do leilão
local WAIT = 8        -- segundos esperando a resposta do jogo

local win
local state = {}      -- por linha: { on, price, qty, note }
local list = {}
local waiting         -- { key, t, value, deposit } anúncio enviado, sem resposta ainda
local confirm         -- o jogo pediu confirmação: { key, args }
local editing         -- linha aberta no editor
local session = { n = 0, value = 0, deposit = 0 }
local lastScan = -100
local all = false     -- "Anunciar todos" ligado: a rodinha anuncia

local function AH() return C_AuctionHouse end
local function St(key)
	state[key] = state[key] or {}
	return state[key]
end

---------------------------------------------------------------------------
-- Preço
---------------------------------------------------------------------------
-- alguns clientes só aceitam prata cheia
local function Round(price)
	local a = AH()
	if a.SupportsCopperValues and not a.SupportsCopperValues() then
		return math.max(100, math.floor(price / 100) * 100)
	end
	return math.max(1, math.floor(price))
end

-- média do que já foi visto: para estranhar um preço muito abaixo do normal
local function Reference(id, sub, price, seen)
	MagraoDB.leilaoMedia = MagraoDB.leilaoMedia or {}
	local key = (Mod.placeName or "") .. ":" .. id .. ":" .. sub
	local r = MagraoDB.leilaoMedia[key]
	local avg, n = r and r[1], r and r[2] or 0
	local odd = n >= 3 and price < avg * 0.4
	-- no máximo uma amostra por hora
	if not r then
		MagraoDB.leilaoMedia[key] = { price, 1, seen }
	elseif seen - r[3] >= 60 then
		r[1], r[2], r[3] = avg + (price - avg) * 0.25, n + 1, seen
	end
	return odd, avg
end

local function AskPrice(min, own)
	local p = min
	-- o mais barato já pode ser seu: não briga com o próprio preço
	if not own then
		if Mod.db.venderModo == "cobre" then p = min - 1
		elseif Mod.db.venderModo == "pct1" then p = min * 0.99
		elseif Mod.db.venderModo == "pct5" then p = min * 0.95 end
	end
	return Round(p)
end

local function Status(loc)
	local a = AH()
	if not a.GetItemCommodityStatus then return 0 end
	local ok, s = pcall(a.GetItemCommodityStatus, loc)
	return ok and not M.IsSecret(s) and s or 0
end

local function Duration() return Mod.db.venderDuracao or 2 end

local function Deposit(row, qty)
	local a = AH()
	local ok, d
	if row.commodity then
		if a.CalculateCommodityDeposit then ok, d = pcall(a.CalculateCommodityDeposit, row.id, Duration(), qty) end
	elseif a.CalculateItemDeposit then
		ok, d = pcall(a.CalculateItemDeposit, row.loc, Duration(), qty)
	end
	return ok and type(d) == "number" and not M.IsSecret(d) and d or nil
end

---------------------------------------------------------------------------
-- Lista
---------------------------------------------------------------------------
local function Judge(row)
	local st = St(row.key)
	local price, seen, gone = Mod.PlacePrice(row.id, row.link)
	local now = Mod.Now()
	row.min = price and price > 0 and price or nil
	local fresh = row.min and now - seen <= FRESH and gone <= seen
	local none = gone and gone > (seen or 0) and now - gone <= FRESH
	row.block, row.warn, row.price = nil, nil, nil
	if st.price then
		row.price = Round(st.price)
	elseif fresh then
		row.price = AskPrice(row.min, Mod.own[row.id .. ":" .. Mod.SubOf(row.link)])
		local odd, avg = Reference(row.id, Mod.SubOf(row.link), row.min, seen)
		if odd then row.warn = (T("preço suspeito: o normal é %s")):format(M.Money(avg)) end
	elseif none then
		row.block = T("ninguém vendendo: digite o preço")
	else
		row.block, row.stale = T("sem preço atual"), true
	end
	if row.status == 0 then row.block, row.loading = T("consultando..."), true end
	if row.price and row.vendor > row.price * CUT then row.block = T("o vendedor paga mais") end
	if row.upgrade then row.warn = T("melhor que o seu") end
	if row.kept then row.warn = T("na sua lista Nunca vender") end
	if st.note then row.warn = st.note end
	row.qty = math.max(1, math.min(st.qty or row.max, row.count))
	if row.max <= 0 and not st.qty then row.warn = row.warn or T("guardado para você") end
	row.on = not row.block and (st.on or (st.on == nil and not row.warn)) or false
	row.deposit = not row.block and Deposit(row, row.qty) or nil
end

local function Build()
	wipe(list)
	if not Mod.IsOpen() then return end
	local byKey = {}
	local never = M.byKey.vendas and M.byKey.vendas.db and M.byKey.vendas.db.nunca or {}
	for _, bag in ipairs(M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			local id, link = info and info.itemID, info and info.hyperlink
			if id and link and not info.isBound and not info.isLocked and not M.IsQuestItem(bag, slot) and not Mod.db.nuncaAnunciar[id] then
				local name, _, quality, _, _, _, _, _, _, _, vendor, classID, _, bind = M.GetItemInfo(link)
				quality = info.quality or quality
				if name and not Mod.NEVER[bind or 0] and classID ~= 12 and Mod.db.venderQualidades[quality or 1] then
					local loc = ItemLocation:CreateFromBagAndSlot(bag, slot)
					local valid = true
					if AH().IsSellItemValid then
						local ok, v = pcall(AH().IsSellItemValid, loc, false)
						valid = ok and v
					end
					if valid then
						local status = Status(loc)
						local commodity = status == 2
						local key = commodity and ("c" .. id) or (bag .. ":" .. slot .. ":" .. link)
						local row = byKey[key]
						if row then
							row.count = row.count + (info.stackCount or 1)
						else
							row = { key = key, id = id, link = link, name = name, icon = info.iconFileID, quality = quality, bag = bag, slot = slot, loc = loc,
								status = status, commodity = commodity, vendor = vendor or 0, classID = classID,
								count = info.stackCount or 1,
								upgrade = (classID == 2 or classID == 4) and M.KeepUpgrade and M.KeepUpgrade(link) or false,
								kept = never[id] or false }
							byKey[key] = row
							list[#list + 1] = row
						end
					end
				end
			end
		end
	end
	for _, row in ipairs(list) do
		row.max = row.count
		if row.commodity then
			if row.classID == 0 then row.max = row.count - (Mod.db.venderGuardar or 0) end
		else
			-- fora das mercadorias o preço pode valer por anúncio: um por vez, sem risco
			row.count, row.max = 1, 1
		end
		Judge(row)
	end
	table.sort(list, function(a, b)
		if a.on ~= b.on then return a.on end
		local va, vb = (a.price or 0) * a.qty, (b.price or 0) * b.qty
		if va ~= vb then return va > vb end
		return a.key < b.key
	end)
end

local function Next()
	for _, row in ipairs(list) do
		if row.on and row.price and not row.block then return row end
	end
end

local function Totals()
	local n, value, deposit = 0, 0, 0
	for _, row in ipairs(list) do
		if row.on then n, value, deposit = n + 1, value + row.price * row.qty, deposit + (row.deposit or 0) end
	end
	return n, value, deposit
end

local Refresh, Draw

local function Rescan(force)
	if Mod.Busy() or (not force and GetTime() - lastScan < 30) then return end
	lastScan = GetTime()
	Mod.ScanMine(true)
end

---------------------------------------------------------------------------
-- Anunciar (sempre dentro do clique do jogador)
---------------------------------------------------------------------------
local function Done(ok, note)
	local w = waiting
	waiting = nil
	if not w then return end
	local st = St(w.key)
	st.on, st.price, st.qty = false, nil, nil
	if ok then
		st.note = T("anunciado")
		session.n, session.value, session.deposit = session.n + 1, session.value + w.value, session.deposit + w.deposit
	else
		st.note = note
	end
	Refresh()
	if ok and not Next() then
		M.Print("%d anúncios feitos, pedindo %s (depósito: %s).", session.n, M.Money(session.value), M.Money(session.deposit))
		session = { n = 0, value = 0, deposit = 0 }
	end
end

local function Send(fn, row, args)
	waiting = { key = row.key, t = GetTime(), value = row.price * row.qty, deposit = row.deposit or 0 }
	local ok, needs = pcall(fn, unpack(args, 1, args.n))
	if not ok then
		Done(false, T("o jogo recusou"))
	elseif needs == true then
		waiting = nil
		return true
	end
end

-- wheel = veio da rodinha: aí um aviso do jogo nunca é confirmado sem querer
function Mod.PostNext(wheel)
	if not Mod.IsOpen() or waiting or Mod.Busy() then return end
	local a = AH()
	if not a.IsThrottledMessageSystemReady() then return end
	local c = confirm
	confirm = nil
	Build()
	local row = Next()
	if not row then Refresh() return end
	if row.deposit and row.deposit > GetMoney() then
		M.Print("dinheiro insuficiente para o depósito (%s).", M.Money(row.deposit))
		all = false
		Refresh()
		return
	end
	local qty = row.qty
	if row.commodity and a.GetAvailablePostCount then
		local ok, n = pcall(a.GetAvailablePostCount, row.loc)
		if ok and type(n) == "number" and n > 0 then qty = math.min(qty, n) end
	end
	row.qty = qty
	local args
	if row.commodity then args = { row.loc, Duration(), qty, row.price, n = 4 }
	else args = { row.loc, Duration(), 1, nil, row.price, n = 5 } end
	-- segundo clique: só confirma se for exatamente o mesmo anúncio
	if c and c.key == row.key and c.price == row.price and c.qty == qty then
		Send(row.commodity and a.ConfirmPostCommodity or a.ConfirmPostItem, row, args)
	elseif Send(row.commodity and a.PostCommodity or a.PostItem, row, args) then
		if wheel then
			-- o jogo quer confirmação: pula, e depois você decide com calma
			local st = St(row.key)
			st.on, st.note = false, T("o jogo pede confirmação")
		else
			confirm = { key = row.key, price = row.price, qty = qty }
		end
	end
	Refresh()
end

-- "Anunciar todos": o jogo exige uma ação sua por anúncio e só recebe um de cada vez, e
-- girar a rodinha é uma ação. Então cada toque da rodinha sobre a janela anuncia um.
function Mod.PostAll()
	if all then
		all = false
	elseif Mod.IsOpen() and Next() then
		all, confirm = true, nil
		Mod.PostNext(true) -- este clique já vale para o primeiro
	end
	if win and win:IsShown() then Draw() end
end
function Mod.PostingAll() return all end

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local ROW_H, W = 28, 540
local COLS = { name = 58, qty = 262, price = 300, total = 408 }

local function CloseEditor()
	editing = nil
	if win then win.editor:Hide() end
end

local function OpenEditor(row)
	editing = row.key
	local e = win.editor
	e.name:SetText(row.link)
	e.qty:SetText(tostring(row.qty))
	e.qty:SetEnabled(row.commodity)
	local p = row.price or row.min or 0
	e.g:SetText(tostring(math.floor(p / 10000)))
	e.s:SetText(tostring(math.floor(p / 100) % 100))
	e.c:SetText(tostring(p % 100))
	e:Show()
end

local function ApplyEditor()
	if not editing then return end
	local e, st = win.editor, St(editing)
	local p = (tonumber(e.g:GetText()) or 0) * 10000 + (tonumber(e.s:GetText()) or 0) * 100 + (tonumber(e.c:GetText()) or 0)
	st.price = p > 0 and p or nil
	st.qty = tonumber(e.qty:GetText())
	st.on, st.note, confirm = p > 0 or nil, nil, nil
	CloseEditor()
	Refresh()
end
Mod.SellEditor = { open = function(row) OpenEditor(row) end, apply = ApplyEditor }

local function Row(i)
	local r = win.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, win.content)
	r:SetSize(W - 46, ROW_H)
	r:SetPoint("TOPLEFT", 0, -(i - 1) * ROW_H)
	r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	r.check = CreateFrame("CheckButton", nil, r, "UICheckButtonTemplate")
	r.check:SetSize(22, 22)
	r.check:SetPoint("LEFT", 2, 0)
	r.check:SetScript("OnClick", function(self)
		local st = St(r.row.key)
		st.on, confirm = self:GetChecked() and true or false, nil
		Refresh()
	end)
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(22, 22)
	r.icon:SetPoint("LEFT", 28, 0)
	local function Text(x, w, font, justify)
		local t = r:CreateFontString(nil, "OVERLAY", font)
		t:SetPoint("LEFT", x, 0)
		t:SetWidth(w)
		t:SetJustifyH(justify or "LEFT")
		M.OneLine(t)
		return t
	end
	r.name = Text(COLS.name, 200, "GameFontHighlightSmall")
	r.qty = Text(COLS.qty, 34, "GameFontHighlightSmall", "RIGHT")
	r.price = Text(COLS.price, 100, "GameFontHighlightSmall", "RIGHT")
	r.note = Text(COLS.total - 106, 190, "GameFontDisableSmall", "RIGHT")
	r.total = Text(COLS.total, 84, "GameFontNormalSmall", "RIGHT")
	r:SetScript("OnClick", function() PlaySound(856); OpenEditor(r.row) end)
	r:SetScript("OnEnter", function(self)
		local row = self.row
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetHyperlink(row.link)
		if row.block or row.warn then GameTooltip:AddLine(row.block or row.warn, 1, 0.5, 0.2, true) end
		if row.min then GameTooltip:AddDoubleLine(T("Menor preço no leilão"), M.Money(row.min), 1, 0.82, 0, 1, 1, 1) end
		if row.deposit then GameTooltip:AddDoubleLine(T("Depósito"), M.Money(row.deposit), 1, 0.82, 0, 1, 1, 1) end
		GameTooltip:AddLine(T("Clique: mudar preço ou quantidade"), 0.7, 0.7, 0.7)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.rows[i] = r
	return r
end

local function UpdateButton()
	local n = Totals()
	local row = Next()
	local text, on
	if waiting then text = T("Anunciando...")
	elseif Mod.Busy() then text = T("Consultando preços...")
	elseif not row then text = T("Nada para anunciar")
	elseif confirm and confirm.key == row.key then text, on = T("Confirmar o anúncio"), true
	else text, on = (T("Anunciar próximo (faltam %d)")):format(n), true end
	if on and not AH().IsThrottledMessageSystemReady() then on = false end
	-- acabou (ou nada pronto): sai do modo da rodinha
	if all and not row and not waiting and not Mod.Busy() then all = false end
	if all then
		if row and not waiting and not Mod.Busy() then text = (T("Gire a rodinha (faltam %d)")):format(n) end
		win.all:SetText(T("Parar"))
	else
		win.all:SetText((T("Anunciar todos (%d)")):format(n))
	end
	win.all:SetEnabled(all or (row and not waiting and not Mod.Busy()) and true or false)
	win.wheel:SetShown(all)
	win.post:SetText(text)
	win.post:SetEnabled(on or false)
end

-- textos do topo e linhas, sem refazer a lista
function Draw()
	for i, row in ipairs(list) do
		local r = Row(i)
		r.row = row
		r.icon:SetTexture(row.icon)
		r.name:SetText(row.link)
		r.name:SetAlpha(row.on and 1 or 0.6)
		r.check:SetChecked(row.on)
		r.check:SetEnabled(not row.block)
		local show = row.price ~= nil and not row.block
		local why = row.block or (not row.on and row.warn) or nil
		r.qty:SetText(row.qty > 1 and ("x" .. row.qty) or "")
		r.price:SetText(show and not why and M.Money(row.price) or "")
		r.total:SetText(show and not why and M.Money(row.price * row.qty) or "")
		r.note:SetText(why or "")
		r:Show()
	end
	for i = #list + 1, #win.rows do win.rows[i]:Hide() end
	win.content:SetHeight(math.max(10, #list * ROW_H))
	win.empty:SetShown(#list == 0)
	local n, value, deposit = Totals()
	win.sum:SetText((T("%d para anunciar  ·  total %s  ·  depósito %s")):format(n, M.Money(value), M.Money(deposit)))
	UpdateButton()
end

function Refresh()
	if not win or not win:IsShown() then return end
	Build()
	Draw()
end
Mod.RefreshSell = function() Refresh() end
Mod.SellList = function() return list end
Mod.SellNext = Next

local queued
local function Queue()
	if queued or not win or not win:IsShown() then return end
	queued = true
	C_Timer.After(0.1, function() queued = nil; Refresh() end)
end

local elapsed, slow = 0, 0
local function OnUpdate(_, dt)
	elapsed = elapsed + (dt or 0)
	if elapsed < 0.25 then return end
	slow, elapsed = slow + elapsed, 0
	-- sem resposta: pode ter sido anunciado, então não repete sozinho
	if waiting and GetTime() - waiting.t > WAIT then Done(false, T("sem resposta: confira seus leilões")) end
	if slow >= 1 then
		slow = 0
		local stale, loading
		for _, row in ipairs(list) do
			stale = stale or row.stale or (row.on and not St(row.key).price and select(2, Mod.PlacePrice(row.id, row.link)) < Mod.Now() - FRESH)
			loading = loading or row.loading
		end
		if stale and not waiting then Rescan() end
		if loading or stale then Refresh() end
	end
	UpdateButton()
end
Mod.SellTick = OnUpdate

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoLeilaoVender", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(W, 500)
	win:SetFrameStrata("DIALOG")
	win:SetToplevel(true)
	win:SetClampedToScreen(true)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	if AuctionHouseFrame and AuctionHouseFrame.GetRight then win:SetPoint("TOPLEFT", AuctionHouseFrame, "TOPRIGHT", 6, 0)
	else win:SetPoint("CENTER") end
	M.Solid(win)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(M.COLOR .. "Magrão|r  ·  " .. T("Vender meus itens"))

	local function Head(x, w, text, justify)
		local t = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		t:SetPoint("TOPLEFT", 12 + x, -32)
		t:SetWidth(w)
		t:SetJustifyH(justify or "LEFT")
		M.OneLine(t)
		t:SetText(text)
	end
	Head(COLS.name, 200, T("Item"))
	Head(COLS.price, 100, T("Preço (cada)"), "RIGHT")
	Head(COLS.total, 84, T("Total"), "RIGHT")

	win.scroll = CreateFrame("ScrollFrame", "MagraoLeilaoVenderScroll", win, "UIPanelScrollFrameTemplate")
	win.scroll:SetPoint("TOPLEFT", 12, -50)
	win.scroll:SetPoint("BOTTOMRIGHT", -34, 112)
	win.content = CreateFrame("Frame", nil, win.scroll)
	win.content:SetSize(W - 46, 10)
	win.scroll:SetScrollChild(win.content)
	win.rows = {}
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	win.empty:SetPoint("CENTER", win.scroll)
	win.empty:SetText(T("Nenhum item da bolsa pode ir a leilão."))

	-- editor da linha clicada
	local e = CreateFrame("Frame", nil, win)
	win.editor = e
	e:SetPoint("BOTTOMLEFT", 12, 78)
	e:SetPoint("BOTTOMRIGHT", -12, 78)
	e:SetHeight(28)
	e.name = e:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	e.name:SetPoint("LEFT", 2, 0)
	e.name:SetWidth(128)
	e.name:SetJustifyH("LEFT")
	M.OneLine(e.name)
	local function Box(x, w, max, icon)
		local b = CreateFrame("EditBox", nil, e, "InputBoxTemplate")
		b:SetSize(w, 20)
		b:SetPoint("LEFT", x, 0)
		b:SetAutoFocus(false)
		b:SetNumeric(true)
		b:SetMaxLetters(max)
		b:SetScript("OnEnterPressed", function(self) self:ClearFocus(); ApplyEditor() end)
		b:SetScript("OnEscapePressed", function(self) self:ClearFocus(); CloseEditor() end)
		local l
		if icon then
			l = e:CreateTexture(nil, "OVERLAY")
			l:SetTexture("Interface\\MoneyFrame\\UI-" .. icon .. "Icon")
			l:SetSize(12, 12)
		else
			l = e:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			l:SetText("x")
		end
		l:SetPoint("LEFT", b, "RIGHT", 3, 0)
		return b
	end
	e.qty = Box(140, 34, 4)
	e.g = Box(198, 44, 5, "Gold")
	e.s = Box(266, 24, 2, "Silver")
	e.c = Box(314, 24, 2, "Copper")
	local ok = CreateFrame("Button", nil, e, "UIPanelButtonTemplate")
	ok:SetSize(58, 22)
	ok:SetPoint("LEFT", 360, 0)
	ok:SetText(T("Usar"))
	ok:SetScript("OnClick", ApplyEditor)
	local never = CreateFrame("Button", nil, e, "UIPanelButtonTemplate")
	never:SetSize(92, 22)
	never:SetPoint("LEFT", ok, "RIGHT", 4, 0)
	never:SetText(T("Nunca"))
	never:SetScript("OnClick", function()
		for _, row in ipairs(list) do
			if row.key == editing then Mod.db.nuncaAnunciar[row.id] = true end
		end
		CloseEditor()
		Refresh()
	end)
	never:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Nunca anunciar este item"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Para voltar atrás: configurações, aba Leilão, lista \"Nunca anunciar\"."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	never:SetScript("OnLeave", function() GameTooltip:Hide() end)
	e:Hide()

	win.sum = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	win.sum:SetPoint("BOTTOMLEFT", 14, 56)
	win.sum:SetPoint("BOTTOMRIGHT", -216, 56)
	win.sum:SetJustifyH("LEFT")
	M.OneLine(win.sum)
	win.post = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.post:SetSize(260, 32)
	win.post:SetPoint("BOTTOMRIGHT", -12, 14)
	win.post:SetScript("OnClick", function() Mod.PostNext() end)
	win.all = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.all:SetSize(196, 24)
	win.all:SetPoint("BOTTOMRIGHT", -12, 49)
	win.all:SetScript("OnClick", function() PlaySound(856); Mod.PostAll() end)
	win.all:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Anunciar todos"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Clique aqui e gire a rodinha do mouse em cima desta janela até acabar. Cada toque anuncia um item marcado. Clique de novo para parar."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	win.all:SetScript("OnLeave", function() GameTooltip:Hide() end)
	-- pega só a rodinha, por cima da lista; os cliques passam
	win.wheel = CreateFrame("Frame", nil, win)
	win.wheel:SetAllPoints(win)
	win.wheel:SetFrameLevel(win:GetFrameLevel() + 100)
	win.wheel:EnableMouse(false)
	win.wheel:EnableMouseWheel(true)
	win.wheel:SetScript("OnMouseWheel", function() if all then Mod.PostNext(true) end end)
	win.wheel:Hide()
	win.again = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.again:SetSize(140, 24)
	win.again:SetPoint("BOTTOMLEFT", 12, 18)
	win.again:SetText(T("Consultar preços"))
	win.again:SetScript("OnClick", function() PlaySound(856); Rescan(true) end)
	win.opt = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.opt:SetSize(80, 24)
	win.opt:SetPoint("LEFT", win.again, "RIGHT", 4, 0)
	win.opt:SetText(T("Opções"))
	win.opt:SetScript("OnClick", function() M:ToggleConfig("leilao") end)
	win:SetScript("OnUpdate", OnUpdate)
	win:SetScript("OnHide", function() all = false; CloseEditor() end)
	tinsert(UISpecialFrames, "MagraoLeilaoVender")
	win:Hide()
end

function Mod.ToggleSell()
	if not Mod.IsOpen() then return end
	if not win then CreateWindow() end
	all = false
	if win:IsShown() then win:Hide(); return end
	if MagraoLeilaoCarrinho and MagraoLeilaoCarrinho:IsShown() then MagraoLeilaoCarrinho:Hide() end -- mesmo lugar da tela
	if not waiting then
		wipe(state)
		session = { n = 0, value = 0, deposit = 0 }
	end
	confirm = nil
	win:Show()
	Refresh()
	for _, row in ipairs(list) do if row.stale then Rescan() break end end
	UpdateButton()
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
M:On("AUCTION_HOUSE_AUCTION_CREATED", function() Done(true) end)
M:On("AUCTION_HOUSE_SHOW_ERROR", function() Done(false, T("o jogo recusou")) end)
M:On("BAG_UPDATE_DELAYED", Queue)
M:On("ITEM_KEY_ITEM_INFO_RECEIVED", Queue)
M:On("AUCTION_HOUSE_CLOSED", function()
	waiting, confirm, all = nil, nil, false
	if win then win:Hide() end
end)

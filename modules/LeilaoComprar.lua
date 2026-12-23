-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Leilão: carrinho de compras
-- O jogador junta no carrinho o que quer comprar e compra tudo em sequência.
-- O jogo só aceita comprar dentro de um clique do jogador (senão abre a janela
-- "ação bloqueada"), então as compras só acontecem no clique do botão:
--   item comum: 1 clique por leilão; mercadoria (pilhas): 1 clique pede o preço,
--   outro confirma (o mesmo passo do próprio jogo, para nunca pagar um preço que não viu).
-- A busca do preço (SendSearchQuery) não é compra e roda sozinha.
local _, M = ...
local T = M.T
local Mod = M.byKey.leilao

local WAIT = 10        -- segundos esperando o jogo responder
local FRESH = 60       -- segundos: preço achado mais velho que isso é procurado de novo

local win
local cur              -- compra em andamento: { e, step, t, qty, total, auctionID }
local notes, skip = {}, {} -- por item, nesta visita ao leilão
local opened           -- último item que o jogador abriu no leilão (itemKey)
local ours = false     -- a busca é nossa (não conta como "item aberto")
local hooked
local session = { n = 0, spent = 0 }

local function AH() return C_AuctionHouse end
local function Cart()
	Mod.db.carrinho = Mod.db.carrinho or {}
	return Mod.db.carrinho
end
Mod.Cart = Cart

local function Name(id)
	local name = M.GetItemInfo(id)
	return name or ("item " .. id)
end

local function Key(e)
	local a = AH()
	if a.MakeItemKey then
		local ok, k = pcall(a.MakeItemKey, e.id, e.lvl, e.suf)
		if ok and type(k) == "table" then return k end
	end
	return { itemID = e.id, itemLevel = e.lvl or 0, itemSuffix = e.suf or 0 }
end

-- mercadoria = item de pilha vendido "a granel" (ervas, tecidos...)
local function IsCommodity(e)
	local a = AH()
	if a.GetItemKeyInfo then
		local ok, info = pcall(a.GetItemKeyInfo, Key(e))
		if ok and type(info) == "table" and type(info.isCommodity) == "boolean" then return info.isCommodity end
	end
	local stack = select(8, M.GetItemInfo(e.id))
	return (tonumber(stack) or 1) > 1
end

local function Next()
	for _, e in ipairs(Cart()) do
		if e.qty > 0 and not skip[e.id] then return e end
	end
end
Mod.CartNext = Next

local Refresh

-- larga a compra em andamento (uma mercadoria com preço pedido é cancelada no jogo)
local function Drop()
	if cur and (cur.step == "preco" or cur.step == "confirmar") and AH().CancelCommoditiesPurchase then
		pcall(AH().CancelCommoditiesPurchase)
	end
	cur = nil
end

local function Skip(e, note)
	notes[e.id], skip[e.id] = note, true
	if cur and cur.e == e then Drop() end
end

local function Remove(e)
	if cur and cur.e == e then Drop() end
	for i, x in ipairs(Cart()) do
		if x == e then table.remove(Cart(), i) break end
	end
end

---------------------------------------------------------------------------
-- Pôr no carrinho: link, número do item, nome (de item que o jogo já conhece) ou itemKey
---------------------------------------------------------------------------
function Mod.CartAdd(what, qty, key)
	local id, lvl, suf
	if type(key) == "table" then
		id, lvl, suf = key.itemID, key.itemLevel, key.itemSuffix
	elseif type(what) == "number" then
		id = what
	elseif type(what) == "string" then
		local s = what:match("^%s*(.-)%s*$")
		id = tonumber(s:match("item:(%d+)")) or tonumber(s:match("^(%d+)$"))
		if not id and s ~= "" then
			local _, link = M.GetItemInfo(s)
			id = link and tonumber(tostring(link):match("item:(%d+)"))
		end
	end
	if not id or id <= 0 then return false end
	lvl = (lvl and lvl ~= 0) and lvl or nil
	suf = (suf and suf ~= 0) and suf or nil
	qty = math.max(1, math.floor(tonumber(qty) or 1))
	notes[id], skip[id] = nil, nil
	for _, e in ipairs(Cart()) do
		if e.id == id and e.lvl == lvl and e.suf == suf then
			e.qty = e.qty + qty
			if Refresh then Refresh() end
			return true
		end
	end
	local list = Cart()
	list[#list + 1] = { id = id, qty = qty, lvl = lvl, suf = suf }
	if Refresh then Refresh() end
	return true
end

function Mod.CartClear()
	Drop()
	wipe(Cart())
	wipe(notes); wipe(skip)
	if Refresh then Refresh() end
end

function Mod.CartOpened() return opened end

---------------------------------------------------------------------------
-- Procurar o preço (sozinho) e comprar (só no clique)
---------------------------------------------------------------------------
local function Search(e)
	local a = AH()
	if not (a.SendSearchQuery and a.IsThrottledMessageSystemReady and a.IsThrottledMessageSystemReady()) then return end
	local sorts = { { sortOrder = Enum and Enum.AuctionHouseSortOrder and Enum.AuctionHouseSortOrder.Price or 0, reverseSort = false } }
	cur = { e = e, step = "busca", t = GetTime(), key = Key(e), commodity = IsCommodity(e) }
	ours = true
	local ok = pcall(a.SendSearchQuery, cur.key, sorts, true)
	ours = false
	if not ok then Skip(e, T("o leilão não respondeu")) end
end

-- mercadoria: soma os mais baratos até a quantidade (respeitando o preço máximo)
local function ReadCommodity()
	local a, e = AH(), cur.e
	local n = a.GetNumCommoditySearchResults and a.GetNumCommoditySearchResults(e.id) or 0
	local have, total, over = 0, 0, false
	for i = 1, n do
		local r = a.GetCommoditySearchResultInfo(e.id, i)
		if r and r.unitPrice and r.quantity and r.quantity > 0 then
			if e.max and r.unitPrice > e.max then over = true break end
			local q = math.min(e.qty - have, r.quantity)
			have, total = have + q, total + q * r.unitPrice
			if have >= e.qty then break end
		end
	end
	if have == 0 then
		Skip(e, over and T("mais caro que o seu limite") or T("ninguém vendendo"))
		return
	end
	cur.step, cur.t, cur.qty, cur.total = "pronto", GetTime(), have, total
	if have < e.qty then notes[e.id] = (T("só %d à venda"):format(have)) else notes[e.id] = nil end
end

-- item comum: o leilão mais barato (por unidade) com preço de compra, que não seja seu
local function ReadItem()
	local a, e = AH(), cur.e
	local n = a.GetNumItemSearchResults and a.GetNumItemSearchResults(cur.key) or 0
	local best, over
	for i = 1, n do
		local r = a.GetItemSearchResultInfo(cur.key, i)
		local q = r and math.max(1, r.quantity or 1)
		if r and r.auctionID and r.buyoutAmount and r.buyoutAmount > 0 and not r.containsOwnerItem and q <= e.qty then
			local each = r.buyoutAmount / q
			if e.max and each > e.max then over = true
			elseif not best or each < best.each then best = { id = r.auctionID, total = r.buyoutAmount, qty = q, each = each } end
		end
	end
	if not best then
		Skip(e, over and T("mais caro que o seu limite") or T("ninguém vendendo"))
		return
	end
	cur.step, cur.t, cur.qty, cur.total, cur.auctionID = "pronto", GetTime(), best.qty, best.total, best.id
	notes[e.id] = nil
end

local function Bought()
	local e = cur.e
	e.qty = e.qty - cur.qty
	session.n, session.spent = session.n + cur.qty, session.spent + (cur.total or 0)
	cur = nil
	notes[e.id] = nil
	if e.qty <= 0 then Remove(e) end
	if not Next() then
		M.Print("carrinho comprado: %d item(ns) por %s.", session.n, M.Money(session.spent))
		session = { n = 0, spent = 0 }
	end
	Refresh()
end

function Mod.CartBuy()
	if not Mod.IsOpen() then return end
	local a = AH()
	local e = Next()
	if not (e and cur and cur.e == e) then Refresh() return end
	if not a.IsThrottledMessageSystemReady() then return end
	if cur.step == "pronto" then
		if cur.total > GetMoney() then
			Skip(e, (T("falta ouro: custa %s")):format(M.Money(cur.total)))
		elseif cur.auctionID then
			cur.step, cur.t = "comprando", GetTime()
			if not pcall(a.PlaceBid, cur.auctionID, cur.total) then Skip(e, T("o jogo recusou")) end
		else
			cur.step, cur.t, cur.guess = "preco", GetTime(), cur.total
			if not pcall(a.StartCommoditiesPurchase, e.id, cur.qty) then Skip(e, T("o jogo recusou")) end
		end
	elseif cur.step == "confirmar" then
		cur.step, cur.t = "comprando", GetTime()
		if not pcall(a.ConfirmCommoditiesPurchase, e.id, cur.qty) then Skip(e, T("o jogo recusou")) end
	end
	Refresh()
end

function Mod.CartSkip()
	local e = Next()
	if e then Skip(e, T("pulado")) end
	Refresh()
end

---------------------------------------------------------------------------
-- Respostas do jogo
---------------------------------------------------------------------------
local function Num(v) return type(v) == "number" and not M.IsSecret(v) and v or nil end

local function OnCommodityResults(_, itemID)
	if cur and cur.step == "busca" and cur.commodity and (itemID == nil or itemID == cur.e.id) then
		ReadCommodity(); Refresh()
	end
end
local function OnItemResults(_, key)
	if cur and cur.step == "busca" and not cur.commodity and (type(key) ~= "table" or key.itemID == cur.e.id) then
		ReadItem(); Refresh()
	end
end
-- o jogo segura o preço da mercadoria: só confirma se não passou do limite nem do seu ouro
local function OnPrice(_, unit, total)
	if not (cur and cur.step == "preco") then return end
	local e = cur.e
	unit, total = Num(unit), Num(total)
	if not total then Skip(e, T("o jogo não disse o preço")) Refresh() return end
	if e.max and unit and unit > e.max then
		Skip(e, (T("subiu para %s cada")):format(M.Money(unit)))
	elseif total > GetMoney() then
		Skip(e, (T("falta ouro: custa %s")):format(M.Money(total)))
	else
		cur.step, cur.t, cur.total = "confirmar", GetTime(), total
		-- mais de 10% acima do que a busca mostrou: avisa na própria linha
		cur.jump = cur.guess and total > cur.guess * 1.1 or nil
	end
	Refresh()
end

M:On("COMMODITY_SEARCH_RESULTS_UPDATED", OnCommodityResults)
M:On("ITEM_SEARCH_RESULTS_UPDATED", OnItemResults)
M:On("COMMODITY_PRICE_UPDATED", OnPrice)
M:On("COMMODITY_PRICE_UNAVAILABLE", function()
	if cur and cur.step == "preco" then Skip(cur.e, T("não tem mais essa quantidade à venda")) Refresh() end
end)
M:On("COMMODITY_PURCHASE_SUCCEEDED", function()
	if cur and cur.step == "comprando" and not cur.auctionID then Bought() end
end)
M:On("COMMODITY_PURCHASE_FAILED", function()
	if cur and cur.step == "comprando" then Skip(cur.e, T("a compra falhou")) Refresh() end
end)
M:On("AUCTION_HOUSE_PURCHASE_COMPLETED", function(_, auctionID)
	if cur and cur.step == "comprando" and cur.auctionID and (auctionID == nil or auctionID == cur.auctionID) then Bought() end
end)
M:On("AUCTION_HOUSE_SHOW_ERROR", function()
	if cur and (cur.step == "comprando" or cur.step == "preco") then Skip(cur.e, T("o jogo recusou")) Refresh() end
end)

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local ROW_H, W = 26, 440
local COLS = { name = 30, qty = 210, price = 252, total = 340 }
local editing

local function Each(e)
	if cur and cur.e == e and cur.total and cur.qty and cur.qty > 0 then return cur.total / cur.qty, true end
	local p = M.AuctionPrice and M.AuctionPrice(e.id, nil, e.suf)
	return p
end

local function Totals()
	local n, value, unknown = 0, 0, false
	for _, e in ipairs(Cart()) do
		if not skip[e.id] then
			local each = Each(e)
			n = n + 1
			if each then value = value + each * e.qty else unknown = true end
		end
	end
	return n, value, unknown
end

local function CloseEditor()
	editing = nil
	if win then win.editor:Hide() end
end

local function OpenEditor(e)
	editing = e
	local ed = win.editor
	ed.name:SetText(select(2, M.GetItemInfo(e.id)) or Name(e.id))
	ed.qty:SetText(tostring(e.qty))
	local p = e.max or 0
	ed.g:SetText(p > 0 and tostring(math.floor(p / 10000)) or "")
	ed.s:SetText(p > 0 and tostring(math.floor(p / 100) % 100) or "")
	ed.c:SetText(p > 0 and tostring(p % 100) or "")
	ed:Show()
end

local function ApplyEditor()
	local e = editing
	if not e then return end
	local ed = win.editor
	local p = (tonumber(ed.g:GetText()) or 0) * 10000 + (tonumber(ed.s:GetText()) or 0) * 100 + (tonumber(ed.c:GetText()) or 0)
	e.max = p > 0 and p or nil
	e.qty = math.max(1, math.floor(tonumber(ed.qty:GetText()) or e.qty))
	notes[e.id], skip[e.id] = nil, nil
	if cur and cur.e == e then Drop() end -- quantidade ou limite mudou: procura de novo
	CloseEditor()
	Refresh()
end

local function Row(i)
	local r = win.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, win.content)
	r:SetSize(W - 46, ROW_H)
	r:SetPoint("TOPLEFT", 0, -(i - 1) * ROW_H)
	r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(22, 22)
	r.icon:SetPoint("LEFT", 2, 0)
	local function Text(x, w, font, justify)
		local t = r:CreateFontString(nil, "OVERLAY", font)
		t:SetPoint("LEFT", x, 0)
		t:SetWidth(w)
		t:SetJustifyH(justify or "LEFT")
		M.OneLine(t)
		return t
	end
	r.name = Text(COLS.name, 176, "GameFontHighlightSmall")
	r.qty = Text(COLS.qty, 38, "GameFontHighlightSmall", "RIGHT")
	r.price = Text(COLS.price, 84, "GameFontHighlightSmall", "RIGHT")
	r.total = Text(COLS.total, 50, "GameFontNormalSmall", "RIGHT")
	r.note = Text(COLS.price, 138, "GameFontDisableSmall", "RIGHT")
	r:SetScript("OnClick", function() PlaySound(856); OpenEditor(r.e) end)
	r:SetScript("OnEnter", function(self)
		local e = self.e
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		local link = select(2, M.GetItemInfo(e.id))
		if link then GameTooltip:SetHyperlink(link) else GameTooltip:AddLine(Name(e.id)) end
		if notes[e.id] then GameTooltip:AddLine(notes[e.id], 1, 0.5, 0.2, true) end
		if e.max then GameTooltip:AddDoubleLine(T("Preço máximo (cada)"), M.Money(e.max), 1, 0.82, 0, 1, 1, 1) end
		GameTooltip:AddLine(T("Clique: mudar quantidade, preço máximo ou tirar do carrinho"), 0.7, 0.7, 0.7, true)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.rows[i] = r
	return r
end

local function ButtonText()
	local e = Next()
	if not Mod.IsOpen() then return T("Abra o leilão"), false end
	if not e then return #Cart() == 0 and T("Carrinho vazio") or T("Nada para comprar"), false end
	local ready = AH().IsThrottledMessageSystemReady()
	if not cur or cur.e ~= e or cur.step == "busca" then return (T("Procurando %s...")):format(Name(e.id)), false end
	if cur.step == "pronto" then
		return (T("Comprar %dx %s por %s")):format(cur.qty, Name(e.id), M.Money(cur.total)), ready
	elseif cur.step == "preco" then
		return T("Pedindo o preço ao leilão..."), false
	elseif cur.step == "confirmar" then
		local price = M.Money(cur.total)
		if cur.jump then price = "|cffff4040" .. price .. "|r" end
		return (T("Confirmar: %dx %s por %s")):format(cur.qty, Name(e.id), price), ready
	end
	return T("Comprando..."), false
end

local function Draw()
	local list = Cart()
	for i, e in ipairs(list) do
		local r = Row(i)
		r.e = e
		r.icon:SetTexture(select(10, M.GetItemInfo(e.id)) or 134400)
		r.name:SetText(select(2, M.GetItemInfo(e.id)) or Name(e.id))
		r.name:SetAlpha(skip[e.id] and 0.5 or 1)
		r.qty:SetText("x" .. e.qty)
		local each, real = Each(e)
		local note = notes[e.id]
		if skip[e.id] or (note and not each) then
			r.price:SetText(""); r.total:SetText("")
			r.note:SetText(note or "")
		else
			r.note:SetText("")
			r.price:SetText(each and ((real and "" or "~") .. M.Money(math.floor(each))) or "?")
			r.total:SetText(each and M.Money(math.floor(each * e.qty)) or "")
		end
		r:Show()
	end
	for i = #list + 1, #win.rows do win.rows[i]:Hide() end
	win.content:SetHeight(math.max(10, #list * ROW_H))
	win.empty:SetShown(#list == 0)
	local n, value, unknown = Totals()
	local money = GetMoney()
	local total = M.Money(math.floor(value)) .. (unknown and "+?" or "")
	if value > money then total = "|cffff4040" .. total .. "|r" end
	win.sum:SetText((T("%d no carrinho  ·  total %s  ·  seu ouro %s")):format(n, total, M.Money(money)))
	local text, on = ButtonText()
	win.buy:SetText(text)
	win.buy:SetEnabled(on and true or false)
	win.skip:SetEnabled(Next() ~= nil)
	local key = opened
	if key and key.itemID then
		win.addOpen:SetText((T("Pôr no carrinho: %s")):format(Name(key.itemID)))
		win.addOpen:SetEnabled(true)
	else
		win.addOpen:SetText(T("Abra um item no leilão para pôr aqui"))
		win.addOpen:SetEnabled(false)
	end
end

function Refresh()
	if win and win:IsShown() then Draw() end
end
Mod.CartRefresh = function() Refresh() end
Mod.CartButtonText = ButtonText

-- a cada quarto de segundo: procura o próximo, refaz preço velho, desiste do que não respondeu
local elapsed = 0
local function OnUpdate(_, dt)
	elapsed = elapsed + (dt or 0)
	if elapsed < 0.25 then return end
	elapsed = 0
	Mod.CartTick()
end
function Mod.CartTick()
	if not Mod.IsOpen() then return end
	local e, now = Next(), GetTime()
	if cur and cur.e ~= e and cur.step ~= "comprando" then Drop() end
	if cur then
		if cur.step == "busca" and now - cur.t > WAIT then
			cur = nil -- tenta de novo no próximo quarto de segundo
		elseif cur.step == "pronto" and now - cur.t > FRESH then
			cur = nil
		elseif (cur.step == "preco" or cur.step == "confirmar") and now - cur.t > 30 then
			Drop() -- o jogo não segura o preço para sempre: procura de novo
		elseif cur.step == "comprando" and now - cur.t > WAIT then
			-- pode ter comprado: não repete sozinho
			Skip(cur.e, T("sem resposta: confira antes de comprar de novo"))
		end
	end
	if not cur and e then Search(e) end
	Refresh()
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoLeilaoCarrinho", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(W, 480)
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
	title:SetText(M.COLOR .. "Magrão|r  ·  " .. T("Carrinho do leilão"))

	-- pôr no carrinho: Shift + clique num item (bolsa, chat, leilão) cai nesta caixa
	local box = CreateFrame("EditBox", "MagraoLeilaoCarrinhoBox", win, "InputBoxTemplate")
	win.box = box
	box:SetSize(230, 20)
	box:SetPoint("TOPLEFT", 20, -32)
	box:SetAutoFocus(false)
	box.hint = box:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	box.hint:SetPoint("LEFT", 2, 0)
	box.hint:SetText(T("Shift + clique num item, ou o nome"))
	local qty = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
	win.qtyBox = qty
	qty:SetSize(40, 20)
	qty:SetPoint("LEFT", box, "RIGHT", 22, 0)
	qty:SetAutoFocus(false)
	qty:SetNumeric(true)
	qty:SetMaxLetters(4)
	qty:SetText("1")
	local x = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	x:SetPoint("RIGHT", qty, "LEFT", -6, 0)
	x:SetText("x")
	local add = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	add:SetSize(84, 22)
	add:SetPoint("LEFT", qty, "RIGHT", 6, 0)
	add:SetText(T("Pôr"))
	local function DoAdd()
		box:ClearFocus(); qty:ClearFocus()
		if Mod.CartAdd(box:GetText(), qty:GetText()) then
			box:SetText(""); qty:SetText("1")
		elseif box:GetText():match("%S") then
			M.Print("não achei esse item. Use Shift + clique no item (na bolsa, no chat ou no leilão).")
		end
	end
	add:SetScript("OnClick", function() PlaySound(856); DoAdd() end)
	box:SetScript("OnEnterPressed", DoAdd)
	qty:SetScript("OnEnterPressed", DoAdd)
	box:SetScript("OnEscapePressed", box.ClearFocus)
	qty:SetScript("OnEscapePressed", qty.ClearFocus)
	box:SetScript("OnTextChanged", function(self) self.hint:SetShown(self:GetText() == "" and not self:HasFocus()) end)
	box:SetScript("OnEditFocusGained", function(self) self.hint:Hide() end)
	box:SetScript("OnEditFocusLost", function(self) self.hint:SetShown(self:GetText() == "") end)

	win.addOpen = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.addOpen:SetSize(W - 32, 22)
	win.addOpen:SetPoint("TOPLEFT", 14, -58)
	win.addOpen:SetScript("OnClick", function()
		PlaySound(856)
		if opened then Mod.CartAdd(nil, qty:GetText(), opened); qty:SetText("1") end
	end)

	local function Head(xx, w, text, justify)
		local t = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		t:SetPoint("TOPLEFT", 12 + xx, -88)
		t:SetWidth(w)
		t:SetJustifyH(justify or "LEFT")
		M.OneLine(t)
		t:SetText(text)
	end
	Head(COLS.name, 176, T("Item"))
	Head(COLS.price, 84, T("Preço (cada)"), "RIGHT")
	Head(COLS.total, 50, T("Total"), "RIGHT")

	win.scroll = CreateFrame("ScrollFrame", "MagraoLeilaoCarrinhoScroll", win, "UIPanelScrollFrameTemplate")
	win.scroll:SetPoint("TOPLEFT", 12, -104)
	win.scroll:SetPoint("BOTTOMRIGHT", -34, 112)
	win.content = CreateFrame("Frame", nil, win.scroll)
	win.content:SetSize(W - 46, 10)
	win.scroll:SetScrollChild(win.content)
	win.rows = {}
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	win.empty:SetPoint("CENTER", win.scroll)
	win.empty:SetWidth(W - 80)
	win.empty:SetText(T("Carrinho vazio. Abra um item no leilão e clique em \"Pôr no carrinho\", ou dê Shift + clique num item."))

	-- editor da linha clicada: quantidade, preço máximo (cada), tirar
	local ed = CreateFrame("Frame", nil, win)
	win.editor = ed
	ed:SetPoint("BOTTOMLEFT", 12, 78)
	ed:SetPoint("BOTTOMRIGHT", -12, 78)
	ed:SetHeight(28)
	ed.name = ed:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	ed.name:SetPoint("LEFT", 2, 0)
	ed.name:SetWidth(84)
	ed.name:SetJustifyH("LEFT")
	M.OneLine(ed.name)
	local function Box(xx, w, max, icon)
		local b = CreateFrame("EditBox", nil, ed, "InputBoxTemplate")
		b:SetSize(w, 20)
		b:SetPoint("LEFT", xx, 0)
		b:SetAutoFocus(false)
		b:SetNumeric(true)
		b:SetMaxLetters(max)
		b:SetScript("OnEnterPressed", function(self) self:ClearFocus(); ApplyEditor() end)
		b:SetScript("OnEscapePressed", function(self) self:ClearFocus(); CloseEditor() end)
		local l
		if icon then
			l = ed:CreateTexture(nil, "OVERLAY")
			l:SetTexture("Interface\\MoneyFrame\\UI-" .. icon .. "Icon")
			l:SetSize(12, 12)
		else
			l = ed:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			l:SetText("x")
		end
		l:SetPoint("LEFT", b, "RIGHT", 3, 0)
		return b
	end
	ed.qty = Box(94, 34, 4)
	ed.g = Box(146, 40, 5, "Gold")
	ed.s = Box(208, 22, 2, "Silver")
	ed.c = Box(252, 22, 2, "Copper")
	ed.g:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Preço máximo (cada)"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Acima disso o carrinho não compra: pula o item e avisa. Em branco: sem limite."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	ed.g:SetScript("OnLeave", function() GameTooltip:Hide() end)
	local ok = CreateFrame("Button", nil, ed, "UIPanelButtonTemplate")
	ok:SetSize(46, 22)
	ok:SetPoint("LEFT", 292, 0)
	ok:SetText(T("Usar"))
	ok:SetScript("OnClick", ApplyEditor)
	local del = CreateFrame("Button", nil, ed, "UIPanelButtonTemplate")
	del:SetSize(52, 22)
	del:SetPoint("LEFT", ok, "RIGHT", 4, 0)
	del:SetText(T("Tirar"))
	del:SetScript("OnClick", function()
		if editing then Remove(editing) end
		CloseEditor()
		Refresh()
	end)
	ed:Hide()

	win.sum = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	win.sum:SetPoint("BOTTOMLEFT", 14, 58)
	win.sum:SetPoint("BOTTOMRIGHT", -14, 58)
	win.sum:SetJustifyH("LEFT")
	M.OneLine(win.sum)
	win.buy = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.buy:SetSize(W - 120, 32)
	win.buy:SetPoint("BOTTOMRIGHT", -12, 16)
	win.buy:SetScript("OnClick", function() Mod.CartBuy() end)
	win.buy:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Comprar o carrinho"), 1, 0.82, 0)
		GameTooltip:AddLine(T("O jogo só deixa comprar com um clique seu por compra. Cada clique compra o próximo item, sempre o mais barato. Itens de pilha (ervas, tecidos...) pedem dois cliques: o primeiro mostra o preço certo e o segundo confirma."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	win.buy:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.skip = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.skip:SetSize(90, 22)
	win.skip:SetPoint("BOTTOMLEFT", 12, 26)
	win.skip:SetText(T("Pular"))
	win.skip:SetScript("OnClick", function() PlaySound(856); Mod.CartSkip() end)
	win.clear = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.clear:SetSize(90, 18)
	win.clear:SetPoint("TOPLEFT", win.skip, "BOTTOMLEFT", 0, -2)
	win.clear:SetText(T("Esvaziar"))
	win.clear:SetScript("OnClick", function() PlaySound(856); CloseEditor(); Mod.CartClear() end)
	win:SetScript("OnUpdate", OnUpdate)
	win:SetScript("OnHide", function() CloseEditor(); if cur and cur.step ~= "comprando" then Drop() end end)
	tinsert(UISpecialFrames, "MagraoLeilaoCarrinho")
	win:Hide()
end

-- Shift + clique num item com a caixa do carrinho ativa: o link vai para ela
local function InsertLink(link)
	if win and win:IsShown() and win.box:HasFocus() and type(link) == "string" then
		win.box:SetText(link)
	end
end

local function Hook()
	if hooked then return end
	hooked = true
	local a = AH()
	-- o item que o jogador abre no leilão vira o botão "Pôr no carrinho: ..."
	if a and a.SendSearchQuery then
		pcall(hooksecurefunc, a, "SendSearchQuery", function(key)
			if ours or type(key) ~= "table" or not key.itemID then return end
			opened = { itemID = key.itemID, itemLevel = key.itemLevel, itemSuffix = key.itemSuffix }
			Refresh()
		end)
	end
	if ChatEdit_InsertLink then pcall(hooksecurefunc, "ChatEdit_InsertLink", InsertLink) end
	if ChatFrameUtil and ChatFrameUtil.InsertLink then pcall(hooksecurefunc, ChatFrameUtil, "InsertLink", InsertLink) end
end
Mod.CartSetOpened = function(key) opened = key; Refresh() end

function Mod.ToggleCart()
	if not Mod.IsOpen() then return end
	if not win then CreateWindow() end
	if win:IsShown() then win:Hide() return end
	if MagraoLeilaoVender and MagraoLeilaoVender:IsShown() then MagraoLeilaoVender:Hide() end
	wipe(notes); wipe(skip)
	session = { n = 0, spent = 0 }
	win:Show()
	Mod.CartTick()
end

-- /magraodiag: o que o leilão deste cliente tem para o carrinho
function M.DiagLeilao()
	local a = C_AuctionHouse
	local need = { "SendSearchQuery", "PlaceBid", "StartCommoditiesPurchase", "ConfirmCommoditiesPurchase", "GetItemSearchResultInfo", "GetCommoditySearchResultInfo", "GetItemKeyInfo" }
	local miss = {}
	for _, n in ipairs(need) do if not (a and a[n]) then miss[#miss + 1] = n end end
	local e = Next()
	M.Print("diag leilão: aberto %s, falta %s, carrinho %d, agora %s, último aviso %s",
		tostring(Mod.IsOpen()), #miss > 0 and table.concat(miss, ",") or T("nada"), #Cart(),
		cur and (cur.step .. " " .. Name(cur.e.id)) or T("nada"), e and notes[e.id] or (next(notes) and select(2, next(notes))) or T("nenhum"))
end

M:On("AUCTION_HOUSE_SHOW", Hook)
M:On("AUCTION_HOUSE_CLOSED", function()
	cur, opened = nil, nil
	if win then win:Hide() end
end)

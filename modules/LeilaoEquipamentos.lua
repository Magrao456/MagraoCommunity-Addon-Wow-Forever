-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Pesquisa local da última varredura completa. Não envia buscas nem compras.
local _, M = ...
local Mod, T = M.byKey.leilao, M.T
local window, work, results, filtered = nil, nil, {}, {}
local PAGE = 10
local slots = {
	{ "HEAD", "INVTYPE_HEAD" }, { "NECK", "INVTYPE_NECK" }, { "SHOULDER", "INVTYPE_SHOULDER" },
	{ "CLOAK", "INVTYPE_CLOAK" }, { "CHEST", "INVTYPE_CHEST", "INVTYPE_ROBE" }, { "WRIST", "INVTYPE_WRIST" },
	{ "HAND", "INVTYPE_HAND" }, { "WAIST", "INVTYPE_WAIST" }, { "LEGS", "INVTYPE_LEGS" }, { "FEET", "INVTYPE_FEET" },
	{ "FINGER", "INVTYPE_FINGER" }, { "TRINKET", "INVTYPE_TRINKET" },
	{ "WEAPON", "INVTYPE_WEAPON", "INVTYPE_WEAPONMAINHAND", "INVTYPE_2HWEAPON" },
	{ "WEAPONOFFHAND", "INVTYPE_WEAPONOFFHAND", "INVTYPE_HOLDABLE", "INVTYPE_SHIELD" },
	{ "RANGED", "INVTYPE_RANGED", "INVTYPE_RANGEDRIGHT", "INVTYPE_THROWN" }, { "RELIC", "INVTYPE_RELIC" },
}
local group = {}
for i, list in ipairs(slots) do
	for j = 2, #list do group[list[j]] = i end
end
local function SlotName(n)
	if n == 0 then return T("Todos os espaços") end
	local id = slots[n][1]
	return _G["INVTYPE_" .. id] or id
end

-- Um único exemplar por variante. Guarde o link real para que os atributos
-- aleatórios sejam os do anúncio e não os do item básico.
function Mod.SampleLink(key)
	if not C_AuctionHouse.GetItemKeySampleLink then return end
	local ok, link = pcall(C_AuctionHouse.GetItemKeySampleLink, key)
	if ok and not M.IsSecret(link) then return link end
end

function Mod.RecordGear(gear, id, sub, link, price, level)
	local item = link and (link:match("|H(item:[^|]+)|h") or link)
	local key = id .. ":" .. sub .. ":" .. (level or 0)
	local old = gear[key]
	if not old or price < old.price or (price == old.price and item and not old.link) then
		gear[key] = { id = id, sub = sub, link = item, price = price, level = level }
	end
end

function Mod.SaveGear(gear)
	if not Mod.placeName then return end
	local list, first = {}, {}
	for _, e in pairs(gear) do
		local key = e.id .. ":" .. e.sub
		-- O histórico da dica não distingue níveis do mesmo sufixo.
		-- Se houver mais de um nível, mantenha o valor exato da varredura.
		if first[key] then first[key].multiple, e.multiple = true, true end
		first[key] = e
		list[#list + 1] = e
	end
	MagraoDB.leilaoEquipamentos = MagraoDB.leilaoEquipamentos or {}
	MagraoDB.leilaoEquipamentos[Mod.placeName] = { at = Mod.Now(), list = list }
	Mod.RefreshGear()
end

local function Gain(up)
	if up.empty then return T("Espaço vazio") end
	if not up.pct then return T("Ganha atributos") end
	return "+" .. math.floor(up.pct + 0.5) .. "%"
end

local function Draw()
	local w = window
	local pages = math.max(1, math.ceil(#filtered / PAGE))
	w.page = math.min(pages, math.max(1, w.page))
	w.pageLabel:SetText(w.page .. " / " .. pages)
	w.prev:SetEnabled(w.page > 1)
	w.next:SetEnabled(w.page < pages)
	for i, row in ipairs(w.rows) do
		local r = filtered[(w.page - 1) * PAGE + i]
		row.entry = r
		if r then
			row.icon:SetTexture(r.icon)
			row.name:SetText(r.name)
			local c = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[r.quality]
			row.name:SetTextColor(c and c.r or 1, c and c.g or 1, c and c.b or 1)
			row.slot:SetText(SlotName(r.group))
			row.lvl:SetText(r.level)
			row.gain:SetText("|cff40ff40" .. Gain(r.up) .. "|r")
			row.price:SetText(M.Money(r.price))
			row:Show()
		else row:Hide() end
	end
	if not work then
		w.status:SetText(w.message or (#filtered == 0 and T("Nenhuma melhoria com estes filtros.")) or T("%d melhorias · preços vistos há %d min"):format(#filtered, math.max(0, Mod.Now() - w.at)))
	end
end

local function Filter()
	local w = window
	local query = M.Norm(w.search:GetText() or "")
	local money = GetMoney()
	wipe(filtered)
	for _, r in ipairs(results) do
		if (w.slot == 0 or w.slot == r.group) and (not w.afford:GetChecked() or r.price <= money)
			and (query == "" or r.search:find(query, 1, true)) then
			filtered[#filtered + 1] = r
		end
	end
	table.sort(filtered, function(a, b)
		if w.byPrice and a.price ~= b.price then return a.price < b.price end
		if (a.up.pct or 0) ~= (b.up.pct or 0) then return (a.up.pct or 0) > (b.up.pct or 0) end
		if a.up.gain ~= b.up.gain then return a.up.gain > b.up.gain end
		if a.price ~= b.price then return a.price < b.price end
		return a.link < b.link
	end)
	w.sort:SetText(w.byPrice and T("Menor preço") or T("Maior ganho"))
	w.filter:SetText(SlotName(w.slot))
	w.page = 1
	Draw()
end

local function Begin()
	local w, mod = window, M.byKey.melhorias
	local scan = MagraoDB.leilaoEquipamentos and MagraoDB.leilaoEquipamentos[Mod.placeName]
	wipe(results)
	work, w.message, w.at = nil, nil, Mod.Now()
	w.role:SetText(T("%s · Nível %d"):format(mod.RoleName(), UnitLevel("player")))
	if not mod.active or not mod.db.enabled then
		w.message = T("Ative Melhorias nas configurações e recarregue a interface.")
	elseif not scan or Mod.Now() - scan.at >= 1440 or Mod.Now() < scan.at then
		w.message = T("Use Escanear tudo no leilão para consultar os equipamentos.")
	else
		w.at = scan.at
		work = { list = scan.list, i = 1, retry = {}, pass = 1 }
		w.status:SetText(T("Comparando equipamentos..."))
	end
	Filter()
end

local function Check(e)
	local link = e.link
	if not link then
		link = Mod.SampleLink({itemID = e.id, itemSuffix = e.sub, itemLevel = e.level or 0, battlePetSpeciesID = 0})
	end
	if not link and e.sub == 0 then link = "item:" .. e.id end
	if not link then return false end
	local name, _, quality, _, level, _, _, _, loc, icon, _, _, _, bind = M.GetItemInfo(link)
	if not name then return false end
	if not group[loc] or Mod.NEVER[bind or 0] or (level or 0) > UnitLevel("player") then return true end
	local up, wait = M.Upgrade(link)
	if wait then return false end
	if up and not up.level then
		local p = e.multiple and e.price or M.AuctionPrice(e.id, link, e.sub)
		if p then
			results[#results + 1] = { name = name, link = link, icon = icon, quality = quality, level = level or 0,
				group = group[loc], up = up, price = p, search = M.Norm(name .. " " .. SlotName(group[loc])) }
		end
	end
	return true
end

-- Ler milhares de dicas no mesmo quadro trava a interface. Reavalie só
-- os itens que o cliente ainda estava carregando, sem duplicar os prontos.
local function Tick()
	if not work then return end
	if work.after and GetTime() < work.after then return end
	local start = debugprofilestop and debugprofilestop()
	for i = 1, 40 do
		local e = work.list[work.i]
		if not e then
			if #work.retry > 0 and work.pass < 4 then
				work = { list = work.retry, retry = {}, pass = work.pass + 1, i = 1, after = GetTime() + 0.5 }
			else
				if #work.retry > 0 then window.message = T("%d melhorias · %d itens sem dados"):format(#results, #work.retry) end
				work = nil
				Filter()
			end
			return
		end
		work.i = work.i + 1
		if not Check(e) then work.retry[#work.retry + 1] = e end
		if start and debugprofilestop() - start >= 4 then break end
	end
	window.status:SetText(T("Comparando equipamentos...") .. " " .. (work.i - 1) .. "/" .. #work.list)
end

local function Create()
	local w = CreateFrame("Frame", "MagraoLeilaoEquipamentos", UIParent, "BasicFrameTemplateWithInset")
	window = w
	w:SetSize(644, 492)
	w:SetPoint("CENTER")
	w:SetFrameStrata("DIALOG")
	w:SetClampedToScreen(true)
	w:SetMovable(true)
	w:EnableMouse(true)
	w:RegisterForDrag("LeftButton")
	w:SetScript("OnDragStart", w.StartMoving)
	w:SetScript("OnDragStop", w.StopMovingOrSizing)
	M.Solid(w)
	tinsert(UISpecialFrames, "MagraoLeilaoEquipamentos")
	local function Label(parent, x, y, width, font)
		local f = parent:CreateFontString(nil, "OVERLAY", font or "GameFontHighlightSmall")
		f:SetPoint("TOPLEFT", x, -y)
		f:SetWidth(width)
		f:SetJustifyH("LEFT")
		M.OneLine(f)
		return f
	end
	local title = w.TitleText or Label(w, 14, 5, 550, "GameFontNormal")
	title:SetText(T("Equipamentos para mim"))
	local function Button(x, y, width, text, fn)
		local b = CreateFrame("Button", nil, w, "UIPanelButtonTemplate")
		b:SetSize(width, 23)
		b:SetPoint("TOPLEFT", x, -y)
		b:SetText(text)
		b:SetScript("OnClick", fn)
		return b
	end
	w.role = Label(w, 16, 34, 310, "GameFontNormal")
	Button(484, 28, 144, T("Escolher função"), function() M:ToggleConfig("melhorias"); MagraoConfigFrame:Raise() end)
	w.search = CreateFrame("EditBox", nil, w, "SearchBoxTemplate")
	w.search:SetSize(190, 22)
	w.search:SetPoint("TOPLEFT", 20, -60)
	w.search:SetAutoFocus(false)
	w.search:SetText("")
	if w.search.Instructions then w.search.Instructions:SetText(T("Nome ou espaço")) end
	w.search:HookScript("OnTextChanged", Filter)
	w.slot, w.page = 0, 1
	w.filter = Button(218, 59, 144, "", function(_, click)
		w.slot = (w.slot + (click == "RightButton" and -1 or 1)) % (#slots + 1)
		Filter()
	end)
	w.filter:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	w.sort = Button(369, 59, 125, "", function() w.byPrice = not w.byPrice; Filter() end)
	w.afford = CreateFrame("CheckButton", nil, w, "UICheckButtonTemplate")
	w.afford:SetSize(24, 24)
	w.afford:SetPoint("TOPLEFT", 502, -58)
	w.afford:SetScript("OnClick", Filter)
	Label(w, 529, 65, 104):SetText(T("Posso pagar"))
	w.afford:SetHitRectInsets(0, -98, 0, 0)
	for _, spec in ipairs({ { 16, 236, T("Item") }, { 261, 115, T("Espaço") }, { 380, 50, T("Nível") },
		{ 433, 88, T("Ganho") }, { 525, 104, T("Preço") } }) do
		Label(w, spec[1], 95, spec[2], "GameFontNormalSmall"):SetText(spec[3])
	end
	w.rows = {}
	for i = 1, PAGE do
		local row = CreateFrame("Frame", nil, w)
		row:SetPoint("TOPLEFT", 12, -111 - (i - 1) * 32)
		row:SetSize(620, 31)
		row:EnableMouse(true)
		local bg = row:CreateTexture(nil, "BACKGROUND")
		bg:SetAllPoints()
		bg:SetColorTexture(1, 1, 1, i % 2 == 1 and 0.06 or 0.02)
		row.icon = row:CreateTexture(nil, "ARTWORK")
		row.icon:SetSize(26, 26)
		row.icon:SetPoint("LEFT", 3, 0)
		row.name = Label(row, 35, 9, 208, "GameFontHighlight")
		row.slot = Label(row, 249, 10, 112)
		row.lvl = Label(row, 370, 10, 46)
		row.gain = Label(row, 421, 10, 90)
		row.price = Label(row, 513, 10, 105)
		row:SetScript("OnEnter", function(self)
			if not self.entry then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetHyperlink(self.entry.link)
			GameTooltip:Show()
		end)
		row:SetScript("OnLeave", function() GameTooltip:Hide() end)
		w.rows[i] = row
	end
	w.status = Label(w, 16, 451, 440)
	w.prev = Button(464, 444, 36, "<", function() w.page = w.page - 1; Draw() end)
	w.pageLabel = Label(w, 512, 450, 68)
	w.pageLabel:SetJustifyH("CENTER")
	w.next = Button(592, 444, 36, ">", function() w.page = w.page + 1; Draw() end)
	w:EnableMouseWheel(true)
	w:SetScript("OnMouseWheel", function(_, delta) w.page = w.page - delta; Draw() end)
	w:SetScript("OnUpdate", Tick)
	w:SetScript("OnHide", function() work = nil; wipe(results); wipe(filtered) end)
	w:Hide()
end

local pending
function Mod.RefreshGear()
	if not window or not window:IsShown() or pending then return end
	pending = true
	C_Timer.After(0.3, function()
		pending = nil
		if window:IsShown() then Begin() end
	end)
end

function Mod.ToggleGear()
	if not Mod.IsOpen() then return end
	if not window then Create() end
	if window:IsShown() then window:Hide() else window:Show(); Begin() end
end
M:On("AUCTION_HOUSE_CLOSED", function() if window then window:Hide() end end)
M:On("PLAYER_MONEY", function() if window and window:IsShown() and window.afford:GetChecked() then Filter() end end)

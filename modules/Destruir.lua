-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Destruir itens baratos (ideia do DeleteCheapestItem)
local _, M = ...
local T = M.T

local Mod = M:NewModule("destruir", T("Destruir itens"), {
	enabled = true,
	autoCheia = true, autoSaque = false, espacos = 2,
	qualidades = { [0] = true, [1] = true, [2] = false },
	confirmar = false, linhas = 5, missao = true, fecharDepois = true,
}, { ignorados = {} })
Mod.description = T("Quando as bolsas enchem, mostra os itens mais baratos para você destruir, vender ou ignorar.")

Mod.options = {
	{ type = "header", text = "Quando mostrar a janela" },
	{ type = "check", key = "autoCheia", label = "Quando as bolsas ficarem cheias" },
	{ type = "check", key = "autoSaque", label = "Ao saquear com poucos espaços livres" },
	{ type = "check", key = "missao", label = "Quando um item de missão não couber nas bolsas", tip = "A janela abre mostrando o item de missão que ficou no corpo. Um clique em Destruir abre espaço e o item é pego na hora." },
	{ type = "slider", key = "espacos", label = "Espaços livres (ou menos)", min = 0, max = 10, step = 1, indent = 20, visible = function() return Mod.db.autoSaque end },
	{ type = "check", key = "fecharDepois", label = "Depois de destruir um, pegar o item e fechar a janelinha", tip = "Vale quando ela abriu sozinha, por bolsa cheia. Aberta por você, continua aberta." },
	{ type = "header", text = "Quais itens entram na lista" },
	{ type = "check", key = "qualidades.0", label = "|cff9d9d9dCinza|r" },
	{ type = "check", key = "qualidades.1", label = "|cffffffffBrancos|r" },
	{ type = "check", key = "qualidades.2", label = "|cff1eff00Verdes|r" },
	{ type = "slider", key = "linhas", label = "Quantidade de itens na janela", min = 1, max = 10, step = 1 },
	{ type = "check", key = "confirmar", label = "Pedir confirmação antes de destruir" },
	{ type = "text", text = "Itens de missão, sem valor de venda (como a Pedra de Regresso) e da lista abaixo nunca aparecem." },
	{ type = "itemlist", label = "Itens ignorados (este personagem)", list = function() return Mod.cdb.ignorados end },
	{ type = "button", label = "Abrir janela agora", func = function() M.ShowDestroyWindow() end },
}

local function Candidates()
	local list = {}
	for _, bag in ipairs(M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and info.itemID and not info.isLocked and not Mod.cdb.ignorados[info.itemID] then
				local _, _, quality, _, _, _, _, _, _, _, price, classID = M.GetItemInfo(info.hyperlink or info.itemID)
				quality = info.quality or quality
				if price and price > 0 and classID ~= 12 and quality and Mod.db.qualidades[quality] and not M.IsQuestItem(bag, slot)
					and not ((classID == 2 or classID == 4) and M.KeepUpgrade and M.KeepUpgrade(info.hyperlink or ("item:" .. info.itemID))) then
					local count = info.stackCount or 1
					list[#list + 1] = { bag = bag, slot = slot, id = info.itemID, link = info.hyperlink, icon = info.iconFileID, count = count, value = price * count }
				end
			end
		end
	end
	table.sort(list, function(a, b) if a.value ~= b.value then return a.value < b.value end return a.count < b.count end)
	return list
end

local function StillThere(it)
	local info = M.ContainerInfo(it.bag, it.slot)
	return info and info.itemID == it.id and (info.stackCount or 1) == it.count and not info.isLocked
end

-- itens que ficaram no corpo (bolsas cheias); itens de missão primeiro
local function PendingLoot()
	local list = {}
	if not GetNumLootItems then return list end
	for i = 1, GetNumLootItems() or 0 do
		if not LootSlotHasItem or LootSlotHasItem(i) then
			local _, name, qty, _, _, locked, isQuest = GetLootSlotInfo(i)
			if name and not locked then
				list[#list + 1] = { slot = i, quest = isQuest and true or false, link = GetLootSlotLink and GetLootSlotLink(i) or name, qty = qty }
			end
		end
	end
	table.sort(list, function(a, b) if a.quest ~= b.quest then return a.quest end return a.slot > b.slot end)
	return list
end
M.PendingLoot = PendingLoot

-- depois de abrir espaço: pega o que estava esperando na janela de saque, só o que
-- cabe (tentar o resto daria "bolsa cheia" de novo e reabriria a janelinha)
local function LootAfterDelete()
	if not (GetNumLootItems and LootSlot) then return end
	local room = select(1, M.FreeSlots())
	for n, p in ipairs(PendingLoot()) do
		if n > room then return end
		LootSlot(p.slot)
	end
end

-- a janelinha abriu sozinha (bolsa cheia): destruiu um, pega o item e fecha
local lastAuto = 0
local function Finish()
	local target = PendingLoot()[1]
	local left = 6
	local function Step()
		local free = select(1, M.FreeSlots())
		local now = PendingLoot()[1]
		-- pegou: o item que esperava saiu da janela de saque (ou ela já fechou)
		local got = target == nil or now == nil or now.slot ~= target.slot or now.link ~= target.link
		left = left - 1
		if (got and (target ~= nil or free > 0)) or left <= 0 then
			if left <= 0 and not got then
				-- o servidor não entregou: a janela fica, para não perder o item
				if Mod.window and Mod.window:IsShown() then Mod:Refresh() end
				return
			end
			lastAuto = GetTime() -- o aviso de bolsa cheia que ainda chegar não reabre na hora
			if Mod.window then Mod.window:Hide() end
			return
		end
		if free > 0 then LootAfterDelete() end
		C_Timer.After(0.25, Step)
	end
	-- o espaço só libera depois que o servidor confirma
	C_Timer.After(0.25, Step)
end

local function DoDelete(it)
	if not StillThere(it) then M.Print("o item mudou de lugar. Tente de novo."); return false end
	-- algo no cursor atrapalha: solta antes (como o DeleteCheapestItem faz)
	if GetCursorInfo() then ClearCursor() end
	if M.Container.PickupContainerItem then M.Container.PickupContainerItem(it.bag, it.slot) else PickupContainerItem(it.bag, it.slot) end
	local kind, id = GetCursorInfo()
	if kind ~= "item" or id ~= it.id then
		ClearCursor()
		M.Print("o item mudou de lugar. Tente de novo.")
		return false
	end
	DeleteCursorItem()
	if GetCursorInfo() then
		-- o jogo recusou (por exemplo, item que não pode ser destruído)
		ClearCursor()
		M.Print("o jogo não deixou destruir este item.")
		return false
	end
	M.Print("destruído: %s x%d (%s).", it.link or ("#" .. it.id), it.count, M.Money(it.value))
	local shown = Mod.window and Mod.window:IsShown()
	if shown and Mod.auto and Mod.db.fecharDepois then
		Finish()
	else
		C_Timer.After(0.25, LootAfterDelete)
		C_Timer.After(0.7, LootAfterDelete)
		if shown then C_Timer.After(0.3, function() Mod:Refresh() end) end
	end
	return true
end

StaticPopupDialogs["MAGRAO_DESTROY"] = {
	-- o texto vai pronto em um valor só; o item vai como "data" (4º valor do StaticPopup_Show)
	text = "%s",
	button1 = YES, button2 = NO,
	OnAccept = function(self, data) DoDelete(data or self.data) end,
	timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3, showAlert = true,
}

local function AskDelete(it)
	if Mod.db.confirmar then
		local text = (T("Destruir %s x%d?\n|cff999999Valor: %s|r")):format(it.link or ("#" .. it.id), it.count, M.Money(it.value))
		local d = StaticPopup_Show("MAGRAO_DESTROY", text, nil, it)
		if d and not d.data then d.data = it end
	else
		DoDelete(it)
	end
end

function M.DestroyCheapest()
	if not Mod.active then return end
	local it = Candidates()[1]
	if not it then M.Print("nenhum item para destruir com os filtros atuais."); return end
	AskDelete(it)
end

local function Sell(it)
	if not (MerchantFrame and MerchantFrame:IsShown()) or not StillThere(it) then return end
	if M.Container.UseContainerItem then M.Container.UseContainerItem(it.bag, it.slot) else UseContainerItem(it.bag, it.slot) end
	C_Timer.After(0.2, function() Mod:Refresh() end)
end

local function CreateWindow()
	local f = CreateFrame("Frame", "MagraoDestroyFrame", UIParent, "BasicFrameTemplateWithInset")
	f:SetSize(440, 80)
	f:SetPoint("CENTER", 0, 150)
	f:SetFrameStrata("DIALOG")
	f:SetMovable(true)
	f:EnableMouse(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	local title = f.TitleText or f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not f.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(T("Itens mais baratos"))
	f.free = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.free:SetPoint("TOPLEFT", 14, -30)
	f.waiting = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.waiting:SetPoint("TOPRIGHT", -14, -30)
	f.waiting:SetJustifyH("RIGHT")
	f.waiting:SetWidth(240)
	M.OneLine(f.waiting)
	f.rows = {}
	f.empty = f:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	f.empty:SetPoint("TOP", 0, -56)
	f.empty:SetText(T("Nenhum item com os filtros atuais."))
	M.Solid(f)
	tinsert(UISpecialFrames, "MagraoDestroyFrame")
	f:Hide()
	Mod.window = f
	return f
end

local function Row(f, i)
	if f.rows[i] then return f.rows[i] end
	local r = CreateFrame("Frame", nil, f)
	r:SetSize(416, 30)
	r:SetPoint("TOPLEFT", 12, -46 - (i - 1) * 32)
	r.icon = CreateFrame("Button", nil, r)
	r.icon:SetSize(26, 26)
	r.icon:SetPoint("LEFT")
	r.icon.tex = r.icon:CreateTexture(nil, "ARTWORK")
	r.icon.tex:SetAllPoints()
	r.icon:SetScript("OnEnter", function(self)
		if self.link then GameTooltip:SetOwner(self, "ANCHOR_LEFT"); GameTooltip:SetHyperlink(self.link); GameTooltip:Show() end
	end)
	r.icon:SetScript("OnLeave", function() GameTooltip:Hide() end)
	r.name = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, -1)
	r.name:SetWidth(198)
	r.name:SetJustifyH("LEFT")
	M.OneLine(r.name)
	r.value = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	r.value:SetPoint("BOTTOMLEFT", r.icon, "BOTTOMRIGHT", 6, 1)
	local function Btn(text, w, x)
		local b = CreateFrame("Button", nil, r, "UIPanelButtonTemplate")
		b:SetSize(w, 20)
		b:SetPoint("RIGHT", x, 0)
		b:SetText(text)
		return b
	end
	r.del = Btn(T("Destruir"), 62, 0)
	r.sell = Btn(T("Vender"), 54, -64)
	r.ign = Btn(T("Ignorar"), 54, -120)
	f.rows[i] = r
	return r
end

function Mod:Refresh()
	local f = self.window
	if not f then return end
	local list = Candidates()
	local n = math.min(#list, self.db.linhas or 5)
	local free, total = M.FreeSlots()
	f.free:SetText((T("Espaços livres: %s%d|r / %d")):format(free == 0 and "|cffff4040" or "|cffffffff", free, total))
	local pend = PendingLoot()[1]
	if pend and free == 0 then
		f.waiting:SetText((pend.quest and T("|cffffd100Missão esperando:|r %s") or T("Esperando no corpo: %s")):format(pend.link or ""))
	else
		f.waiting:SetText("")
	end
	local merchant = MerchantFrame and MerchantFrame:IsShown()
	for i = 1, n do
		local it = list[i]
		local r = Row(f, i)
		r.icon.tex:SetTexture(it.icon)
		r.icon.link = it.link
		r.name:SetText((it.link or ("#" .. it.id)) .. (it.count > 1 and (" x" .. it.count) or ""))
		r.value:SetText(M.Money(it.value))
		r.del:SetScript("OnClick", function() AskDelete(it) end)
		r.sell:SetEnabled(merchant)
		r.sell:SetScript("OnClick", function() Sell(it) end)
		r.ign:SetScript("OnClick", function() Mod.cdb.ignorados[it.id] = true; Mod:Refresh() end)
		r:Show()
	end
	for i = n + 1, #f.rows do f.rows[i]:Hide() end
	f.empty:SetShown(n == 0)
	f:SetHeight(56 + math.max(1, n) * 32 + 6)
end

-- auto: aberta sozinha por bolsa cheia (fecha depois de destruir um)
function M.ShowDestroyWindow(auto)
	if not Mod.active then return end
	-- aberta por você fica aberta, mesmo que a bolsa encha depois
	if not (Mod.window and Mod.window:IsShown()) then Mod.auto = auto == true end
	local f = Mod.window or CreateWindow()
	f:Show()
	Mod:Refresh()
end

local function AutoShow()
	if InCombatLockdown() or GetTime() - lastAuto < 3 then return end
	lastAuto = GetTime()
	M.ShowDestroyWindow(true)
end

function Mod:OnLoad()
	-- versões antigas pediam confirmação por padrão; agora o clique já destrói
	if not self.db.semConfirmar1 then self.db.confirmar = false; self.db.semConfirmar1 = true end
	M:On("UI_ERROR_MESSAGE", function(_, _, msg)
		if Mod.db.autoCheia and (msg == ERR_INV_FULL or msg == INVENTORY_FULL) then AutoShow() end
	end)
	M:On("LOOT_OPENED", function()
		if Mod.db.autoSaque and select(1, M.FreeSlots()) <= (Mod.db.espacos or 0) then AutoShow() end
		-- depois do saque rápido: sobrou item de missão porque as bolsas estão cheias?
		C_Timer.After(0.3, function()
			if not Mod.db.missao or select(1, M.FreeSlots()) > 0 then return end
			local p = PendingLoot()[1]
			if p and p.quest then lastAuto = 0; AutoShow() end
		end)
	end)
	M:On("LOOT_CLOSED", function() if Mod.window and Mod.window:IsShown() then Mod:Refresh() end end)
	M:On("BAG_UPDATE_DELAYED", function()
		if Mod.window and Mod.window:IsShown() then Mod:Refresh() end
	end)
	M:On("MERCHANT_SHOW", function() if Mod.window and Mod.window:IsShown() then Mod:Refresh() end end)
	M:On("MERCHANT_CLOSED", function() if Mod.window and Mod.window:IsShown() then Mod:Refresh() end end)
end

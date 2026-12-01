-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Vendas 
local _, M = ...
local T = M.T

local Mod = M:NewModule("vendas", T("Vendas"), {
	enabled = true,
	autoVender = true, autoReparar = true, repararGuilda = false,
	modoSeguro = true, botaoVendedor = true, mensagens = true, tooltip = true,
	qualidades = { [0] = true, [1] = false, [2] = false },
	abaixoPreco = false, preco = 0, qualidadesPreco = { [1] = true, [2] = false },
	manterBoE = true, manterNivel = false, nivel = 0,
	sempre = {}, nunca = {},
})
Mod.description = T("Vende o lixo e repara o equipamento sozinho quando você fala com um vendedor.")

Mod.options = {
	{ type = "header", text = "Ao abrir um vendedor" },
	{ type = "check", key = "autoVender", label = "Vender lixo automaticamente" },
	{ type = "check", key = "autoReparar", label = "Reparar equipamento automaticamente" },
	{ type = "check", key = "repararGuilda", label = "Usar o banco da guilda para reparar (se puder)", indent = 20, requires = function() return Mod.db.autoReparar end },
	{ type = "check", key = "modoSeguro", label = "Modo seguro: vender no máximo 12 itens por vez", tip = "Os 12 últimos itens vendidos podem ser recomprados no vendedor. Com o modo seguro, nada se perde de vez." },
	{ type = "check", key = "botaoVendedor", label = "Botão \"Vender lixo\" na janela do vendedor", reload = true },
	{ type = "check", key = "mensagens", label = "Mostrar no chat o que foi vendido e o valor" },
	{ type = "check", key = "tooltip", label = "Avisar no tooltip quando um item é lixo" },
	{ type = "header", text = "O que é lixo" },
	{ type = "check", key = "qualidades.0", label = "|cff9d9d9dItens cinza (inferiores)|r" },
	{ type = "check", key = "qualidades.1", label = "|cffffffffItens brancos (comuns)|r", tip = "Cuidado: inclui comida, bebida e materiais. Use a lista \"Nunca vender\" para proteger itens." },
	{ type = "check", key = "qualidades.2", label = "|cff1eff00Itens verdes (incomuns)|r" },
	{ type = "check", key = "abaixoPreco", label = "Vender itens que valem menos que:" },
	{ type = "money", key = "preco", label = "Valor da pilha", indent = 20, visible = function() return Mod.db.abaixoPreco end },
	{ type = "check", key = "qualidadesPreco.1", label = "Brancos", indent = 20, visible = function() return Mod.db.abaixoPreco end },
	{ type = "check", key = "qualidadesPreco.2", label = "Verdes", indent = 20, visible = function() return Mod.db.abaixoPreco end },
	{ type = "header", text = "Proteções" },
	{ type = "check", key = "manterBoE", label = "Nunca vender equipamento não vinculado (BoE)", tip = "Itens que podem ir para a casa de leilões." },
	{ type = "check", key = "manterNivel", label = "Nunca vender equipamento com nível de item acima de:" },
	{ type = "slider", key = "nivel", label = "Nível de item", min = 0, max = 100, step = 1, indent = 20, visible = function() return Mod.db.manterNivel end },
	{ type = "text", text = "Itens de missão e itens sem valor de venda nunca são vendidos." },
	{ type = "header", text = "Listas" },
	{ type = "itemlist", label = "Sempre vender", list = function() return Mod.db.sempre end },
	{ type = "itemlist", label = "Nunca vender", list = function() return Mod.db.nunca end },
}

local scanTip
local function IsBound(bag, slot)
	if C_Item and C_Item.IsBound and ItemLocation then
		local loc = ItemLocation:CreateFromBagAndSlot(bag, slot)
		if loc and loc:IsValid() then return C_Item.IsBound(loc) end
	end
	if C_TooltipInfo and C_TooltipInfo.GetBagItem then
		local data = C_TooltipInfo.GetBagItem(bag, slot)
		for _, line in ipairs(data and data.lines or {}) do
			local t = line.leftText
			if t == ITEM_SOULBOUND or t == ITEM_BIND_ON_PICKUP then return true end
		end
		return false
	end
	scanTip = scanTip or CreateFrame("GameTooltip", "MagraoScanTip", nil, "GameTooltipTemplate")
	scanTip:SetOwner(UIParent, "ANCHOR_NONE")
	scanTip:SetBagItem(bag, slot)
	for i = 2, math.min(6, scanTip:NumLines()) do
		local fs = _G["MagraoScanTipTextLeft" .. i]
		local t = fs and fs:GetText()
		if t == ITEM_SOULBOUND or t == ITEM_BIND_ON_PICKUP then return true end
	end
	return false
end

local function IsEquipment(classID)
	return classID == 2 or classID == 4 -- arma / armadura
end

-- Retorna true se o item deve ser vendido. bag/slot são opcionais (tooltip).
function M.IsJunk(itemID, link, bag, slot, quality, count)
	if not Mod.active or not itemID then return false end
	local db = Mod.db
	if db.nunca[itemID] then return false end
	local name, _, q, _, _, _, _, _, equipLoc, _, price, classID = M.GetItemInfo(link or itemID)
	if not name then return false end
	quality = quality or q
	if not price or price <= 0 then return false end
	if classID == 12 then return false end -- missão
	if bag and M.IsQuestItem(bag, slot) then return false end
	if db.sempre[itemID] then return true end
	local junk = (quality ~= nil and db.qualidades[quality]) or false
	if not junk and db.abaixoPreco and quality and db.qualidadesPreco[quality] then
		junk = price * (count or 1) < (db.preco or 0)
	end
	if not junk then return false end
	if IsEquipment(classID) and M.KeepUpgrade and M.KeepUpgrade(link or ("item:" .. itemID)) then return false end
	if quality and quality > 0 and IsEquipment(classID) then
		if db.manterNivel and (M.GetItemLevel(link or itemID) or 0) > (db.nivel or 0) then return false end
		if db.manterBoE and bag and not IsBound(bag, slot) then return false end
	end
	return true
end

local function JunkInBags()
	local items = {}
	for _, bag in ipairs(M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and info.itemID and not info.isLocked and M.IsJunk(info.itemID, info.hyperlink, bag, slot, info.quality, info.stackCount) then
				local price = select(11, M.GetItemInfo(info.hyperlink or info.itemID)) or 0
				items[#items + 1] = { bag = bag, slot = slot, id = info.itemID, link = info.hyperlink, count = info.stackCount or 1, value = price * (info.stackCount or 1) }
			end
		end
	end
	return items
end
M.JunkInBags = JunkInBags

local selling = false
function M.SellJunk()
	if not Mod.active then return end
	if not MerchantFrame or not MerchantFrame:IsShown() then
		M.Print("abra um vendedor para vender o lixo.")
		return
	end
	if selling then return end
	local items = JunkInBags()
	if #items == 0 then
		if Mod.db.mensagens then M.Print("nenhum lixo para vender.") end
		return
	end
	local limit = Mod.db.modoSeguro and math.min(12, #items) or #items
	selling = true
	local i, total, sold = 0, 0, 0
	local ticker
	ticker = C_Timer.NewTicker(0.15, function()
		i = i + 1
		local it = items[i]
		if not MerchantFrame:IsShown() or not it or i > limit then
			ticker:Cancel()
			selling = false
			if Mod.db.mensagens and sold > 0 then
				M.Print("vendido %d |4item:itens; por %s.", sold, M.Money(total))
				if limit < #items then M.Print("modo seguro: ainda há %d |4item:itens; de lixo. Clique em vender de novo.", #items - limit) end
			end
			return
		end
		local info = M.ContainerInfo(it.bag, it.slot)
		if info and info.itemID == it.id and not info.isLocked then
			if M.Container.UseContainerItem then M.Container.UseContainerItem(it.bag, it.slot) else UseContainerItem(it.bag, it.slot) end
			sold = sold + 1
			total = total + it.value
		end
	end, limit + 1)
end

local function Repair()
	if not Mod.db.autoReparar or not (CanMerchantRepair and GetRepairAllCost) or not CanMerchantRepair() then return end
	local cost, can = GetRepairAllCost()
	if not cost or cost <= 0 or not can then return end
	local guild = false
	if Mod.db.repararGuilda and IsInGuild() and CanGuildBankRepair and CanGuildBankRepair() then
		local limit = GetGuildBankWithdrawMoney and GetGuildBankWithdrawMoney() or 0
		if limit == -1 or limit >= cost then guild = true end
	end
	if not guild and GetMoney() < cost then
		M.Print("dinheiro insuficiente para reparar (%s).", M.Money(cost))
		return
	end
	RepairAllItems(guild)
	if Mod.db.mensagens then M.Print("equipamento reparado por %s%s.", M.Money(cost), guild and T(" (banco da guilda)") or "") end
end

local function CreateMerchantButton()
	if not MerchantFrame then return end
	local b = CreateFrame("Button", "MagraoSellJunkButton", MerchantFrame, "UIPanelButtonTemplate")
	b:SetSize(100, 22)
	b:SetText(T("Vender lixo"))
	-- o vendedor novo tem um filtro no canto: o botão fica ao lado, não em cima
	local filter = MerchantFrame.FilterDropdown
	if type(filter) == "table" and filter.GetObjectType then b:SetPoint("RIGHT", filter, "LEFT", -4, 0)
	else b:SetPoint("TOPRIGHT", MerchantFrame, "TOPRIGHT", -50, -40) end
	b:SetFrameLevel(MerchantFrame:GetFrameLevel() + 10)
	b:SetScript("OnClick", M.SellJunk)
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		local items = JunkInBags()
		local total = 0
		for _, it in ipairs(items) do total = total + it.value end
		GameTooltip:AddLine(T("Vender lixo"))
		GameTooltip:AddLine(("%d |4item:itens; · %s"):format(#items, M.Money(total)), 1, 1, 1)
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

function Mod:OnLoad()
	if self.db.botaoVendedor then CreateMerchantButton() end
	M:On("MERCHANT_SHOW", function()
		if IsShiftKeyDown() then return end
		Repair()
		if Mod.db.autoVender then C_Timer.After(0.3, M.SellJunk) end
	end)
	M:OnItemTooltip(function(tt, itemID, link)
		if not Mod.db.tooltip then return end
		if Mod.db.nunca[itemID] then
			tt:AddLine(M.COLOR .. T("Magrão:|r nunca será vendido"), 0.6, 0.6, 0.6)
		elseif M.IsJunk(itemID, link) then
			tt:AddLine(M.COLOR .. T("Magrão:|r lixo — será vendido no vendedor"), 0.6, 0.6, 0.6)
		end
		tt:Show()
	end)
end

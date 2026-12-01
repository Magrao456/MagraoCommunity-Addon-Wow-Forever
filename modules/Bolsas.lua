-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
local _, M = ...
local T = M.T

local Mod = M:NewModule("bolsas", T("Bolsas"), {
	enabled = true, banco = true,
	colunas = 10, colunasBanco = 14, escala = 1,
	bordaQualidade = true, nivelItem = true, iconeLixo = true, contagemTooltip = true,
	valorBolsas = true, valorEquipado = true,
	pos = {},
})
Mod.description = T("Junta todas as bolsas (e o banco) numa janela única, com busca e organização.")

Mod.options = {
	{ type = "header", text = "Janelas" },
	{ type = "check", key = "banco", label = "Banco unificado também", reload = true, tip = "Para comprar espaços de bolsa no banco, use o botão \"Banco padrão\" na janela do banco." },
	{ type = "slider", key = "colunas", label = "Colunas das bolsas", min = 6, max = 20, step = 1 },
	{ type = "slider", key = "colunasBanco", label = "Colunas do banco", min = 6, max = 24, step = 1 },
	{ type = "slider", key = "escala", label = "Escala", min = 0.6, max = 1.4, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "header", text = "Itens" },
	{ type = "check", key = "bordaQualidade", label = "Borda colorida pela qualidade" },
	{ type = "check", key = "nivelItem", label = "Mostrar nível do item em equipamentos" },
	{ type = "check", key = "iconeLixo", label = "Moedinha nos itens que serão vendidos (lixo)" },
	{ type = "check", key = "contagemTooltip", label = "Tooltip mostra quantos itens seus outros personagens têm" },
	{ type = "header", text = "Valor dos itens (preço de venda ao NPC)" },
	{ type = "check", key = "valorBolsas", label = "Mostrar quanto vale o inventário (rodapé das bolsas e do banco)" },
	{ type = "check", key = "valorEquipado", label = "Mostrar quanto vale o equipamento (janela do personagem e Inspecionar)" },
	{ type = "text", text = "Só informativo: soma o preço que um vendedor pagaria. Digite |cffffd100/magrao valor|r para ver no chat." },
	{ type = "button", label = "Resetar posição das janelas", func = function() wipe(Mod.db.pos); Mod:ApplyPositions() end },
}

local SIZE, GAP, PAD = 37, 4, 10
local EMPTY = "Interface\\PaperDoll\\UI-Backpack-EmptySlot"
local BANK = BANK_CONTAINER
local KEYRING = KEYRING_CONTAINER or -1
local windows = {}
local counter = 0
local bankOpen, showingDefaultBank = false, false

-- No WoW Forever a bolsa de profissão/reagentes é o ID 5; o banco começa no 6.
-- Tudo até NUM_TOTAL_EQUIPPED_BAG_SLOTS pertence ao personagem.
local PRIMEIRO_BANCO = (NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4) + 1
local function IsBankBag(id)
	return type(id) == "number" and ((BANK and id == BANK) or id >= PRIMEIRO_BANCO)
end

local function BankBags()
	local t = {}
	if BANK then t[#t + 1] = BANK end
	if not BANK and KEYRING then t[#t + 1] = KEYRING end
	for b = PRIMEIRO_BANCO, PRIMEIRO_BANCO + (NUM_BANKBAGSLOTS or 6) - 1 do t[#t + 1] = b end
	return t
end

---------------------------------------------------------------------------
-- Botões de item
---------------------------------------------------------------------------
local function NewItemButton(win, bag, slot)
	local parent = win.bagFrames[bag]
	if not parent then
		parent = CreateFrame("Frame", nil, win)
		parent:SetID(bag)
		parent:SetAllPoints(win)
		win.bagFrames[bag] = parent
	end
	counter = counter + 1
	local name = "MagraoBagItem" .. counter
	local ok, b = pcall(CreateFrame, "ItemButton", name, parent, "ContainerFrameItemButtonTemplate")
	if not ok then b = CreateFrame("Button", name, parent, "ContainerFrameItemButtonTemplate") end
	b:SetID(slot)
	b:SetSize(SIZE, SIZE)
	b:SetScript("OnEvent", nil)
	b:SetScript("OnShow", nil)
	b.bag, b.slot = bag, slot
	b.cd = b.Cooldown or _G[name .. "Cooldown"]
	b.questTex = b.IconQuestTexture or _G[name .. "IconQuestTexture"]
	if b.NewItemTexture then b.NewItemTexture:Hide() end
	if b.BattlepayItemTexture then b.BattlepayItemTexture:Hide() end
	b.junk = b:CreateTexture(nil, "OVERLAY", nil, 2)
	b.junk:SetTexture("Interface\\Buttons\\UI-GroupLoot-Coin-Up")
	b.junk:SetSize(14, 14)
	b.junk:SetPoint("TOPLEFT", 1, -1)
	b.ilvl = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
	b.ilvl:SetPoint("TOPRIGHT", -2, -2)
	if not b.IconBorder then
		b.IconBorder = b:CreateTexture(nil, "OVERLAY")
		b.IconBorder:SetTexture("Interface\\Common\\WhiteIconFrame")
		b.IconBorder:SetAllPoints()
	end
	return b
end

local function Matches(win, info)
	local q = win.query
	if not q or q == "" then return true end
	if not info then return false end
	local name = M.GetItemInfo(info.hyperlink or info.itemID)
	return name and M.Norm(name):find(q, 1, true) ~= nil
end

local function UpdateItem(win, b)
	local db = Mod.db
	local info = M.ContainerInfo(b.bag, b.slot)
	b.hasItem = info and info.itemID and true or nil
	b.readable = info and info.isReadable
	SetItemButtonTexture(b, info and info.iconFileID or EMPTY)
	SetItemButtonCount(b, info and info.stackCount or 0)
	SetItemButtonDesaturated(b, info and info.isLocked)
	-- qualidade
	local q = info and info.quality
	if db.bordaQualidade and q and q >= 2 and BAG_ITEM_QUALITY_COLORS and BAG_ITEM_QUALITY_COLORS[q] then
		local c = BAG_ITEM_QUALITY_COLORS[q]
		b.IconBorder:SetTexture("Interface\\Common\\WhiteIconFrame")
		b.IconBorder:SetVertexColor(c.r, c.g, c.b)
		b.IconBorder:Show()
	else
		b.IconBorder:Hide()
	end
	-- missão
	if b.questTex then
		local qi = info and M.Container.GetContainerItemQuestInfo and M.Container.GetContainerItemQuestInfo(b.bag, b.slot)
		if qi and qi.questID and not qi.isActive then
			b.questTex:SetTexture(TEXTURE_ITEM_QUEST_BANG); b.questTex:Show()
		elseif qi and (qi.questID or qi.isQuestItem) then
			b.questTex:SetTexture(TEXTURE_ITEM_QUEST_BORDER); b.questTex:Show()
		else
			b.questTex:Hide()
		end
	end
	-- recarga
	if b.cd and info and M.Container.GetContainerItemCooldown then
		local start, dur, enable = M.Container.GetContainerItemCooldown(b.bag, b.slot)
		CooldownFrame_Set(b.cd, start, dur, enable)
	elseif b.cd then
		b.cd:Hide()
	end
	-- lixo
	local isJunk = false
	if db.iconeLixo and info and M.IsJunk and b.bag >= 0 then
		isJunk = M.IsJunk(info.itemID, info.hyperlink, b.bag, b.slot, info.quality, info.stackCount)
	end
	b.junk:SetShown(isJunk)
	-- nível do item
	local ilvlText = ""
	if db.nivelItem and info and info.hyperlink then
		local _, _, _, _, _, _, _, _, equipLoc, _, _, classID = M.GetItemInfo(info.hyperlink)
		if (classID == 2 or classID == 4) and equipLoc and equipLoc ~= "" and equipLoc ~= "INVTYPE_BAG" then
			local lvl = M.GetItemLevel(info.hyperlink)
			if lvl and lvl > 1 then ilvlText = lvl end
		end
	end
	b.ilvl:SetText(ilvlText)
	-- setinha: melhor que o seu
	if M.PaintUpgrade then M.PaintUpgrade(b, info and info.hyperlink, "bolsas") end
	b:SetAlpha(Matches(win, info) and 1 or 0.25)
	if GameTooltip:IsOwned(b) and b:GetScript("OnEnter") then b:GetScript("OnEnter")(b) end
end

---------------------------------------------------------------------------
-- Janelas
---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- Valor de venda (preço do NPC)
---------------------------------------------------------------------------
local function SellPrice(link)
	return link and select(11, M.GetItemInfo(link)) or 0
end

-- Soma o valor de venda das bolsas indicadas. Retorna valor, itens sem preço carregado
function M.BagsValue(bags)
	local total, pending = 0, 0
	for _, bag in ipairs(bags or M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and info.itemID then
				local name, _, _, _, _, _, _, _, _, _, price = M.GetItemInfo(info.hyperlink or info.itemID)
				if not name then pending = pending + 1 end
				total = total + (price or 0) * (info.stackCount or 1)
			end
		end
	end
	return total, pending
end

local FIRST_SLOT, LAST_SLOT = INVSLOT_FIRST_EQUIPPED or 1, INVSLOT_LAST_EQUIPPED or 19
function M.EquippedValue(unit)
	local total, pending = 0, 0
	for slot = FIRST_SLOT, LAST_SLOT do
		local link = GetInventoryItemLink(unit, slot)
		if link then
			if not M.GetItemInfo(link) then pending = pending + 1 end
			total = total + SellPrice(link)
		end
	end
	return total, pending
end

local function UpdateFooter(win)
	local free, total = 0, 0
	for _, bag in ipairs(win.bags()) do
		local n = M.NumSlots(bag)
		total = total + n
		local f = (M.Container.GetContainerNumFreeSlots or GetContainerNumFreeSlots)(bag)
		free = free + (f or 0)
	end
	local text = (T("%d/%d livres")):format(free, total)
	if Mod.db.valorBolsas then
		text = text .. T("   |cffaaaaaaValor:|r ") .. M.Money(M.BagsValue(win.bags()))
	end
	win.slotsText:SetText(text)
	win.money:SetText(M.Money(GetMoney()))
	-- rodapé: se não couber tudo numa linha (poucas colunas, ou o botão do banco),
	-- os espaços livres vão para a linha de cima
	local room = (win:GetWidth() or 0) - 24
	local need = win.slotsText:GetStringWidth() + win.money:GetStringWidth() + 20
	if win.defButton then need = math.max(need, 2 * math.max(win.slotsText:GetStringWidth(), win.money:GetStringWidth()) + 120) end
	local two = need > room
	if win.twoLines ~= two then
		win.twoLines = two
		win.slotsText:ClearAllPoints()
		win.slotsText:SetPoint("BOTTOMLEFT", 12, two and 32 or 12)
		if win.gridHeight then win:SetHeight(win.gridHeight + (two and 54 or 34)) end
	end
end

-- Texto de valor na janela do personagem e na de Inspecionar
local function ValueLabel(parent, name)
	local f = CreateFrame("Frame", name, parent)
	f:SetSize(220, 16)
	f:SetFrameLevel(parent:GetFrameLevel() + 20)
	f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	f.text:SetAllPoints()
	f.text:SetJustifyH("LEFT")
	return f
end

local charLabel, inspectLabel
local function UpdateCharValue()
	if not charLabel then return end
	if not Mod.db.valorEquipado then charLabel:Hide(); return end
	local v, pending = M.EquippedValue("player")
	charLabel.text:SetText(T("Equipamento vale: ") .. M.Money(v) .. (pending > 0 and T(" |cff999999(carregando...)|r") or ""))
	-- com guilda, o nome dela fica embaixo do nível: o valor vai embaixo dos dois
	local g = CharacterGuildText
	if CharacterLevelText then
		charLabel:ClearAllPoints()
		charLabel:SetPoint("TOP", (g and g:IsShown() and (g:GetText() or "") ~= "") and g or CharacterLevelText, "BOTTOM", 0, -4)
	end
	charLabel:Show()
	if pending > 0 then C_Timer.After(0.5, UpdateCharValue) end
end

local function SetupCharValue()
	local parent = PaperDollFrame or CharacterFrame
	if not parent then return end
	charLabel = ValueLabel(parent, "MagraoEquipValue")
	-- logo abaixo de "Classe Nível X", no topo da janela (fica sempre visível,
	-- por cima do modelo do personagem)
	charLabel:SetFrameLevel(parent:GetFrameLevel() + 60)
	charLabel.text:SetJustifyH("CENTER")
	if CharacterLevelText then
		charLabel:SetPoint("TOP", CharacterLevelText, "BOTTOM", 0, -4)
	else
		charLabel:SetPoint("TOP", CharacterFrame or parent, "TOP", -60, -62)
	end
	parent:HookScript("OnShow", UpdateCharValue)
	if CharacterFrame and CharacterFrame ~= parent then CharacterFrame:HookScript("OnShow", UpdateCharValue) end
	M:On("PLAYER_EQUIPMENT_CHANGED", function() if parent:IsShown() then UpdateCharValue() end end)
end

local function UpdateInspectValue(tries)
	local frame = InspectFrame
	if not frame or not frame:IsShown() or not Mod.db.valorEquipado then
		if inspectLabel then inspectLabel:Hide() end
		return
	end
	local unit = frame.unit or "target"
	if not inspectLabel then
		local parent = InspectPaperDollFrame or frame
		inspectLabel = ValueLabel(parent, "MagraoInspectValue")
		-- no topo, abaixo de "Classe Nível X" (no rodapé ficava escondido atrás do modelo)
		inspectLabel:SetFrameLevel(parent:GetFrameLevel() + 60)
		inspectLabel.text:SetJustifyH("CENTER")
		if InspectLevelText then
			inspectLabel:SetPoint("TOP", InspectLevelText, "BOTTOM", 0, -4)
		else
			inspectLabel:SetPoint("TOP", frame, "TOP", -60, -62)
		end
	end
	local v, pending = M.EquippedValue(unit)
	inspectLabel.text:SetText(T("Equipamento vale: ") .. M.Money(v) .. (pending > 0 and T(" |cff999999(carregando...)|r") or ""))
	local g = InspectGuildText
	local okG, hasGuild = pcall(function() return g and g:IsShown() and (g:GetText() or "") ~= "" end)
	if InspectLevelText then
		inspectLabel:ClearAllPoints()
		inspectLabel:SetPoint("TOP", (okG and hasGuild) and g or InspectLevelText, "BOTTOM", 0, -4)
	end
	inspectLabel:Show()
	-- os itens de outra pessoa chegam aos poucos: confere de novo algumas vezes
	tries = tries or 0
	if tries < 6 then C_Timer.After(pending > 0 and 0.5 or 1, function() UpdateInspectValue(tries + 1) end) end
end

function M.PrintValues()
	local bags = M.BagsValue(M.BAGS)
	local eq = M.EquippedValue("player")
	M.Print("inventário vale %s · equipamento vale %s · total %s (preço de venda ao NPC).", M.Money(bags), M.Money(eq), M.Money(bags + eq))
end

local function Layout(win)
	local cols = win.kind == "bank" and Mod.db.colunasBanco or Mod.db.colunas
	local i = 0
	for _, b in ipairs(win.buttons) do b:Hide() end
	local used = {}
	for _, bag in ipairs(win.bags()) do
		for slot = 1, M.NumSlots(bag) do
			local key = bag * 1000 + slot
			local b = win.byKey[key]
			if not b then
				b = NewItemButton(win, bag, slot)
				win.byKey[key] = b
				win.buttons[#win.buttons + 1] = b
			end
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", win, "TOPLEFT", PAD + (i % cols) * (SIZE + GAP), -(40 + math.floor(i / cols) * (SIZE + GAP)))
			b:Show()
			used[key] = true
			i = i + 1
		end
	end
	local rows = math.max(1, math.ceil(i / cols))
	local width = PAD * 2 + cols * (SIZE + GAP) - GAP
	win.gridHeight = 40 + rows * (SIZE + GAP) - GAP
	win:SetSize(width, win.gridHeight + (win.twoLines and 54 or 34))
	-- alto da janela: com poucas colunas a busca encolhe e o título sai, para não
	-- ficarem um em cima do outro
	local sw = math.max(50, math.min(130, width - 138))
	win.search:SetWidth(sw)
	win.titleText:SetShown(width >= 36 + sw + 90 + win.titleText:GetStringWidth() + 20)
	win.signature = i
end

local function UpdateAll(win)
	if not win or not win:IsShown() then return end
	local n = 0
	for _, bag in ipairs(win.bags()) do n = n + M.NumSlots(bag) end
	if n ~= win.signature then Layout(win) end
	for _, b in ipairs(win.buttons) do
		if b:IsShown() then UpdateItem(win, b) end
	end
	UpdateFooter(win)
	if win.RefreshBagBar then win.RefreshBagBar() end
end

function M.RefreshBags()
	for _, win in pairs(windows) do UpdateAll(win) end
end

function Mod:ApplyPositions()
	for kind, win in pairs(windows) do
		win:SetScale(self.db.escala or 1)
		win:ClearAllPoints()
		local p = self.db.pos[kind]
		if p then
			win:SetPoint(p[1], UIParent, p[2], p[3], p[4])
		elseif kind == "bank" then
			win:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 40, -100)
		else
			win:SetPoint("BOTTOMRIGHT", UIParent, "BOTTOMRIGHT", -60, 110)
		end
	end
end

local function CreateWindow(kind, title, bags)
	local win = CreateFrame("Frame", "MagraoBags_" .. kind, UIParent, "BackdropTemplate")
	win.kind, win.bags = kind, bags
	win.buttons, win.byKey, win.bagFrames = {}, {}, {}
	win:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	win:SetBackdropColor(0.05, 0.05, 0.05, 0.92)
	win:SetBackdropBorderColor(kind == "bank" and 1 or 0.8, kind == "bank" and 0.82 or 0.8, kind == "bank" and 0 or 0.8, 1)
	win:SetFrameStrata("HIGH")
	win:SetToplevel(true)
	win:EnableMouse(true)
	win:SetMovable(true)
	win:SetClampedToScreen(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		Mod.db.pos[kind] = { p, rp, x, y }
	end)
	local t = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	t:SetPoint("TOPLEFT", 12, -12)
	t:SetText(title)
	win.titleText = t
	local close = CreateFrame("Button", nil, win, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	-- busca
	local search = CreateFrame("EditBox", nil, win, "SearchBoxTemplate")
	search:SetSize(130, 20)
	search:SetPoint("TOPRIGHT", -36, -8)
	search:SetAutoFocus(false)
	win.search = search
	if search.Instructions then search.Instructions:SetText(T("Buscar")) end
	search:HookScript("OnTextChanged", function(self)
		win.query = M.Norm(self:GetText() or "")
		UpdateAll(win)
	end)
	-- organizar
	local sortFn = kind == "bank" and M.Container.SortBankBags or M.Container.SortBags
	if sortFn then
		local sort = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		sort:SetSize(72, 20)
		sort:SetPoint("RIGHT", search, "LEFT", -8, 0)
		sort:SetText(T("Organizar"))
		sort:SetScript("OnClick", function() PlaySound(852); sortFn() end)
	end
	-- rodapé
	win.slotsText = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	win.slotsText:SetPoint("BOTTOMLEFT", 12, 12)
	win.money = win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	win.money:SetPoint("BOTTOMRIGHT", -12, 11)
	if kind == "bank" then
		local def = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		def:SetSize(100, 20)
		def:SetPoint("BOTTOM", 0, 8)
		win.defButton = def
		def:SetText(T("Banco padrão"))
		def:SetScript("OnClick", function()
			showingDefaultBank = true
			win:Hide()
			pcall(ShowUIPanel, BankFrame)
			showingDefaultBank = false
		end)
		win:SetScript("OnHide", function()
			if bankOpen and not showingDefaultBank then CloseBankFrame() end
		end)
	else
		win:SetScript("OnHide", function() PlaySound(863) end)
	end
	-- faixa com as bolsas equipadas (inclusive de ervas, mineração, reagentes...):
	-- ver, trocar e, passando o mouse, destacar os espaços daquela bolsa
	local bar = CreateFrame("Frame", nil, win, "BackdropTemplate")
	bar:SetPoint("TOPLEFT", win, "BOTTOMLEFT", 0, 2)
	bar:SetHeight(36)
	bar:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	bar:SetBackdropColor(0.05, 0.05, 0.05, 0.92)
	bar.slots = {}
	win.bagBar = bar
	local function InvID(bag)
		local C = M.Container
		if C.ContainerIDToInventoryID then return C.ContainerIDToInventoryID(bag) end
		if ContainerIDToInventoryID then return ContainerIDToInventoryID(bag) end
	end
	local function Highlight(bag)
		for _, b in ipairs(win.buttons) do
			if b:IsShown() then b:SetAlpha((not bag or b.bag == bag) and 1 or 0.25) end
		end
	end
	function win.RefreshBagBar()
		local x = 6
		local n = 0
		for _, bag in ipairs(win.bags()) do
			if bag > 0 then
				local inv = InvID(bag)
				if inv then
					n = n + 1
					local s = bar.slots[n]
					if not s then
						s = CreateFrame("Button", nil, bar)
						s:SetSize(26, 26)
						s.icon = s:CreateTexture(nil, "ARTWORK")
						s.icon:SetAllPoints()
						s.count = s:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
						s.count:SetPoint("BOTTOMRIGHT", -1, 1)
						s:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
						s:RegisterForClicks("LeftButtonUp", "RightButtonUp")
						s:RegisterForDrag("LeftButton")
						s:SetScript("OnClick", function(self)
							if CursorHasItem() then PutItemInBag(self.inv) else PickupBagFromSlot(self.inv) end
						end)
						s:SetScript("OnDragStart", function(self) PickupBagFromSlot(self.inv) end)
						s:SetScript("OnReceiveDrag", function(self) PutItemInBag(self.inv) end)
						s:SetScript("OnEnter", function(self)
							GameTooltip:SetOwner(self, "ANCHOR_TOP")
							if not GameTooltip:SetInventoryItem("player", self.inv) then GameTooltip:AddLine(T("Espaço de bolsa vazio")) end
							GameTooltip:Show()
							Highlight(self.bag)
						end)
						s:SetScript("OnLeave", function() GameTooltip:Hide(); Highlight(nil) end)
						bar.slots[n] = s
					end
					s.bag, s.inv = bag, inv
					s:ClearAllPoints()
					s:SetPoint("LEFT", bar, "LEFT", x, 0)
					x = x + 30
					local tex = GetInventoryItemTexture("player", inv)
					s.icon:SetTexture(tex or "Interface\\PaperDoll\\UI-PaperDoll-Slot-Bag")
					s.icon:SetDesaturated(not tex)
					local free = (M.Container.GetContainerNumFreeSlots or GetContainerNumFreeSlots)(bag)
					s.count:SetText(tex and free and tostring(free) or "")
					s:Show()
				end
			end
		end
		for i = n + 1, #bar.slots do bar.slots[i]:Hide() end
		bar:SetWidth(math.max(40, x + 2))
		bar:SetShown(n > 0)
	end
	win:SetScript("OnShow", function(self) Layout(self); UpdateAll(self); self.RefreshBagBar() end)
	tinsert(UISpecialFrames, win:GetName())
	win:Hide()
	windows[kind] = win
	return win
end

local function Inv() return windows.inv end

function Mod:ShowInv() if Inv() and not Inv():IsShown() then PlaySound(862); Inv():Show() end end
function Mod:HideInv() if Inv() then Inv():Hide() end end
function Mod:ToggleInv() if Inv() then if Inv():IsShown() then self:HideInv() else self:ShowInv() end end end
function M.ToggleBags() if Mod.active then Mod:ToggleInv() end end

---------------------------------------------------------------------------
-- Contagem de itens por personagem (tooltip)
---------------------------------------------------------------------------
local function CharKey()
	return GetRealmName(), UnitName("player")
end

local saveScheduled = false
local function SaveCounts(which)
	local realm, name = CharKey()
	M.db.chars[realm] = M.db.chars[realm] or {}
	local me = M.db.chars[realm][name] or {}
	M.db.chars[realm][name] = me
	me.class = select(2, UnitClass("player"))
	local bags = which == "bank" and BankBags() or M.BAGS
	local t = {}
	for _, bag in ipairs(bags) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and info.itemID then t[info.itemID] = (t[info.itemID] or 0) + (info.stackCount or 1) end
		end
	end
	if which == "bank" then me.bank = t else me.bags = t end
end

local function ScheduleSave()
	if saveScheduled then return end
	saveScheduled = true
	C_Timer.After(1, function() saveScheduled = false; SaveCounts("bags") end)
end

local function TooltipCounts(tt, itemID)
	if not Mod.db.contagemTooltip then return end
	local realm = GetRealmName()
	local chars = M.db.chars[realm]
	if not chars then return end
	local lines, total = {}, 0
	for name, data in pairs(chars) do
		local b = data.bags and data.bags[itemID] or 0
		local k = data.bank and data.bank[itemID] or 0
		if b + k > 0 then
			total = total + b + k
			local c = RAID_CLASS_COLORS and RAID_CLASS_COLORS[data.class or ""]
			local parts = {}
			if b > 0 then parts[#parts + 1] = b .. T(" nas bolsas") end
			if k > 0 then parts[#parts + 1] = k .. T(" no banco") end
			lines[#lines + 1] = { name, table.concat(parts, ", "), c }
		end
	end
	if #lines == 0 then return end
	table.sort(lines, function(a, b) return a[1] < b[1] end)
	for _, l in ipairs(lines) do
		local c = l[3]
		tt:AddDoubleLine(l[1], l[2], c and c.r or 1, c and c.g or 1, c and c.b or 1, 1, 1, 1)
	end
	if #lines > 1 then tt:AddDoubleLine(T("Total"), total, 1, 0.82, 0, 1, 1, 1) end
	tt:Show()
end

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
local function ReplaceBlizzardBags()
	local function open() Mod:ShowInv() end
	local function close() Mod:HideInv() end
	local function toggle() Mod:ToggleInv() end
	ToggleAllBags = toggle
	OpenAllBags = open
	CloseAllBags = close
	ToggleBackpack = toggle
	OpenBackpack = open
	CloseBackpack = close
	-- Qualquer bolsa equipada (normal, de ervas, mineração, reagentes etc.)
	-- abre a janela unificada. Somente baús do banco caem na janela do banco.
	OpenBag = function(id)
		if IsBankBag(id) then
			if windows.bank and bankOpen then windows.bank:Show() end
		else
			open()
		end
	end
	CloseBag = function() end
	ToggleBag = function(id)
		if IsBankBag(id) then
			if windows.bank and bankOpen then windows.bank:SetShown(not windows.bank:IsShown()) end
		else
			toggle()
		end
	end
end

function Mod:OnLoad()
	CreateWindow("inv", T("Bolsas"), function() return M.BAGS end)
	if self.db.banco then CreateWindow("bank", T("Banco"), BankBags) end
	self:ApplyPositions()
	ReplaceBlizzardBags()

	M:On("BAG_UPDATE_DELAYED", function()
		UpdateAll(windows.inv)
		UpdateAll(windows.bank)
		ScheduleSave()
		if bankOpen then SaveCounts("bank") end
	end)
	M:On("ITEM_LOCK_CHANGED", function(_, bag, slot)
		for _, win in pairs(windows) do
			local b = bag and slot and win.byKey[bag * 1000 + slot]
			if b and win:IsShown() then UpdateItem(win, b) end
		end
	end)
	M:On("BAG_UPDATE_COOLDOWN", function() UpdateAll(windows.inv) end)
	M:On("PLAYER_MONEY", function() for _, w in pairs(windows) do if w:IsShown() then UpdateFooter(w) end end end)
	M:On("QUEST_ACCEPTED", function() UpdateAll(windows.inv) end)
	M:On("MERCHANT_SHOW", function() UpdateAll(windows.inv) end)
	M:On("PLAYERBANKSLOTS_CHANGED", function() UpdateAll(windows.bank); if bankOpen then SaveCounts("bank") end end)
	M:On("PLAYERBANKBAGSLOTS_CHANGED", function() UpdateAll(windows.bank) end)

	if windows.bank and BankFrame then
		BankFrame:UnregisterEvent("BANKFRAME_OPENED")
		M:On("BANKFRAME_OPENED", function()
			bankOpen = true
			windows.bank:Show()
			Mod:ShowInv()
			SaveCounts("bank")
		end)
		M:On("BANKFRAME_CLOSED", function()
			bankOpen = false
			windows.bank:Hide()
			if BankFrame:IsShown() then HideUIPanel(BankFrame) end
		end)
	end
	M:OnItemTooltip(TooltipCounts)
	SetupCharValue()
	M:On("INSPECT_READY", function() C_Timer.After(0.1, function() UpdateInspectValue() end) end)
	-- a janela de Inspecionar carrega só quando usada: liga o "ao abrir" quando ela existir
	local function HookInspect()
		if InspectFrame and not InspectFrame.magraoValue then
			InspectFrame.magraoValue = true
			InspectFrame:HookScript("OnShow", function() C_Timer.After(0.2, function() UpdateInspectValue() end) end)
		end
	end
	HookInspect()
	M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_InspectUI" then HookInspect() end end)
	M:On("UNIT_INVENTORY_CHANGED", function(_, unit)
		if InspectFrame and InspectFrame:IsShown() and unit == (InspectFrame.unit or "target") then UpdateInspectValue() end
	end)
end

function Mod:OnOptionChanged(key)
	if key == "escala" then self:ApplyPositions() end
	for _, win in pairs(windows) do
		if win:IsShown() then Layout(win); UpdateAll(win) end
	end
end

function Mod:OnLogin()
	SaveCounts("bags")
end

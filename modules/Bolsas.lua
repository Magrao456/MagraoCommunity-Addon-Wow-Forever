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
	valorBolsas = true, valorBolsasLeilao = true, valorEquipado = true, valorLeilao = true, gs = true,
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
	{ type = "header", text = "Valor dos itens e GearScore" },
	{ type = "check", key = "valorBolsas", label = "Mostrar quanto vale o inventário (rodapé das bolsas e do banco)" },
	{ type = "check", key = "valorBolsasLeilao", label = "Valor das bolsas pelo preço do leilão", tip = "Usa o menor preço que o addon viu no leilão. Item vinculado, de missão, sem preço lá (ou que vale mais no vendedor) conta pelo vendedor.", requires = function() return Mod.db.valorBolsas end },
	{ type = "check", key = "valorEquipado", label = "Mostrar quanto vale o equipamento (janela do personagem e Inspecionar)" },
	{ type = "check", key = "valorLeilao", label = "Valor do equipamento pelo preço do leilão", tip = "Usa o menor preço que o addon viu no leilão. Item sem preço lá (ou que vale mais no vendedor) conta pelo vendedor.", requires = function() return Mod.db.valorEquipado end },
	{ type = "check", key = "gs", label = "Mostrar o GS (GearScore) seu e de quem você inspecionar", tip = "O mesmo cálculo do GearScoreLite: nível, qualidade e espaço de cada item. Passe o mouse em cima para ver os detalhes." },
	{ type = "text", text = "Digite |cffffd100/magrao valor|r para ver os valores e o seu GS no chat." },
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
-- Valor dos itens (leilão ou vendedor)
---------------------------------------------------------------------------
local function SellPrice(link)
	return link and select(11, M.GetItemInfo(link)) or 0
end

-- Soma o que as bolsas valem: o menor preço do leilão ou o do vendedor, o que pagar mais.
-- Item vinculado ou de missão não pode ser anunciado: conta só pelo vendedor.
-- Retorna valor, itens ainda carregando e detalhes (quanto veio de cada um)
function M.BagsValue(bags)
	local total, pending = 0, 0
	local d = { ah = 0, nAh = 0, npc = 0, nNpc = 0, from = 0, gain = 0 }
	local never = M.byKey.leilao and M.byKey.leilao.NEVER or {}
	for _, bag in ipairs(bags or M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and info.itemID and not M.IsSecret(info.itemID) then
				local link, n = info.hyperlink, info.stackCount or 1
				if M.IsSecret(link) then link = nil end
				if M.IsSecret(n) then n = 1 end
				local name, _, _, _, _, _, _, _, _, _, npc, _, _, bind = M.GetItemInfo(link or info.itemID)
				if not name then pending = pending + 1 end
				npc = npc or 0
				local price, seen, from
				local bound = info.isBound
				if M.IsSecret(bound) then bound = true end
				if Mod.db.valorBolsasLeilao and M.AuctionPrice and not bound and not never[bind or 0] and not M.IsQuestItem(bag, slot) then
					price, seen, from = M.AuctionPrice(info.itemID, link)
				end
				-- só conta pelo leilão se, já sem a taxa, ele pagar mais
				local gain = price and M.AuctionGain(price * n, npc * n) or 0
				if gain > 0 then
					d.gain = d.gain + gain
					total, d.ah, d.nAh = total + price * n, d.ah + price * n, d.nAh + 1
					if from then d.from = d.from + 1 end
					if seen and (not d.old or seen < d.old) then d.old = seen end
				elseif npc > 0 then
					total, d.npc, d.nNpc = total + npc * n, d.npc + npc * n, d.nNpc + 1
				end
			end
		end
	end
	return total, pending, d
end

local FIRST_SLOT, LAST_SLOT = INVSLOT_FIRST_EQUIPPED or 1, INVSLOT_LAST_EQUIPPED or 19
local function SafeLink(unit, slot)
	local ok, link = pcall(GetInventoryItemLink, unit, slot)
	if ok and link and not M.IsSecret(link) and type(link) == "string" then return link end
end

-- valor, itens carregando e detalhes: quanto veio do leilão e quanto do vendedor
function M.EquippedValue(unit)
	local total, pending = 0, 0
	local d = { ah = 0, nAh = 0, npc = 0, nNpc = 0, from = 0 }
	for slot = FIRST_SLOT, LAST_SLOT do
		local link = SafeLink(unit, slot)
		if link then
			if not M.GetItemInfo(link) then pending = pending + 1 end
			local npc = SellPrice(link)
			local price, seen, from
			if Mod.db.valorLeilao and M.AuctionPrice then price, seen, from = M.AuctionPrice(tonumber(link:match("item:(%d+)")), link) end
			if price and price > npc then
				total, d.ah, d.nAh = total + price, d.ah + price, d.nAh + 1
				if from then d.from = d.from + 1 end
				if seen and (not d.old or seen < d.old) then d.old = seen end
			else
				total, d.npc, d.nNpc = total + npc, d.npc + npc, d.nNpc + 1
			end
		end
	end
	return total, pending, d
end

---------------------------------------------------------------------------
-- GS (GearScore): fórmula do GearScoreLite, a mais usada, para o número bater com o
-- dos outros jogadores. Nível do item, qualidade e peso do espaço.
---------------------------------------------------------------------------
local GS_SLOT = {
	INVTYPE_HEAD = 1, INVTYPE_CHEST = 1, INVTYPE_ROBE = 1, INVTYPE_LEGS = 1,
	INVTYPE_SHOULDER = 0.75, INVTYPE_HAND = 0.75, INVTYPE_WAIST = 0.75, INVTYPE_FEET = 0.75,
	INVTYPE_WRIST = 0.5625, INVTYPE_NECK = 0.5625, INVTYPE_CLOAK = 0.5625, INVTYPE_FINGER = 0.5625, INVTYPE_TRINKET = 0.5625,
	INVTYPE_2HWEAPON = 2, INVTYPE_WEAPON = 1, INVTYPE_WEAPONMAINHAND = 1, INVTYPE_WEAPONOFFHAND = 1, INVTYPE_SHIELD = 1, INVTYPE_HOLDABLE = 1,
	INVTYPE_RANGED = 0.3164, INVTYPE_RANGEDRIGHT = 0.3164, INVTYPE_THROWN = 0.3164, INVTYPE_RELIC = 0.3164,
}
local GS_LOW = { { 0, 2.25 }, { 8, 2 }, { 0.75, 1.8 }, { 26, 1.2 } }
local GS_HIGH = { nil, { 73, 1 }, { 81.375, 0.8125 }, { 91.45, 0.65 } }
local function Score(quality, level, equipLoc)
	local mod = GS_SLOT[equipLoc or ""]
	if not (mod and quality and level) then return nil end
	local k = 1
	if quality == 5 then quality, k = 4, 1.3
	elseif quality <= 1 then quality, k = 2, 0.005
	elseif quality > 5 then quality = 3 end
	local f = (level > 120 and GS_HIGH or GS_LOW)[quality]
	if not f then return 0 end
	return math.max(0, math.floor((level - f[1]) / f[2] * mod * 1.8618 * k))
end
M.ItemScore = Score

-- GS, nível médio dos itens, itens que ainda carregam, quantos itens contaram
function M.GearScore(unit)
	local total, levels, n, pending = 0, 0, 0, 0
	local _, class = UnitClass(unit)
	if M.IsSecret(class) then class = nil end
	local function Info(slot)
		local link = SafeLink(unit, slot)
		if not link then return nil end
		local name, _, quality, base, _, _, _, _, loc = M.GetItemInfo(link)
		if not name then pending = pending + 1; return nil end
		local ok, level = pcall(M.GetItemLevel, link)
		if not ok or M.IsSecret(level) or type(level) ~= "number" then level = base end
		return quality, level, loc
	end
	local _, _, mainLoc = Info(16)
	local _, _, offLoc = Info(17)
	pending = 0
	local both = mainLoc == "INVTYPE_2HWEAPON" or offLoc == "INVTYPE_2HWEAPON"
	for slot = 1, 18 do
		if slot ~= 4 then -- camisa não conta (tabardo é o 19)
			local quality, level, loc = Info(slot)
			local sc = quality and Score(quality, level, loc)
			if sc then
				n, levels = n + 1, levels + (level or 0)
				if class == "HUNTER" then
					if slot == 16 or slot == 17 then sc = math.floor(sc * 0.3164)
					elseif slot == 18 then sc = math.floor(sc * 5.3224) end
				end
				-- arma de duas mãos numa das mãos e outra coisa na outra: meio peso cada
				if both and offLoc and mainLoc and (slot == 16 or slot == 17) then sc = math.floor(sc * 0.5) end
				total = total + sc
			end
		end
	end
	return total, n > 0 and levels / n or 0, pending, n
end

local GS_COLOR = { { 200, "9d9d9d" }, { 400, "ffffff" }, { 600, "1eff00" }, { 800, "0070dd" }, { 1000, "a335ee" } }
local function GSText(gs)
	for _, c in ipairs(GS_COLOR) do
		if gs < c[1] then return "|cff" .. c[2] .. gs .. "|r" end
	end
	return "|cffff8000" .. gs .. "|r"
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

-- dica: quanto veio do leilão, quanto do vendedor e de quando é o preço
local function ValueDetails(d, auction)
	if d.nAh > 0 then GameTooltip:AddDoubleLine((T("Pelo leilão (%d)")):format(d.nAh), M.Money(d.ah), 1, 1, 1, 1, 1, 1) end
	if d.nNpc > 0 then GameTooltip:AddDoubleLine((T("Pelo vendedor (%d)")):format(d.nNpc), M.Money(d.npc), 1, 1, 1, 1, 1, 1) end
	if d.from > 0 then GameTooltip:AddLine((T("%d com o preço de outro sufixo do mesmo item")):format(d.from), 0.7, 0.7, 0.7, true) end
	if d.old then
		local min = math.max(0, math.floor((time() - d.old) / 60))
		local age = min < 60 and (T("há %d min")):format(min) or min < 1440 and (T("há %d h")):format(math.floor(min / 60)) or (T("há %d d")):format(math.floor(min / 1440))
		GameTooltip:AddLine((T("Preço mais velho: %s")):format(age), 0.7, 0.7, 0.7)
	elseif auction then
		GameTooltip:AddLine(T("Abra o leilão e use Escanear tudo para pegar os preços."), 0.7, 0.7, 0.7, true)
	end
end

-- Texto de valor na janela do personagem e na de Inspecionar
local function ValueLabel(parent, name)
	local f = CreateFrame("Frame", name, parent)
	f:SetSize(176, 42)
	-- plaquinha escura com fio dourado em cima e embaixo, sumindo para os lados
	f.bg = f:CreateTexture(nil, "BACKGROUND")
	f.bg:SetAllPoints()
	f.bg:SetColorTexture(0, 0, 0, 0.6)
	local function Line(point, y)
		local l = f:CreateTexture(nil, "BORDER")
		l:SetHeight(1)
		l:SetPoint(point .. "LEFT", 0, y)
		l:SetPoint(point .. "RIGHT", 0, y)
		l:SetColorTexture(0.85, 0.65, 0.2, 0.55)
		return l
	end
	Line("TOP", 0)
	Line("BOTTOM", 0)
	f.rows = {}
	for i = 1, 2 do
		local r = {}
		r.left = f:CreateFontString(nil, "OVERLAY", i == 1 and "GameFontNormal" or "GameFontNormalSmall")
		r.right = f:CreateFontString(nil, "OVERLAY", i == 1 and "GameFontHighlight" or "GameFontHighlightSmall")
		r.left:SetJustifyH("LEFT")
		r.right:SetJustifyH("RIGHT")
		M.OneLine(r.left)
		M.OneLine(r.right)
		f.rows[i] = r
	end
	f:EnableMouse(true)
	f:SetScript("OnEnter", function(self)
		if not self.unit then return end
		local v, _, d = M.EquippedValue(self.unit)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		if Mod.db.gs then
			local gs, level, _, n = M.GearScore(self.unit)
			GameTooltip:AddDoubleLine(T("GS (GearScore)"), GSText(gs), 1, 0.82, 0)
			GameTooltip:AddDoubleLine((T("Nível médio de %d itens")):format(n), ("%.1f"):format(level), 1, 1, 1, 1, 1, 1)
		end
		if Mod.db.valorEquipado then
			GameTooltip:AddDoubleLine(T("Equipamento"), M.Money(v), 1, 0.82, 0, 1, 1, 1)
			ValueDetails(d, Mod.db.valorLeilao)
		end
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return f
end

-- escreve GS e valor; devolve quantos itens ainda carregam (nil = nada a mostrar)
local function FillLabel(f, unit)
	f.unit = unit
	if not (Mod.db.gs or Mod.db.valorEquipado) then f:Hide(); return nil end
	local lines, pending = {}, 0
	if Mod.db.gs then
		local gs, level, p = M.GearScore(unit)
		pending = p
		lines[1] = { T("GS") .. " " .. GSText(gs), "|cffaaaaaa" .. T("nível médio") .. "|r " .. math.floor(level + 0.5) }
	end
	if Mod.db.valorEquipado then
		local v, p = M.EquippedValue(unit)
		pending = math.max(pending, p)
		lines[#lines + 1] = { T("Vale"), M.Money(v) }
	end
	if pending > 0 then lines[#lines][2] = "|cff999999" .. T("carregando...") .. "|r" end
	for i, r in ipairs(f.rows) do
		local l = lines[i]
		r.left:SetShown(l ~= nil)
		r.right:SetShown(l ~= nil)
		if l then
			local y = -5 - (i - 1) * 17
			r.left:ClearAllPoints()
			r.right:ClearAllPoints()
			r.left:SetPoint("TOPLEFT", 9, y)
			r.right:SetPoint("TOPRIGHT", -9, y)
			r.left:SetText(l[1])
			r.right:SetText(l[2])
		end
	end
	f:SetHeight(#lines * 17 + 8)
	f:Show()
	return pending
end

-- lugar: no pé do personagem, logo acima das armas. No alto ficava por cima dos botões
-- de girar e aproximar o modelo, e do nome da guilda.
local function PlaceLabel(f, models, slots, fallback)
	local model
	for _, n in ipairs(models) do
		local m = _G[n]
		if type(m) == "table" and m.GetBottom and (not m.IsShown or m:IsShown()) then model = m; break end
	end
	f:ClearAllPoints()
	if not model then
		f:SetPoint("BOTTOM", fallback, "BOTTOM", 0, 64)
		return
	end
	local dy = 20
	for _, n in ipairs(slots) do
		local ok, over = pcall(function()
			local top, bottom = _G[n]:GetTop(), model:GetBottom()
			if M.IsSecret(top) or M.IsSecret(bottom) then return nil end
			return top - bottom
		end)
		if ok and type(over) == "number" and over < 80 then dy = math.max(6, over + 6) break end
	end
	f:SetPoint("BOTTOM", model, "BOTTOM", 0, dy)
	-- o modelo é desenhado por cima de quadros mais baixos que ele
	local ok, lv = pcall(model.GetFrameLevel, model)
	if ok and type(lv) == "number" then f:SetFrameLevel(math.max(f:GetFrameLevel() or 0, math.min(lv + 60, 9000))) end
end

local charLabel, inspectLabel
local charTurn, inspectTurn = 0, 0 -- só a atualização mais nova continua tentando
local function UpdateCharValue(tries)
	if not charLabel then return end
	charTurn = charTurn + 1
	local mine = charTurn
	local pending = FillLabel(charLabel, "player")
	PlaceLabel(charLabel, { "CharacterModelScene", "CharacterModelFrame" }, { "CharacterMainHandSlot", "CharacterSecondaryHandSlot" }, PaperDollFrame or CharacterFrame)
	tries = type(tries) == "number" and tries or 0
	if pending and pending > 0 and tries < 20 then
		C_Timer.After(0.5, function() if mine == charTurn and charLabel:IsVisible() then UpdateCharValue(tries + 1) end end)
	end
end

local function SetupCharValue()
	local parent = PaperDollFrame or CharacterFrame
	if not parent then return end
	charLabel = ValueLabel(parent, "MagraoEquipValue")
	charLabel:SetFrameLevel(parent:GetFrameLevel() + 60)
	parent:HookScript("OnShow", function() UpdateCharValue() end)
	if CharacterFrame and CharacterFrame ~= parent then CharacterFrame:HookScript("OnShow", function() UpdateCharValue() end) end
	M:On("PLAYER_EQUIPMENT_CHANGED", function() if parent:IsShown() then UpdateCharValue() end end)
end

local function UpdateInspectValue(tries)
	local frame = InspectFrame
	if not frame or not frame:IsShown() then
		if inspectLabel then inspectLabel:Hide() end
		return
	end
	local unit = frame.unit or "target"
	if not inspectLabel then
		local parent = InspectPaperDollFrame or frame
		inspectLabel = ValueLabel(parent, "MagraoInspectValue")
		inspectLabel:SetFrameLevel(parent:GetFrameLevel() + 60)
	end
	inspectTurn = inspectTurn + 1
	local mine = inspectTurn
	local pending = FillLabel(inspectLabel, unit)
	if not pending then return end
	PlaceLabel(inspectLabel, { "InspectModelFrame", "InspectModelScene" }, { "InspectMainHandSlot", "InspectSecondaryHandSlot" }, InspectPaperDollFrame or frame)
	-- os itens de outra pessoa chegam aos poucos: confere de novo algumas vezes
	tries = tries or 0
	if tries < 8 then
		C_Timer.After(pending > 0 and 0.5 or 1, function() if mine == inspectTurn then UpdateInspectValue(tries + 1) end end)
	end
end

-- o leilão trouxe preços novos: atualiza o que está na tela
local auctionQueued
function M.AuctionPricesChanged()
	if auctionQueued or not Mod.active then return end
	auctionQueued = true
	C_Timer.After(0.3, function()
		auctionQueued = nil
		if charLabel and charLabel:IsVisible() then UpdateCharValue() end
		if inspectLabel and inspectLabel:IsVisible() then UpdateInspectValue(8) end
		for _, win in pairs(windows) do
			if win:IsShown() then UpdateFooter(win) end
		end
	end)
end
Mod.UpdateCharValue, Mod.UpdateInspectValue = UpdateCharValue, UpdateInspectValue

function M.PrintValues()
	local bags = M.BagsValue(M.BAGS)
	local eq = M.EquippedValue("player")
	M.Print("inventário vale %s · equipamento vale %s · total %s.", M.Money(bags), M.Money(eq), M.Money(bags + eq))
	local gs, level = M.GearScore("player")
	M.Print("seu GS: %s · nível médio dos itens %d.", GSText(gs), math.floor(level + 0.5))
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
	-- área invisível sobre o valor, só para a dica (o clique passa, para arrastar a janela)
	local hover = CreateFrame("Frame", nil, win)
	hover:SetPoint("TOPLEFT", win.slotsText, "TOPLEFT", 0, 4)
	hover:SetPoint("BOTTOMRIGHT", win.slotsText, "BOTTOMRIGHT", 0, -4)
	hover:EnableMouse(true)
	if hover.SetMouseClickEnabled then hover:SetMouseClickEnabled(false) end
	hover:SetScript("OnEnter", function(self)
		if not Mod.db.valorBolsas then return end
		local v, _, d = M.BagsValue(win.bags())
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddDoubleLine(T("Inventário"), M.Money(v), 1, 0.82, 0, 1, 1, 1)
		if d.gain > 0 then GameTooltip:AddDoubleLine("|cff40ff40" .. T("Lucro no leilão") .. "|r", M.GainText(d.gain), 1, 1, 1, 1, 1, 1) end
		ValueDetails(d, Mod.db.valorBolsasLeilao)
		GameTooltip:Show()
	end)
	hover:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.valueHover = hover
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
		win:SetScript("OnHide", function()
			PlaySound(863)
			-- fechou pelo X: fecha também as bolsas do jogo (escondidas), para as duas
			-- continuarem juntas e a próxima tecla B abrir de primeira
			if Mod.HideGameBags then Mod.HideGameBags() end
		end)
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

function Mod:ShowInv()
	if not Inv() or Inv():IsShown() then return end
	if InCombatLockdown() then
		if OpenAllBags then OpenAllBags() end
		return
	end
	PlaySound(862)
	Inv():Show()
end
function Mod:HideInv() if Inv() then Inv():Hide() end end
function Mod:ToggleInv() if Inv() then if Inv():IsShown() then self:HideInv() else self:ShowInv() end end end
function M.ToggleBags()
	if not Mod.active then return end
	if InCombatLockdown() and ToggleAllBags then ToggleAllBags() else Mod:ToggleInv() end
end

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
-- Bolsas do jogo. Antes o Magrão TROCAVA as funções do jogo (OpenAllBags, ToggleAllBags,
-- OpenBag...). O próprio jogo chama essas funções (vendedor, correio, troca, banco) e,
-- trocadas, rodava código de addon no meio do código dele: o que vinha depois ficava
-- "marcado" (taint) e usar um item pela bolsa dava "A ação falhou devido a um AddOn"
-- (o /magraobloqueio mostrou UseContainerItem proibido). Agora as funções são do jogo:
-- as bolsas dele abrem e fecham normalmente, só que escondidas, e a janela do Magrão
-- acompanha depois (hooksecurefunc roda depois da função do jogo e não marca nada).
local hider, nativeBags
local function GameBagFrames()
	local list = {}
	if ContainerFrameCombinedBags then list[#list + 1] = ContainerFrameCombinedBags end
	for i = 1, NUM_CONTAINER_FRAMES or 13 do
		local f = _G["ContainerFrame" .. i]
		if f then list[#list + 1] = f end
	end
	return list
end

-- o jogo diz se alguma bolsa do personagem (não do banco) está aberta
local LAST_BAG = NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS or 4
local function GameInvOpen()
	for id = 0, LAST_BAG do
		local ok, open = pcall(IsBagOpen, id)
		if ok and open then return true end
	end
	return false
end

-- fecha as bolsas do jogo (escondidas) quando a do Magrão fecha pelo X
function Mod.HideGameBags()
	if not hider or nativeBags or InCombatLockdown() then return end
	for _, f in ipairs(GameBagFrames()) do
		if f:IsShown() then pcall(f.Hide, f) end
	end
end

-- Várias funções do jogo chamam umas às outras numa tecla só (ToggleAllBags chama
-- OpenBag, CloseBackpack...). Por isso a janela não muda na hora: a conferência fica
-- para logo depois e vale uma vez por tecla. Se a tecla era de abrir/fechar
-- (Toggle) e o jogo ficou igual ao que a tela já mostrava (a janela tinha sido aberta
-- ou fechada pelo Magrão), a janela inverte, que é o que o jogador quis.
local pending, toggled, wasShown = false, false, false
local function Resolve()
	pending = false
	local inv = windows.inv
	if not inv or nativeBags or InCombatLockdown() then toggled = false return end
	local open = GameInvOpen()
	if toggled and open == wasShown then open = not wasShown end
	toggled = false
	if open then Mod:ShowInv() else Mod:HideInv() end
end
local function Schedule(isToggle)
	if nativeBags or InCombatLockdown() then return end
	if not pending then
		pending = true
		wasShown = windows.inv and windows.inv:IsShown() or false
		C_Timer.After(0, Resolve)
	end
	if isToggle then toggled = true end
end

-- Em combate, só o botão original do jogo deve receber o clique na poção.
-- O quadro intermediário já existe antes da luta. Mudar só sua visibilidade
-- preserva as bolsas abertas, sem recriar botões nem trocar pais em combate.
local function CombatBags(combat)
	nativeBags, toggled = combat, false
	if combat then
		Mod:HideInv()
		if hider then hider:Show() end
	elseif hider then
		hider:Hide()
		Schedule()
	end
end

local function HookBlizzardBags()
	if not (hooksecurefunc and IsBagOpen) then return end
	-- as bolsas do jogo continuam funcionando, só que dentro de um quadro escondido
	hider = CreateFrame("Frame", nil, UIParent)
	hider:SetAllPoints(UIParent)
	hider:Hide()
	for _, f in ipairs(GameBagFrames()) do pcall(f.SetParent, f, hider) end
	local function H(name, fn) if type(_G[name]) == "function" then hooksecurefunc(name, fn) end end
	H("OpenAllBags", function() Schedule() end)
	H("CloseAllBags", function() Schedule() end)
	H("OpenBackpack", function() Schedule() end)
	H("CloseBackpack", function() Schedule() end)
	H("ToggleAllBags", function() Schedule(true) end)
	H("ToggleBackpack", function() Schedule(true) end)
	-- Qualquer bolsa equipada (normal, de ervas, mineração, reagentes etc.) usa a janela
	-- unificada. Somente baús do banco caem na janela do banco.
	H("OpenBag", function(id)
		if IsBankBag(id) then
			if windows.bank and bankOpen then windows.bank:Show() end
		else
			Schedule()
		end
	end)
	H("CloseBag", function(id) if not IsBankBag(id) then Schedule() end end)
	H("ToggleBag", function(id)
		if IsBankBag(id) then
			if windows.bank and bankOpen then windows.bank:SetShown(not windows.bank:IsShown()) end
		else
			Schedule(true)
		end
	end)
end
Mod.HookBlizzardBags = HookBlizzardBags

function Mod:OnLoad()
	CreateWindow("inv", T("Bolsas"), function() return M.BAGS end)
	if self.db.banco then CreateWindow("bank", T("Banco"), BankBags) end
	self:ApplyPositions()
	if not InCombatLockdown() then HookBlizzardBags() end
	M:On("PLAYER_REGEN_DISABLED", function() CombatBags(true) end)
	M:On("PLAYER_REGEN_ENABLED", function()
		if not hider then HookBlizzardBags() end
		CombatBags(false)
	end)
	if InCombatLockdown() then CombatBags(true) end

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
	UpdateCharValue()
	UpdateInspectValue()
	for _, win in pairs(windows) do
		if win:IsShown() then Layout(win); UpdateAll(win) end
	end
end

function Mod:OnLogin()
	SaveCounts("bags")
end

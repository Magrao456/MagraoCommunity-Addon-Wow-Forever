-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
local _, M = ...
local Mod, T = M.byKey.treino, M.T
local _, class = UnitClass("player")
local data = M.ClassData[class]

-- A ordem dos IDs e dos pré-requisitos não indica o posto. Por exemplo,
-- várias habilidades de urso exigem a forma de urso, mas não a substituem.
local function Rank(text)
	if not M.IsSecret(text) and type(text) == "string" then
		return tonumber(text:match("^%D*(%d+)%D*$"))
	end
end

local function HighestRanks()
	local best, ranks = {}, {}
	local function Add(id, name, sub)
		if M.IsSecret(id) or not id or M.IsSecret(name) or not name or name == "" then return end
		local rank = Rank(sub) or Rank(M.SpellRank(id))
		if not rank then return end
		ranks[id] = rank
		if not best[name] or rank > best[name].rank then best[name] = { rank = rank, id = id } end
	end
	local book = C_SpellBook
	if book and book.GetNumSpellBookSkillLines and book.GetSpellBookSkillLineInfo and book.GetSpellBookItemInfo then
		local bank = Enum.SpellBookSpellBank.Player
		for i = 1, book.GetNumSpellBookSkillLines() do
			local line = book.GetSpellBookSkillLineInfo(i)
			if line then
				for j = 1, line.numSpellBookItems do
					local item = book.GetSpellBookItemInfo(line.itemIndexOffset + j, bank)
					if item and item.itemType == Enum.SpellBookItemType.Spell and not item.isPassive and not item.isOffSpec then
						Add(item.spellID, item.name, item.subName)
					end
				end
			end
		end
	else
		for _, spells in pairs(data and data.spellsByLevel or {}) do
			for _, spell in ipairs(spells) do
				if M.IsSpellKnown(spell.id) then Add(spell.id, M.SpellInfo(spell.id), M.SpellRank(spell.id)) end
			end
		end
	end
	return best, ranks
end

local function Replace(slot, old, id)
	if InCombatLockdown() or GetCursorInfo() then return false end
	local pickup = C_Spell and C_Spell.PickupSpell or PickupSpell
	if not pickup or not pcall(pickup, id) then return false end
	local kind, _, _, picked = GetCursorInfo()
	-- Nunca arraste o atalho antigo para fora. Só solte a magia se o cursor
	-- pegou o posto certo e o botão ainda contém a mesma habilidade.
	if kind ~= "spell" then return false end
	local action, current = GetActionInfo(slot)
	if not M.IsSecret(picked) and picked == id and not M.IsSecret(action) and not M.IsSecret(current)
		and action == "spell" and current == old and not InCombatLockdown() then
		pcall(PlaceAction, slot)
	end
	ClearCursor()
	local after, placed = GetActionInfo(slot)
	return not M.IsSecret(after) and not M.IsSecret(placed) and after == "spell" and placed == id
end

function Mod.UpdateBars(quiet)
	if InCombatLockdown() or GetCursorInfo() then
		if not quiet then M.Print("Saia de combate e deixe o cursor livre para atualizar as barras.") end
		return
	end
	if not (GetActionInfo and PlaceAction and ClearCursor) then return end
	local best, ranks = HighestRanks()
	local changed, failed = 0, 0
	-- Inclui as páginas extras e as barras de formas e posturas.
	for slot = 1, 180 do
		local ok, kind, id, subtype = pcall(GetActionInfo, slot)
		if ok and not M.IsSecret(kind) and kind == "spell" and not M.IsSecret(id) and id
			and not M.IsSecret(subtype) and subtype ~= "pet" then
			local name = M.SpellInfo(id)
			local target = not M.IsSecret(name) and best[name]
			local rank = ranks[id] or Rank(M.SpellRank(id))
			if target and rank and target.rank > rank and target.id ~= id then
				if Replace(slot, id, target.id) then changed = changed + 1 else failed = failed + 1 end
			end
		end
	end
	if changed > 0 or not quiet then M.Print("Atalhos atualizados: %d.", changed) end
	if failed > 0 then M.Print("Não foi possível atualizar %d atalho(s).", failed) end
	return changed
end

local panel, open, batch, proposal, verified
local function ClassTrainer()
	if not (open and ClassTrainerFrame and ClassTrainerFrame:IsShown()) then return false end
	if InCombatLockdown() or not GetNumTrainerServices or not BuyTrainerService then return false end
	if IsTradeskillTrainer and IsTradeskillTrainer() then return false end
	if not (C_Trainer and C_Trainer.GetTrainerType and Enum.TrainerType
		and C_Trainer.GetTrainerType() == Enum.TrainerType.General) then return false end
	-- "General" também pode ser um instrutor de montaria. Confirme pelo
	-- menos uma magia da classe antes de oferecer a compra em lote.
	if not verified then
		local names = {}
		for i = 1, GetNumTrainerServices() do
			local name = GetTrainerServiceInfo(i)
			if name and name ~= "" then names[name] = true end
		end
		for _, spells in pairs(data and data.spellsByLevel or {}) do
			for _, spell in ipairs(spells) do
				local name = M.SpellInfo(spell.id)
				if name and names[name] then verified = true; return true end
			end
		end
	end
	return verified
end

-- O índice muda depois de uma compra. Identifique cada serviço pelo nome
-- e pelo posto e use o preço atual do treinador, já com os descontos.
local function Offers()
	local list, total = {}, 0
	for i = 1, GetNumTrainerServices() do
		local name, state, _, _, sub = GetTrainerServiceInfo(i)
		if state == "available" and name and name ~= "" then
			local price, profession = GetTrainerServiceCost(i)
			if (not profession or profession == 0) and not M.IsSecret(price) and type(price) == "number" and price >= 0 then
				list[#list + 1] = { index = i, key = name .. "\t" .. (sub or ""), cost = price, name = name, rank = Rank(sub) }
				total = total + price
			end
		end
	end
	return list, total
end

-- Um treinador pode cobrar diferente de outro. Só um nome e posto sem
-- ambiguidade substituem a tabela. Fora da janela, o último preço é estimado.
local lastCost = {}
local function UpdateCosts(list)
	local byName, live, matches = {}, {}, {}
	for _, offer in ipairs(list) do
		local ranks = byName[offer.name] or {}
		byName[offer.name] = ranks
		local rank = offer.rank or 0
		if ranks[rank] == nil then ranks[rank] = offer.cost else ranks[rank] = false end
	end
	for _, spells in pairs(data.spellsByLevel) do
		for _, spell in ipairs(spells) do
			local name = M.SpellInfo(spell.id)
			local ranks = byName[name]
			if ranks then
				local rank = Rank(M.SpellRank(spell.id)) or 0
				if ranks[rank] then
					local key = name .. "\t" .. rank
					if matches[key] == nil then matches[key] = { id = spell.id, cost = ranks[rank] }
					elseif matches[key] and matches[key].id ~= spell.id then matches[key] = false end
				end
			end
		end
	end
	for _, entry in pairs(matches) do
		if entry then live[entry.id], lastCost[entry.id] = entry.cost, entry.cost end
	end
	Mod.liveCost = live
	Mod:Refresh()
end

function Mod.TrainingCost(spell)
	local cost = Mod.liveCost and Mod.liveCost[spell.id]
	if cost then return cost, false end
	return lastCost[spell.id] or spell.cost, true
end

local function Reset()
	batch, proposal = nil, nil
	if panel then panel:Hide() end
	if Mod.liveCost then Mod.liveCost = nil; Mod:Refresh() end
end

local function CreatePanel()
	panel = CreateFrame("Frame", "MagraoTrainerPanel", ClassTrainerFrame, "BackdropTemplate")
	panel:SetPoint("TOP", ClassTrainerFrame, "BOTTOM", 0, -2)
	panel:SetSize(348, 60)
	panel:SetClampedToScreen(true)
	panel:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12 })
	panel:SetBackdropColor(0.04, 0.03, 0.02, 0.97)
	panel.summary = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	panel.summary:SetPoint("TOP", 0, -9)
	panel.buy = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	panel.buy:SetPoint("BOTTOMLEFT", 8, 7)
	panel.buy:SetSize(164, 24)
	panel.bars = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	panel.bars:SetPoint("BOTTOMRIGHT", -8, 7)
	panel.bars:SetSize(164, 24)
	panel.bars:SetScript("OnClick", function()
		if proposal or batch then Reset(); Mod.RefreshTrainer() else Mod.UpdateBars() end
	end)
	panel.buy:SetScript("OnClick", function()
		if batch or not Mod.db.botoesTreinador or not ClassTrainer() then return end
		local list, total = Offers()
		if not proposal then
			proposal = { total = total, costs = {}, count = #list }
			for _, offer in ipairs(list) do proposal.costs[offer.key] = offer.cost end
		else
			if #list ~= proposal.count or total ~= proposal.total or total > GetMoney() then Reset(); Mod.RefreshTrainer(); return end
			for _, offer in ipairs(list) do
				if proposal.costs[offer.key] ~= offer.cost then Reset(); Mod.RefreshTrainer(); return end
			end
			batch, proposal = proposal, nil
		end
		Mod.RefreshTrainer()
	end)
	ClassTrainerFrame:HookScript("OnHide", Reset)
end

function Mod.RefreshTrainer()
	if not ClassTrainer() then Reset(); return end
	local list, total = Offers()
	UpdateCosts(list)
	if not Mod.db.botoesTreinador then
		batch, proposal = nil, nil
		if panel then panel:Hide() end
		return
	end
	if not panel then CreatePanel() end
	panel:Show()
	panel.buy:SetEnabled(not batch and #list > 0 and total <= GetMoney())
	panel.buy:SetText(batch and T("Aprendendo...") or proposal and T("Confirmar") or T("Aprender todas"))
	panel.bars:SetText((batch or proposal) and T("Cancelar") or T("Atualizar barras"))
	if not batch then
		panel.summary:SetText((total > GetMoney() and "|cffff6060" or "|cffffffff") ..
			(T("%d |4magia:magias; agora · total %s")):format(#list, M.Money(total)) .. "|r")
		return
	end

	-- Uma compra por vez. Espere o servidor remover o serviço da lista
	-- de disponíveis antes de avançar. Postos liberados depois exigem novo total.
	local nextOffer
	for _, offer in ipairs(list) do
		if offer.key == batch.waiting then return end
		if batch.costs[offer.key] and not nextOffer then nextOffer = offer end
	end
	if not nextOffer or nextOffer.cost ~= batch.costs[nextOffer.key] or nextOffer.cost > GetMoney() then
		Reset()
		Mod.RefreshTrainer()
		return
	end
	local current = batch
	current.waiting = nextOffer.key
	current.costs[nextOffer.key] = nil
	panel.summary:SetText(T("Aprendendo..."))
	local ok = pcall(BuyTrainerService, nextOffer.index)
	-- Nunca repita uma compra sem resposta.
	C_Timer.After(ok and 4 or 0, function()
		if batch == current and current.waiting == nextOffer.key then
			Reset()
			Mod.RefreshTrainer()
			M.Print("Treino interrompido. Confira a lista do treinador.")
		end
	end)
end

function Mod.InitTrainer()
	local pending
	local function UpdateLater()
		if not Mod.db.atualizarBarras or pending then return end
		pending = true
		C_Timer.After(0.4, function()
			pending = nil
			if Mod.db.atualizarBarras and not InCombatLockdown() then Mod.UpdateBars(true) end
		end)
	end
	M:On("TRAINER_SHOW", function()
		Reset()
		open, verified = true, false
		C_Timer.After(0, Mod.RefreshTrainer)
	end)
	M:On("TRAINER_CLOSED", function() open = false; Reset() end)
	M:On("TRAINER_UPDATE", function() if open then C_Timer.After(0, Mod.RefreshTrainer) end end)
	M:On("TRAINER_SERVICE_INFO_NAME_UPDATE", function() if open and not verified then Mod.RefreshTrainer() end end)
	M:On("PLAYER_MONEY", function() if open and not batch then Mod.RefreshTrainer() end end)
	M:On("PLAYER_REGEN_DISABLED", Reset)
	M:On("LEARNED_SPELL_IN_TAB", UpdateLater)
	M:On("SPELLS_CHANGED", function() if open then UpdateLater() end end)
end

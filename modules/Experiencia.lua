-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Na barra de XP: um pedaço verde mostra quanto você sobe entregando as
-- missões prontas. Clicar na barra abre a lista das missões com o XP de cada.
local _, M = ...
local T = M.T

local Mod = M:NewModule("experiencia", T("Experiência"), {
	enabled = true,
	barra = true, emAndamento = true,
})
Mod.cache = {}
Mod.description = T("Mostra na barra de XP quanto as missões prontas vão dar. Clique na barra para ver a lista com o XP de cada missão.")

Mod.options = {
	{ type = "header", text = "Barra de experiência" },
	{ type = "check", key = "barra", label = "Pedaço verde na barra: XP das missões prontas para entregar" },
	{ type = "check", key = "emAndamento", label = "Mostrar também as missões ainda em andamento (mais claro)", indent = 20, requires = function() return Mod.db.barra end },
	{ type = "text", text = "Clique na barra de XP para abrir a lista. Clique numa missão da lista para marcar o caminho até onde entregar." },
	{ type = "button", label = "Abrir a lista agora", func = function() M.ToggleXPWindow() end },
}

---------------------------------------------------------------------------
-- XP de cada missão
---------------------------------------------------------------------------
local function Round(xp)
	if xp <= 100 then return 5 * math.floor((xp + 2) / 5)
	elseif xp <= 500 then return 10 * math.floor((xp + 5) / 10)
	elseif xp <= 1000 then return 25 * math.floor((xp + 12) / 25) end
	return 50 * math.floor((xp + 25) / 50)
end

-- pelo banco (mesma conta)
local function DBXP(qid)
	local row = M.QuestXP and M.QuestXP[qid]
	if not row then return nil end
	local qlvl, xp = row[1], row[2]
	if qlvl <= 0 or xp <= 0 then return 0 end
	local lvl = UnitLevel("player") or qlvl
	local factor = math.max(1, math.min(10, 2 * (qlvl - lvl) + 20))
	return Round(xp * factor / 10)
end

M.QuestDBXP = DBXP

-- pelo jogo (valor exato, com bônus): só para a missão selecionada no registro
local function GameXP(index, qid)
	if not GetQuestLogRewardXP then return nil end
	-- com o registro de missões aberto, trocar a seleção mudaria a missão que a
	-- pessoa está lendo: aí usa a conta do banco de dados
	if (QuestMapFrame and QuestMapFrame:IsVisible()) or (QuestLogFrame and QuestLogFrame:IsShown()) then return nil end
	local before = GetQuestLogSelection and GetQuestLogSelection()
	local ok, xp
	if SelectQuestLogEntry then
		SelectQuestLogEntry(index)
		ok, xp = pcall(GetQuestLogRewardXP)
		if before and before > 0 and before ~= index then SelectQuestLogEntry(before) end
	elseif C_QuestLog.SetSelectedQuest then
		local prev = C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest()
		C_QuestLog.SetSelectedQuest(qid)
		ok, xp = pcall(GetQuestLogRewardXP)
		if prev and prev > 0 and prev ~= qid then C_QuestLog.SetSelectedQuest(prev) end
	end
	if ok and type(xp) == "number" and xp >= 0 then return xp end
end

local function Title(qid, info)
	if info and info.title and info.title ~= "" then return info.title end
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(qid)
	if t and t ~= "" then return t end
	if C_QuestLog.RequestLoadQuestByID then pcall(C_QuestLog.RequestLoadQuestByID, qid) end -- o nome no idioma do jogo chega logo depois
	local q = M.QuestDB and M.QuestDB[qid]
	return q and q[11] or ("#" .. qid)
end

-- { {qid, title, xp, done, level}, ... }, total pronto, total em andamento
local function Collect()
	local list, ready, going = {}, 0, 0
	local n = C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetNumQuestLogEntries() or 0
	for i = 1, n do
		local info = C_QuestLog.GetInfo and C_QuestLog.GetInfo(i)
		if info and not info.isHeader and info.questID and info.questID > 0 then
			local qid = info.questID
			local done = (C_QuestLog.IsComplete and C_QuestLog.IsComplete(qid)) or info.isComplete == 1 or info.isComplete == true
			-- valor do jogo uma vez por missão e nível (selecionar no registro gera eventos)
			local key = qid .. ":" .. (UnitLevel("player") or 0)
			local xp = Mod.cache[key]
			if xp == nil then
				xp = GameXP(i, qid)
				if xp then Mod.cache[key] = xp else xp = false end
			end
			if not xp or xp == 0 then xp = DBXP(qid) or xp or 0 end
			list[#list + 1] = { qid = qid, title = Title(qid, info), xp = xp, done = done and true or false, level = info.level }
			if done then ready = ready + xp else going = going + xp end
		end
	end
	table.sort(list, function(a, b)
		if a.done ~= b.done then return a.done end
		return a.xp > b.xp
	end)
	return list, ready, going
end
Mod.Collect = Collect

---------------------------------------------------------------------------
-- Barra de XP: acha a barra do jogo e pinta por cima
---------------------------------------------------------------------------
local xpBar
local function FindXPBar()
	if xpBar and xpBar:IsVisible() then return xpBar end
	if InCombatLockdown() then return xpBar end
	for _, name in ipairs({ "MainMenuExpBar", "MainMenuBarExpBar" }) do
		local b = _G[name]
		if b and b.GetMinMaxValues and b:IsVisible() then xpBar = b; return b end
	end
	-- barras novas: procura (1) uma barra com o máximo do XP e valor perto do
	-- atual; (2) um quadro com "Exp"/"XP" no nome. A mais larga vence.
	local cur, max = UnitXP("player"), UnitXPMax("player")
	if not max or max <= 0 or not EnumerateFrames then return nil end
	local f = EnumerateFrames()
	local best, bestScore = nil, 0
	local secret = issecretvalue or function() return false end
	-- cada quadro testado à parte: alguns são proibidos ou têm valores secretos
	local function Score(fr)
		if fr.IsForbidden and fr:IsForbidden() then return 0 end
		if not (fr.IsVisible and fr:IsVisible()) then return 0 end
		local w, h = fr:GetWidth(), fr:GetHeight()
		if secret(w) or secret(h) or not w or w <= 150 or not h or h >= 40 then return 0 end
		local score = 0
		if fr:GetObjectType() == "StatusBar" then
			local lo, hi = fr:GetMinMaxValues()
			local v = fr:GetValue()
			if not (secret(lo) or secret(hi) or secret(v)) and hi and lo == 0 and math.abs(hi - max) < 1 and v and math.abs(v - cur) <= max * 0.05 then score = 3 end
		end
		local name = (fr.GetDebugName and fr:GetDebugName()) or (fr.GetName and fr:GetName()) or ""
		if score == 0 and type(name) == "string" and not secret(name) and (name:find("Exp") or name:find("XP")) and not name:find("Magrao") then score = 2 end
		if score > 0 then score = score + w / 10000 end
		return score
	end
	while f do
		local ok, score = pcall(Score, f)
		if ok and score and score > bestScore then best, bestScore = f, score end
		f = EnumerateFrames(f)
	end
	xpBar = best
	return best
end

local over -- botão por cima da barra (clique + dica) e as faixas verdes
local function EnsureOverlay(bar)
	if over and over.bar == bar then return over end
	if not over then
		over = CreateFrame("Button", "MagraoXPOverlay", UIParent)
		over:RegisterForClicks("LeftButtonUp")
		over.ready = over:CreateTexture(nil, "OVERLAY", nil, 1)
		over.ready:SetColorTexture(0.15, 0.95, 0.25, 0.55)
		over.going = over:CreateTexture(nil, "OVERLAY", nil, 0)
		over.going:SetColorTexture(0.55, 0.95, 0.45, 0.25)
		over:SetScript("OnClick", function() local ok, err = pcall(M.ToggleXPWindow); if not ok then M.Print("|cffff4040xp:|r %s", tostring(err)) end end)
		over:SetScript("OnEnter", function(self) pcall(Mod.ShowTip, self) end)
		Mod.ShowTip = function(self)
			local cur, max = UnitXP("player"), UnitXPMax("player")
			local _, ready, going = Collect()
			local rest = GetXPExhaustion and GetXPExhaustion() or 0
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:AddLine((T("Nível %d")):format(UnitLevel("player") or 0))
			GameTooltip:AddDoubleLine(T("Experiência"), ("%s / %s (%d%%)"):format(BreakUpLargeNumbers and BreakUpLargeNumbers(cur) or cur, BreakUpLargeNumbers and BreakUpLargeNumbers(max) or max, math.floor(cur / max * 100)), 1, 1, 1, 1, 1, 1)
			GameTooltip:AddDoubleLine(T("Falta para upar"), tostring(max - cur), 1, 1, 1, 1, 0.82, 0)
			if rest and rest > 0 then GameTooltip:AddDoubleLine(T("Descansado"), tostring(rest), 1, 1, 1, 0.4, 0.6, 1) end
			GameTooltip:AddDoubleLine(T("Missões prontas"), "+" .. ready .. " XP", 1, 1, 1, 0.3, 1, 0.3)
			if going > 0 then GameTooltip:AddDoubleLine(T("Missões em andamento"), "+" .. going .. " XP", 1, 1, 1, 0.7, 0.9, 0.6) end
			if cur + ready >= max then GameTooltip:AddLine(T("Entregando as prontas você sobe de nível!"), 0.3, 1, 0.3) end
			GameTooltip:AddLine(T("Clique: ver a lista de missões e XP"), 0.5, 0.8, 1)
			GameTooltip:Show()
		end
		over:SetScript("OnLeave", function() GameTooltip:Hide() end)
	end
	over.bar = bar
	-- a barra do jogo fica dentro da barra de ações (protegida): o nosso quadro
	-- NÃO vira filho dela, só fica por cima (senão o jogo bloqueia ações)
	if InCombatLockdown() then return over end
	over:ClearAllPoints()
	over:SetPoint("TOPLEFT", bar, "TOPLEFT")
	over:SetPoint("BOTTOMRIGHT", bar, "BOTTOMRIGHT")
	over:SetFrameStrata(bar:GetFrameStrata() or "MEDIUM")
	over:SetFrameLevel((bar:GetFrameLevel() or 1) + 20)
	return over
end

local function UpdateBar()
	if not Mod.active then if over then over:Hide() end return end
	local max = UnitXPMax("player")
	local bar = FindXPBar()
	if not bar or not max or max <= 0 then if over then over:Hide() end return end
	local o = EnsureOverlay(bar)
	o:Show()
	local cur = UnitXP("player")
	local _, ready, going = Collect()
	local w = bar:GetWidth()
	local function Seg(tex, from, amount)
		if not Mod.db.barra or amount <= 0 or from >= max then tex:Hide(); return end
		local a = math.min(amount, max - from)
		tex:ClearAllPoints()
		tex:SetPoint("TOPLEFT", o, "TOPLEFT", w * from / max, 0)
		tex:SetPoint("BOTTOMLEFT", o, "BOTTOMLEFT", w * from / max, 0)
		tex:SetWidth(math.max(1, w * a / max))
		tex:Show()
	end
	Seg(o.ready, cur, ready)
	if Mod.db.emAndamento then Seg(o.going, cur + ready, going) else o.going:Hide() end
end
Mod.UpdateBar = UpdateBar

---------------------------------------------------------------------------
-- Janela com a lista
---------------------------------------------------------------------------
local win
local ROWS = 22

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoXPWindow", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(460, 120)
	win:SetPoint("BOTTOM", UIParent, "BOTTOM", 0, 140)
	win:SetFrameStrata("DIALOG")
	win:SetToplevel(true)
	local solid = win:CreateTexture(nil, "BACKGROUND", nil, -8)
	solid:SetPoint("TOPLEFT", 3, -3)
	solid:SetPoint("BOTTOMRIGHT", -3, 3)
	solid:SetColorTexture(0.06, 0.06, 0.07, 0.97)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(T("Missões e experiência"))
	-- barra de progresso própria (atual + prontas + em andamento)
	win.bar = CreateFrame("Frame", nil, win)
	win.bar:SetPoint("TOPLEFT", 14, -32)
	win.bar:SetPoint("TOPRIGHT", -14, -32)
	win.bar:SetHeight(16)
	local bg = win.bar:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	bg:SetColorTexture(0, 0, 0, 0.7)
	win.bar.cur = win.bar:CreateTexture(nil, "ARTWORK", nil, 2)
	win.bar.cur:SetColorTexture(0.58, 0.0, 0.55, 1)
	win.bar.ready = win.bar:CreateTexture(nil, "ARTWORK", nil, 1)
	win.bar.ready:SetColorTexture(0.15, 0.85, 0.25, 1)
	win.bar.going = win.bar:CreateTexture(nil, "ARTWORK", nil, 0)
	win.bar.going:SetColorTexture(0.5, 0.8, 0.4, 0.45)
	win.bar.text = win.bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	win.bar.text:SetPoint("CENTER")
	win.summary = win:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	win.summary:SetPoint("TOPLEFT", win.bar, "BOTTOMLEFT", 0, -6)
	win.summary:SetPoint("TOPRIGHT", win.bar, "BOTTOMRIGHT", 0, -6)
	win.summary:SetJustifyH("LEFT")
	win.rows = {}
	tinsert(UISpecialFrames, "MagraoXPWindow")
	win:Hide()
end

local function Row(i)
	local r = win.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, win)
	r:SetHeight(16)
	r:SetPoint("TOPLEFT", 14, -74 - (i - 1) * 17)
	r:SetPoint("RIGHT", -14, 0)
	r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	r.name = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.name:SetPoint("LEFT", 2, 0)
	r.name:SetPoint("RIGHT", -80, 0)
	r.name:SetJustifyH("LEFT")
	M.OneLine(r.name)
	r.xp = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	r.xp:SetPoint("RIGHT", -2, 0)
	r:SetScript("OnClick", function(self)
		if self.qid and M.NavToQuestTurnIn then M.NavToQuestTurnIn(self.qid) end
	end)
	r:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(self.title or "")
		GameTooltip:AddLine(self.done and T("Pronta para entregar") or T("Em andamento"), 1, 1, 1)
		GameTooltip:AddLine(T("Clique: marcar o caminho até onde entregar"), 0.5, 0.8, 1)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.rows[i] = r
	return r
end

local function Refresh()
	if not (win and win:IsShown()) then return end
	local cur, max = UnitXP("player"), UnitXPMax("player")
	local list, ready, going = Collect()
	local w = win.bar:GetWidth()
	local function Seg(tex, from, amount)
		if amount <= 0 or from >= max then tex:Hide(); return end
		local a = math.min(amount, max - from)
		tex:ClearAllPoints()
		tex:SetPoint("TOPLEFT", win.bar, "TOPLEFT", w * from / max, 0)
		tex:SetPoint("BOTTOMLEFT", win.bar, "BOTTOMLEFT", w * from / max, 0)
		tex:SetWidth(math.max(1, w * a / max))
		tex:Show()
	end
	Seg(win.bar.cur, 0, cur)
	Seg(win.bar.ready, cur, ready)
	Seg(win.bar.going, cur + ready, going)
	win.bar.text:SetText(("%d / %d"):format(cur, max))
	local need = max - cur
	local line = (T("Prontas: |cff40ff40+%d XP|r   Em andamento: |cffb0e090+%d XP|r   Falta para upar: |cffffd100%d|r")):format(ready, going, need)
	if ready >= need then line = line .. T("   |cff40ff40(as prontas já sobem você de nível!)|r") end
	win.summary:SetText(line)
	local n = math.min(#list, ROWS)
	for i = 1, n do
		local q = list[i]
		local r = Row(i)
		r.qid, r.title, r.done = q.qid, q.title, q.done
		local lvl = q.level and ("[" .. q.level .. "] ") or ""
		r.name:SetText((q.done and "|cff40ff40" or "|cffcccccc") .. lvl .. q.title .. "|r")
		r.xp:SetText((q.done and "|cff40ff40" or "|cffb0e090") .. "+" .. q.xp .. " XP|r")
		r:Show()
	end
	for i = n + 1, #win.rows do win.rows[i]:Hide() end
	if n == 0 then
		win.summary:SetText(win.summary:GetText() .. "\n" .. T("|cff999999Nenhuma missão no registro.|r"))
	end
	-- o resumo pode ter 1, 2 ou 3 linhas: a lista começa sempre embaixo dele
	local top = 60 + math.max(14, win.summary:GetStringHeight() or 14)
	for i = 1, n do
		win.rows[i]:ClearAllPoints()
		win.rows[i]:SetPoint("TOPLEFT", 14, -top - (i - 1) * 17)
		win.rows[i]:SetPoint("RIGHT", -14, 0)
	end
	win:SetHeight(top + n * 17 + 14)
end
Mod.Refresh = Refresh

function M.ToggleXPWindow()
	if not Mod.active then return end
	if not win then CreateWindow() end
	if win:IsShown() then win:Hide() else win:Show(); Refresh() end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local pending = false
local function Soon()
	if pending then return end
	pending = true
	C_Timer.After(0.4, function() pending = false; pcall(UpdateBar); pcall(Refresh) end)
end

function Mod:OnOptionChanged() pcall(UpdateBar) end

function Mod:OnLogin()
	for _, ev in ipairs({ "QUEST_LOG_UPDATE", "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP", "UPDATE_EXHAUSTION", "QUEST_TURNED_IN", "UI_SCALE_CHANGED", "DISPLAY_SIZE_CHANGED" }) do
		M:On(ev, Soon)
	end
	-- a barra do jogo pode aparecer depois: tenta por um tempo até achar
	local tries = 0
	local function Try()
		tries = tries + 1
		xpBar = nil
		pcall(UpdateBar)
		if not (over and over:IsShown()) and tries < 15 then C_Timer.After(2, Try) end
	end
	C_Timer.After(1, Try)
	SLASH_MAGRAOXP1 = "/xp"
	SlashCmdList.MAGRAOXP = function() M.ToggleXPWindow() end
end

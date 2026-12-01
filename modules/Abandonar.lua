-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Abandonar várias missões de uma vez (desligado por padrão)
-- Missão pronta ou só de entregar nunca entra. Sempre pede confirmação.
local _, M = ...
local T = M.T
local Mod = M.byKey.missoes

local STEP = 0.4 -- segundos entre uma missão e outra

local win
local picked = {}   -- questID -> marcada
local list = {}
local running       -- { ids, i, n, names }
local Refresh

---------------------------------------------------------------------------
-- Quais missões podem ser abandonadas
---------------------------------------------------------------------------
local COLORS = {
	{ key = "cinza", label = "Brancas/cinzas", hex = "|cffb0b0b0" },
	{ key = "verde", label = "Verdes", hex = "|cff40c040" },
	{ key = "amarela", label = "Amarelas", hex = "|cffffd100" },
	{ key = "laranja", label = "Laranjas", hex = "|cffff8040" },
	{ key = "vermelha", label = "Vermelhas", hex = "|cffff3030" },
}
local HEX = {}
for _, c in ipairs(COLORS) do HEX[c.key] = c.hex end

-- mesma cor do diário do jogo
local function ColorOf(level)
	local diff = level - (UnitLevel("player") or 1)
	if diff >= 5 then return "vermelha" end
	if diff >= 3 then return "laranja" end
	if diff >= -2 then return "amarela" end
	local range = (UnitQuestTrivialLevelRange and UnitQuestTrivialLevelRange("player")) or (GetQuestGreenRange and GetQuestGreenRange("player")) or 8
	return -diff <= range and "verde" or "cinza"
end

-- só entra missão que ainda tem objetivo por fazer. Sem objetivo (só entregar ou
-- falar), pronta, ou que o jogo ainda não informou: protegida
local function CanDrop(id, info)
	local Q = C_QuestLog
	if Q.IsOnQuest and not Q.IsOnQuest(id) then return false end
	if Q.IsComplete and Q.IsComplete(id) then return false end
	if Q.ReadyForTurnIn and Q.ReadyForTurnIn(id) then return false end
	if info and (info.isComplete == true or info.isComplete == 1) then return false end
	if Q.CanAbandonQuest and Q.CanAbandonQuest(id) == false then return false end
	local ok, objs = pcall(Q.GetQuestObjectives, id)
	if not ok or type(objs) ~= "table" then return false end
	for _, o in ipairs(objs) do
		local text = o.text
		if not M.IsSecret(text) and type(text) == "string" and text:find("%S") and o.finished == false then return true end
	end
	return false
end

local function Entries()
	local out, region, safe = {}, "", 0
	local Q = C_QuestLog
	for i = 1, Q.GetNumQuestLogEntries and Q.GetNumQuestLogEntries() or 0 do
		local info = Q.GetInfo and Q.GetInfo(i)
		if info and info.isHeader then
			region = info.title or ""
		elseif info and info.questID and info.questID > 0 and not info.isHidden and not info.isBounty then
			if CanDrop(info.questID, info) then
				local level = info.difficultyLevel and info.difficultyLevel > 0 and info.difficultyLevel or info.level or 0
				local title = info.title and info.title ~= "" and info.title or ("#" .. info.questID)
				out[#out + 1] = { id = info.questID, title = title, level = level, color = ColorOf(level), region = region }
			else
				safe = safe + 1
			end
		end
	end
	table.sort(out, function(a, b) if a.level ~= b.level then return a.level < b.level end return a.title < b.title end)
	return out, safe
end
Mod.DropList = Entries

---------------------------------------------------------------------------
-- Abandonar
---------------------------------------------------------------------------
local function Stop()
	local r = running
	running = nil
	if not r then return end
	if r.prev and r.prev > 0 and C_QuestLog.SetSelectedQuest then pcall(C_QuestLog.SetSelectedQuest, r.prev) end
	M.Print("missões abandonadas: %d.", r.n)
	Refresh()
end

local function DropOne(id)
	local Q = C_QuestLog
	-- confere de novo na hora: pode ter ficado pronta nesse meio tempo
	local idx = Q.GetLogIndexForQuestID and Q.GetLogIndexForQuestID(id)
	local info = idx and Q.GetInfo(idx)
	if not info or not CanDrop(id, info) then return false end
	if not (Q.SetSelectedQuest and Q.SetAbandonQuest and Q.AbandonQuest) then return false end
	Q.SetSelectedQuest(id)
	if Q.GetSelectedQuest and Q.GetSelectedQuest() ~= id then return false end
	Q.SetAbandonQuest()
	-- o jogo tem que ter marcado exatamente esta missão
	if Q.GetAbandonQuest and Q.GetAbandonQuest() ~= id then return false end
	Q.AbandonQuest()
	return true
end

local function Next(r)
	if running ~= r then return end
	r.i = r.i + 1
	local id = r.ids[r.i]
	if not id or not Mod.db.abandonar then Stop() return end
	local ok, done = pcall(DropOne, id)
	if ok and done then
		r.n = r.n + 1
		picked[id] = nil
		M.Print("abandonada: %s", r.names[id])
	else
		M.Print("não abandonei: %s", r.names[id])
	end
	Refresh()
	-- uma de cada vez: o servidor ignora quando vão todas juntas
	C_Timer.After(STEP, function() Next(r) end)
end

local function Selected()
	local ids, names = {}, {}
	for _, q in ipairs(list) do
		if picked[q.id] then ids[#ids + 1] = q.id; names[q.id] = q.title end
	end
	return ids, names
end

local function Start(ids, names)
	if running or not Mod.db.abandonar or #ids == 0 then return end
	running = { ids = ids, names = names, i = 0, n = 0, prev = C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest() }
	Next(running)
end

StaticPopupDialogs["MAGRAO_ABANDONAR"] = {
	text = "%s",
	button1 = YES, button2 = NO,
	OnAccept = function(self, data)
		data = data or self.data
		if data then Start(data.ids, data.names) end
	end,
	timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3, showAlert = true,
}

local function Ask()
	if running then Stop() return end
	list = (Entries())
	local ids, names = Selected()
	if #ids == 0 then return end
	local show = {}
	for i = 1, math.min(8, #ids) do show[#show + 1] = names[ids[i]] end
	if #ids > 8 then show[#show + 1] = (T("e mais %d...")):format(#ids - 8) end
	local text = (T("Abandonar %d missões? O progresso delas se perde.")):format(#ids) .. "\n\n" .. table.concat(show, "\n")
	local data = { ids = ids, names = names }
	local d = StaticPopup_Show("MAGRAO_ABANDONAR", text, nil, data)
	if d and not d.data then d.data = data end
end

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local ROW = 22
-- marca todas do grupo; se já estavam todas, desmarca
local function Toggle(color)
	local all, any = true, false
	for _, q in ipairs(list) do
		if not color or q.color == color then any = true; if not picked[q.id] then all = false end end
	end
	if not any then return end
	for _, q in ipairs(list) do
		if not color or q.color == color then picked[q.id] = not all or nil end
	end
	Refresh()
end

local function Row(i)
	local r = win.rows[i]
	if r then return r end
	r = CreateFrame("Button", nil, win.content)
	r:SetSize(384, ROW)
	r:SetPoint("TOPLEFT", 0, -(i - 1) * ROW)
	r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	r.check = CreateFrame("CheckButton", nil, r, "UICheckButtonTemplate")
	r.check:SetSize(20, 20)
	r.check:SetPoint("LEFT", 2, 0)
	r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	r.text:SetPoint("LEFT", 26, 0)
	r.text:SetWidth(230)
	r.text:SetJustifyH("LEFT")
	M.OneLine(r.text)
	r.region = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	r.region:SetPoint("RIGHT", -4, 0)
	r.region:SetWidth(120)
	r.region:SetJustifyH("RIGHT")
	M.OneLine(r.region)
	local function Click()
		picked[r.id] = not picked[r.id] or nil
		Refresh()
	end
	r:SetScript("OnClick", Click)
	r.check:SetScript("OnClick", Click)
	win.rows[i] = r
	return r
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoAbandonar", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(440, 460)
	win:SetPoint("CENTER", 0, 20)
	win:SetFrameStrata("DIALOG")
	win:SetToplevel(true)
	win:SetClampedToScreen(true)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	M.Solid(win)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(M.COLOR .. "Magrão|r  ·  " .. T("Abandonar missões"))
	local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	hint:SetPoint("TOPLEFT", 14, -32)
	hint:SetText(T("Clique numa cor para marcar as missões dela. Nada é abandonado sem confirmar."))
	win.buttons = {}
	for i = 1, #COLORS + 1 do
		local c = COLORS[i]
		local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		b:SetSize(134, 22)
		b:SetPoint("TOPLEFT", 14 + ((i - 1) % 3) * 138, -50 - math.floor((i - 1) / 3) * 25)
		b:SetScript("OnClick", function() if not running then PlaySound(856); Toggle(c and c.key) end end)
		win.buttons[i] = b
	end
	win.scroll = CreateFrame("ScrollFrame", "MagraoAbandonarScroll", win, "UIPanelScrollFrameTemplate")
	win.scroll:SetPoint("TOPLEFT", 14, -106)
	win.scroll:SetPoint("BOTTOMRIGHT", -34, 66)
	win.content = CreateFrame("Frame", nil, win.scroll)
	win.content:SetSize(384, 10)
	win.scroll:SetScrollChild(win.content)
	win.rows = {}
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	win.empty:SetPoint("CENTER", win.scroll)
	win.empty:SetText(T("Nenhuma missão para abandonar."))
	win.safe = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	win.safe:SetPoint("BOTTOMLEFT", 14, 46)
	win.safe:SetTextColor(0.4, 1, 0.4)
	win.go = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.go:SetSize(220, 26)
	win.go:SetPoint("BOTTOMRIGHT", -12, 12)
	win.go:SetScript("OnClick", Ask)
	local close = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	close:SetSize(90, 22)
	close:SetPoint("BOTTOMLEFT", 12, 14)
	close:SetText(T("Fechar"))
	close:SetScript("OnClick", function() win:Hide() end)
	-- fechar a janela para no meio e cancela a confirmação aberta
	win:SetScript("OnHide", function()
		if StaticPopup_Hide then StaticPopup_Hide("MAGRAO_ABANDONAR") end
		Stop()
	end)
	tinsert(UISpecialFrames, "MagraoAbandonar")
	win:Hide()
end

function Refresh()
	if not win or not win:IsShown() then return end
	local safe
	list, safe = Entries()
	local count, exists = {}, {}
	for i, q in ipairs(list) do
		count[q.color] = (count[q.color] or 0) + 1
		exists[q.id] = true
		local r = Row(i)
		r.id = q.id
		r.check:SetChecked(picked[q.id] and true or false)
		r.text:SetText(HEX[q.color] .. "[" .. q.level .. "] " .. q.title .. "|r")
		r.region:SetText(q.region)
		r:Show()
	end
	for id in pairs(picked) do if not exists[id] then picked[id] = nil end end
	for i = #list + 1, #win.rows do win.rows[i]:Hide() end
	win.content:SetHeight(math.max(10, #list * ROW))
	win.empty:SetShown(#list == 0)
	for i, b in ipairs(win.buttons) do
		local c = COLORS[i]
		local n = c and (count[c.key] or 0) or #list
		b:SetText((c and (c.hex .. T(c.label) .. "|r") or T("Todas")) .. " (" .. n .. ")")
		b:SetEnabled(n > 0 and not running)
	end
	win.safe:SetText((T("Protegidas (prontas ou só de entregar): %d")):format(safe))
	local n = #(Selected())
	win.go:SetText(running and T("Parar") or (T("Abandonar marcadas (%d)")):format(n))
	win.go:SetEnabled(running ~= nil or n > 0)
end

function M.ShowAbandon()
	if not Mod.active or not Mod.db.abandonar then
		M.Print("para abandonar várias missões, ligue a opção em |cffffd100/magrao|r, aba Missões.")
		return
	end
	if not win then CreateWindow() end
	if win:IsShown() then win:Hide() return end
	wipe(picked) -- sempre começa sem nada marcado
	win:Show()
	Refresh()
end

function Mod:OnOptionChanged()
	if win and not Mod.db.abandonar then win:Hide() end
	if M.UpdateAbandonButton then M.UpdateAbandonButton() end
end

M:On("QUEST_LOG_UPDATE", function()
	if win and win:IsShown() and not running then Refresh() end
end)

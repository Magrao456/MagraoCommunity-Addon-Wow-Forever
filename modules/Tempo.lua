-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Tempo
-- Cronômetro manual, tempo de up (tempo no nível, XP por hora, quanto falta) e,
-- ao passar de nível, o tempo entre um nível e outro e o total de horas jogadas.
local _, M = ...
local T = M.T

local Mod = M:NewModule("tempo", T("Tempo"), {
	enabled = true,
	aberta = false, travar = false, escala = 1,
	verUp = true,
	relogio = true, -- ícone do relógio ao lado do minimapa (anguloRelogio = onde)
	nivelChat = true, nivelTela = true, nivelGrupo = false,
}, {
	crono = { acc = 0 }, -- acc = segundos somados; ini = hora em que foi iniciado (nil = pausado)
	sessao = {},         -- ini = hora em que a conta de XP começou; xp = XP ganho desde então
	niveis = {},         -- [nível] = segundos para chegar nele vindo do anterior
})
Mod.description = T("Cronômetro manual, tempo de up e quanto tempo você levou em cada nível. Digite /tempo para abrir a janelinha.")

Mod.options = {
	{ type = "button", label = "Abrir ou fechar a janelinha (/tempo)", func = function() Mod.Toggle() end },
	{ type = "check", key = "relogio", label = "Ícone do relógio ao lado do minimapa", tip = "Clique abre as opções de tempo, botão direito inicia ou pausa o cronômetro. Arraste para mover." },
	{ type = "button", label = "Voltar o relógio para o lugar padrão", func = function() Mod.db.anguloRelogio = nil; Mod.UpdateClockButton() end },
	{ type = "header", text = "Janelinha" },
	{ type = "check", key = "verUp", label = "Mostrar também o tempo de up", tip = "Tempo no nível, XP por hora, quanto falta para o próximo nível e total jogado." },
	{ type = "check", key = "travar", label = "Travar posição da janela" },
	{ type = "slider", key = "escala", label = "Escala da janela", min = 0.6, max = 1.5, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "button", label = "Resetar posição da janelinha", func = function() Mod.db.pos = nil; Mod.ApplyPos() end },
	{ type = "header", text = "Ao passar de nível" },
	{ type = "text", text = "Diz quanto tempo você levou entre um nível e outro e o total de horas jogadas." },
	{ type = "check", key = "nivelChat", label = "Mostrar no meu chat" },
	{ type = "check", key = "nivelTela", label = "Mensagem grande no meio da tela" },
	{ type = "check", key = "nivelGrupo", label = "Contar também para o grupo", tip = "Em combate o jogo bloqueia o chat dos addons: a mensagem sai quando o combate acabar." },
	{ type = "header", text = "Tempo de up" },
	{ type = "button", label = "Recomeçar a conta de XP por hora", func = function() Mod.ResetXP() end },
	{ type = "button", label = "Ver no chat o tempo de cada nível", func = function() Mod.PrintLevels() end },
}

---------------------------------------------------------------------------
-- Textos de tempo
---------------------------------------------------------------------------
-- 01:05:09
local function Clock(s)
	s = math.max(0, math.floor(s or 0))
	return ("%02d:%02d:%02d"):format(math.floor(s / 3600), math.floor(s / 60) % 60, s % 60)
end
-- 2h 05min / 12min 30s / 45s (as horas não viram dias: "total de horas")
local function Long(s)
	s = math.max(0, math.floor(s or 0))
	local h, m = math.floor(s / 3600), math.floor(s / 60) % 60
	if h > 0 then return ("%dh %02dmin"):format(h, m) end
	if m > 0 then return ("%dmin %02ds"):format(m, s % 60) end
	return ("%ds"):format(s)
end
Mod.Clock, Mod.Long = Clock, Long

---------------------------------------------------------------------------
-- Cronômetro manual
---------------------------------------------------------------------------
local function Elapsed()
	local c = Mod.cdb.crono
	return c.acc + (c.ini and math.max(0, time() - c.ini) or 0)
end
Mod.Elapsed = Elapsed

function Mod.Start()
	if not Mod.cdb.crono.ini then Mod.cdb.crono.ini = time() end
	Mod.Update()
end

function Mod.Pause()
	local c = Mod.cdb.crono
	c.acc, c.ini = Elapsed(), nil
	Mod.Update()
end

function Mod.Reset()
	Mod.cdb.crono.acc, Mod.cdb.crono.ini = 0, nil
	Mod.Update()
end

---------------------------------------------------------------------------
-- Tempo jogado (o mesmo do /played), sem encher o chat
---------------------------------------------------------------------------
local played -- { total, nível, at = hora da resposta }
local muted

local function Unmute()
	for _, f in ipairs(muted or {}) do pcall(f.RegisterEvent, f, "TIME_PLAYED_MSG") end
	muted = nil
end

local function AskPlayed()
	if not RequestTimePlayed or muted then return end
	muted = {}
	for i = 1, NUM_CHAT_WINDOWS or 10 do
		local f = _G["ChatFrame" .. i]
		local ok, on = pcall(function() return f and f:IsEventRegistered("TIME_PLAYED_MSG") end)
		if ok and on then
			f:UnregisterEvent("TIME_PLAYED_MSG")
			muted[#muted + 1] = f
		end
	end
	RequestTimePlayed()
	C_Timer.After(10, Unmute) -- sem resposta: devolve o /played normal
end

local function Total() return played and (played.total + time() - played.at) end
local function InLevel() return played and (played.nivel + time() - played.at) end
Mod.Total, Mod.InLevel = Total, InLevel

---------------------------------------------------------------------------
-- XP por hora
---------------------------------------------------------------------------
local lastXP, lastMax

function Mod.ResetXP()
	Mod.cdb.sessao = { ini = time(), xp = 0 }
	lastXP, lastMax = UnitXP("player"), UnitXPMax("player")
	Mod.Update()
end

local function OnXP()
	local cur, max = UnitXP("player"), UnitXPMax("player")
	if lastXP and Mod.cdb.sessao.ini then
		local gain
		-- passou de nível: o resto do nível anterior + o que já tem no novo
		if cur < lastXP or max ~= lastMax then gain = (lastMax - lastXP) + cur else gain = cur - lastXP end
		Mod.cdb.sessao.xp = (Mod.cdb.sessao.xp or 0) + math.max(0, gain)
	end
	lastXP, lastMax = cur, max
	Mod.Update()
end
Mod.OnXP = OnXP

-- XP por hora e segundos até o próximo nível (nil = ainda não dá para saber)
function Mod.Rate()
	local s = Mod.cdb.sessao
	local dt = s.ini and time() - s.ini or 0
	if dt < 30 or (s.xp or 0) <= 0 then return nil end
	local perHour = s.xp / dt * 3600
	local left = (UnitXPMax("player") or 0) - (UnitXP("player") or 0)
	return perHour, left > 0 and left / perHour * 3600 or nil
end

---------------------------------------------------------------------------
-- Passou de nível
---------------------------------------------------------------------------
local queue
local function SendGroup(text)
	if not (IsInGroup and IsInGroup()) then return end
	if InCombatLockdown() then queue = text; return end
	local kind = "PARTY"
	if IsInRaid and IsInRaid() then kind = "RAID"
	elseif LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then kind = "INSTANCE_CHAT" end
	local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
	if send then pcall(send, text, kind) end
end

local function OnLevelUp(level)
	level = tonumber(level) or UnitLevel("player") or 1
	local spent, total = InLevel(), Total()
	if not spent then AskPlayed(); return end -- o jogo ainda não disse o tempo
	Mod.cdb.niveis[level] = spent
	played = { total = total, nivel = 0, at = time() }
	local a, b = Long(spent), Long(total)
	if Mod.db.nivelChat then
		M.Print("nível |cff40ff40%d|r! Do %d ao %d: |cffffd100%s|r. Total jogado: |cffffd100%s|r.", level, level - 1, level, a, b)
	end
	local plain = (T("Nível %d! Do %d ao %d: %s. Total jogado: %s.")):format(level, level - 1, level, a, b)
	if Mod.db.nivelTela and RaidNotice_AddMessage and RaidWarningFrame then
		pcall(RaidNotice_AddMessage, RaidWarningFrame, plain, { r = 1, g = 0.82, b = 0.1 })
	end
	if Mod.db.nivelGrupo then SendGroup(plain) end
	Mod.Update()
end
Mod.OnLevelUp = OnLevelUp

function Mod.PrintLevels()
	local list = {}
	for l in pairs(Mod.cdb.niveis) do list[#list + 1] = l end
	table.sort(list)
	if #list == 0 then M.Print("nenhum nível marcado ainda: a conta começa no próximo que você passar.") end
	for _, l in ipairs(list) do M.Print("do nível %d ao %d: %s", l - 1, l, Long(Mod.cdb.niveis[l])) end
	if Total() then M.Print("total jogado: %s", Long(Total())) end
end

---------------------------------------------------------------------------
-- Janelinha
---------------------------------------------------------------------------
local win
local ROWS = { "Neste nível", "XP por hora", "Próximo nível em", "Total jogado" }

function Mod.ApplyPos()
	if not win then return end
	win:SetScale(Mod.db.escala or 1)
	win:ClearAllPoints()
	local p = Mod.db.pos
	if p then win:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else win:SetPoint("TOPLEFT", UIParent, "TOPLEFT", 20, -230) end
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoTempo", UIParent, "BackdropTemplate")
	win:SetSize(230, 88)
	win:SetFrameStrata("MEDIUM")
	win:SetClampedToScreen(true)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", function(self) if not Mod.db.travar then self:StartMoving() end end)
	win:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		Mod.db.pos = { p, rp, x, y }
	end)
	if win.SetBackdrop then
		win:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		win:SetBackdropColor(0, 0, 0, 0.8)
	end
	win.title = win:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	win.title:SetPoint("TOPLEFT", 10, -9)
	win.title:SetText(T("Cronômetro"))
	win.time = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	win.time:SetPoint("TOP", 0, -24)
	local close = CreateFrame("Button", nil, win, "UIPanelCloseButton")
	close:SetSize(22, 22)
	close:SetPoint("TOPRIGHT", 0, 0)
	close:SetScript("OnClick", function() Mod.Toggle(false) end)
	win.go = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.go:SetSize(102, 22)
	win.go:SetPoint("TOPLEFT", 10, -54)
	win.go:SetScript("OnClick", function()
		PlaySound(856)
		if Mod.cdb.crono.ini then Mod.Pause() else Mod.Start() end
	end)
	win.zero = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.zero:SetSize(102, 22)
	win.zero:SetPoint("TOPRIGHT", -10, -54)
	win.zero:SetText(T("Zerar"))
	win.zero:SetScript("OnClick", function() PlaySound(856); Mod.Reset() end)
	win.rows = {}
	for i, text in ipairs(ROWS) do
		local r = {}
		r.name = win:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		r.name:SetPoint("TOPLEFT", 12, -86 - (i - 1) * 16)
		r.name:SetText(T(text))
		r.value = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.value:SetPoint("TOPRIGHT", -12, -86 - (i - 1) * 16)
		win.rows[i] = r
	end
	local acc = 0
	win:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.25 then return end
		acc = 0
		Mod.Update()
	end)
	Mod.win = win
	Mod.ApplyPos()
	win:Hide()
end

function Mod.Update()
	if Mod.UpdateMenu then Mod.UpdateMenu() end
	if not (win and win:IsShown()) then return end
	local c = Mod.cdb.crono
	win.time:SetText((c.ini and "|cff40ff40" or "|cffffffff") .. Clock(Elapsed()) .. "|r")
	win.go:SetText(c.ini and T("Pausar") or (c.acc > 0 and T("Continuar") or T("Iniciar")))
	local up = Mod.db.verUp
	for _, r in ipairs(win.rows) do r.name:SetShown(up); r.value:SetShown(up) end
	win:SetHeight(up and (86 + #win.rows * 16 + 8) or 86)
	if not up then return end
	local rate, left = Mod.Rate()
	local wait = "|cff999999...|r"
	win.rows[1].value:SetText(InLevel() and Long(InLevel()) or wait)
	win.rows[2].value:SetText(rate and tostring(math.floor(rate + 0.5)) or wait)
	win.rows[3].value:SetText(left and Long(left) or wait)
	win.rows[4].value:SetText(Total() and Long(Total()) or wait)
end

function Mod.Toggle(show)
	if not Mod.active then return end
	if not win then CreateWindow() end
	if show == nil then show = not win:IsShown() end
	Mod.db.aberta = show and true or false
	if show then win:Show(); Mod.Update() else win:Hide() end
end
M.ToggleTime = Mod.Toggle

---------------------------------------------------------------------------
-- Ícone do relógio ao lado do minimapa e o menu dele
---------------------------------------------------------------------------
local clock, menu
local GAP = 28 -- graus entre o relógio e o ícone do addon (não ficam um em cima do outro)

local function GoText()
	local c = Mod.cdb.crono
	return c.ini and T("Pausar") or (c.acc > 0 and T("Continuar") or T("Iniciar"))
end
local function StartStop()
	if Mod.cdb.crono.ini then Mod.Pause() else Mod.Start() end
end
local function TimeText()
	return (Mod.cdb.crono.ini and "|cff40ff40" or "|cffffffff") .. Clock(Elapsed()) .. "|r"
end

-- keep = o menu continua aberto depois do clique
local MENU = {
	{ text = GoText, func = StartStop, keep = true },
	{ text = function() return T("Zerar") end, func = function() Mod.Reset() end, keep = true },
	{ text = function() return win and win:IsShown() and T("Fechar a janelinha") or T("Abrir a janelinha") end, func = function() Mod.Toggle() end },
	{ text = function() return T("Recomeçar a conta de XP por hora") end, func = function() Mod.ResetXP() end, keep = true },
	{ text = function() return T("Ver no chat o tempo de cada nível") end, func = function() Mod.PrintLevels() end },
	{ text = function() return T("Opções de tempo") end, func = function() M:ToggleConfig("tempo") end },
}
Mod.MENU = MENU

local function CreateMenu()
	menu = CreateFrame("Frame", "MagraoTempoMenu", UIParent, "BackdropTemplate")
	menu:SetFrameStrata("DIALOG")
	menu:SetClampedToScreen(true)
	menu:EnableMouse(true)
	if menu.SetBackdrop then
		menu:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12 })
	end
	M.Solid(menu)
	local title = menu:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	title:SetPoint("TOPLEFT", 12, -10)
	title:SetText(T("Tempo"))
	menu.time = menu:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	menu.time:SetPoint("TOPRIGHT", -12, -10)
	menu.info, menu.items = {}, {}
	for i, text in ipairs(ROWS) do
		local name = menu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		name:SetPoint("TOPLEFT", 12, -32 - (i - 1) * 15)
		name:SetText(T(text))
		local value = menu:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		value:SetPoint("TOPRIGHT", -12, -32 - (i - 1) * 15)
		menu.info[i] = value
	end
	local top = 32 + #ROWS * 15 + 8
	local line = menu:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 1, 1, 0.15)
	line:SetPoint("TOPLEFT", 10, -top + 4)
	line:SetPoint("TOPRIGHT", -10, -top + 4)
	line:SetHeight(1)
	for i, item in ipairs(MENU) do
		local b = CreateFrame("Button", nil, menu)
		b:SetHeight(20)
		b:SetPoint("TOPLEFT", 6, -top - (i - 1) * 20)
		b:SetPoint("TOPRIGHT", -6, -top - (i - 1) * 20)
		b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
		b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		b.text:SetPoint("LEFT", 6, 0)
		b:SetScript("OnClick", function()
			PlaySound(856)
			item.func()
			if item.keep then Mod.UpdateMenu() else menu:Hide() end
		end)
		menu.items[i] = b
	end
	menu.height = top + #MENU * 20 + 8
	local acc = 0
	menu:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.25 then return end
		acc = 0
		Mod.UpdateMenu()
	end)
	-- clicar fora fecha (o clique no próprio relógio é dele: abre e fecha)
	pcall(menu.RegisterEvent, menu, "GLOBAL_MOUSE_DOWN")
	menu:SetScript("OnEvent", function(self)
		if self:IsShown() and not self:IsMouseOver() and not (clock and clock:IsMouseOver()) then self:Hide() end
	end)
	tinsert(UISpecialFrames, "MagraoTempoMenu") -- Esc fecha
	menu:Hide()
end

function Mod.UpdateMenu()
	if not (menu and menu:IsShown()) then return end
	menu.time:SetText(TimeText())
	local rate, left = Mod.Rate()
	local wait = "|cff999999...|r"
	menu.info[1]:SetText(InLevel() and Long(InLevel()) or wait)
	menu.info[2]:SetText(rate and tostring(math.floor(rate + 0.5)) or wait)
	menu.info[3]:SetText(left and Long(left) or wait)
	menu.info[4]:SetText(Total() and Long(Total()) or wait)
	local w = 210
	for i, item in ipairs(MENU) do
		local fs = menu.items[i].text
		fs:SetText(item.text())
		w = math.max(w, (tonumber(fs:GetStringWidth()) or 0) + 28)
	end
	menu:SetSize(w, menu.height)
end

function Mod.ToggleMenu()
	if not menu then CreateMenu() end
	if menu:IsShown() then menu:Hide(); return end
	-- abre para o lado de dentro da tela
	local x, y = clock:GetCenter()
	local right = (x or 0) * (clock:GetEffectiveScale() or 1) > (UIParent:GetWidth() or 0) * (UIParent:GetEffectiveScale() or 1) / 2
	local upper = (y or 0) * (clock:GetEffectiveScale() or 1) > (UIParent:GetHeight() or 0) * (UIParent:GetEffectiveScale() or 1) / 2
	menu:ClearAllPoints()
	menu:SetPoint((upper and "TOP" or "BOTTOM") .. (right and "RIGHT" or "LEFT"), clock, right and "LEFT" or "RIGHT", 0, upper and 10 or -10)
	menu:Show()
	Mod.UpdateMenu()
	GameTooltip:Hide()
end

local function Tooltip(self)
	if menu and menu:IsShown() then return end
	GameTooltip:SetOwner(self, "ANCHOR_LEFT")
	GameTooltip:AddDoubleLine(T("Cronômetro"), TimeText())
	local rate, left = Mod.Rate()
	local values = { InLevel() and Long(InLevel()) or false, rate and tostring(math.floor(rate + 0.5)) or false, left and Long(left) or false, Total() and Long(Total()) or false }
	for i, text in ipairs(ROWS) do
		if values[i] then GameTooltip:AddDoubleLine(T(text), values[i], 0.8, 0.8, 0.8, 1, 1, 1) end
	end
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine(T("Clique: opções de tempo"), 1, 1, 1)
	GameTooltip:AddLine(T("Botão direito: iniciar ou pausar"), 1, 1, 1)
	GameTooltip:AddLine(T("Arraste para mover"), 0.7, 0.7, 0.7)
	GameTooltip:Show()
end

function Mod.UpdateClockButton()
	if not clock then return end
	-- sem lugar escolhido: logo acima do ícone do addon, se ele estiver aparecendo
	local base = M.db.minimap.angle or 200
	local angle = math.rad(Mod.db.anguloRelogio or (M.db.minimap.hide and base or base - GAP))
	local r = (Minimap:GetWidth() or 140) / 2 + 5
	clock:ClearAllPoints()
	clock:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
	clock:SetShown(Mod.db.relogio)
	if not Mod.db.relogio and menu then menu:Hide() end
end

local function CreateClock()
	if clock or not Minimap then return end
	clock = CreateFrame("Button", "MagraoTempoRelogio", Minimap)
	clock:SetSize(31, 31)
	clock:SetFrameStrata("MEDIUM")
	clock:SetFrameLevel(8)
	clock:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	clock:RegisterForDrag("LeftButton")
	clock:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
	local icon = clock:CreateTexture(nil, "BACKGROUND")
	icon:SetTexture("Interface\\Icons\\INV_Misc_PocketWatch_01")
	icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	icon:SetSize(20, 20)
	icon:SetPoint("CENTER", 0, 1)
	local border = clock:CreateTexture(nil, "OVERLAY")
	border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	border:SetSize(53, 53)
	border:SetPoint("TOPLEFT")
	clock:SetScript("OnClick", function(self, button)
		if button == "RightButton" then
			PlaySound(856)
			StartStop()
			Tooltip(self)
		else
			Mod.ToggleMenu()
		end
	end)
	clock:SetScript("OnDragStart", function(self)
		if menu then menu:Hide() end
		GameTooltip:Hide()
		self:SetScript("OnUpdate", function()
			local mx, my = Minimap:GetCenter()
			local cx, cy = GetCursorPosition()
			local s = Minimap:GetEffectiveScale()
			Mod.db.anguloRelogio = math.deg(math.atan2(cy / s - my, cx / s - mx))
			Mod.UpdateClockButton()
		end)
	end)
	clock:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	clock:SetScript("OnEnter", Tooltip)
	clock:SetScript("OnLeave", function() GameTooltip:Hide() end)
	Mod.clock = clock
	Mod.UpdateClockButton()
end

---------------------------------------------------------------------------
-- Comando e eventos
---------------------------------------------------------------------------
function Mod.Slash(msg)
	local cmd = M.Norm(msg or "")
	if cmd == "iniciar" or cmd == "start" then Mod.Start(); Mod.Toggle(true)
	elseif cmd == "pausar" or cmd == "pause" or cmd == "stop" then Mod.Pause()
	elseif cmd == "zerar" or cmd == "reset" then Mod.Reset()
	elseif cmd == "niveis" or cmd == "levels" then Mod.PrintLevels()
	else Mod.Toggle() end
end

function Mod:OnOptionChanged()
	Mod.ApplyPos()
	Mod.UpdateClockButton()
	Mod.Update()
end

function Mod:OnLoad()
	SLASH_MAGRAOTEMPO1 = "/tempo"
	SlashCmdList.MAGRAOTEMPO = function(msg) Mod.Slash(msg) end
	M:On("TIME_PLAYED_MSG", function(_, total, level)
		total, level = tonumber(total), tonumber(level)
		if total and level then played = { total = total, nivel = level, at = time() } end
		C_Timer.After(0.1, Unmute)
		Mod.Update()
	end)
	M:On("PLAYER_LEVEL_UP", function(_, level) OnLevelUp(level) end)
	M:On("PLAYER_XP_UPDATE", function(_, unit) if unit == nil or unit == "player" then OnXP() end end)
	M:On("PLAYER_REGEN_ENABLED", function()
		local text = queue
		queue = nil
		if text then SendGroup(text) end
	end)
	M:On("PLAYER_LOGOUT", function() Mod.cdb.saida = time() end)
	M:On("PLAYER_ENTERING_WORLD", function(_, isLogin)
		local c = Mod.cdb.crono
		if isLogin then
			-- fora do jogo o tempo não conta: o cronômetro fica pausado onde parou
			if c.ini then
				c.acc = c.acc + math.max(0, (Mod.cdb.saida or c.ini) - c.ini)
				c.ini = nil
			end
			Mod.ResetXP()
		elseif not Mod.cdb.sessao.ini then
			Mod.ResetXP()
		end
		if not lastXP then lastXP, lastMax = UnitXP("player"), UnitXPMax("player") end
	end)
end

function Mod:OnLogin()
	C_Timer.After(3, AskPlayed)
	CreateClock()
	if Mod.db.aberta then Mod.Toggle(true) end
end

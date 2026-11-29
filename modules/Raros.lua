-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Raros
-- Avisa (som, mensagem no meio da tela e um botão) quando aparece um monstro
-- raro ou um tesouro perto de você. O botão mira o raro e põe a seta amarela
-- até ele. Os raros vistos ficam marcados no mapa.
-- Fontes: a classificação do monstro (placas de nome, alvo, mouse) e os ícones
-- de raro/tesouro do minimapa (vinhetas do próprio jogo).
local _, M = ...
local T = M.T

local Mod = M:NewModule("raros", T("Raros"), {
	enabled = true,
	raros = true, tesouros = true, som = true, telaAviso = true, botao = true, chat = true,
	setaSozinha = false, noMapa = true, emMasmorra = false,
	vistos = {}, ignorados = {},
})
Mod.description = T("Avisa com som, mensagem e um botão quando aparece um monstro raro ou um tesouro perto de você. O botão mira o raro e põe a seta até ele.")

Mod.options = {
	{ type = "header", text = "O que avisar" },
	{ type = "check", key = "raros", label = "Monstros raros (e raros de elite)" },
	{ type = "check", key = "tesouros", label = "Tesouros e baús do minimapa" },
	{ type = "check", key = "emMasmorra", label = "Avisar também dentro de masmorras" },
	{ type = "header", text = "Como avisar" },
	{ type = "check", key = "som", label = "Tocar um som" },
	{ type = "check", key = "telaAviso", label = "Mensagem grande no meio da tela" },
	{ type = "check", key = "chat", label = "Mensagem no chat (com o lugar)" },
	{ type = "check", key = "botao", label = "Botão na tela para mirar o raro", tip = "Clique: mira o raro e põe a seta amarela até ele. Botão direito: fecha. Shift + botão direito: nunca mais avisar deste raro." },
	{ type = "check", key = "setaSozinha", label = "Pôr a seta amarela sozinha ao achar um raro" },
	{ type = "header", text = "Mapa" },
	{ type = "check", key = "noMapa", label = "Mostrar no mapa os raros que você já viu" },
	{ type = "button", label = "Esquecer os raros vistos", func = function() wipe(Mod.db.vistos); M.Print("lista de raros vistos apagada.") end },
	{ type = "button", label = "Voltar a avisar dos raros ignorados", func = function() wipe(Mod.db.ignorados); M.Print("raros ignorados liberados.") end },
}

local COOLDOWN = 300 -- o mesmo raro só avisa de novo depois de 5 minutos
local lastAlert = {}

local function Secret(v) return M.IsSecret and M.IsSecret(v) end

local function NpcID(unit)
	local ok, guid = pcall(UnitGUID, unit)
	if not ok or type(guid) ~= "string" or Secret(guid) then return nil end
	local kind, id = guid:match("^(%a+)%-[^%-]*%-[^%-]*%-[^%-]*%-[^%-]*%-(%d+)")
	if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
end
Mod.NpcID = NpcID

local function InDungeon()
	local ok, inside, kind = pcall(IsInInstance)
	return ok and inside and (kind == "party" or kind == "raid")
end

local function PlayerSpot()
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if not mapID then return nil end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
	if not (ok and pos) then return nil end
	local x, y = pos:GetXY()
	if not x or Secret(x) or x == 0 then return nil end
	return mapID, x, y
end

---------------------------------------------------------------------------
-- Botão na tela
---------------------------------------------------------------------------
local btn, pendingHide, current

local function MarkArrow(r)
	if not (r and M.NavSet) then return end
	local mapID, x, y = r.mapID, r.x, r.y
	if not mapID then mapID, x, y = PlayerSpot() end
	if mapID and x then M.NavSet("manual", { mapID = mapID, x = x, y = y, label = r.name }) end
end
Mod.MarkArrow = MarkArrow

local function HideButton()
	if not btn then return end
	if InCombatLockdown() then pendingHide = true; btn:SetAlpha(0); return end
	pendingHide = false
	btn:Hide()
end

local function CreateButton()
	-- botão seguro: o clique roda "/target nome" (mirar só funciona assim)
	btn = CreateFrame("Button", "MagraoRaroBotao", UIParent, "SecureActionButtonTemplate,BackdropTemplate")
	btn:SetSize(230, 52)
	btn:SetPoint("TOP", UIParent, "TOP", -250, -120) -- ao lado das setas, não em cima
	btn:SetFrameStrata("HIGH")
	btn:SetClampedToScreen(true)
	btn:SetMovable(true)
	btn:RegisterForClicks("AnyUp", "AnyDown")
	btn:RegisterForDrag("LeftButton")
	btn:SetScript("OnDragStart", function(self) if IsAltKeyDown() and not InCombatLockdown() then self:StartMoving() end end)
	btn:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
	if btn.SetBackdrop then
		btn:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		btn:SetBackdropColor(0.1, 0.05, 0, 0.9)
		btn:SetBackdropBorderColor(1, 0.6, 0.1, 1)
	end
	btn.icon = btn:CreateTexture(nil, "ARTWORK")
	btn.icon:SetSize(36, 36)
	btn.icon:SetPoint("LEFT", 8, 0)
	btn.title = btn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	btn.title:SetPoint("TOPLEFT", btn.icon, "TOPRIGHT", 8, -2)
	btn.title:SetPoint("RIGHT", -8, 0)
	btn.title:SetJustifyH("LEFT")
	M.OneLine(btn.title)
	btn.sub = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	btn.sub:SetPoint("BOTTOMLEFT", btn.icon, "BOTTOMRIGHT", 8, 2)
	btn.sub:SetPoint("RIGHT", -8, 0)
	btn.sub:SetJustifyH("LEFT")
	M.OneLine(btn.sub)
	btn:SetAttribute("type1", "macro")
	btn:SetScript("PostClick", function(_, button, down)
		if down then return end
		if button == "RightButton" then
			if IsShiftKeyDown() and current and current.key then
				Mod.db.ignorados[current.key] = current.name or true
				M.Print("não vou mais avisar de %s.", current.name or "?")
			end
			HideButton()
		elseif current then
			MarkArrow(current)
		end
	end)
	btn:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:AddLine(current and current.name or "")
		GameTooltip:AddLine(T("Clique: mirar e pôr a seta até ele"), 1, 1, 1)
		GameTooltip:AddLine(T("Botão direito: fechar · Shift + botão direito: ignorar"), 0.8, 0.8, 0.8)
		GameTooltip:AddLine(T("Alt + arrastar: mover"), 0.6, 0.6, 0.6)
		GameTooltip:Show()
	end)
	btn:SetScript("OnLeave", function() GameTooltip:Hide() end)
	btn:Hide()
end

local function ShowButton(r)
	if not (Mod.db.botao and btn) then return end
	-- fora de combate dá para trocar o alvo do botão; em combate fica só o aviso
	if InCombatLockdown() then return end
	current = r
	btn:SetAttribute("macrotext1", r.unitName and ("/cleartarget\n/targetexact " .. r.unitName) or "")
	btn.icon:SetTexture(r.treasure and "Interface\\Icons\\INV_Box_02" or "Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
	btn.title:SetText((r.treasure and "|cffffd100" or "|cffff8000") .. (r.name or "?") .. "|r")
	btn.sub:SetText(r.treasure and T("Tesouro perto de você") or (r.elite and T("Raro de elite perto de você") or T("Raro perto de você")))
	btn:SetAlpha(1)
	btn:Show()
end

---------------------------------------------------------------------------
-- Aviso
---------------------------------------------------------------------------
local function Alert(r)
	if not r or not r.key then return end
	if Mod.db.ignorados[r.key] then return end
	if InDungeon() and not Mod.db.emMasmorra then return end
	if r.treasure and not Mod.db.tesouros then return end
	if not r.treasure and not Mod.db.raros then return end
	local now = GetTime()
	if lastAlert[r.key] and now - lastAlert[r.key] < COOLDOWN then return end
	lastAlert[r.key] = now
	-- o mesmo raro chega pela placa de nome e pelo minimapa, com números diferentes:
	-- avisa uma vez e marca um ponto só no mapa
	if r.name and not r.treasure then
		local nk = "nome:" .. r.name
		for k, v in pairs(Mod.db.ignorados) do
			if v == r.name then return end
		end
		if lastAlert[nk] and now - lastAlert[nk] < COOLDOWN then return end
		lastAlert[nk] = now
		for k, v in pairs(Mod.db.vistos) do
			if k ~= r.key and v.name == r.name then Mod.db.vistos[k] = nil end
		end
	end
	-- lugar: o do ícone do minimapa, senão onde você está (o raro está perto)
	if not r.mapID then r.mapID, r.x, r.y = PlayerSpot() end
	if r.mapID and r.x and not r.treasure then
		Mod.db.vistos[r.key] = { name = r.name, mapID = r.mapID, x = r.x, y = r.y, t = time(), elite = r.elite }
	end
	if Mod.db.som then
		local kit = SOUNDKIT and (SOUNDKIT.RAID_WARNING or SOUNDKIT.READY_CHECK)
		pcall(PlaySound, kit or 8959, "Master")
	end
	local what = r.treasure and T("Tesouro") or (r.elite and T("Raro de elite") or T("Raro"))
	if Mod.db.telaAviso and RaidNotice_AddMessage and RaidWarningFrame then
		pcall(RaidNotice_AddMessage, RaidWarningFrame, ("%s: %s"):format(what, r.name or "?"), { r = 1, g = 0.55, b = 0.1 })
	end
	if Mod.db.chat then
		local where = ""
		if r.mapID and r.x then
			local info = C_Map.GetMapInfo(r.mapID)
			where = (" (%s %.1f, %.1f)"):format(info and info.name or "", r.x * 100, r.y * 100)
		end
		M.Print("|cffff8000%s|r: |cffffd100%s|r%s", what, r.name or "?", where)
	end
	if Mod.db.setaSozinha then MarkArrow(r) end
	ShowButton(r)
	if Mod.RefreshMap then Mod.RefreshMap() end
end
Mod.Alert = Alert

-- monstro (placa de nome, alvo, mouse)
local RARE = { rare = true, rareelite = true }
local function CheckUnit(unit)
	if not unit then return end
	local okc, class = pcall(UnitClassification, unit)
	if not okc or Secret(class) or not RARE[class] then return end
	local okd, dead = pcall(UnitIsDead, unit)
	if okd and dead == true then return end
	local okf, friend = pcall(UnitIsFriend, "player", unit)
	if okf and friend == true then return end
	local okn, name = pcall(UnitName, unit)
	if not okn or type(name) ~= "string" or Secret(name) then return end
	local npc = NpcID(unit)
	Alert({ key = npc and ("n" .. npc) or ("u" .. name), name = name, unitName = name, elite = class == "rareelite" })
end
Mod.CheckUnit = CheckUnit

-- ícones de raro/tesouro do minimapa (vinhetas)
local function CheckVignettes()
	if not (C_VignetteInfo and C_VignetteInfo.GetVignettes and C_VignetteInfo.GetVignetteInfo) then return end
	local ok, list = pcall(C_VignetteInfo.GetVignettes)
	if not ok or type(list) ~= "table" then return end
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	for _, guid in ipairs(list) do
		local okI, info = pcall(C_VignetteInfo.GetVignetteInfo, guid)
		if okI and type(info) == "table" and info.name and not Secret(info.name) and info.onMinimap ~= false then
			local atlas = tostring(info.atlasName or ""):lower()
			local treasure = atlas:find("treasure") or atlas:find("chest") or atlas:find("loot")
			local rare = atlas:find("rare") or atlas:find("vignettekill") or atlas:find("skull")
			if treasure or rare then
				local x, y
				if mapID and C_VignetteInfo.GetVignettePosition then
					local okP, pos = pcall(C_VignetteInfo.GetVignettePosition, guid, mapID)
					if okP and pos then x, y = pos:GetXY() end
				end
				Alert({ key = "v" .. tostring(info.vignetteID or info.name), name = info.name, unitName = (not treasure) and info.name or nil,
					treasure = treasure and true or false, elite = atlas:find("elite") and true or false,
					mapID = x and mapID or nil, x = x, y = y })
			end
		end
	end
end
Mod.CheckVignettes = CheckVignettes

---------------------------------------------------------------------------
-- Raros vistos no mapa
---------------------------------------------------------------------------
local mapPins = {}
function Mod.RefreshMap()
	local Map = WorldMapFrame
	for _, p in ipairs(mapPins) do p:Hide() end
	if not (Mod.db.noMapa and Map and Map:IsShown() and Map.ScrollContainer and Map.ScrollContainer.Child) then return end
	local c = Map.ScrollContainer.Child
	local shown = Map:GetMapID()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	local n = 0
	for key, v in pairs(Mod.db.vistos) do
		local x, y = v.x, v.y
		if v.mapID ~= shown then
			local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, v.mapID, shown)
			if ok and l and r > l and b > t then x, y = l + (r - l) * v.x, t + (b - t) * v.y else x = nil end
		end
		if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 and not Mod.db.ignorados[key] then
			n = n + 1
			local p = mapPins[n]
			if not p then
				p = CreateFrame("Frame", nil, c)
				p:SetSize(18, 18)
				p:EnableMouse(true)
				if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
				p.icon = p:CreateTexture(nil, "OVERLAY")
				p.icon:SetAllPoints()
				p.icon:SetTexture("Interface\\TargetingFrame\\UI-TargetingFrame-Skull")
				p.icon:SetVertexColor(1, 0.6, 0.2)
				p:SetScript("OnEnter", function(self)
					GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
					GameTooltip:AddLine(self.v.name or "", 1, 0.55, 0.1)
					GameTooltip:AddLine(self.v.elite and T("Raro de elite") or T("Raro"), 0.9, 0.9, 0.9)
					if self.v.t then GameTooltip:AddLine((T("Visto há %s")):format(SecondsToTime and SecondsToTime(math.max(60, time() - self.v.t)) or ""), 0.7, 0.7, 0.7) end
					GameTooltip:Show()
				end)
				p:SetScript("OnLeave", function() GameTooltip:Hide() end)
				mapPins[n] = p
			end
			p.v = v
			p:SetParent(c)
			p:SetFrameLevel(c:GetFrameLevel() + 740)
			p:SetScale(1 / s)
			p:ClearAllPoints()
			p:SetPoint("CENTER", c, "TOPLEFT", x * w * s, -y * h * s)
			p:Show()
		end
	end
end

function Mod:OnLoad()
	CreateButton()
	M:On("NAME_PLATE_UNIT_ADDED", function(_, unit) CheckUnit(unit) end)
	M:On("PLAYER_TARGET_CHANGED", function() CheckUnit("target") end)
	M:On("UPDATE_MOUSEOVER_UNIT", function() CheckUnit("mouseover") end)
	M:On("VIGNETTE_MINIMAP_UPDATED", CheckVignettes)
	M:On("VIGNETTES_UPDATED", CheckVignettes)
	M:On("PLAYER_REGEN_ENABLED", function() if pendingHide then HideButton() end end)
	-- o botão some sozinho depois de 2 minutos
	-- e os raros vistos acompanham o zoom do mapa
	local acc = 0
	local f = CreateFrame("Frame")
	f:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.15 then return end
		acc = 0
		if btn and btn:IsShown() and current and lastAlert[current.key] and GetTime() - lastAlert[current.key] > 120 then HideButton() end
		if WorldMapFrame and WorldMapFrame:IsShown() then Mod.RefreshMap() end
	end)
end

-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Nome pequeno no ícone de cada um do grupo, no mapa
-- Só textos nossos por cima do mapa: os ícones do jogo não são tocados.
local _, M = ...
local Mod = M.byKey.navegacao

local holder, Map
local labels, used = {}, 0
local STEP = 0.1 -- segundos entre duas leituras de posição

local function Read(fn, ...)
	if not fn then return nil end
	local ok, v = pcall(fn, ...)
	if not ok or M.IsSecret(v) then return nil end
	return v
end

local function Label(i)
	local l = labels[i]
	if l then return l end
	l = holder:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	local file = l:GetFont()
	if file then l:SetFont(file, 9, "OUTLINE") end
	l:SetShadowColor(0, 0, 0, 1)
	l:SetShadowOffset(1, -1)
	labels[i] = l
	return l
end

-- unidades do grupo ou da raide, menos você
local function Units()
	local out = {}
	local raid = IsInRaid and IsInRaid()
	local prefix, n = raid and "raid" or "party", raid and 40 or 4
	for i = 1, n do
		local u = prefix .. i
		if Read(UnitExists, u) and not Read(UnitIsUnit, u, "player") and Read(UnitIsConnected or function() return true end, u) ~= false then out[#out + 1] = u end
	end
	return out
end

local function Collect()
	used = 0
	local shown = Map:GetMapID()
	if not shown then return end
	for _, u in ipairs(Units()) do
		local name = Read(UnitName, u)
		local ok, x, y = pcall(Mod.TargetOnShown, { unit = u }, shown)
		if ok and type(name) == "string" and not M.IsSecret(x) and not M.IsSecret(y) and type(x) == "number" and type(y) == "number" and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
			used = used + 1
			local l = Label(used)
			l.x, l.y = x, y
			l:SetText(name:match("^([^%-]+)") or name)
			local okC, _, class = pcall(UnitClass, u)
			local c = okC and not M.IsSecret(class) and class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
			if c then l:SetTextColor(c.r, c.g, c.b) else l:SetTextColor(1, 1, 1) end
			l:Show()
		end
	end
	for i = used + 1, #labels do labels[i]:Hide() end
end

-- embaixo do ícone; quem está junto fica um nome embaixo do outro
local function Place()
	local c = Map.ScrollContainer.Child
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	holder:SetScale(1 / s)
	local spots = {}
	for i = 1, used do
		local l = labels[i]
		local px, py = l.x * w * s, l.y * h * s + 14
		local moved = true
		while moved do
			moved = false
			for _, o in ipairs(spots) do
				-- 9.99 e não 10: (y + 10) - y pode dar 9.9999..., e o laço não terminava
				-- nunca (o jogo congelava)
				if math.abs(o[1] - px) < 46 and math.abs(o[2] - py) < 9.99 then
					py = o[2] + 10
					moved = true
				end
			end
		end
		spots[#spots + 1] = { px, py }
		l:ClearAllPoints()
		l:SetPoint("CENTER", holder, "TOPLEFT", px, -py)
	end
end

local function HideAll()
	for _, l in ipairs(labels) do l:Hide() end
	used = 0
end

local acc = 1
function Mod.UpdateNames(elapsed)
	if not Map or not Map:IsShown() then return end
	if not (Mod.active and Mod.db.nomesGrupo and IsInGroup and IsInGroup()) then
		if used > 0 then HideAll() end
		return
	end
	acc = acc + (elapsed or STEP)
	if acc >= STEP then
		acc = 0
		Collect()
	end
	if used > 0 then Place() end
end
function Mod.NameLabels() return labels, used end

local function Init()
	if holder then return end
	Map = WorldMapFrame
	local sc = Map and Map.ScrollContainer
	local child = sc and sc.Child
	if not child then return end
	holder = CreateFrame("Frame", nil, child)
	holder:SetSize(1, 1)
	holder:SetPoint("TOPLEFT", child, "TOPLEFT")
	-- acima dos ícones do jogo; textos não pegam o mouse, o clique passa
	holder:SetFrameLevel((child:GetFrameLevel() or 1) + 930)
	local f = CreateFrame("Frame", nil, sc)
	f:SetScript("OnUpdate", function(_, e) Mod.UpdateNames(e) end)
end

M:On("PLAYER_LOGIN", Init)
M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then Init() end end)

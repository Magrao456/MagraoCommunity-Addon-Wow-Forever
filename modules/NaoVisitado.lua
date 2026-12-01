-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Código do addon: todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Mapa "onde passei": escurece os lugares em que o personagem ainda não esteve.
-- O terreno é desenhado por cima da arte do jogo, então a sombra precisa ser uma
-- camada própria, acima do terreno e abaixo dos ícones.
local _, M = ...
local T = M.T
local Mod = M.byKey.mapa

local Fog = { grids = {}, tex = {}, masks = {}, used = 0, budget = 250, level = 620, NX = 240, NY = 160 }
Mod.Fog = Fog
local NX, NY, W1 = Fog.NX, Fog.NY, Fog.NX + 1
-- 16 desenhos: cada canto claro ou escuro, com a passagem suave entre eles
local ATLAS = "Interface\\AddOns\\MagraoCommunityAddon\\media\\nevoa"
local CONTINENTS = { [1414] = true, [1415] = true }

function Fog.On() return Mod.active and Mod.db.modoMapa == "PASSEI" or false end

local function Continent(id)
	for _ = 1, 10 do
		if not id or id == 0 then return nil end
		if CONTINENTS[id] then return id end
		local info = C_Map.GetMapInfo(id)
		id = info and info.parentMapID
	end
end

local function Rect(child, parent)
	if child == parent then return 0, 1, 0, 1 end
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, child, parent)
	if ok and l and r and t and b and r > l and b > t then return l, r, t, b end
end

-- caminho andado: guardado por personagem, mesmo com a sombra desligada
local function Visited(cont)
	MagraoCharDB.passou = MagraoCharDB.passou or {}
	MagraoCharDB.passou[cont] = MagraoCharDB.passou[cont] or {}
	return MagraoCharDB.passou[cont]
end

local function Grid(cont)
	local g = Fog.grids[cont]
	if not g then
		-- zone: zona de cada ponto (false = mar) · seen: já explorado
		g = { zone = {}, seen = {}, clear = {}, version = 0, dirty = true, rects = {}, hit = {} }
		Fog.grids[cont] = g
		if MagraoCharDB then
			for k in pairs(Visited(cont)) do g.clear[k] = true end
		end
	end
	return g
end

function Fog.Record()
	if not Mod.active or not MagraoCharDB or (UnitOnTaxi and UnitOnTaxi("player")) then return end
	local cont = Continent(C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player"))
	if not cont then return end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, cont, "player")
	if not ok or not pos then return end
	local x, y = pos:GetXY()
	if not x or not y or M.IsSecret(x) or M.IsSecret(y) or (x == 0 and y == 0) then return end
	local px, py = x * NX, y * NY
	local v, g, new = Visited(cont), Grid(cont), false
	for j = math.max(0, math.ceil(py - 1.5)), math.min(NY, math.floor(py + 1.5)) do
		for i = math.max(0, math.ceil(px - 1.5)), math.min(NX, math.floor(px + 1.5)) do
			local k = j * W1 + i
			if (i - px) ^ 2 + (j - py) ^ 2 <= 2.25 and not v[k] then v[k] = true; new = true end
		end
	end
	if new then
		for k in pairs(v) do g.clear[k] = true end
		g.version = g.version + 1
	end
end

-- reserva: se o jogo não responder ponto a ponto, usa as imagens já exploradas
local function ExploredBoxes(zone)
	local out = {}
	local layers = C_Map.GetMapArtLayers(zone)
	local layer = layers and layers[1]
	if not layer or (layer.layerWidth or 0) <= 0 then return out end
	for _, e in ipairs(C_MapExplorationInfo.GetExploredMapTextures(zone) or {}) do
		-- as imagens passam um pouco da área de verdade: tira a beirada
		local mx, my = e.textureWidth * 0.1, e.textureHeight * 0.1
		out[#out + 1] = { (e.offsetX + mx) / layer.layerWidth, (e.offsetX + e.textureWidth - mx) / layer.layerWidth,
			(e.offsetY + my) / layer.layerHeight, (e.offsetY + e.textureHeight - my) / layer.layerHeight }
	end
	return out
end

-- percorre a grade aos poucos, para não travar o jogo
local function Scan(g, cont)
	local calls, left = 0, {}
	local vec = CreateVector2D(0, 0)
	for j = 0, NY do
		for i = 0, NX do
			local k = j * W1 + i
			local u, v = i / NX, j / NY
			if g.zone[k] == nil then
				local info = C_Map.GetMapInfoAtPosition(cont, u, v)
				local id = info and info.mapID
				if id and id ~= cont and g.rects[id] == nil then
					local l, r, t, b = Rect(id, cont)
					g.rects[id] = l and { l, r, t, b } or false
				end
				g.zone[k] = id and id ~= cont and g.rects[id] and id or false
				calls = calls + 1
			end
			local zone = g.zone[k]
			if zone and not g.seen[k] then
				local q = g.rects[zone]
				local x, y = (u - q[1]) / (q[2] - q[1]), (v - q[3]) / (q[4] - q[3])
				vec:SetXY(x, y)
				local ids
				if C_MapExplorationInfo.GetExploredAreaIDsAtPosition then
					local ok, res = pcall(C_MapExplorationInfo.GetExploredAreaIDsAtPosition, zone, vec)
					ids = ok and res
				end
				if ids and #ids > 0 then
					g.seen[k] = true; g.hit[zone] = true
				else
					left[#left + 1] = { k, zone, x, y }
				end
				calls = calls + 1
			end
			if calls >= Fog.budget then calls = 0; coroutine.yield() end
		end
	end
	local boxes = {}
	for n, p in ipairs(left) do
		if not g.hit[p[2]] then
			local list = boxes[p[2]]
			if not list then
				local ok, res = pcall(ExploredBoxes, p[2])
				list = ok and res or {}
				boxes[p[2]] = list
			end
			for _, b in ipairs(list) do
				if p[3] >= b[1] and p[3] <= b[2] and p[4] >= b[3] and p[4] <= b[4] then g.seen[p[1]] = true; break end
			end
		end
		if n % 2000 == 0 then coroutine.yield() end
	end
	-- um ponto de folga em volta do explorado: sem isso o mar, que nunca conta como
	-- explorado, escurecia a praia; também fecha os furinhos no meio da área
	local n = 0
	for k in pairs(g.seen) do
		for j = -W1, W1, W1 do
			g.clear[k + j - 1], g.clear[k + j], g.clear[k + j + 1] = true, true, true
		end
		n = n + 1
		if n % 4000 == 0 then coroutine.yield() end
	end
end

-- A sombra é recortada pela costa: o jogo devolve cada zona como um retângulo, e sem o
-- recorte o mar fica com quadrados pretos. São os mesmos recortes que o terreno usa,
-- um para cada grupo de 8x8 blocos.
local MASKS = "Interface\\AddOns\\MagraoCommunityAddon\\media\\minimaplod\\"
local SEA_ONLY = "lodmask_897256b670" -- recorte todo vazio (só mar)

-- limites dos grupos em casas da grade; nil = sem dados (aí vale o formato da zona)
local function Groups(cont)
	local tr = Mod.Terrain and Mod.Terrain.Transform(cont)
	if not tr or not M.MinimapWaterMasks or not M.MinimapWaterMasks[tr.inst] then return nil end
	local T8 = Mod.Terrain.tile * 8
	local gx, gy = {}, {}
	for n = 0, 8 do
		local w = (4 - n) * T8
		gx[n] = (tr[1] + tr[3] * w + tr[4] * w) * NX
		gy[n] = (tr[2] + tr[5] * w + tr[6] * w) * NY
	end
	-- o mapa do continente não é girado: oeste só muda o x e norte só muda o y
	if gx[8] <= gx[0] or gy[8] <= gy[0] then return nil end
	return { x = gx, y = gy, inst = tr.inst }
end

local function Mask(group, name)
	local m = Fog.masks[group]
	if not m then
		m = Fog.frame:CreateMaskTexture()
		m:SetTexture(MASKS .. name, "CLAMP", "CLAMP")
		Fog.masks[group] = m
	end
	return m
end

local function Quad(x, y, w, h, kind, u0, u1, v0, v1, mask)
	Fog.used = Fog.used + 1
	local t = Fog.tex[Fog.used]
	if not t then
		t = Fog.frame:CreateTexture(nil, "ARTWORK")
		if t.SetSnapToPixelGrid then t:SetSnapToPixelGrid(false) end
		if t.SetTexelSnappingBias then t:SetTexelSnappingBias(0) end
		t:SetTexture(ATLAS, "CLAMP", "CLAMP", "LINEAR")
		t:SetVertexColor(0.03, 0.04, 0.07, 1)
		Fog.tex[Fog.used] = t
	end
	local c, r, e = kind % 4, math.floor(kind / 4), 0.5 / 128 -- meio pixel: não pega o desenho vizinho
	local s = 0.25 - 2 * e
	t:SetTexCoord(c / 4 + e + s * u0, c / 4 + e + s * u1, r / 4 + e + s * v0, r / 4 + e + s * v1)
	if t.fogMask ~= mask then
		if t.fogMask then t:RemoveMaskTexture(t.fogMask) end
		if mask then t:AddMaskTexture(mask) end
		t.fogMask = mask
	end
	t:ClearAllPoints()
	t:SetPoint("TOPLEFT", Fog.frame, "TOPLEFT", x, -y)
	t:SetSize(w, h)
	t:Show()
end

-- retângulos a desenhar (em casas da grade); os cheios são juntados num só
function Fog.Cells(cont)
	local g = Grid(cont)
	local clear, zone = g.clear, g.zone
	local groups = Groups(cont)
	-- com o recorte da costa, toda a terra não vista escurece; sem ele, só dentro das zonas
	local function dark(k) return not clear[k] and (groups or zone[k]) end
	local out, open = {}, {}
	for j = 0, NY - 1 do
		local nextOpen, i = {}, 0
		while i < NX do
			local k = j * W1 + i
			local kind = (dark(k) and 1 or 0) + (dark(k + 1) and 2 or 0) + (dark(k + W1) and 4 or 0) + (dark(k + W1 + 1) and 8 or 0)
			local n = 1
			if kind == 15 then
				while i + n < NX and dark(k + n + 1) and dark(k + W1 + n + 1) do n = n + 1 end
				local key = i * 1000 + n
				local up = open[key]
				if up then up[4] = up[4] + 1 else up = { i, j, n, 1, 15 }; out[#out + 1] = up end
				nextOpen[key] = up
			elseif kind > 0 then
				out[#out + 1] = { i, j, 1, 1, kind }
			end
			i = i + n
		end
		open = nextOpen
	end
	if not groups then return out end
	-- corta nas divisas dos grupos: cada pedaço usa o recorte do seu grupo
	local cut = {}
	for _, q in ipairs(out) do
		local x0, x1, y0, y1 = q[1], q[1] + q[3], q[2], q[2] + q[4]
		for col = 0, 7 do
			local a, b = math.max(x0, groups.x[col]), math.min(x1, groups.x[col + 1])
			if b > a then
				for row = 0, 7 do
					local c, d = math.max(y0, groups.y[row]), math.min(y1, groups.y[row + 1])
					local name = d > c and Mod.Terrain.WaterMaskName(groups.inst, col * 8, row * 8)
					if name and name ~= SEA_ONLY then
						cut[#cut + 1] = { a, c, b - a, d - c, q[5], (a - x0) / q[3], (b - x0) / q[3], (c - y0) / q[4], (d - y0) / q[4], name, groups.inst * 64 + col * 8 + row }
					end
				end
			end
		end
	end
	return cut, groups
end

local function Draw(mapID, cont, W, H)
	for i = 1, Fog.used do Fog.tex[i]:Hide() end
	Fog.used = 0
	local l, r, t, b = Rect(mapID, cont)
	if not l then return end
	local g = Grid(cont)
	if g.cellsVersion ~= g.version then 
		g.cells, g.groups = Fog.Cells(cont)
		g.cellsVersion = g.version
	end
	local cw, ch = W / (r - l) / NX, H / (b - t) / NY
	local ox, oy = l / (r - l) * W, t / (b - t) * H
	local placed = {}
	for _, q in ipairs(g.cells) do
		local x, y, w, h = q[1] * cw - ox, q[2] * ch - oy, q[3] * cw, q[4] * ch
		-- aberto numa zona: só o que aparece nela e um pouco em volta
		if x < W * 2 and x + w > -W and y < H * 2 and y + h > -H then
			local mask
			if q[10] then
				mask = Mask(q[11], q[10])
				if not placed[mask] then
					placed[mask] = true
					local col, row = math.floor(q[11] % 64 / 8), q[11] % 8
					local gx, gy = g.groups.x, g.groups.y
					mask:ClearAllPoints()
					mask:SetPoint("TOPLEFT", Fog.frame, "TOPLEFT", gx[col] * cw - ox, -(gy[row] * ch - oy))
					mask:SetSize((gx[col + 1] - gx[col]) * cw, (gy[row + 1] - gy[row]) * ch)
				end
			end
			Quad(x, y, w, h, q[5], q[6] or 0, q[7] or 1, q[8] or 0, q[9] or 1, mask)
		end
	end
end

function Fog.Level()
	local sc = WorldMapFrame.ScrollContainer
	return sc.Child:GetFrameLevel() + Fog.level
end

function Fog.Hide()
	if Fog.frame then Fog.frame:Hide() end
end

function Fog.Update()
	local map = WorldMapFrame
	if not Fog.On() or not map:IsShown() then Fog.Hide(); return end
	local mapID = map:GetMapID()
	if not mapID then Fog.Hide(); return end
	-- só continente, zona e cidade; masmorra e mundo inteiro ficam como no jogo
	if Fog.lastMap ~= mapID then
		local info = C_Map.GetMapInfo(mapID)
		local kind = info and info.mapType
		Fog.lastMap = mapID
		Fog.lastCont = (kind == 2 or kind == 3 or kind == 5) and Continent(mapID) or nil
	end
	local cont = Fog.lastCont
	if not cont or not CreateVector2D then Fog.Hide(); return end
	local g = Grid(cont)
	if g.dirty and not g.co then
		g.dirty = false
		g.co = coroutine.create(Scan)
	end
	if g.co then
		local ok, err = coroutine.resume(g.co, g, cont)
		if not ok then
			g.co = nil
			M.Print("|cffff4040mapa: falha em onde passei:|r %s", tostring(err))
		elseif coroutine.status(g.co) == "dead" then
			g.co, g.ready = nil, true
			g.version = g.version + 1
		end
	end
	-- os dados da costa chegaram depois: redesenha com o recorte (uma vez)
	if g.ready and not g.coast and Mod.Terrain and Mod.Terrain.Transform(cont) then
		g.coast = true
		g.version = g.version + 1
	end
	if not g.ready then Fog.Hide(); return end -- ainda lendo: mapa normal por um instante
	local child = map.ScrollContainer.Child
	local W, H = child:GetSize()
	if not W or W <= 0 then return end
	if not Fog.frame then
		Fog.frame = CreateFrame("Frame", nil, child)
		Fog.frame:SetAllPoints(child)
	end
	local f = Fog.frame
	if f:GetFrameLevel() ~= Fog.Level() then f:SetFrameLevel(Fog.Level()) end
	f:SetAlpha(Mod.db.sombraMapa or 0.65)
	local sig = mapID .. ":" .. g.version .. ":" .. math.floor(W) .. ":" .. math.floor(H)
	if sig ~= Fog.sig then Fog.sig = sig; Draw(mapID, cont, W, H) end
	f:Show()
end

function Fog.UpdateButton()
	local b = Fog.button
	if not b then return end
	b:SetText(Fog.On() and T("Mapa: onde passei") or T("Mapa: tudo visto"))
	b:SetShown(Mod.db.botaoModo and true or false)
	M.LayoutMapButtons()
end

function Fog.Refresh()
	if not WorldMapFrame then return end
	Fog.UpdateButton()
	Mod:RefreshReveal()
	if Fog.ready then Fog.Update() end
end

-- chamado quando o mapa do addon é montado
function Fog.Setup()
	local map = WorldMapFrame
	local sc = map.ScrollContainer
	local b = CreateFrame("Button", "MagraoMapaModo", map, "UIPanelButtonTemplate")
	b:SetSize(120, 22)
	b:SetFrameStrata("HIGH")
	b:SetFrameLevel(sc:GetFrameLevel() + 1000)
	b:SetScript("OnClick", function()
		Mod.db.modoMapa = Fog.On() and "TUDO" or "PASSEI"
		Fog.Refresh()
	end)
	M.MapTip(b, T("Troca entre o mapa todo visto e só onde você passou."))
	Fog.button = b
	local up = CreateFrame("Frame", nil, sc)
	up:SetScript("OnUpdate", function() Fog.Update() end)
	map:HookScript("OnShow", Fog.UpdateButton)
	Fog.ready = true
	Fog.UpdateButton()
	M:On("MAP_EXPLORATION_UPDATED", function()
		for _, g in pairs(Fog.grids) do g.dirty = true end
	end)
end

local acc = 0
local walker = CreateFrame("Frame")
walker:SetScript("OnUpdate", function(_, e)
	acc = acc + (e or 0)
	if acc < 2 then return end
	acc = 0
	Fog.Record()
end)

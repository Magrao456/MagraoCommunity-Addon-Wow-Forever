-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Navegação
-- Um só sistema de destino para o addon inteiro: seta na tela, marcação no
-- mapa-múndi (Ctrl + clique), linha pontilhada até o destino, seguir um
-- membro do grupo e destinos de missões/guias.
--
-- API:
--   M.NavSet(source, wp)   source = "manual" | "quest" | "grupo" | "guia"
--                          wp = { mapID, x, y (0-1), label, radius?, unit? }
--   M.NavClear(source)
--   M.NavGetTarget()       destino da seta principal (quest/grupo > guia)
--   M.NavGetPersonal()     marcação pessoal (seta amarela própria) ou nil
--   M.NavDistance(wp)      distância em jardas (ou nil)
--   M.FormatDistance(jd)   texto em metros / quilômetros
--   M.NavToQuestTurnIn(questID)
--   M.NavGetEntry(source)  destino guardado de uma fonte (ou nil)
--   M.NavOnChange(fn)      fn() roda sempre que um destino muda
local _, M = ...
local T = M.T

local Mod = M:NewModule("navegacao", T("Navegação"), {
	enabled = true,
	seta = true, escalaSeta = 1, setaPessoal = true, setaDungeonJournal = true,
	linha = true, cliqueMapa = true, cliqueSimples = true, botaoGrupo = true, nomesGrupo = true, corpo = true, mortesGrupo = true, mortesChat = true,
}, { manual = nil })
Mod.description = T("Seta e linha no mapa até o destino. Ctrl + clique no mapa-múndi coloca a sua marcação pessoal (seta amarela); o botão \"Ir até...\" segue alguém do grupo.")

Mod.options = {
	{ type = "header", text = "Seta" },
	{ type = "check", key = "seta", label = "Seta na tela apontando para o próximo destino" },
	{ type = "check", key = "setaPessoal", label = "Seta amarela separada para a sua marcação pessoal", tip = "A sua marcação (Ctrl + clique no mapa) tem seta própria, amarela, e não mexe na seta da guia. Botão direito na seta ou no marcador apaga." },
	{ type = "slider", key = "escalaSeta", label = "Tamanho da seta", min = 0.5, max = 2, step = 0.1, indent = 20, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "button", label = "Resetar posição da seta", func = function() Mod.db.posSeta = nil; Mod.db.posSetaPessoal = nil; if Mod.ApplyArrowPos then Mod.ApplyArrowPos() end end },
	{ type = "check", key = "setaDungeonJournal", label = "Seta no \"Rastrear\" do Dungeon Journal", tip = "Ao clicar em Rastrear numa masmorra no Dungeon Journal, a seta aponta para pegar ou entregar as missões dela e depois para a entrada." },
	{ type = "header", text = "Mapa-múndi" },
	{ type = "check", key = "linha", label = "Linha pontilhada até o destino", tip = "Amarela: sua marcação. Verde: guia. Laranja: missão. Azul: membro do grupo." },
	{ type = "check", key = "cliqueMapa", label = "Ctrl + clique em qualquer lugar do mapa: marcação pessoal", tip = "Funciona no mapa da zona, do continente e do mundo. Botão direito no marcador (ou na seta amarela) apaga. Também: /caminho 45 60 e /caminho limpar." },
	{ type = "check", key = "cliqueSimples", label = "Clique duplo no mapa marca e desmarca", tip = "Clique duplo num lugar vazio marca a sua seta amarela; clique duplo em cima da marcação apaga. Num ícone (missão, entrada, serviço) basta um clique para marcar ou desmarcar. Clique simples e arrastar só movem o mapa." },
	{ type = "check", key = "nomesGrupo", label = "Nome pequeno no ícone de cada um do grupo, no mapa" },
	{ type = "check", key = "botaoGrupo", label = "Botão \"Ir até...\" para seguir alguém do grupo" },
	{ type = "check", key = "corpo", label = "Ao morrer, a seta amarela aponta para o seu corpo", tip = "Quando você reviver, a seta volta para o destino que estava marcado antes." },
	{ type = "header", text = "Mortes do grupo" },
	{ type = "check", key = "mortesGrupo", label = "Mostrar onde alguém do grupo morreu (mapa e minimapa)", tip = "Uma caveira com o nome fica no lugar onde o membro do grupo morreu, no mapa-múndi e no minimapa, até ele reviver. Clique na caveira do mapa para pôr a seta até lá." },
	{ type = "check", key = "mortesChat", label = "Avisar no chat quando alguém do grupo morrer", indent = 20, requires = function() return Mod.db.mortesGrupo end },
}

local ARRIVE = 8 -- jardas para "chegou" em destinos manuais/de missão
local PRIORITY = { manual = true, quest = true, grupo = true, corpo = true } -- destinos que o botão direito apaga
local MAIN = { quest = true, grupo = true }                     -- passam na frente da guia na seta principal
local COLORS = {
	manual = { 1, 0.85, 0.1 }, quest = { 1, 0.55, 0.1 }, corpo = { 0.85, 0.85, 1 },
	grupo = { 0.3, 0.6, 1 }, guia = { 0.3, 1, 0.4 },
}

---------------------------------------------------------------------------
-- Coordenadas
---------------------------------------------------------------------------
local function MapToWorld(mapID, x, y)
	if not (mapID and x and y and C_Map.GetWorldPosFromMapPos) then return nil end
	local ok, cont, v = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(x, y))
	if ok and v then return v.y, v.x, cont end
end

-- posição de mundo de uma unidade: wx, wy, instância
local function UnitWorld(unit)
	local py, px, _, inst = M.SafeUnitPosition(unit)
	if px then return px, py, inst end
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit(unit)
	local pos = mapID and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(mapID, unit)
	local x, y
	x, y = M.SafeXY(pos)
	if x and (x ~= 0 or y ~= 0) then return MapToWorld(mapID, x, y) end
end

-- Distância (jardas) e ângulo da seta até o waypoint.
-- Retorna d, rotação; ou nil, nil, motivo ("nopos" / "far")
-- posição do jogador no mundo. O Forever às vezes não informa (ou esconde)
-- a posição exata: aí usa a posição no mapa da zona, que dá o mesmo resultado
local function Secret(v) return issecretvalue and issecretvalue(v) end
local function PlayerWorld()
	local ok, py, px, _, inst = pcall(UnitPosition, "player")
	if ok and px and py and not Secret(px) and not Secret(py) and not Secret(inst) then return px, py, inst end
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local pos = mapID and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(mapID, "player")
	local x, y
	x, y = M.SafeXY(pos)
	if x and (x ~= 0 or y ~= 0) and not Secret(x) then return MapToWorld(mapID, x, y) end
end

-- destino em outro continente: o trecho de zepelim ou navio para chegar lá, ou nil.
-- Guarda por 1 segundo (a seta pergunta a cada quadro)
local routeCache = setmetatable({}, { __mode = "k" })
local function Route(wp)
	local c = routeCache[wp]
	if c and GetTime() - c.t < 1 then return c.leg, c.land end
	c = { t = GetTime() }
	local px, py, inst = PlayerWorld()
	local wx, wy, winst = wp.wx, wp.wy, wp.inst
	if wp.unit then wx, wy, winst = UnitWorld(wp.unit) end
	if px and wx and winst and inst and winst ~= inst and M.TransportRoute then
		c.leg = M.TransportRoute(inst, px, py, winst, wx, wy)
		c.land = M.IsTransportLand(inst) -- dentro de masmorra não há o que sugerir
		if c.leg then c.leg.label, c.leg.source = wp.label, wp.source end
	end
	routeCache[wp] = c
	return c.leg, c.land
end
Mod.Route = Route

local function RouteText(leg)
	return (leg.kind == "zeppelin" and T("Pegue o zepelim em %s para %s") or T("Pegue o navio em %s para %s")):format(leg.from, leg.to)
end

-- a guia usa para mostrar o aviso na janela dela
function M.NavRouteText(source)
	local e = source and M.NavGetEntry(source)
	local leg = e and Route(e)
	return leg and RouteText(leg) or nil
end

local function Compute(wp)
	local px, py, inst = PlayerWorld()
	if not px then return nil, nil, "nopos" end
	local wx, wy, winst = wp.wx, wp.wy, wp.inst
	if wp.unit then wx, wy, winst = UnitWorld(wp.unit) end
	if not wx then return nil, nil, "nopos" end
	if winst and inst and winst ~= inst then return nil, nil, "far" end
	local dx, dy = wx - px, wy - py
	local d = math.sqrt(dx * dx + dy * dy)
	local facing = M.SafeFacing()
	if Secret(facing) then facing = nil end
	local rot = facing and (math.atan2(dx, dy) - facing) or nil
	return d, rot
end
Mod.Compute = Compute

-- jardas -> "350 m" / "1,2 km"
function M.FormatDistance(yards)
	if not yards then return "" end
	local m = yards * 0.9144
	if m < 1000 then return ("%d m"):format(math.floor(m + 0.5)) end
	local s = ("%.1f km"):format(m / 1000)
	if M.lang ~= "en" then s = s:gsub("%.", ",") end
	return s
end

function M.NavDistance(wp)
	if not wp then return nil end
	return (Compute(wp))
end

---------------------------------------------------------------------------
-- Destinos
---------------------------------------------------------------------------
local entries = {} -- source -> wp normalizado
local seq = 0
local current -- destino efetivo
local Refresh -- definido mais abaixo
local listeners = {}

function M.NavOnChange(fn)
	if type(fn) == "function" then listeners[#listeners + 1] = fn end
end

function M.NavGetEntry(source)
	return entries[source]
end

local function Notify()
	for i = 1, #listeners do pcall(listeners[i]) end
end

-- o nome pode vir secreto: comparar ou juntar com texto daria erro
local function PlainName(unit)
	local name = UnitName(unit)
	if M.IsSecret(name) or type(name) ~= "string" then return nil end
	return name
end

local function Normalize(source, wp)
	local e = {
		source = source, mapID = wp.mapID, x = wp.x, y = wp.y,
		label = wp.label or wp.text, radius = wp.radius, unit = wp.unit,
		wx = wp.wx, wy = wp.wy, inst = wp.inst, original = wp,
	}
	if e.unit then
		e.name = UnitName(e.unit)
		if M.IsSecret(e.name) then e.name = nil end -- em combate o nome pode vir secreto
		e.label = e.label or e.name
	elseif not e.wx then
		e.wx, e.wy, e.inst = MapToWorld(e.mapID, e.x, e.y)
	end
	return e
end

-- seta principal: com a seta pessoal ligada ela fica SEMPRE na guia;
-- marcação no mapa, missão marcada e "ir até o grupo" vão para a seta pessoal
local function Pick()
	if Mod.db.setaPessoal then return entries.guia end
	local best
	for src, e in pairs(entries) do
		if PRIORITY[src] and (not best or e.seq > best.seq) then best = e end
	end
	return best or entries.guia
end

-- seta pessoal: o destino seu (só um por vez)
local function Personal()
	if not Mod.db.setaPessoal then return nil end
	return entries.corpo or entries.manual or entries.quest or entries.grupo
end
Mod.Personal = Personal

function M.NavGetPersonal()
	return Personal()
end

-- marcador nativo do jogo (o losango do "Compartilhamento de marcador de mapa")
local syncing = false
local function SameWaypoint(w, e)
	if not (w and e and w.uiMapID == e.mapID and w.position and e.x and e.y) then return false end
	local ok, same = pcall(function() return math.abs(w.position.x - e.x) < 1e-3 and math.abs(w.position.y - e.y) < 1e-3 end)
	return ok and same
end
local function NativeClear()
	if syncing or not (C_Map.ClearUserWaypoint and C_Map.HasUserWaypoint) then return end
	if not C_Map.HasUserWaypoint() then return end
	syncing = true
	pcall(C_Map.ClearUserWaypoint)
	syncing = false
end
-- e.native = o losango do jogo está neste mesmo lugar (se sumir, foi você que apagou)
local function NativeSet(e)
	if syncing then return end
	e.native = false
	if not (C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates) then return end
	local cur = C_Map.GetUserWaypoint and C_Map.GetUserWaypoint()
	if SameWaypoint(cur, e) then e.native = true; return end
	local can = e.mapID and e.x and e.y and not (C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(e.mapID))
	if can then
		syncing = true
		pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(e.mapID, e.x, e.y))
		syncing = false
		e.native = SameWaypoint(C_Map.GetUserWaypoint and C_Map.GetUserWaypoint(), e)
	end
	-- o jogo não aceitou aqui: tira o losango antigo para não ficar duas marcações
	if not e.native then NativeClear() end
end

function M.NavSet(source, wp)
	if not Mod.active then return end
	if not wp then return M.NavClear(source) end
	if not (wp.unit or wp.wx or (wp.mapID and wp.x and wp.y)) then return end
	seq = seq + 1
	local e = Normalize(source, wp)
	e.seq = seq
	entries[source] = e
	-- um destino seu de cada vez: marcar um lugar, uma missão ou seguir alguém
	-- troca o destino anterior (a guia não muda)
	if PRIORITY[source] then
		for other in pairs(PRIORITY) do
			if other ~= source and entries[other] then
				entries[other] = nil
				if other == "manual" then
					if Mod.cdb then Mod.cdb.manual = nil end
					NativeClear()
				end
			end
		end
	end
	if source == "manual" then NativeSet(e) end
	if source == "manual" and Mod.cdb then
		Mod.cdb.manual = { mapID = e.mapID, x = e.x, y = e.y, label = e.label, pierDest = wp.pierDest }
	end
	current = Pick()
	if Refresh then Refresh() end
	return e
end

function M.NavClear(source)
	if not Mod.active then return end
	if source then
		entries[source] = nil
		if source == "manual" then
			if Mod.cdb then Mod.cdb.manual = nil end
			NativeClear()
		end
	end
	current = Pick()
	if Refresh then Refresh() end
end

function M.NavGetTarget()
	return current
end

---------------------------------------------------------------------------
-- Seta
---------------------------------------------------------------------------
local arrow, personal

-- padrão: no alto da tela, lado a lado (os textos têm 220 de largura: não se tocam)
local ARROW_X, ARROW_Y = 115, -10
local function PlaceArrow(a, pos, x)
	if not a then return end
	a:ClearAllPoints()
	if pos then a:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else a:SetPoint("TOP", UIParent, "TOP", x, ARROW_Y) end
end

function Mod.ApplyArrowPos()
	PlaceArrow(arrow, Mod.db.posSeta, -ARROW_X)
	PlaceArrow(personal, Mod.db.posSetaPessoal, ARROW_X)
end

-- self = uma das setas; wp = destino que ela mostra
local function UpdateArrow(self, wp)
	if wp == nil then
		if self == personal then wp = Personal() else wp = current end
	end
	local now = GetTime()
	if wp then
		self.lastWp, self.lastSeen = wp, now
	elseif self.lastWp and self.lastWp.source == "guia" and now - (self.lastSeen or 0) < 0.8 then
		-- a guia troca de passo (tira o destino e põe o próximo): não pisca
		wp = self.lastWp
	end
	if not wp then
		self.lastWp = nil
		if self:IsShown() then self:Hide() end
		return
	end
	local d, rot, why = Compute(wp)
	-- posição que falha por um instante: mantém o último valor por 1 s
	if d then
		self.lastD, self.lastRot, self.lastAt = d, rot, now
	elseif why == "nopos" and self.lastAt and now - self.lastAt < 1 and self.lastWp == wp then
		d, rot = self.lastD, self.lastRot
	end
	-- "chegou": destinos manuais e de missão se apagam sozinhos
	if d and d <= ARRIVE and (wp.source == "manual" or wp.source == "quest") and not (wp.original and (wp.original.keep or wp.original.pierDest)) then
		M.NavClear(wp.source)
		M.Print("Você chegou ao destino.")
		return
	end
	local enabled
	if self == personal then enabled = Mod.db.setaPessoal else enabled = Mod.db.seta end
	if not enabled then
		if self:IsShown() then self:Hide() end
		return
	end
	if not self:IsShown() then self:Show() end
	local col = COLORS[wp.source] or COLORS.guia
	self.tex:SetVertexColor(col[1], col[2], col[3])
	local label = wp.unit and (PlainName(wp.unit) or wp.label or "") or (wp.label or "")
	if wp.original and wp.original.pierDest and M.TransportPierStatus then
		local status = M.TransportPierStatus(wp.mapID, wp.original.pierDest, true)
		if status then label = label .. "\n" .. status end
		if self.nextTip then M.RefreshTransportTip(self) end
	end
	if self == personal then label = T("|cffffd100Minha marcação|r") .. (label ~= "" and ("\n" .. label) or "") end
	self.label:SetText(label)
	-- outro continente: a seta leva até o zepelim ou navio certo
	local leg, land
	if why == "far" then leg, land = Route(wp) end
	if why == "far" and (leg or land) and self.told ~= wp then
		self.told = wp
		local name = wp.unit and (PlainName(wp.unit) or wp.label or "") or (wp.label or "")
		name = name:gsub("\n", " ")
		if leg then
			M.Print("%s fica em outro continente. %s.", name ~= "" and name or T("O destino"), RouteText(leg))
			if leg.hops > 1 then M.Print("São %d viagens; a seta mostra uma de cada vez.", leg.hops) end
		else
			M.Print("%s fica em outro continente, e não conheço zepelim ou navio daqui até lá.", name ~= "" and name or T("O destino"))
		end
	elseif d then
		self.told = nil
	end
	if leg then
		local ld, lrot = Compute(leg)
		local near = ld and ld <= 60
		local text = near and ((leg.kind == "zeppelin" and T("Espere aqui o zepelim para %s") or T("Espere aqui o navio para %s")):format(leg.to)) or RouteText(leg)
		if M.TransportWait then
			local here, sec, exact = M.TransportWait(leg.key, leg.side)
			if sec then
				local clock = (exact and "" or "~") .. ("%d:%02d"):format(math.floor(sec / 60), math.floor(sec % 60))
				text = text .. "\n" .. (here and T("está na torre, parte em %s") or T("chega em %s")):format(clock)
			end
		end
		self.label:SetText("|cffff9020" .. text .. "|r" .. (label ~= "" and ("\n" .. label) or ""))
		if lrot then self.tex:SetRotation(lrot); self.tex:Show() else self.tex:Hide() end
		self.dist:SetText(ld and ("|cffff9020" .. M.FormatDistance(ld) .. "|r") or T("|cffff9020outro continente|r"))
		return
	end
	if not d then
		self.tex:Hide()
		self.dist:SetText(why == "far" and T("|cffff9020outro continente|r") or T("|cff999999sem posição aqui|r"))
		return
	end
	if rot then
		self.tex:SetRotation(rot)
		self.tex:Show()
	else
		self.tex:Hide()
	end
	local arriveR = wp.radius or (PRIORITY[wp.source] and ARRIVE) or 5
	local c = d <= arriveR and "|cff40ff40" or "|cffffffff"
	self.dist:SetText(c .. M.FormatDistance(d) .. "|r")
end
Mod.UpdateArrow = UpdateArrow

local function BuildArrow(name, posKey, isPersonal)
	local a = CreateFrame("Button", name, UIParent)
	a:SetSize(56, 56)
	a:SetMovable(true)
	a:SetClampedToScreen(true)
	a:RegisterForDrag("LeftButton")
	a:RegisterForClicks("RightButtonUp")
	a:SetScript("OnDragStart", a.StartMoving)
	a:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		Mod.db[posKey] = { p, rp, x, y }
	end)
	a:SetScript("OnClick", function()
		if isPersonal then
			local own = Personal()
			if own then M.NavClear(own.source) end
			return
		end
		local wp = current
		if wp and PRIORITY[wp.source] then
			M.NavClear(wp.source)
		elseif M.ToggleGuideWindow then
			M.ToggleGuideWindow()
		end
	end)
	a:SetScript("OnEnter", function(self)
		local wp
		if isPersonal then wp = Personal() else wp = current end
		if not wp then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		if isPersonal then GameTooltip:AddLine(T("Minha marcação"), 1, 0.85, 0.1) end
		GameTooltip:AddLine(wp.label or T("Destino"))
		if wp.original and wp.original.pierDest and M.TransportPierLines then
			M.TransportPierLines(GameTooltip, wp.mapID, wp.original.pierDest)
			self.nextTip = GetTime() + 0.5
		end
		GameTooltip:AddLine((isPersonal or PRIORITY[wp.source]) and T("Botão direito: apagar o destino") or T("Botão direito: mostrar/esconder a guia"), 1, 1, 1)
		GameTooltip:AddLine(T("Arraste para mover"), 0.7, 0.7, 0.7)
		GameTooltip:Show()
	end)
	a:SetScript("OnLeave", function(self) self.nextTip = nil; GameTooltip:Hide() end)
	a:SetScale(Mod.db.escalaSeta or 1)
	a.tex = a:CreateTexture(nil, "ARTWORK")
	a.tex:SetTexture("Interface\\Minimap\\MinimapArrow")
	a.tex:SetAllPoints()
	-- a textura original já é colorida: tira a cor para a cor de cada destino aparecer
	if a.tex.SetDesaturated then a.tex:SetDesaturated(true) end
	a.tex:SetVertexColor(0.3, 1, 0.4)
	a.dist = a:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	a.dist:SetPoint("TOP", a, "BOTTOM", 0, -2)
	a.label = a:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	a.label:SetPoint("TOP", a.dist, "BOTTOM", 0, -2)
	a.label:SetWidth(220)
	if a.label.SetMaxLines then a.label:SetMaxLines(5) end
	a:Hide()
	return a
end

local function CreateArrow()
	arrow = BuildArrow("MagraoNavArrow", "posSeta", false)
	personal = BuildArrow("MagraoNavArrowPessoal", "posSetaPessoal", true)
	Mod.ApplyArrowPos()
	-- a seta escondida não roda OnUpdate: um quadro à parte decide quando mostrá-las
	local driver = CreateFrame("Frame")
	driver:SetScript("OnUpdate", function() UpdateArrow(arrow); UpdateArrow(personal) end)
	Mod.arrow, Mod.personal, Mod.driver = arrow, personal, driver
end

---------------------------------------------------------------------------
-- Mapa-múndi: projeção, marcador e linha pontilhada
---------------------------------------------------------------------------
local Map
local function Child() return Map and Map.ScrollContainer and Map.ScrollContainer.Child end

local function ProjectPoint(mapID, x, y, shownID)
	if mapID == shownID then return x, y end
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, mapID, shownID)
	if ok and l and r and r > l and b > t then
		return l + x * (r - l), t + y * (b - t)
	end
end

local rectCache = {}
local function WorldRect(mapID)
	if rectCache[mapID] ~= nil then return rectCache[mapID] end
	local ok, cont, tl = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(0, 0))
	local ok2, _, br = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(1, 1))
	local r = false
	if ok and ok2 and tl and br and tl.y ~= br.y and tl.x ~= br.x then
		r = { left = tl.y, top = tl.x, right = br.y, bottom = br.x, cont = cont }
	end
	rectCache[mapID] = r
	return r
end

local function WorldToShown(wx, wy, inst, shownID)
	local r = wx and shownID and WorldRect(shownID)
	if not r then return nil end
	if inst and r.cont and inst ~= r.cont then return nil end
	return (r.left - wx) / (r.left - r.right), (r.top - wy) / (r.top - r.bottom)
end

-- ponto do destino no mapa aberto (pode cair fora de 0-1)
local function TargetOnShown(e, shownID)
	if e.unit then
		local wx, wy, inst = UnitWorld(e.unit)
		local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(shownID, e.unit)
		local x, y
		x, y = M.SafeXY(pos)
		if x and (x ~= 0 or y ~= 0) then return x, y end
		return WorldToShown(wx, wy, inst, shownID)
	end
	if e.mapID and e.x then
		local x, y = ProjectPoint(e.mapID, e.x, e.y, shownID)
		if x then return x, y end
	end
	return WorldToShown(e.wx, e.wy, e.inst, shownID)
end

local function PlayerOnShown(shownID)
	local pos = C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(shownID, "player")
	local x, y
	x, y = M.SafeXY(pos)
	if x and (x ~= 0 or y ~= 0) then return x, y end
	local py, px, _, inst = M.SafeUnitPosition("player")
	if px then return WorldToShown(px, py, inst, shownID) end
end

-- extremos da linha no mapa aberto: px, py, tx, ty (ou nil)
local LIMIT = 3
local function LinePoints(shownID, e)
	e = e or current
	if not e or not shownID then return nil end
	local px, py = PlayerOnShown(shownID)
	local tx, ty = TargetOnShown(e, shownID)
	if not (px and tx) then return nil end
	for _, v in ipairs({ px, py, tx, ty }) do
		if v < -LIMIT or v > 1 + LIMIT or v ~= v then return nil end
	end
	return px, py, tx, ty
end
Mod.LinePoints = LinePoints
Mod.TargetOnShown = TargetOnShown

local SPACING, MAXDOTS = 12, 800
local lineHolder
local lines = { main = { dots = {}, used = 0 }, pessoal = { dots = {}, used = 0 } }

local function HideLine(L)
	for i = 1, #L.dots do L.dots[i]:Hide() end
	L.used = 0
end
local function HideDots() HideLine(lines.main); HideLine(lines.pessoal) end

local function DrawOne(L, e)
	local c = Child()
	local px, py, tx, ty
	if Mod.db.linha and e then
		px, py, tx, ty = LinePoints(Map:GetMapID(), e)
		-- destino em outro continente: a linha vai até a torre ou o porto
		if not px then
			local leg = Route(e)
			if leg then px, py, tx, ty = LinePoints(Map:GetMapID(), leg) end
		end
	end
	if not px then HideLine(L); return 0 end
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	lineHolder:SetScale(1 / s)
	local ax, ay, bx, by = px * w * s, py * h * s, tx * w * s, ty * h * s
	-- com muito zoom a linha inteira teria milhares de pontos: desenha só o pedaço à vista
	local f0, f1 = 0, 1
	local sc = Map.ScrollContainer
	if sc.GetCurrentScrollX and sc.GetWidth then
		local cx, cy, vw, vh = sc:GetCurrentScrollX(), sc:GetCurrentScrollY(), sc:GetWidth(), sc:GetHeight()
		if type(cx) == "number" and type(cy) == "number" and (vw or 0) > 50 and (vh or 0) > 50 then
			local mx, my = vw * 0.75, vh * 0.75
			for _, e2 in ipairs({ { ax, bx - ax, cx * w * s, mx }, { ay, by - ay, cy * h * s, my } }) do
				local from, delta, mid, half = e2[1], e2[2], e2[3], e2[4]
				if math.abs(delta) < 1e-6 then
					if math.abs(from - mid) > half then f1 = -1 end
				else
					local a, b = (mid - half - from) / delta, (mid + half - from) / delta
					if a > b then a, b = b, a end
					f0, f1 = math.max(f0, a), math.min(f1, b)
				end
			end
			if f1 <= f0 then HideLine(L); return 0 end
			px, tx, py, ty = px + (tx - px) * f0, px + (tx - px) * f1, py + (ty - py) * f0, py + (ty - py) * f1
			ax, ay, bx, by = px * w * s, py * h * s, tx * w * s, ty * h * s
		end
	end
	local len = math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2)
	local n = math.min(math.floor(len / SPACING), MAXDOTS)
	local col = COLORS[e.source] or COLORS.guia
	local used = 0
	for i = 1, n - 1 do
		local f = i / n
		local x, y = px + (tx - px) * f, py + (ty - py) * f
		if x >= 0 and x <= 1 and y >= 0 and y <= 1 then
			used = used + 1
			local d = L.dots[used]
			if not d then
				d = lineHolder:CreateTexture(nil, "OVERLAY")
				d:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
				d:SetSize(6, 6)
				L.dots[used] = d
			end
			d:ClearAllPoints()
			d:SetPoint("CENTER", lineHolder, "TOPLEFT", ax + (bx - ax) * f, -(ay + (by - ay) * f))
			d:SetVertexColor(col[1], col[2], col[3], 0.9)
			d:Show()
		end
	end
	for i = used + 1, #L.dots do L.dots[i]:Hide() end
	L.used = used
	return used
end

local function DrawLine()
	if not (lineHolder and Child()) then return 0 end
	local mainE = current
	local own = Personal()
	if own and mainE == own then mainE = nil end
	-- rota de entrega ligada: só a linha laranja até a entrega (a verde da guia
	-- junto confundia). A seta da guia continua; a linha volta quando a rota acaba
	if own and M.TurnInRouteActive and M.TurnInRouteActive() then mainE = nil end
	return DrawOne(lines.main, mainE) + DrawOne(lines.pessoal, own)
end
Mod.DrawLine = DrawLine
function Mod.DotCount() return lines.main.used + lines.pessoal.used end

-- marcadores no mapa: marcação pessoal (setinha amarela) e destino de missão
local markers = {}
local function HasAtlas(name)
	local get = C_Texture and C_Texture.GetAtlasInfo
	if type(get) ~= "function" then return false end
	local ok, info = pcall(get, name)
	return ok and info ~= nil
end
local function CreateMarker(source)
	local c = Child()
	local big = source == "manual"
	local m = CreateFrame("Button", nil, c)
	m:SetSize(big and 30 or 24, big and 30 or 24)
	m:SetFrameLevel(c:GetFrameLevel() + 910)
	-- não pega o mouse: a dica e o clique ficam com o ícone que estiver embaixo
	-- (marcar/desmarcar é decidido no mapa, pela distância até a marcação)
	m:EnableMouse(false)
	m.source = source
	m.icon = m:CreateTexture(nil, "OVERLAY")
	m.icon:SetAllPoints()
	if big then
		-- setinha amarela apontando para baixo, com a ponta no lugar marcado
		m.icon:SetTexture("Interface\\Minimap\\MinimapArrow")
		if m.icon.SetDesaturated then m.icon:SetDesaturated(true) end
		m.icon:SetVertexColor(1, 0.85, 0.1)
		m.icon:SetRotation(math.pi)
	elseif source == "quest" and m.icon.SetAtlas and HasAtlas("UI-QuestPoi-InnerGlow") then
		-- destino da missão: só o brilho do jogo em volta do ícone que já está no
		-- mapa. Antes punha outro "?" por cima e o mapa ficava com ícone duplicado
		m:SetSize(34, 34)
		m.icon:SetAtlas("UI-QuestPoi-InnerGlow")
		m.icon:SetBlendMode("ADD")
	else
		m.icon:SetTexture("Interface\\GossipFrame\\ActiveQuestIcon")
	end
	m:SetScript("OnClick", function(self, button)
		if button == "RightButton" then M.NavClear(self.source) end
	end)
	m:SetScript("OnEnter", function(self)
		local e = entries[self.source]
		if not e then return end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if self.source == "manual" then GameTooltip:AddLine(T("Minha marcação"), 1, 0.85, 0.1) end
		GameTooltip:AddLine(e.label or T("Destino"))
		local d = Compute(e)
		if d then GameTooltip:AddLine(M.FormatDistance(d), 0.8, 0.8, 0.8) end
		GameTooltip:AddLine(T("Botão direito: apagar o destino"), 1, 1, 1)
		GameTooltip:Show()
	end)
	m:SetScript("OnLeave", function() GameTooltip:Hide() end)
	-- pequeno salto quando a marcação muda de lugar
	local ag = m:CreateAnimationGroup()
	local pop = ag and ag:CreateAnimation("Scale")
	if pop and pop.SetScaleFrom then
		pop:SetScaleFrom(1.6, 1.6)
		pop:SetScaleTo(1, 1)
		pop:SetOrigin(big and "BOTTOM" or "CENTER", 0, 0)
		pop:SetDuration(0.22)
		pop:SetSmoothing("OUT")
		m.pop = ag
	end
	m:Hide()
	markers[source] = m
	return m
end

local function PlaceMarker(m)
	local e = entries[m.source]
	if not e then m:Hide(); return end
	if m.source == "manual" and C_Map.GetUserWaypoint then
		local w = C_Map.GetUserWaypoint()
		if w and w.uiMapID == e.mapID and w.position and math.abs(w.position.x - e.x) < 1e-3 and math.abs(w.position.y - e.y) < 1e-3 then m:Hide(); return end
	end
	local x, y = TargetOnShown(e, Map:GetMapID())
	if not x or x < 0 or x > 1 or y < 0 or y > 1 then m:Hide(); return end
	local c = Child()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	m:SetScale(1 / s)
	m:ClearAllPoints()
	if m.source == "manual" then
		m:SetPoint("BOTTOM", c, "TOPLEFT", x * w * s, -y * h * s)
	else
		m:SetPoint("CENTER", c, "TOPLEFT", x * w * s, -y * h * s)
	end
	m:Show()
	if m.pop and m.last ~= e then
		m.last = e
		if M.MapAnim and M.MapAnim() then m.pop:Stop(); m.pop:Play() end
	end
end

local function UpdateMarker()
	for _, m in pairs(markers) do PlaceMarker(m) end
end
Mod.UpdateMarker = UpdateMarker
Mod.markers = markers

-- o cursor está em cima da sua marcação? (pela posição: vale também quando
-- quem aparece é o losango do jogo, ou um ícone embaixo da marcação)
local function NearMark(source)
	local e = entries[source or "manual"]
	if not (e and Map and Map:IsShown() and Map.ScrollContainer) then return false end
	local x, y = TargetOnShown(e, Map:GetMapID())
	local okc, cx, cy = pcall(Map.ScrollContainer.GetNormalizedCursorPosition, Map.ScrollContainer)
	if not (x and okc and cx and cy) then return false end
	local c = Child()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not (w and h) or w <= 0 or h <= 0 then return false end
	if not s or s <= 0 then s = 1 end
	local dx = (cx - x) * w * s
	local up = (y - cy) * h * s -- positivo: cursor acima do ponto (onde fica a setinha)
	return math.abs(dx) <= 14 and up >= -10 and up <= 34
end
M.NavNearMark = NearMark

-- algum marcador nosso embaixo do mouse? (o mapa não deve subir no botão direito)
function M.NavMarkerUnderMouse()
	if NearMark("manual") then return true end
	for _, m in pairs(markers) do
		if m:IsShown() and m:IsMouseOver() then return true end
	end
	return false
end

local function UpdateMap()
	if not Map or not Map:IsShown() then return end
	DrawLine()
	UpdateMarker()
end

Refresh = function()
	if not current then HideDots() end
	UpdateMap()
	Notify()
end

-- Ctrl + clique: marca o ponto sob o cursor (na zona mais específica)
local function MarkAtCursor(sc)
	-- ponto real sob o cursor (inclusive numa região vizinha, fora da zona aberta)
	local place = M.MapCursorPlace and M.MapCursorPlace()
	if place and place.outside then
		local info = C_Map.GetMapInfo(place.mapID)
		M.NavSet("manual", { mapID = place.mapID, x = place.x, y = place.y,
			label = ("%s %.1f, %.1f"):format(info and info.name or "", place.x * 100, place.y * 100) })
		Mod.lastMarkAt = GetTime()
		return true
	end
	local x, y = sc:GetNormalizedCursorPosition()
	local mapID = Map:GetMapID()
	if not (mapID and x and y) or x < 0 or x > 1 or y < 0 or y > 1 then return end
	local sub = C_Map.GetMapInfoAtPosition and C_Map.GetMapInfoAtPosition(mapID, x, y)
	if sub and sub.mapID and sub.mapID ~= mapID then
		local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, sub.mapID, mapID)
		if ok and l and r > l and b > t then
			mapID, x, y = sub.mapID, (x - l) / (r - l), (y - t) / (b - t)
		end
	end
	if not MapToWorld(mapID, x, y) then
		M.Print("não dá para marcar um destino neste mapa.")
		return
	end
	local info = C_Map.GetMapInfo(mapID)
	local label = ("%s %.1f, %.1f"):format(info and info.name or "", x * 100, y * 100)
	M.NavSet("manual", { mapID = mapID, x = x, y = y, label = label })
	Mod.lastMarkAt = GetTime()
	return true
end
Mod.MarkAtCursor = MarkAtCursor
-- marcar/desmarcar: em cima da sua marcação apaga; em outro lugar marca (troca)
-- wp = ponto exato do ícone (sem wp: o ponto sob o cursor)
function M.NavToggle(wp)
	if not (Mod.active and Map and Map.ScrollContainer) then return false end
	-- o mesmo clique pode chegar por dois caminhos (ícone e mapa): conta uma vez
	if GetTime() - (Mod.lastToggleAt or 0) < 0.25 then return Mod.lastToggleResult end
	Mod.lastToggleAt = GetTime()
	local r
	local marked = entries.manual
	local pier = wp and wp.pierDest
	local samePier = pier and marked and marked.mapID == wp.mapID and marked.original.pierDest == pier
	if samePier or (not pier and NearMark("manual")) then
		M.NavClear("manual")
		r = "clear"
	elseif wp then
		if M.NavSet("manual", wp) then r = "mark" end
		Mod.lastMarkAt = GetTime()
	elseif MarkAtCursor(Map.ScrollContainer) then
		r = "mark"
	end
	Mod.lastToggleResult = r
	return r
end
M.NavMarkAtCursor = M.NavToggle

-- ícones do próprio jogo no mapa (missão, entrada, voo, pontos de área...).
-- O losango da marcação não conta: ele é a marcação (clique duplo apaga).
local SKIP_PINS = { WaypointLocationPinTemplate = true }
local function NativeIconUnderCursor()
	if not Map or not Map.pinPools then return false end
	for template, pool in pairs(Map.pinPools) do
		if not SKIP_PINS[template] and type(pool) == "table" and pool.EnumerateActive then
			for pin in pool:EnumerateActive() do
				if pin:IsShown() and pin:IsMouseOver() and (not pin.IsMouseEnabled or pin:IsMouseEnabled()) then
					-- camada grande (área, destaque) não é ícone: ali vale o clique duplo
					local ok, big = pcall(function()
						local w, h = pin:GetSize()
						local k = (pin:GetEffectiveScale() or 1) / (UIParent:GetEffectiveScale() or 1)
						return (w or 0) * k > 80 or (h or 0) * k > 80
					end)
					if not (ok and big) then return true end
				end
			end
		end
	end
	return false
end

-- lugar vazio: clique duplo (dois cliques rápidos no mesmo ponto) marca ou desmarca
local lastClick
local function EmptyClick()
	local x, y = GetCursorPosition()
	local es = UIParent:GetEffectiveScale() or 1
	local now = GetTime()
	local l = lastClick
	if l and now - l.t <= 0.45 and (math.abs(x - l.x) + math.abs(y - l.y)) / es <= 12 then
		lastClick = nil
		return M.NavToggle()
	end
	lastClick = { t = now, x = x, y = y }
end
Mod.EmptyClick = EmptyClick

---------------------------------------------------------------------------
-- "Ir até...": seguir alguém do grupo
---------------------------------------------------------------------------
local groupButton, menu
local menuButtons = {}

local function GroupMembers()
	local out = {}
	if IsInRaid and IsInRaid() then
		for i = 1, (GetNumGroupMembers and GetNumGroupMembers() or 0) do
			local u = "raid" .. i
			if UnitExists(u) and not UnitIsUnit(u, "player") then out[#out + 1] = u end
		end
	else
		for i = 1, 4 do
			local u = "party" .. i
			if UnitExists(u) then out[#out + 1] = u end
		end
	end
	return out
end
Mod.GroupMembers = GroupMembers

-- o nome pode vir secreto: comparar daria erro
local function FollowUnit(unit)
	local name = PlainName(unit) or unit
	M.NavSet("grupo", { unit = unit, label = name })
	M.Print("seguindo %s.", name)
end
Mod.FollowUnit = FollowUnit

local function MenuButton(i)
	local b = menuButtons[i]
	if b then return b end
	b = CreateFrame("Button", nil, menu)
	b:SetHeight(18)
	b:SetPoint("TOPLEFT", 6, -6 - (i - 1) * 18)
	b:SetPoint("RIGHT", -6, 0)
	b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	b.text:SetPoint("LEFT", 4, 0)
	b.text:SetJustifyH("LEFT")
	b:SetScript("OnClick", function(self)
		menu:Hide()
		if self.action then self.action() end
	end)
	menuButtons[i] = b
	return b
end

local function ShowMenu()
	if not menu then
		menu = CreateFrame("Frame", "MagraoNavMenu", groupButton, "BackdropTemplate")
		menu:SetPoint("TOPLEFT", groupButton, "TOPRIGHT", 4, 0)
		menu:SetWidth(180)
		menu:SetFrameLevel(groupButton:GetFrameLevel() + 10)
		if menu.SetBackdrop then
			menu:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
			menu:SetBackdropColor(0, 0, 0, 0.92)
		end
		menu:Hide()
	end
	if menu:IsShown() then menu:Hide(); return end
	local items = {}
	for _, u in ipairs(GroupMembers()) do
		local unit = u
		local _, class = UnitClass(unit)
		if M.IsSecret(class) then class = nil end
		local cc = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
		local name = PlainName(unit) or unit
		items[#items + 1] = { text = cc and ("|c" .. (cc.colorStr or "ffffffff") .. name .. "|r") or name, action = function() FollowUnit(unit) end }
	end
	if #items == 0 then items[1] = { text = T("|cff9a9a9aVocê não está em grupo|r") } end
	items[#items + 1] = { text = T("|cffff6060Limpar destino|r"), action = function()
		M.NavClear("grupo"); M.NavClear("manual"); M.NavClear("quest")
	end }
	for i, it in ipairs(items) do
		local b = MenuButton(i)
		b.text:SetText(it.text)
		b.action = it.action
		b:Show()
	end
	for i = #items + 1, #menuButtons do menuButtons[i]:Hide() end
	menu:SetHeight(12 + #items * 18)
	menu:Show()
end
Mod.ShowMenu = ShowMenu
Mod.MenuItems = function() return menuButtons end

local function CreateGroupButton()
	local sc = Map.ScrollContainer
	groupButton = CreateFrame("Button", "MagraoNavGroupButton", Map, "UIPanelButtonTemplate")
	groupButton:SetSize(90, 22)
	groupButton:SetFrameStrata("HIGH")
	groupButton:SetFrameLevel(sc:GetFrameLevel() + 1000)
	groupButton:SetPoint("TOPLEFT", sc, "TOPLEFT", 248, -8)
	groupButton:SetText(T("Ir até..."))
	groupButton:SetScript("OnClick", ShowMenu)
	M.MapTip(groupButton, T("Seguir alguém do grupo"))
	groupButton:SetShown(Mod.db.botaoGrupo)
	M.LayoutMapButtons()
	Map:HookScript("OnShow", M.LayoutMapButtons)
	Map:HookScript("OnHide", function() if menu then menu:Hide() end end)
end

-- o membro seguido saiu do grupo (ou mudou de "partyN"): reencontra pelo nome
local function OnRoster()
	local e = entries.grupo
	if not e then return end
	if e.unit and UnitExists(e.unit) and (not e.name or PlainName(e.unit) == e.name) then return end
	for _, u in ipairs(GroupMembers()) do
		if e.name and PlainName(u) == e.name then e.unit = u; return end
	end
	M.NavClear("grupo")
	M.Print("%s não está mais no grupo.", e.name or "?")
end
Mod.OnRoster = OnRoster

---------------------------------------------------------------------------
-- Mortes do grupo: onde cada membro morreu (mapa-múndi e minimapa)
---------------------------------------------------------------------------
local deaths = {}    -- [nome] = { name, class, mapID, x, y, t }
local lastPos = {}   -- [nome] = { mapID, x, y } (última posição viva)
local wasDead = {}
Mod.deaths = deaths

local function UnitSpot(unit)
	local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit(unit)
	if not mapID then return nil end
	local ok, pos = pcall(C_Map.GetPlayerMapPosition, mapID, unit)
	if not (ok and pos) then return nil end
	local x, y = M.SafeXY(pos)
	if not x or M.IsSecret(x) or M.IsSecret(y) or (x == 0 and y == 0) then return nil end
	return mapID, x, y
end

local function CheckDeaths()
	if not Mod.db.mortesGrupo then return end
	local present = {}
	for _, unit in ipairs(GroupMembers()) do
		local okn, name = pcall(UnitName, unit)
		if okn and type(name) == "string" and not M.IsSecret(name) then
			present[name] = true
			local okd, dead = pcall(UnitIsDeadOrGhost, unit)
			dead = okd and dead == true
			local okg, ghost = pcall(UnitIsGhost, unit)
			ghost = okg and ghost == true
			if dead and not wasDead[name] then
				-- morreu agora: o corpo fica onde estava (fantasma já anda: usa a última posição viva)
				local mapID, x, y
				if not ghost then mapID, x, y = UnitSpot(unit) end
				if not mapID and lastPos[name] then mapID, x, y = lastPos[name][1], lastPos[name][2], lastPos[name][3] end
				local _, class = UnitClass(unit)
				deaths[name] = { name = name, class = class, mapID = mapID, x = x, y = y, t = time() }
				if Mod.db.mortesChat then
					local info = mapID and C_Map.GetMapInfo(mapID)
					if mapID and x then
						M.Print("|cffff4040%s morreu|r em %s (%.1f, %.1f).", name, info and info.name or "?", x * 100, y * 100)
					else
						M.Print("|cffff4040%s morreu.|r", name)
					end
				end
			elseif not dead then
				if deaths[name] then deaths[name] = nil end -- reviveu
				local mapID, x, y = UnitSpot(unit)
				if mapID then lastPos[name] = { mapID, x, y } end
			end
			wasDead[name] = dead
		end
	end
	-- saiu do grupo (ou passou meia hora): some
	for name, d in pairs(deaths) do
		if not present[name] or time() - d.t > 30 * 60 then deaths[name] = nil end
	end
	for name in pairs(wasDead) do if not present[name] then wasDead[name] = nil; lastPos[name] = nil end end
end
Mod.CheckDeaths = CheckDeaths

local function ClassColor(class)
	local cc = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
	return cc and ("|c" .. (cc.colorStr or "ffffffff")) or "|cffffffff"
end

local SKULL = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_8"
local mapPins, miniPins = {}, {}

local function DeathTooltip(self)
	local d = self.d
	if not d then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:AddLine(ClassColor(d.class) .. d.name .. "|r")
	local mins = math.floor((time() - d.t) / 60)
	GameTooltip:AddLine(mins < 1 and T("Morreu aqui agora há pouco") or (T("Morreu aqui há %d min")):format(mins), 1, 0.4, 0.4)
	if self.isMap then GameTooltip:AddLine(T("Clique: pôr a seta até o corpo"), 0.5, 0.8, 1) end
	GameTooltip:Show()
end

local function DeathPin(list, i, parent, size, isMap)
	local p = list[i]
	if p then return p end
	p = CreateFrame("Frame", nil, parent)
	p:SetSize(size, size)
	p:EnableMouse(true)
	if isMap and p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	p.isMap = isMap
	p.icon = p:CreateTexture(nil, "OVERLAY")
	p.icon:SetAllPoints()
	p.icon:SetTexture(SKULL)
	if isMap then
		p.label = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		local font = p.label:GetFont()
		if font then p.label:SetFont(font, 10, "OUTLINE") end
		p.label:SetPoint("TOP", p, "BOTTOM", 0, -1)
	end
	p:SetScript("OnEnter", DeathTooltip)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	list[i] = p
	return p
end

-- caveira do mapa sob o cursor (o clique do mapa põe a seta até o corpo)
function M.NavDeathUnderMouse()
	for _, p in ipairs(mapPins) do
		if p:IsShown() and p:IsMouseOver() and p.d then return p.d end
	end
end

local function UpdateDeathPins()
	-- mapa-múndi
	local n = 0
	if Mod.db.mortesGrupo and Map and Map:IsShown() then
		local c = Child()
		local shown = Map:GetMapID()
		local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
		if not s or s <= 0 then s = 1 end
		local placer = M.NewPlacer()
		for _, d in pairs(deaths) do
			if d.mapID and d.x then
				local x, y = TargetOnShown(d, shown)
				if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
					n = n + 1
					local p = DeathPin(mapPins, n, c, 20, true)
					p.d = d
					p:SetParent(c)
					p:SetFrameLevel(c:GetFrameLevel() + 905)
					p:SetScale(1 / s)
					p.label:SetText(ClassColor(d.class) .. d.name .. "|r")
					p:ClearAllPoints()
					p:SetPoint("CENTER", c, "TOPLEFT", x * w * s, -y * h * s)
					p:Show()
					M.PlaceLabel(placer, p.label, p)
				end
			end
		end
	end
	for i = n + 1, #mapPins do mapPins[i]:Hide() end
	-- minimapa
	local m = 0
	if Mod.db.mortesGrupo and Minimap and Minimap:IsVisible() and M.MinimapPoint then
		for _, d in pairs(deaths) do
			if d.mapID and d.x then
				local sx, sy, inMap, half = M.MinimapPoint(d.mapID, d.x, d.y)
				if sx then
					-- longe: fica na borda do minimapa, apontando a direção
					if not inMap then
						local len = math.sqrt(sx * sx + sy * sy)
						if len > 0 then sx, sy = sx / len * (half - 6), sy / len * (half - 6) end
					end
					m = m + 1
					local p = DeathPin(miniPins, m, Minimap, 14, false)
					p.d = d
					p:SetFrameLevel(Minimap:GetFrameLevel() + 6)
					p:SetAlpha(inMap and 1 or 0.7)
					p:ClearAllPoints()
					p:SetPoint("CENTER", Minimap, "CENTER", sx, sy)
					p:Show()
				end
			end
		end
	end
	for i = m + 1, #miniPins do miniPins[i]:Hide() end
end
Mod.UpdateDeathPins = UpdateDeathPins

---------------------------------------------------------------------------
-- Missões
---------------------------------------------------------------------------
function M.NavToQuestTurnIn(questID)
	questID = tonumber(questID)
	if not questID then return false end
	local a, b, c, d
	if M.QuestTurnInPoint then a, b, c, d = M.QuestTurnInPoint(questID) end
	local wp
	if type(a) == "table" then
		wp = { mapID = a.mapID or a[1], x = a.x or a[2], y = a.y or a[3], label = a.label or a.name or a[4] }
	elseif a then
		wp = { mapID = a, x = b, y = c, label = d }
	end
	if wp and wp.mapID and wp.x and wp.y then
		if wp.x > 1 or wp.y > 1 then wp.x, wp.y = wp.x / 100, wp.y / 100 end
		local title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(questID)
		wp.label = wp.label or title or (T("missão #") .. questID)
		if M.NavSet("quest", wp) then return true end
	end
	M.Print("local de entrega desconhecido para esta missão.")
	return false
end

local function SelectedQuest()
	if C_QuestLog.GetSelectedQuest then
		local id = C_QuestLog.GetSelectedQuest()
		if id and id > 0 then return id end
	end
	local idx = GetQuestLogSelection and GetQuestLogSelection()
	if idx and idx > 0 and GetQuestLogTitle then return select(8, GetQuestLogTitle(idx)) end
end

---------------------------------------------------------------------------
-- /caminho
---------------------------------------------------------------------------
local function Slash(msg)
	msg = (msg or ""):match("^%s*(.-)%s*$")
	local cmd, rest = msg:match("^(%S*)%s*(.-)$")
	cmd = (cmd or ""):lower()
	if cmd == "limpar" or cmd == "clear" then
		M.NavClear("manual"); M.NavClear("quest"); M.NavClear("grupo")
		M.Print("destino apagado.")
		return
	end
	if cmd == "missao" or cmd == "missão" or cmd == "quest" then
		local id = tonumber(rest) or SelectedQuest()
		if not id then M.Print("selecione uma missão no registro ou use |cffffd100/caminho missao <id>|r.") return end
		M.NavToQuestTurnIn(id)
		return
	end
	-- aceita "45 60", "45.5 60.2", "45,5 60,2" e "45, 60"
	local norm = msg:gsub(",%s+", " ")
	if norm:find("%s") then norm = norm:gsub(",", ".") else norm = norm:gsub(",", " ") end
	local x, y = norm:match("^([%d%.]+)%s+([%d%.]+)$")
	x, y = tonumber(x), tonumber(y)
	if x and y then
		if x > 1 or y > 1 then x, y = x / 100, y / 100 end
		local mapID = C_Map.GetBestMapForUnit("player")
		if not mapID or not MapToWorld(mapID, x, y) then M.Print("não foi possível achar sua zona atual.") return end
		local info = C_Map.GetMapInfo(mapID)
		M.NavSet("manual", { mapID = mapID, x = x, y = y, label = ("%s %.1f, %.1f"):format(info and info.name or "", x * 100, y * 100) })
		return
	end
	M.Print("uso: |cffffd100/caminho 45 60|r (zona atual), |cffffd100/caminho missao [id]|r, |cffffd100/caminho limpar|r. Ctrl + clique no mapa também marca.")
end
Mod.Slash = Slash

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
local initialized = false
local function InitMap()
	if initialized then return true end
	Map = WorldMapFrame
	if not Map or not Map.ScrollContainer or not Map.ScrollContainer.Child then return false end
	initialized = true
	local c = Child()
	lineHolder = CreateFrame("Frame", nil, c)
	lineHolder:SetSize(1, 1)
	lineHolder:SetPoint("TOPLEFT", c, "TOPLEFT", 0, 0)
	lineHolder:SetFrameLevel(c:GetFrameLevel() + 850)
	CreateMarker("manual")
	CreateMarker("quest")
	CreateGroupButton()
	-- clique = apertar e soltar sem arrastar
	local downX, downY
	Map.ScrollContainer:HookScript("OnMouseDown", function(_, button)
		if button == "LeftButton" then downX, downY = GetCursorPosition() end
	end)
	Map.ScrollContainer:HookScript("OnMouseUp", function(sc, button)
		if button == "RightButton" then
			-- botão direito em cima da marcação (ou de um ícone do mapa): apaga o destino
			if NearMark("manual") then M.NavClear("manual"); return end
			for src, m in pairs(markers) do
				if m:IsShown() and m:IsMouseOver() then M.NavClear(src); return end
			end
			if M.MapPOIRightClick then M.MapPOIRightClick() end
			return
		end
		if button ~= "LeftButton" then return end
		local x, y = GetCursorPosition()
		-- tolerância em pixels da interface (em telas grandes a mão treme mais pixels)
		local es = UIParent:GetEffectiveScale() or 1
		local moved = downX and (math.abs(x - downX) + math.abs(y - downY)) / es > 10
		downX, downY = nil, nil
		-- arrastou: só move o mapa
		if moved then lastClick = nil; return end
		if Mod.db.cliqueMapa and IsControlKeyDown and IsControlKeyDown() then MarkAtCursor(sc); return end
		-- caveira de alguém do grupo: seta até o corpo
		local dd = M.NavDeathUnderMouse and M.NavDeathUnderMouse()
		if dd then
			lastClick = nil
			M.NavSet("manual", { mapID = dd.mapID, x = dd.x, y = dd.y, label = (T("Corpo de %s")):format(dd.name) })
			return
		end
		local mapMod = M.byKey and M.byKey.mapa
		local icons = mapMod and mapMod.db.cliqueIcones
		-- ícone: um clique marca (ou desmarca, se já é o marcado)
		if M.QuestPinClick and M.QuestPinClick() then lastClick = nil; return end
		if icons and M.MapPOIClick and M.MapPOIClick() then lastClick = nil; return end
		if icons and NativeIconUnderCursor() then lastClick = nil; M.NavToggle(); return end
		-- lugar vazio: clique duplo marca ou desmarca (com o mapa aproximado ou numa
		-- zona; no continente inteiro, sem o mapa único, o clique abre a região)
		if Mod.db.cliqueSimples and not IsShiftKeyDown() and not IsAltKeyDown() then
			local info = C_Map.GetMapInfo(Map:GetMapID())
			local okm, minS = pcall(sc.GetScaleForMinZoom, sc)
			local cur = (sc.GetCanvasScale and sc:GetCanvasScale()) or sc.Child:GetScale()
			local zoomed = okm and minS and cur and cur > minS * 1.15
			local single = mapMod and mapMod.db.mapaContinuo and info and info.mapType == 2
			if (info and (info.mapType or 0) >= 3) or zoomed or single then EmptyClick() end
		end
	end)
	-- ícones do jogo que "engolem" o clique (voo, pontos de área, masmorra): marca também
	local hooked = setmetatable({}, { __mode = "k" })
	local pinDown
	-- todos os ícones do jogo no mapa (missão, entrada, voo, pontos de área...)
	local function HookPins()
		if not Map.pinPools then return end
		for template, pool in pairs(Map.pinPools) do
			if type(pool) == "table" and pool.EnumerateActive then
				local isMark = SKIP_PINS[template]
				for pin in pool:EnumerateActive() do
					-- só ícones que já pegam o clique sozinhos: pôr script de mouse num
					-- frame liga o mouse nele, e as camadas do tamanho do mapa (áreas
					-- exploradas, destaques) passariam a segurar o arraste e as dicas
					local okc, clicks = pcall(function()
						if pin.IsMouseClickEnabled then return pin:IsMouseClickEnabled() end
						return pin.IsMouseEnabled and pin:IsMouseEnabled()
					end)
					if not hooked[pin] and pin.HookScript and okc and clicks then
						hooked[pin] = true
						pcall(pin.HookScript, pin, "OnMouseDown", function(_, b) if b == "LeftButton" then pinDown = { GetCursorPosition() } end end)
						pcall(pin.HookScript, pin, "OnMouseUp", function(_, b)
							local mapMod = M.byKey and M.byKey.mapa
							if b ~= "LeftButton" then return end
							local x, y = GetCursorPosition()
							local es = UIParent:GetEffectiveScale() or 1
							local d = pinDown
							pinDown = nil
							if d and (math.abs(x - d[1]) + math.abs(y - d[2])) / es > 10 then return end
							if IsControlKeyDown and IsControlKeyDown() then return end
							-- o losango da sua marcação: clique duplo apaga (como no lugar vazio)
							if isMark then EmptyClick(); return end
							if mapMod and mapMod.db.cliqueIcones then M.NavToggle() end
						end)
					end
				end
			end
		end
	end
	local updater = CreateFrame("Frame", nil, Map.ScrollContainer)
	local acc, hookAcc = 0, 0
	updater:SetScript("OnUpdate", function(_, e)
		acc, hookAcc = acc + (e or 0), hookAcc + (e or 0)
		if hookAcc > 0.5 then hookAcc = 0; pcall(HookPins) end
		if acc < 0.05 then return end
		acc = 0
		UpdateMap()
	end)
	Mod.mapUpdater = updater
	if Map.OnMapChanged then hooksecurefunc(Map, "OnMapChanged", UpdateMap) end
	return true
end
Mod.InitMap = InitMap

function Mod:OnLoad()
	-- leva as opções antigas da seta (módulo Guias) uma única vez
	if not self.db.migrado then
		self.db.migrado = true
		local g = MagraoDB and MagraoDB.profile and MagraoDB.profile.guias
		if g then
			if g.seta == false then self.db.seta = false end
			if g.escalaSeta then self.db.escalaSeta = g.escalaSeta end
			if g.posSeta and not self.db.posSeta then self.db.posSeta = g.posSeta end
		end
	end
	CreateArrow()
	SLASH_MAGRAOCAMINHO1 = "/caminho"
	SlashCmdList.MAGRAOCAMINHO = Slash
	M:On("GROUP_ROSTER_UPDATE", OnRoster)
	-- mortes do grupo: confere a cada meio segundo; as caveiras acompanham o minimapa
	local dAcc, pAcc = 0, 0
	local deathTicker = CreateFrame("Frame")
	deathTicker:SetScript("OnUpdate", function(_, e)
		dAcc, pAcc = dAcc + (e or 0), pAcc + (e or 0)
		if dAcc >= 0.5 then dAcc = 0; pcall(CheckDeaths) end
		if pAcc >= 0.1 then pAcc = 0; pcall(UpdateDeathPins) end
	end)
	-- morreu: a seta amarela vai para o corpo; ao reviver volta o destino de antes
	M:On("PLAYER_DEAD", function()
		if not Mod.db.corpo then return end
		local mapID = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
		local pos = mapID and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(mapID, "player")
		local x, y
		x, y = M.SafeXY(pos)
		if not (x and (x ~= 0 or y ~= 0)) then return end
		local before = Personal()
		if before and before.source ~= "corpo" then Mod.beforeDeath = { source = before.source, wp = before.original } end
		M.NavSet("corpo", { mapID = mapID, x = x, y = y, label = T("Meu corpo") })
	end)
	local function Revived()
		if not entries.corpo or UnitIsDeadOrGhost("player") then return end
		M.NavClear("corpo")
		local b = Mod.beforeDeath
		Mod.beforeDeath = nil
		if b and b.wp then M.NavSet(b.source, b.wp) end
	end
	M:On("PLAYER_ALIVE", Revived)
	M:On("PLAYER_UNGHOST", Revived)
	M:On("USER_WAYPOINT_UPDATED", function()
		if syncing then return end
		local w = C_Map.GetUserWaypoint and C_Map.GetUserWaypoint()
		local e = entries.manual
		-- aviso atrasado de uma troca feita por nós: nada a fazer
		if w and SameWaypoint(w, e) then e.native = true; return end
		if not w and not (e and e.native) then return end
		syncing = true
		if w and w.uiMapID and w.position then
			-- marcador posto pelo próprio jogo (Ctrl + clique, link no chat)
			local info = C_Map.GetMapInfo(w.uiMapID)
			local ne = M.NavSet("manual", { mapID = w.uiMapID, x = w.position.x, y = w.position.y,
				label = ("%s %.1f, %.1f"):format(info and info.name or "", w.position.x * 100, w.position.y * 100) })
			if ne then ne.native = true end
		else
			-- você apagou o losango do jogo: apaga a marcação também
			M.NavClear("manual")
		end
		syncing = false
	end)
	if not InitMap() then
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then InitMap() end end)
		M:On("PLAYER_LOGIN", InitMap)
	end
end

function Mod:OnLogin()
	InitMap()
	local m = self.cdb and self.cdb.manual
	if m and m.mapID and m.x and m.y and not entries.manual then
		M.NavSet("manual", { mapID = m.mapID, x = m.x, y = m.y, label = m.label, pierDest = m.pierDest })
	end
end

function Mod:OnOptionChanged(key)
	if key == "escalaSeta" and arrow then arrow:SetScale(self.db.escalaSeta or 1) end
	if key == "botaoGrupo" and groupButton then groupButton:SetShown(self.db.botaoGrupo); M.LayoutMapButtons() end
	if key == "linha" then Refresh() end
	if key == "setaPessoal" then current = Pick(); Refresh() end
	if key == "escalaSeta" and personal then personal:SetScale(self.db.escalaSeta or 1) end
end

---------------------------------------------------------------------------
-- "Rastrear" do Dungeon Journal: lá ele só abre a lista de missões na tela. Aqui a
-- seta acompanha: pegar/entregar a missão mais perto e, sem nenhuma, a entrada.
-- Lemos só o que o outro addon deixa visível; dentro da masmorra não há seta.
---------------------------------------------------------------------------
do
	local known = {} -- masmorras que já estavam rastreadas na última olhada
	local mine, key -- a nossa marcação e o alvo dela
	local first = true

	local function InInstance()
		if not GetInstanceInfo then return false end
		local _, kind = GetInstanceInfo()
		return kind == "party" or kind == "raid"
	end
	local function Done(id)
		return C_QuestLog.IsQuestFlaggedCompleted and C_QuestLog.IsQuestFlaggedCompleted(id)
	end
	local function InLog(id)
		local i = C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetLogIndexForQuestID(id)
		return i and i > 0
	end
	local function Valid(spot)
		return type(spot) == "table" and spot.mapID and tonumber(spot.x) and tonumber(spot.y) and spot
	end

	-- onde ir agora por causa desta missão (nil = nada do lado de fora)
	local function QuestSpot(dj, quest)
		local id = quest.id
		if Done(id) then return end
		if InLog(id) then
			if not (C_QuestLog.IsComplete and C_QuestLog.IsComplete(id)) then return end
			return Valid(dj.TurnInSpotFor and dj.TurnInSpotFor(quest)), T("%s (entregar)")
		end
		-- cadeia: o primeiro passo que falta é o que se pega
		for _, step in ipairs(dj.QUEST_PREREQ_CHAINS and dj.QUEST_PREREQ_CHAINS[id] or {}) do
			if type(step) == "table" and step.id and not step.itemStep and not Done(step.id) then
				local d = dj.QUEST_PREREQ_DETAILS and dj.QUEST_PREREQ_DETAILS[step.id] or {}
				if InLog(step.id) then
					if not (C_QuestLog.IsComplete and C_QuestLog.IsComplete(step.id)) then return end
					return Valid(d.turninMap), T("%s (entregar)")
				end
				return Valid(d.map), T("%s (pegar)")
			end
		end
		if quest.startItem then return end
		return Valid(quest.startMap or (dj.QUEST_START_MAPS and dj.QUEST_START_MAPS[id])), T("%s (pegar)")
	end

	local function Candidates(dj, name)
		local dungeon, list = dj.DB[name], {}
		local faction = UnitFactionGroup("player")
		local level = UnitLevel("player")
		for _, quest in ipairs(dungeon.quests or {}) do
			if type(quest) == "table" and type(quest.id) == "number" and not quest.repeatable and not quest.hideFromMainList
				and (not quest.faction or quest.faction == "Both" or quest.faction == faction)
				and (InLog(quest.id) or not quest.requires or not level or level >= quest.requires) then
				local spot, fmt = QuestSpot(dj, quest)
				if spot then
					local title = dj.LocalizeQuestField and dj.LocalizeQuestField(quest.id, "name", quest.name) or quest.name
					list[#list + 1] = { mapID = spot.mapID, x = spot.x, y = spot.y, label = fmt:format(title or "?") }
				end
			end
		end
		local e = #list == 0 and Valid(dungeon.entrance)
		if e then list[1] = { mapID = e.mapID, x = e.x, y = e.y, label = (T("Entrada: %s")):format(dj.LocalizeDungeonName and dj.LocalizeDungeonName(name) or name) } end
		return list
	end

	local function Key(c) return c.mapID .. ":" .. c.x .. ":" .. c.y .. ":" .. c.label end

	-- fica no alvo atual enquanto ele valer (andando, a seta não fica trocando)
	local function Choose(list)
		local best, bestD
		for _, c in ipairs(list) do
			if Key(c) == key then return c end
			local wx, wy, inst = MapToWorld(c.mapID, c.x, c.y)
			local d = wx and M.NavDistance({ wx = wx, wy = wy, inst = inst }) or math.huge
			if not bestD or d < bestD then best, bestD = c, d end
		end
		return best
	end

	local function Release()
		if mine and entries.quest == mine then M.NavClear("quest") end
		mine, key = nil, nil
	end

	function Mod.DungeonJournalTick()
		local dj = _G.ForeverDungeonJournal_NS
		local db = _G.ForeverDungeonJournalCharacterDB
		if not (dj and dj.DB and db) then return end
		if not Mod.active or not Mod.db.setaDungeonJournal then Release(); known, first = {}, true; return end
		local now, newest = {}, nil
		local tracked = type(db.trackedDungeons) == "table" and db.trackedDungeons or {}
		for _, name in ipairs(tracked) do
			if dj.DB[name] then
				now[name] = true
				if not known[name] then newest = name end
			end
		end
		local clicked = newest and not first
		known, first = now, false
		if entries.corpo then return end -- morto: a seta está no corpo
		if InInstance() then Release(); return end
		-- você marcou outro destino por cima: a seta é sua até clicar em Rastrear de novo
		if mine and entries.quest ~= mine then
			local e = entries.quest
			if e and e.mapID .. ":" .. e.x .. ":" .. e.y .. ":" .. tostring(e.label) == key then
				mine, e.dungeon = e, mine.dungeon -- voltou depois de reviver
			else
				mine, Mod.djDungeon = nil, nil
			end
		end
		local name = clicked and newest or (mine and now[mine.dungeon] and mine.dungeon) or nil
		if not name then
			Release()
			-- ao entrar no jogo, ou ao parar de rastrear a anterior: só se a seta está livre
			if entries.manual or entries.quest or entries.grupo or (not newest and not Mod.djDungeon) then return end
			name = newest or tracked[#tracked]
			if not (name and now[name]) then Mod.djDungeon = nil; return end
		end
		if clicked then key = nil end
		local pick = Choose(Candidates(dj, name))
		if not pick then
			Release()
			if clicked then M.Print("Dungeon Journal: não sei onde ficam as missões nem a entrada desta masmorra.") end
			return
		end
		if not clicked and mine and Key(pick) == key then return end
		key = Key(pick)
		pick.keep, pick.dungeon = true, name
		mine = M.NavSet("quest", pick)
		if mine then
			mine.dungeon = name
			Mod.djDungeon = name
			M.Print((T("Dungeon Journal: seta em %s")):format(pick.label))
		end
	end

	local driver, acc = CreateFrame("Frame"), 0
	driver:SetScript("OnUpdate", function(_, elapsed)
		acc = acc + (elapsed or 0)
		if acc < 1 then return end
		acc = 0
		Mod.DungeonJournalTick()
	end)
end

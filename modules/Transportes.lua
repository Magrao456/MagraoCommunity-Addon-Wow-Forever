-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Zepelins e navios
-- O jogo não diz onde o zepelim está. Viajando nele, o addon guarda partida,
-- chegada, paradas e caminho; como a rota é um ciclo, calcula onde ele está agora.
local _, M = ...
local T = M.T

local Mod = M:NewModule("transportes", T("Zepelins e navios"), {
	enabled = true,
	gravar = true, mostrar = true, linha = true, avisar = true, compartilhar = false,
})
Mod.description = T("Aprende o horário dos zepelins e navios quando você viaja neles e mostra o ícone andando no mapa, com o tempo até o próximo.")

Mod.options = {
	{ type = "header", text = "No mapa" },
	{ type = "check", key = "mostrar", label = "Mostrar o zepelim e o navio andando no mapa" },
	{ type = "check", key = "linha", label = "Linha pontilhada da rota", indent = 20, requires = function() return Mod.db.mostrar end },
	{ type = "header", text = "Aprender" },
	{ type = "check", key = "gravar", label = "Gravar as viagens que eu faço", tip = "Guarda partida, chegada, duração, paradas e caminho, para todos os seus personagens. Uma ida e volta sem descer completa o horário." },
	{ type = "check", key = "avisar", label = "Avisar no chat o que foi gravado" },
	{ type = "text", text = " ", dynamic = function() return Mod.Summary() end },
	{ type = "button", label = "Esquecer os horários gravados", func = function() Mod.Forget() end },
	{ type = "header", text = "Compartilhar" },
	{ type = "check", key = "compartilhar", label = "Trocar horários com o grupo e a guilda", tip = "Manda só a rota e o horário para quem também usa o addon, nunca em combate. O horário recebido não apaga o que você mesmo aprendeu." },
	{ type = "text", text = "Perto da torre ou do porto, |cffffd100/magrao partiu|r marca que o transporte saiu agora. Reinício do servidor ou outra camada podem desacertar: a próxima viagem corrige." },
}

local DOCK = 60            -- parada comum, enquanto a de verdade não foi medida
local NEAR = 180           -- jardas até a torre para valer como partida ou chegada
local MAX_TRIP = 900       -- viagem mais longa que isso não é transporte
local STALE = 3 * 86400    -- horário mais velho que isso é só estimativa

local function Now() return (GetServerTime and GetServerTime()) or time() end
-- hora do servidor com fração, para o ícone não andar aos pulos
local baseS, baseT
local function FineNow()
	local s, t = Now(), GetTime()
	if not baseS or math.abs((s - baseS) - (t - baseT)) > 1.5 then baseS, baseT = s, t end
	return baseS + (t - baseT)
end

---------------------------------------------------------------------------
-- Rotas (dos portos do mapa): cada uma tem dois lados, 1 e 2
---------------------------------------------------------------------------
local routes -- chave -> { key, kind, sides = { { map, x, y, name }, {...} } }

local function FactionOK(f)
	return f == nil or f == "Neutral" or f == UnitFactionGroup("player")
end

local function BuildRoutes()
	routes = {}
	local piers = M.MapPOI and M.MapPOI.piers or {}
	for map, list in pairs(piers) do
		for _, e in ipairs(list) do
			for _, r in ipairs(e.routes or {}) do
				-- o bonde não tem caminho no mapa; cada par de mapas entra uma vez
				if r.mapID and r.mapID > map and e.transport ~= "tram" and FactionOK(e.faction) then
					for _, o in ipairs(piers[r.mapID] or {}) do
						for _, back in ipairs(o.routes or {}) do
							if back.mapID == map and (not back.dest or not e.name or back.dest:find(e.name, 1, true)) and (not r.dest or not o.name or r.dest:find(o.name, 1, true)) then
								local key = map .. "-" .. r.mapID
								routes[key] = routes[key] or { key = key, kind = e.transport == "zeppelin" and "zeppelin" or "ship",
									sides = { { map = map, x = e.x, y = e.y, name = e.name }, { map = r.mapID, x = o.x, y = o.y, name = o.name or r.dest } } }
							end
						end
					end
				end
			end
		end
	end
	return routes
end
function Mod.Routes()
	if routes then return routes end
	local r = BuildRoutes()
	-- cedo demais, o jogo ainda não disse a facção: não guarda a lista pela metade
	if not UnitFactionGroup("player") then routes = nil end
	return r
end

local function MapToWorld(map, x, y)
	if not C_Map.GetWorldPosFromMapPos then return nil end
	local ok, inst, v = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(x, y))
	if ok and v then return v.y, v.x, inst end
end

-- lugar da torre no mundo: wx, wy, continente
local function SidePos(side)
	if not side.wx then
		local wx, wy, inst = MapToWorld(side.map, side.x, side.y)
		if not wx then return nil end
		side.wx, side.wy, side.inst = wx, wy, inst
	end
	return side.wx, side.wy, side.inst
end
local function SideName(side) return M.PlaceName and M.PlaceName(side.name) or side.name or "?" end

-- caminho mais curto por zepelim ou navio de um continente a outro, com baldeação se
-- precisar. Vale mesmo com o módulo desligado: são só os portos do mapa.
-- Devolve o primeiro trecho { kind, from, to, wx, wy, inst, key, side, hops } ou nil
function M.TransportRoute(inst, px, py, toInst, tx, ty)
	if not (inst and toInst) or inst == toInst then return nil end
	local best
	local function Go(at, x, y, cost, hops, first, used)
		if hops >= 3 or (best and cost >= best.cost) then return end
		for key, r in pairs(Mod.Routes()) do
			if not used[key] then
				for i = 1, 2 do
					local ax, ay, ai = SidePos(r.sides[i])
					local bx, by, bi = SidePos(r.sides[3 - i])
					if ax and bx and ai == at and bi ~= at then
						local c = cost + math.sqrt((ax - x) ^ 2 + (ay - y) ^ 2) + 500 -- cada viagem custa tempo
						local leg = first or { kind = r.kind, from = SideName(r.sides[i]), to = SideName(r.sides[3 - i]), map = r.sides[i].map, wx = ax, wy = ay, inst = ai, key = key, side = i }
						if bi == toInst then
							local total = c + (tx and math.sqrt((bx - tx) ^ 2 + (by - ty) ^ 2) or 0)
							if not best or total < best.cost then best = { cost = total, leg = leg, hops = hops + 1 } end
						else
							used[key] = true
							Go(bi, bx, by, c, hops + 1, leg, used)
							used[key] = nil
						end
					end
				end
			end
		end
	end
	Go(inst, px, py, 0, 0, nil, {})
	if not best then return nil end
	best.leg.hops = best.hops
	return best.leg
end

-- este lugar do mundo tem zepelim ou navio? (masmorra e afins não)
function M.IsTransportLand(inst)
	for _, r in pairs(Mod.Routes()) do
		for i = 1, 2 do
			local _, _, si = SidePos(r.sides[i])
			if si ~= nil and si == inst then return true end
		end
	end
	return false
end

---------------------------------------------------------------------------
-- O que foi aprendido: MagraoDB.transportes[reino][rota]
-- { dur = { ida, volta }, dock = { parada no lado 1, no lado 2 }, path = { texto, texto },
--   anchor = hora de uma partida do lado 1, cycle, seen = quando foi visto }
---------------------------------------------------------------------------
local function Store()
	MagraoDB.transportes = MagraoDB.transportes or {}
	local realm = GetRealmName and GetRealmName() or ""
	MagraoDB.transportes[realm] = MagraoDB.transportes[realm] or {}
	return MagraoDB.transportes[realm]
end
local function Data(key, create)
	local s = Store()
	if create and not s[key] then s[key] = { dur = {}, dock = {}, path = {} } end
	return s[key]
end
Mod.Data = Data

-- horário pronto para usar: durações, paradas e ciclo, medidos ou estimados
local function Schedule(d)
	if not d or not d.anchor then return nil end
	local d1, d2 = d.dur[1] or d.dur[2], d.dur[2] or d.dur[1]
	if not d1 then return nil end
	-- a parada costuma ser igual nos dois lados
	local k1, k2 = d.dock[1] or d.dock[2] or DOCK, d.dock[2] or d.dock[1] or DOCK
	local full = d.cycle ~= nil or (d.dur[1] and d.dur[2] and (d.dock[1] or d.dock[2])) and true or false
	local cycle = d.cycle or (d1 + k2 + d2 + k1)
	-- o ciclo medido manda: a diferença vai para a parada do lado 1
	k1 = math.max(0, cycle - d1 - k2 - d2)
	return { d1 = d1, d2 = d2, k1 = k1, k2 = k2, cycle = cycle, anchor = d.anchor, full = full, exact = full and Now() - (d.seen or 0) < STALE,
		path = d.path or {}, seen = d.seen or 0 }
end

-- o próprio, se está completo e recente; senão o recebido do grupo ou da guilda
local function Best(key)
	local d = Data(key)
	if not d then return nil end
	local own, got = Schedule(d), Schedule(d.shared)
	local s = own
	if got and not (own and own.exact) and (not own or got.exact) then s = got; s.shared = true end
	if not s then return nil end
	if s.shared and d.path then s.path = d.path end
	return s
end
Mod.Best = Best

-- onde está agora: { at = lado } parado, ou { leg = 1|2, f = fração }; left = segundos até mudar
local function Phase(s, now)
	local t = (now - s.anchor) % s.cycle
	if t < s.d1 then return { leg = 1, f = t / s.d1, left = s.d1 - t } end
	t = t - s.d1
	if t < s.k2 then return { at = 2, left = s.k2 - t } end
	t = t - s.k2
	if t < s.d2 then return { leg = 2, f = t / s.d2, left = s.d2 - t } end
	return { at = 1, left = s.cycle - (now - s.anchor) % s.cycle }
end
Mod.Phase = Phase

-- segundos até a próxima partida e a próxima chegada num lado
local function NextAt(s, side, now)
	local t = (now - s.anchor) % s.cycle
	local leave = side == 1 and 0 or s.d1 + s.k2
	local arrive = side == 1 and s.d1 + s.k2 + s.d2 or s.d1
	return (leave - t) % s.cycle, (arrive - t) % s.cycle
end
Mod.NextAt = NextAt

local function Clock(sec)
	sec = math.max(0, math.floor(sec + 0.5))
	return ("%d:%02d"):format(math.floor(sec / 60), sec % 60)
end

function Mod.Summary()
	local out = {}
	for key, r in pairs(Mod.Routes()) do
		local d = Data(key)
		local s = d and Best(key)
		local state = T("ainda não sei")
		if s and s.exact then state = s.shared and T("recebido") or T("aprendido")
		elseif s or (d and (d.dur[1] or d.dur[2])) then state = T("só um trecho") end
		local color = s and s.exact and "|cff40ff40" or (state == T("ainda não sei") and "|cff909090" or "|cffffd100")
		out[#out + 1] = SideName(r.sides[1]) .. " - " .. SideName(r.sides[2]) .. ": " .. color .. state .. "|r" .. (s and s.exact and (" (" .. Clock(s.cycle) .. ")") or "")
	end
	table.sort(out)
	return table.concat(out, "\n")
end

function Mod.Forget()
	wipe(Store())
	M.Print("horários de zepelins e navios apagados.")
end

---------------------------------------------------------------------------
-- Aprender
---------------------------------------------------------------------------
local Share

-- partida vista num lado, na hora t
local function Departed(key, side, t)
	local d = Data(key, true)
	local s = Schedule(d)
	local a = t
	if side == 2 then
		if not s then
			d.dep2, d.seen = t, Now()
			return
		end
		a = t - s.d1 - s.k2
	end
	d.dep = d.dep or {}
	local old = d.dep[side]
	-- duas partidas do mesmo lado: a diferença é um número inteiro de ciclos
	if old and s and s.full and t > old then
		local n = math.floor((t - old) / s.cycle + 0.5)
		if n >= 1 and n <= 20 then
			local rest = math.abs((t - old) - n * s.cycle)
			if rest <= 3 + n then d.cycle = (t - old) / n end
		end
	end
	d.dep[side] = t
	d.anchor, d.seen = a, Now()
end

-- viagem completa: do lado 'side' para o outro
local function Arrived(key, side, t0, t1, path)
	local d = Data(key, true)
	local dur = t1 - t0
	if dur < 15 or dur > MAX_TRIP then return end
	local s = Schedule(d)
	-- duração bem diferente da guardada: as paradas e o ciclo velhos não valem mais
	if d.dur[side] and math.abs(d.dur[side] - dur) > 8 then d.dock, d.cycle, d.dep = {}, nil, nil end
	d.dur[side] = dur
	if path and path ~= "" then d.path[side] = path end
	d.arr = { side = 3 - side, t = t1 }
	if side == 1 then
		d.anchor = t0
	elseif not (s and s.full) or d.anchor == nil then
		d.anchor = t0 - (d.dock[2] or DOCK) - (d.dur[1] or dur)
	end
	d.seen = Now()
	if d.dur[1] and d.dur[2] and d.dock[1] and d.dock[2] and not d.cycle then
		d.cycle = d.dur[1] + d.dock[2] + d.dur[2] + d.dock[1]
	end
end

-- partiu: se chegou há pouco neste mesmo lado, a espera é a parada
local function Dock(key, side, t)
	local d = Data(key, true)
	if d.arr and d.arr.side == side and t - d.arr.t > 5 and t - d.arr.t < 300 then
		d.dock[side] = t - d.arr.t
		if d.dur[1] and d.dur[2] and d.dock[1] and d.dock[2] then
			d.cycle = d.dur[1] + d.dock[2] + d.dur[2] + d.dock[1]
		end
	end
	d.arr = nil
end

-- lados de rota perto de uma posição
local function Nearby(wx, wy, inst, limit)
	local out = {}
	for key, r in pairs(Mod.Routes()) do
		for i, side in ipairs(r.sides) do
			local sx, sy, si = SidePos(side)
			if sx and (not inst or not si or inst == si) then
				local dist = math.sqrt((sx - wx) ^ 2 + (sy - wy) ^ 2)
				if dist <= (limit or NEAR) then out[#out + 1] = { key = key, side = i, dist = dist } end
			end
		end
	end
	table.sort(out, function(a, b) return a.dist < b.dist end)
	return out
end
Mod.Nearby = Nearby

local trip                  -- { from = { lados perto }, t0, pts, still }
local last                  -- amostra anterior { wx, wy, inst, t }
local moving = 0            -- amostras seguidas levado por algo, parado

local function Announce(key, side)
	if not Mod.db.avisar then return end
	local r, s = Mod.Routes()[key], Best(key)
	local name = SideName(r.sides[side]) .. " -> " .. SideName(r.sides[3 - side])
	if s and s.exact then
		M.Print("viagem gravada: %s. Horário completo, ciclo de %s.", name, Clock(s.cycle))
	else
		M.Print("viagem gravada: %s (%s). Fique a bordo na volta para completar o horário.", name, Clock(Data(key).dur[side] or 0))
	end
end

local function Finish(t1, wx, wy, inst)
	local t = trip
	trip = nil
	for _, to in ipairs(Nearby(wx, wy, inst, NEAR * 1.5)) do
		for _, from in ipairs(t.from) do
			if from.key == to.key and from.side ~= to.side then
				local path = {}
				for _, p in ipairs(t.pts) do
					if p[1] <= t1 - t.t0 then path[#path + 1] = ("%.1f,%d,%.0f,%.0f"):format(p[1], p[2], p[3], p[4]) end
				end
				Dock(from.key, from.side, t.t0)
				Departed(from.key, from.side, t.t0)
				Arrived(from.key, from.side, t.t0, t1, table.concat(path, ";"))
				-- Cidade Baixa e Grom'gol ficam no mesmo continente.
				if M.MapArrival and Mod.Routes()[from.key].sides[1].inst == Mod.Routes()[from.key].sides[2].inst then M.MapArrival() end
				Announce(from.key, from.side)
				if Share then Share(from.key) end
				return true
			end
		end
	end
end

local function Speed()
	if not GetUnitSpeed then return 0 end
	local ok, v = pcall(GetUnitSpeed, "player")
	if not ok or M.IsSecret(v) then return nil end
	return v
end

-- chamada a cada meio segundo
function Mod.Sample()
	if not Mod.active or not Mod.db.gravar then trip, last = nil, nil return end
	local t = FineNow()
	local onTaxi = UnitOnTaxi and UnitOnTaxi("player")
	if (not M.IsSecret(onTaxi) and onTaxi) or (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then trip, last, moving = nil, nil, 0 return end
	if trip and t - trip.t0 > MAX_TRIP then trip = nil end
	local wy, wx, _, inst = M.SafeUnitPosition("player")
	local speed = Speed()
	if not wx or not speed then last, moving = nil, 0 return end
	local prev = last
	last = { wx = wx, wy = wy, inst = inst, t = t }
	if not prev or prev.inst ~= inst then moving = 0 return end
	local step = math.sqrt((wx - prev.wx) ^ 2 + (wy - prev.wy) ^ 2)
	local dt = math.max(0.5, t - prev.t)
	local carried = speed == 0 and step > 0.8 and step < 60 * dt
	if not trip then
		moving = carried and moving + 1 or 0
		if moving == 1 then Mod.startT, Mod.startX, Mod.startY = prev.t, prev.wx, prev.wy end
		-- levado por um segundo, partindo de perto de uma torre
		if moving >= 3 then
			moving = 0
			local from = Nearby(Mod.startX, Mod.startY, inst)
			if #from > 0 then
				-- chegou há pouco e já saiu de novo: a parada fica medida na hora
				for _, f in ipairs(from) do
					local d = Data(f.key)
					if d and d.arr and d.arr.side == f.side and Mod.startT - d.arr.t < 300 then
						Dock(f.key, f.side, Mod.startT)
						Departed(f.key, f.side, Mod.startT)
					end
				end
				trip = { from = from, t0 = Mod.startT, pts = { { 0, inst or 0, Mod.startX, Mod.startY } }, still = 0 }
			end
		end
		return
	end
	local p = trip.pts[#trip.pts]
	if step > 120 * dt then -- pulo no mesmo continente (pedra de regresso, portal): não é a viagem
		trip = nil
		return
	end
	if p[2] ~= (inst or 0) or (wx - p[3]) ^ 2 + (wy - p[4]) ^ 2 > 400 then
		trip.pts[#trip.pts + 1] = { t - trip.t0, inst or 0, wx, wy }
	end
	if speed > 0 then trip.still = 0 return end -- andando no convés: não dá para saber
	if step < 0.3 then
		trip.still = trip.still + 1
		if trip.still == 1 then trip.stopT = prev.t end
		if trip.still >= 6 then
			if not Finish(trip.stopT, wx, wy, inst) then trip = nil end -- desceu no caminho
		end
	else
		trip.still = 0
	end
end
function Mod.Trip() return trip end

-- /magrao partiu: o jogador viu o transporte sair da torre
function Mod.ManualDeparture()
	local wy, wx, _, inst = M.SafeUnitPosition("player")
	local near = wx and Nearby(wx, wy, inst, 300) or {}
	if #near == 0 then M.Print("chegue perto da torre do zepelim ou do porto.") return end
	local n = near[1]
	-- duas torres quase no mesmo lugar: não dá para saber qual saiu
	if near[2] and near[2].key ~= n.key and near[2].dist - n.dist < 15 then
		M.Print("há duas rotas aqui perto: chegue mais perto da que partiu.")
		return
	end
	local r = Mod.Routes()[n.key]
	Departed(n.key, n.side, FineNow())
	M.Print("partida marcada: %s.", SideName(r.sides[n.side]) .. " -> " .. SideName(r.sides[3 - n.side]))
	if Share then Share(n.key) end
end

---------------------------------------------------------------------------
-- Mapa
---------------------------------------------------------------------------
local Map
local function Child() return Map and Map.ScrollContainer and Map.ScrollContainer.Child end

local rects = {}
local function WorldToShown(wx, wy, inst, shown)
	local r = rects[shown]
	if r == nil then
		local l, t, cont = MapToWorld(shown, 0, 0)
		local rr, b = MapToWorld(shown, 1, 1)
		r = l and rr and l ~= rr and t ~= b and { l, t, rr, b, cont } or false
		rects[shown] = r
	end
	if not r or (inst and r[5] and inst ~= r[5]) then return nil end
	return (r[1] - wx) / (r[1] - r[3]), (r[2] - wy) / (r[2] - r[4])
end

local parsed = setmetatable({}, { __mode = "k" })
local function Path(s, leg, route)
	local text, reverse = s.path[leg], false
	if not text and s.path[3 - leg] then text, reverse = s.path[3 - leg], true end
	local cache = parsed[route] or {}
	parsed[route] = cache
	local c = cache[leg]
	if c and c.text == text and c.reverse == reverse then return c end
	c = { text = text, reverse = reverse }
	for a, b, x, y in (text or ""):gmatch("([%d%.]+),(%-?%d+),(%-?%d+),(%-?%d+)") do
		c[#c + 1] = { tonumber(a), tonumber(b), tonumber(x), tonumber(y) }
	end
	if reverse and #c > 0 then
		local n, total, r = #c, c[#c][1], {}
		for i = n, 1, -1 do r[#r + 1] = { total - c[i][1], c[i][2], c[i][3], c[i][4] } end
		for i = 1, n do c[i] = r[i] end
	end
	-- sem caminho gravado: linha reta de torre a torre
	if #c < 2 then
		for i = 1, #c do c[i] = nil end
		local x1, y1, i1 = SidePos(route.sides[leg])
		local x2, y2, i2 = SidePos(route.sides[3 - leg])
		if x1 and x2 then
			c[1] = { 0, i1, x1, y1 }
			c[2] = { 1, i2, x2, y2 }
		end
	end
	cache[leg] = c
	return c
end

-- posição no mundo: wx, wy, continente
local function Where(s, route, ph)
	if ph.at then return SidePos(route.sides[ph.at]) end
	local p = Path(s, ph.leg, route)
	local n = #p
	if n < 2 then return nil end
	local t = ph.f * p[n][1]
	for i = 1, n - 1 do
		local a, b = p[i], p[i + 1]
		if t <= b[1] or i == n - 1 then
			local f = b[1] > a[1] and math.max(0, math.min(1, (t - a[1]) / (b[1] - a[1]))) or 1
			-- tela de carregamento entre os continentes: some de um e aparece no outro
			if a[2] ~= b[2] then
				local e = f < 0.5 and a or b
				return e[3], e[4], e[2]
			end
			return a[3] + (b[3] - a[3]) * f, a[4] + (b[4] - a[4]) * f, a[2]
		end
	end
end
Mod.Where = Where

local icons, dots = {}, {}
local holder
local TEX = { zeppelin = "Interface\\AddOns\\MagraoCommunityAddon\\media\\pier_zeppelin_orc", ship = "Interface\\AddOns\\MagraoCommunityAddon\\media\\vessel_ship" }

-- Atualize apenas a dica que ainda pertence ao ícone sob o mouse.
function M.RefreshTransportTip(frame)
	if frame.nextTip and GetTime() >= frame.nextTip then
		frame.nextTip = nil
		if GameTooltip:IsOwned(frame) then frame:GetScript("OnEnter")(frame) end
	end
end

local function Icon(key)
	local f = icons[key]
	if f then return f end
	f = CreateFrame("Frame", nil, holder)
	f:SetSize(22, 22)
	f:EnableMouse(true)
	if f.SetMouseClickEnabled then f:SetMouseClickEnabled(false) end
	f.tex = f:CreateTexture(nil, "OVERLAY")
	f.tex:SetAllPoints()
	f.tex:SetTexture(TEX[Mod.Routes()[key].kind])
	f:SetScript("OnEnter", function(self)
		local r, s = Mod.Routes()[key], Best(key)
		if not s then return end
		local ph = Phase(s, FineNow())
		local from = ph.at or ph.leg
		local dest = SideName(r.sides[3 - from])
		local eta = ph.left + (ph.at and (from == 1 and s.d1 or s.d2) or 0)
		self.nextTip = GetTime() + 0.5
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine((r.kind == "zeppelin" and T("Zepelim para") or T("Navio para")) .. " " .. dest, 1, 0.82, 0)
		if ph.at then
			GameTooltip:AddLine((T("Em %s, parte em %s")):format(SideName(r.sides[ph.at]), Clock(ph.left)), 1, 1, 1)
		else
			GameTooltip:AddLine(SideName(r.sides[ph.leg]) .. " -> " .. SideName(r.sides[3 - ph.leg]), 1, 1, 1)
		end
		GameTooltip:AddLine((T("Chega em %s")):format((s.exact and "" or "~") .. Clock(eta)), 1, 1, 1)
		if not s.exact then GameTooltip:AddLine(T("Horário estimado"), 1, 0.82, 0)
		elseif s.shared then GameTooltip:AddLine(T("Horário recebido do grupo ou da guilda."), 0.6, 0.8, 1) end
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function(self) self.nextTip = nil; GameTooltip:Hide() end)
	icons[key] = f
	return f
end

-- para a seta: está na torre?, segundos até chegar ou partir, horário certo? (nil = não sei)
function M.TransportWait(key, side)
	if not Mod.active then return nil end
	local s = Best(key)
	if not s then return nil end
	local now = FineNow()
	local leave, arrive = NextAt(s, side, now)
	local here = Phase(s, now).at == side
	return here, here and leave or arrive, s.exact
end

-- A marca aponta para o embarque. O tempo até o destino inclui espera,
-- parada e o trecho correto (a duração de volta pode ser diferente).
function M.TransportPierStatus(map, destMap, short)
	if not Mod.active or not map or not destMap then return end
	local key = math.min(map, destMap) .. "-" .. math.max(map, destMap)
	local r = Mod.Routes()[key]
	if not r then return end
	local s = Best(key)
	if not s then
		return short and T("Sem horário gravado") or T("Horário: ainda não sei. Viaje uma vez para aprender.")
	end
	local side = r.sides[1].map == map and 1 or 2
	local now = FineNow()
	local ph = Phase(s, now)
	local leave, arrive = NextAt(s, side, now)
	local function timer(sec) return (s.exact and "|cff40ff40" or "|cffffd100~") .. Clock(sec) .. "|r" end
	local line = ph.at == side and (T("Está aqui, parte em") .. " " .. timer(leave))
		or (T("Próximo chega em") .. " " .. timer(arrive))
	if short then return line end
	if ph.at ~= side then line = line .. " · " .. (T("Parte em %s")):format(timer(leave)) end
	local eta = leave + (side == 1 and s.d1 or s.d2)
	return line .. "\n" .. (T("Chegada a %s em %s")):format(SideName(r.sides[3 - side]), timer(eta))
end

function M.TransportPierLines(tt, map, destMap)
	local status = M.TransportPierStatus(map, destMap)
	if status then tt:AddLine(status, 1, 1, 1, true) end
end

local drawn = {}
local function DrawLines(w, h, s, shown)
	local stamp = table.concat({ shown, math.floor(w), ("%.4f"):format(s), drawn.gen or 0, Mod.db.linha and 1 or 0 }, ":")
	if drawn.stamp == stamp then return end
	drawn.stamp = stamp
	local n = 0
	for key, r in pairs(Mod.Routes()) do
		local sch = Mod.db.linha and Best(key)
		if sch then
			local p = Path(sch, (sch.path[1] or not sch.path[2]) and 1 or 2, r)
			for i = 1, #p - 1 do
				local a, b = p[i], p[i + 1]
				local ax, ay = WorldToShown(a[3], a[4], a[2], shown)
				local bx, by = WorldToShown(b[3], b[4], b[2], shown)
				if a[2] == b[2] and ax and bx then
					local len = math.sqrt(((bx - ax) * w * s) ^ 2 + ((by - ay) * h * s) ^ 2)
					local steps = math.max(1, math.min(40, math.floor(len / 14)))
					for k = 0, steps - 1 do
						local x, y = ax + (bx - ax) * k / steps, ay + (by - ay) * k / steps
						if n < 500 and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
							n = n + 1
							local d = dots[n]
							if not d then
								d = holder:CreateTexture(nil, "ARTWORK")
								d:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
								d:SetSize(4, 4)
								dots[n] = d
							end
							d:ClearAllPoints()
							d:SetPoint("CENTER", holder, "TOPLEFT", x * w * s, -y * h * s)
							d:SetVertexColor(0.75, 0.6, 1, 0.55)
							d:Show()
						end
					end
				end
			end
		end
	end
	for i = n + 1, #dots do dots[i]:Hide() end
	drawn.n = n
end
function Mod.DotCount() return drawn.n or 0 end

local function HideAll()
	for _, f in pairs(icons) do f:Hide() end
	for _, d in ipairs(dots) do d:Hide() end
	drawn.stamp, drawn.n = nil, 0
end

local lineAcc = 0
function Mod.Position(elapsed)
	local c = Child()
	if not c or not Map:IsShown() then return end
	local shown = Map:GetMapID()
	local info = shown and C_Map.GetMapInfo(shown)
	if not (Mod.active and Mod.db.mostrar) or not info or (info.mapType or 0) < 2 then HideAll() return end
	if not holder then
		holder = CreateFrame("Frame", nil, c)
		holder:SetSize(1, 1)
		holder:SetPoint("TOPLEFT", c, "TOPLEFT")
		-- O veículo parado não deve cobrir a dica nem o clique da torre.
		holder:SetFrameLevel(c:GetFrameLevel() + 690)
	end
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	holder:SetScale(1 / s)
	lineAcc = lineAcc + (elapsed or 1)
	if lineAcc > 1 then lineAcc = 0; drawn.gen = (drawn.gen or 0) + (drawn.dirty and 1 or 0); drawn.dirty = nil end
	DrawLines(w, h, s, shown)
	local now = FineNow()
	for key, r in pairs(Mod.Routes()) do
		local sch = Best(key)
		local x, y
		if sch then
			local wx, wy, inst = Where(sch, r, Phase(sch, now))
			if wx then x, y = WorldToShown(wx, wy, inst, shown) end
		end
		if x and x >= 0 and x <= 1 and y >= 0 and y <= 1 then
			local f = Icon(key)
			f:ClearAllPoints()
			f:SetPoint("CENTER", holder, "TOPLEFT", x * w * s, -y * h * s)
			f:SetAlpha(sch.exact and 1 or 0.6)
			f:Show()
			if f.nextTip then M.RefreshTransportTip(f) end
		elseif icons[key] then
			icons[key]:Hide()
		end
	end
end
function Mod.IconOf(key) return icons[key] end

---------------------------------------------------------------------------
-- Compartilhar com grupo e guilda
---------------------------------------------------------------------------
local PREFIX = "MagraoZep"
local sentAt = {}
local function Num(v) return v and ("%.1f"):format(v) or "" end

local function Send(text)
	local send = C_ChatInfo and C_ChatInfo.SendAddonMessage or SendAddonMessage
	if not send or InCombatLockdown() then return end
	if IsInGroup and IsInGroup() then
		local inst = LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE)
		pcall(send, PREFIX, text, inst and "INSTANCE_CHAT" or (IsInRaid and IsInRaid()) and "RAID" or "PARTY")
	end
	if IsInGuild and IsInGuild() then pcall(send, PREFIX, text, "GUILD") end
end

-- só o que você mesmo aprendeu (o recebido não é repassado)
function Share(key, force)
	if not Mod.active or not Mod.db.compartilhar then return end
	local s = Schedule(Data(key))
	if not s or not s.exact then return end
	if not force and sentAt[key] and GetTime() - sentAt[key] < 60 then return end
	sentAt[key] = GetTime()
	Send(table.concat({ "1", key, Num(s.anchor), Num(s.d1), Num(s.d2), Num(s.k1), Num(s.k2), Num(s.cycle), Num(s.seen) }, ";"))
end
local function ShareAll() for key in pairs(Mod.Routes()) do Share(key) end end
Mod.Share = function(key) Share(key, true) end

function Mod.Receive(prefix, text, sender)
	if not Mod.active or not Mod.db.compartilhar then return end
	if M.IsSecret(prefix) or M.IsSecret(text) or M.IsSecret(sender) then return end
	if prefix ~= PREFIX or type(text) ~= "string" or #text > 200 then return end
	local me = UnitName("player")
	if type(sender) == "string" and not M.IsSecret(me) and (sender:match("^[^%-]+")) == me then return end
	local f = {}
	for v in (text .. ";"):gmatch("([^;]*);") do f[#f + 1] = v end
	if f[1] ~= "1" or #f ~= 9 or not Mod.Routes()[f[2]] then return end
	local v = {}
	for i = 3, 9 do
		v[i] = tonumber(f[i])
		if not v[i] or v[i] ~= v[i] then return end
	end
	local anchor, d1, d2, k1, k2, cycle, seen = v[3], v[4], v[5], v[6], v[7], v[8], v[9]
	if d1 < 15 or d1 > MAX_TRIP or d2 < 15 or d2 > MAX_TRIP or k1 < 0 or k1 > 600 or k2 < 0 or k2 > 600 then return end
	if math.abs(cycle - (d1 + d2 + k1 + k2)) > 5 then return end
	local now = Now()
	if seen > now + 60 or now - seen > STALE or math.abs(now - anchor) > 2 * STALE then return end
	local d = Data(f[2], true)
	if d.shared and (d.shared.seen or 0) >= seen then return end
	d.shared = { dur = { d1, d2 }, dock = { k1, k2 }, path = {}, anchor = anchor, cycle = cycle, seen = seen }
end

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
local initialized
local function Init()
	if initialized then return true end
	Map = WorldMapFrame
	if not (Map and Map.ScrollContainer and Map.ScrollContainer.Child) then return false end
	initialized = true
	local f = CreateFrame("Frame", nil, Map.ScrollContainer)
	f:SetScript("OnUpdate", function(_, e) Mod.Position(e) end)
	return true
end

function Mod:OnOptionChanged()
	drawn.stamp = nil
	if not self.db.mostrar then HideAll() end
end

function Mod:OnLoad()
	if not Init() then
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then Init() end end)
	end
	local acc = 0
	CreateFrame("Frame"):SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.5 then return end
		acc = 0
		drawn.dirty = true
		Mod.Sample()
	end)
	if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX) end
	M:On("CHAT_MSG_ADDON", function(_, prefix, text, _, sender) Mod.Receive(prefix, text, sender) end)
	M:On("GROUP_JOINED", function() C_Timer.After(5, ShareAll) end)
end

function Mod:OnLogin()
	Init()
	C_Timer.After(15, ShareAll)
end

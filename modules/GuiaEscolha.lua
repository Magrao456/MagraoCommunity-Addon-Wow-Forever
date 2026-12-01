-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Escolher a guia certa para quem já fez parte do caminho
-- Dá uma nota a cada guia pelo que você ainda tem para fazer nela (o jogo lembra as
-- missões feitas) e acha o passo em que vale a pena entrar. Só lê: não muda a lista.
local _, M = ...
local T = M.T
local Mod = M.byKey.guias
local A = {}
Mod.Analise = A

local CLASS = select(2, UnitClass("player"))
local RACE = select(2, UnitRace("player"))

---------------------------------------------------------------------------
-- Leitura leve da guia: só onde cada missão aparece (sem montar os passos)
---------------------------------------------------------------------------
-- { { id, passo, "accept"|"turnin", mapa }, ... } na ordem da guia
local function Read(g)
	if g.resumo then return g.resumo end
	local out, step, ok, map = {}, 0, false, nil
	local block -- o passo inteiro pode não valer (masmorra, modo hardcore)
	local function Close()
		if block and ok then for _, e in ipairs(block) do out[#out + 1] = e end end
	end
	for raw in g.text:gmatch("[^\r\n]+") do
		local line = raw:match("^%s*(.-)%s*$")
		if line:match("^step") then
			Close()
			step, block = step + 1, {}
			ok = Mod.Pass(line:match("<<%s*(.-)%s*$"))
		elseif block and line ~= "" then
			if line:match("^%.dungeon") or line:match("^%.itemStat") or (line:match("^#hardcore") and not Mod.db.hardcore) or (line:match("^#softcore") and Mod.db.hardcore) then
				ok = false
			end
			local where = line:match("^%.goto%s+([^,]+),")
			if where then
				map = tonumber(where:match("^(%d+)")) or Mod.MapByName(where) or map
				-- o destino pode vir depois da missão no mesmo passo
				for _, e in ipairs(block) do e.map = e.map or map end
			end
			local cmd, id = line:match("^%.(%a+)%s+(%-?%d+)")
			if cmd == "accept" or cmd == "turnin" then
				local filt = line:match("<<%s*([^%-]-)%s*$") or line:match("<<%s*(.-)%s*%-%-")
				id = math.abs(tonumber(id))
				if Mod.Pass(filt) then block[#block + 1] = { id = id, step = step, cmd = cmd, map = map } end
			end
		end
	end
	Close()
	g.resumo = out
	return out
end
A.Read = Read

---------------------------------------------------------------------------
-- Estado de cada missão para este personagem
---------------------------------------------------------------------------
local function Each(list, fn)
	for p in (list or ""):gmatch("%d+") do
		local r = fn(tonumber(p))
		if r ~= nil then return r end
	end
end

local function GrayBelow(level)
	local range = (UnitQuestTrivialLevelRange and UnitQuestTrivialLevelRange("player")) or (GetQuestGreenRange and GetQuestGreenRange("player"))
	if M.IsSecret(range) or type(range) ~= "number" then range = 8 end
	return level - range
end

-- "feita", "diario", "nunca", "cinza", "depois" (falta nível), "presa" (falta outra
-- missão, que não está nesta guia) ou "falta"
local function State(id, inGuide, level)
	if Mod.TurnedIn(id) then return "feita" end
	if Mod.OnQuest(id) then return "diario" end
	local q = M.QuestDB and M.QuestDB[id]
	if not q then return "falta" end
	local fac = UnitFactionGroup("player")
	if (q[3] == "H" and fac ~= "Horde") or (q[3] == "A" and fac ~= "Alliance") then return "nunca" end
	if M.QuestMaskOK and not M.QuestMaskOK(q) then return "nunca" end
	-- escolheu outra do mesmo grupo: esta não abre mais
	if Each(q[14], function(p) if Mod.TurnedIn(p) then return true end end) then return "nunca" end
	if (q[13] or 0) > 0 and level > q[13] then return "nunca" end
	if (q[1] or 0) > 0 and q[1] < GrayBelow(level) then return "cinza" end
	if (q[2] or 0) > level + 2 then return "depois" end
	local function Open(p) return Mod.TurnedIn(p) or Mod.OnQuest(p) or inGuide[p] end
	local blocked
	Each(q[7], function(p) if not Open(p) then blocked = p return true end end)
	if not blocked and (q[8] or "") ~= "" then
		local any = Each(q[8], function(p) if Open(p) then return true end end)
		if not any then blocked = Each(q[8], function(p) return p end) end
	end
	if blocked then return "presa", blocked end
	return "falta"
end
A.State = State

---------------------------------------------------------------------------
-- Ponto de entrada
---------------------------------------------------------------------------
local WINDOW = 10 -- missões olhadas à frente
-- um trecho "ainda serve" quando pelo menos metade das próximas missões falta; assim
-- uma missão esquecida lá atrás não manda você de volta para o começo
local function Entry(accepts)
	local first
	for i, e in ipairs(accepts) do
		if e.state == "falta" then
			first = first or e
			local n, left = 0, 0
			for k = i, math.min(#accepts, i + WINDOW - 1) do
				local s = accepts[k].state
				if s ~= "nunca" and s ~= "depois" then
					n = n + 1
					if s == "falta" or s == "diario" then left = left + 1 end
				end
			end
			if n > 0 and left / n >= 0.5 then return e, first end
		end
	end
	return first, first
end

-- região em que cada raça nasce e sobe até o 14
local HOME = {
	Orc = { 1411, 1413, 1454 }, Troll = { 1411, 1413, 1454 }, Tauren = { 1412, 1413, 1456 },
	Scourge = { 1420, 1421, 1458 }, Undead = { 1420, 1421, 1458 },
}
local function AtHome(map)
	local home = HOME[RACE or ""]
	if not home and type(RACE) == "string" and RACE:lower():find("skyborne", 1, true) then home = { 2521, 1413 } end
	if not home or not map then return true end
	for _, id in ipairs(home) do if id == map then return true end end
	return false
end

local function Continent(map)
	local id, guard = map, 0
	while id and id > 0 and guard < 6 do
		local info = C_Map.GetMapInfo(id)
		if not info then return nil end
		if info.mapType == 2 then return id end
		id, guard = info.parentMapID, guard + 1
	end
end

---------------------------------------------------------------------------
-- Nota da guia
---------------------------------------------------------------------------
-- { g, score, why = { {texto, pontos}, ... }, total, left, done, log, entry = { step, id, map } }
function A.Score(g)
	local level = UnitLevel("player") or 1
	local r = { g = g, score = 0, why = {}, total = 0, left = 0, done = 0, log = 0, gray = 0, blocked = 0, xp = 0 }
	local function Add(text, pts)
		r.score = r.score + pts
		r.why[#r.why + 1] = { text, pts }
	end
	if g.defaultfor and not Mod.Pass(g.defaultfor) then
		Add(T("é de outra raça ou classe"), -200)
		return r
	end
	-- nível
	local pts
	if level >= g.lo and level < g.hi then pts = 40
	elseif level == g.hi then pts = 25
	elseif level < g.lo then pts = 40 - 9 * (g.lo - level)
	else pts = 40 - 14 * (level - g.hi) end
	Add((T("nível %d-%d, você é %d")):format(g.lo, g.hi, level), pts)
	-- missões
	local list, inGuide = Read(g), {}
	for _, e in ipairs(list) do if e.cmd == "accept" then inGuide[e.id] = true end end
	local accepts, seen = {}, {}
	for _, e in ipairs(list) do
		if e.cmd == "accept" and not seen[e.id] then
			seen[e.id] = true
			local state, need = State(e.id, inGuide, level)
			accepts[#accepts + 1] = { id = e.id, step = e.step, map = e.map, state = state, need = need }
			if state ~= "nunca" then r.total = r.total + 1 end
			if state == "feita" then r.done = r.done + 1
			elseif state == "diario" then r.log = r.log + 1
			elseif state == "cinza" then r.gray = r.gray + 1
			elseif state == "presa" then r.blocked = r.blocked + 1; r.needID = r.needID or need
			elseif state == "falta" then r.left = r.left + 1 end
			if state == "falta" or state == "diario" then r.xp = r.xp + ((M.QuestDBXP and M.QuestDBXP(e.id)) or 0) end
		end
	end
	if r.total > 0 then
		Add((T("%d de %d missões ainda servem")):format(r.left + r.log, r.total), math.floor(25 * (r.left + r.log) / r.total + 0.5))
	end
	local need = UnitXPMax("player") or 0
	if not M.IsSecret(need) and type(need) == "number" and need > 0 and r.xp > 0 then
		Add((T("pode render %.1f níveis de XP")):format(r.xp / need), math.min(15, math.floor(r.xp / need * 5 + 0.5)))
	end
	if r.log > 0 then Add((T("%d missões dela já estão no seu diário")):format(r.log), math.min(15, r.log * 3)) end
	-- entrada
	local e, first = Entry(accepts)
	if not e then
		-- nada novo para pegar: só se tiver o que entregar
		for _, a in ipairs(accepts) do if a.state == "diario" then e = a break end end
	end
	r.accepts = accepts
	if e then r.entry = { step = e.step, id = e.id, map = e.map } end
	r.behind = {}
	for _, a in ipairs(accepts) do
		if e and a.step < e.step and a.state == "falta" then r.behind[#r.behind + 1] = a.id end
	end
	if r.total > 0 and r.left + r.log == 0 then Add(T("nada mais para fazer nela"), -60) end
	if Mod.IsFinished(g) then Add(T("você já concluiu esta guia"), -100) end
	-- lugar
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if M.IsSecret(here) then here = nil end
	if r.entry and r.entry.map and here then
		if r.entry.map == here then Add(T("começa na zona onde você está"), 8)
		elseif Continent(r.entry.map) ~= nil and Continent(r.entry.map) == Continent(here) then Add(T("começa no mesmo continente"), 3)
		else Add(T("começa em outro continente"), -4) end
	end
	-- até o 14, na região da raça
	if level <= 14 and g.lo <= 14 then
		if r.entry and not AtHome(r.entry.map) then Add(T("fora da região da sua raça"), -25)
		elseif g.defaultfor then Add(T("é da região da sua raça"), 6) end
	end
	if g.alt then Add(T("rota alternativa (Sendas do Rio)"), -6) end
	return r
end

-- confere a entrada no motor da guia: um desvio dela pode levar mais para a frente.
-- Só para as primeiras colocadas, porque monta a guia inteira.
function A.Resolve(r)
	if not r.entry or r.resolved then return r end
	r.resolved = true
	local at = Mod.Landing(r.g, r.entry.step)
	if at == r.entry.step then return r end
	r.entry = { step = at, map = r.entry.map }
	r.behind = {}
	for _, a in ipairs(r.accepts) do
		if a.state == "falta" or a.state == "diario" then
			if a.step >= at then
				r.entry.id, r.entry.map = a.id, a.map or r.entry.map
				break
			elseif a.state == "falta" then r.behind[#r.behind + 1] = a.id end
		end
	end
	return r
end

-- da melhor para a pior; só as que fazem sentido para o nível
function A.Rank()
	local level = UnitLevel("player") or 1
	local out = {}
	for _, g in ipairs(Mod.Registry()) do
		if level >= g.lo - 3 and level <= g.hi + 2 then
			local r = A.Score(g)
			if r.score > -50 then out[#out + 1] = r end
		end
	end
	table.sort(out, function(a, b)
		if a.score ~= b.score then return a.score > b.score end
		return a.g.order < b.g.order
	end)
	return out
end

---------------------------------------------------------------------------
-- Comandos: /magrao guia analisar, entrar, desfazer
---------------------------------------------------------------------------
local function QuestName(id)
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(id)
	if M.IsSecret(t) then t = nil end
	local q = M.QuestDB and M.QuestDB[id]
	return (t and t ~= "" and t) or (q and q[11]) or ("#" .. id)
end
local function MapName(map)
	local info = map and C_Map.GetMapInfo(map)
	return info and info.name and ((M.PlaceName and M.PlaceName(info.name)) or info.name) or "?"
end

function A.Report()
	local rank = A.Rank()
	if #rank == 0 then M.Print("nenhuma guia serve para o seu nível.") return end
	M.Print("análise das guias (nível %d):", UnitLevel("player") or 1)
	for i = 1, math.min(3, #rank) do
		local r = A.Resolve(rank[i])
		M.Print("%s |cffffd100%s|r: nota %d · feitas %d, no diário %d, faltam %d, cinzas %d, presas %d", i .. ".", r.g.name, r.score, r.done, r.log, r.left, r.gray, r.blocked)
		local why = {}
		for _, w in ipairs(r.why) do why[#why + 1] = w[1] .. " (" .. (w[2] >= 0 and "+" or "") .. w[2] .. ")" end
		M.Print("   %s", table.concat(why, "; "))
		if r.entry then M.Print("   entrar no passo %d: %s, em %s", r.entry.step, r.entry.id and QuestName(r.entry.id) or "-", MapName(r.entry.map)) end
		if r.entry and #r.behind > 0 then M.Print("   ficam para trás %d missões soltas (ex.: %s)", #r.behind, QuestName(r.behind[1])) end
		if r.needID then M.Print("   algumas esperam outra missão: %s", QuestName(r.needID)) end
	end
	local cur = Mod:RecommendedGuide()
	M.Print("a recomendação de hoje é: %s", cur or "-")
	M.Print("para começar pela primeira no ponto certo: |cffffd100/magrao guia entrar|r. Para voltar: |cffffd100/magrao guia desfazer|r.")
end

function A.Enter()
	local r = A.Rank()[1]
	if not r then M.Print("nenhuma guia serve para o seu nível.") return end
	A.Resolve(r)
	local old = Mod.cdb.antesDeEntrar
	-- "entrar" de novo na mesma guia não pode apagar o que estava guardado
	if not (type(old) == "table" and old.nome == r.g.name and Mod.cdb.ativa == r.g.name) then
		Mod.cdb.antesDeEntrar = Mod.Snapshot(r.g.name)
	end
	Mod.EnterAt(r.g.name, r.entry and r.entry.step or 1)
	M.Print("guia: %s, a partir do passo %d. Para voltar: |cffffd100/magrao guia desfazer|r.", r.g.name, r.entry and r.entry.step or 1)
end

function A.Undo()
	local s = Mod.cdb.antesDeEntrar
	if type(s) ~= "table" then M.Print("não há o que desfazer.") return end
	Mod.cdb.antesDeEntrar = nil
	Mod.Restore(s)
	M.Print("voltei ao que estava antes.")
end

function A.Command(rest)
	if not Mod.active then return true end
	if rest == "analisar" then A.Report()
	elseif rest == "entrar" then A.Enter()
	elseif rest == "desfazer" then A.Undo()
	else return false end
	return true
end

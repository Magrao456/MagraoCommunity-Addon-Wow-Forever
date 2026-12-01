-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Guias de upar (Horda 1-60)
local _, M = ...
local T = M.T

local Mod = M:NewModule("guias", T("Guias"), {
	enabled = true,
	pinoMapa = true,
	autoMissao = true, hardcore = false, casaLeiloes = false,
	escala = 1, travar = false, mostrarAoEntrar = true, autoProxima = true,
}, { ativa = nil, progresso = {} })
Mod.description = T("Guias de upar da Horda do nível 1 ao 60. Escolha uma guia e siga os passos.")

Mod.options = {
	{ type = "button", label = "Escolher guia", func = function() M.ShowGuideList() end },
	{ type = "header", text = "Navegação" },
	{ type = "text", text = "A seta e a linha no mapa ficam no módulo Navegação." },
	{ type = "check", key = "pinoMapa", label = "Mostrar o destino no mapa-múndi" },
	{ type = "header", text = "Rota" },
	{ type = "text", text = "Aceitar/entregar missões e voar sozinho ficam no módulo Missões." },
	{ type = "check", key = "hardcore", label = "Modo hardcore (rota mais segura)", tip = "Usa os passos marcados como hardcore em vez dos normais." },
	{ type = "check", key = "casaLeiloes", label = "Incluir passos de compra na casa de leilões" },
	{ type = "check", key = "autoProxima", label = "Ao terminar uma guia, começar a próxima sozinho", tip = "Segue a rota certa para a sua raça, classe e nível; pula guias que o seu nível já passou." },
	{ type = "header", text = "Janela" },
	{ type = "slider", key = "escala", label = "Escala da janela", min = 0.6, max = 1.5, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "check", key = "travar", label = "Travar posição da janela" },
	{ type = "button", label = "Resetar posição da janela da guia", func = function() Mod.db.pos = nil; if Mod.PlaceWindow then Mod.PlaceWindow() end end },
	{ type = "check", key = "mostrarAoEntrar", label = "Abrir a guia ativa ao entrar no jogo" },
}

---------------------------------------------------------------------------
-- Registro das guias
---------------------------------------------------------------------------
local registry, byName = {}, {}

local CLASS = select(2, UnitClass("player"))
local RACE = select(2, UnitRace("player"))
local FACTION = UnitFactionGroup("player")

local function Token(t)
	if t == (CLASS or ""):lower() then return true end
	local race = (RACE or ""):lower()
	if t == race or (t == "undead" and race == "scourge") or (t == "scourge" and race == "undead") then return true end
	if t == "skyborne" and race:find("skyborne", 1, true) then return true end
	if t == (FACTION or ""):lower() then return true end
	return false
end

local function Pass(expr)
	if not expr or expr == "" then return true end
	for alt in expr:gmatch("[^/]+") do
		local ok, any = true, false
		for tok in alt:gmatch("%S+") do
			any = true
			local neg = tok:sub(1, 1) == "!"
			if neg then tok = tok:sub(2) end
			local v = Token(tok:lower())
			if neg then v = not v end
			if not v then ok = false; break end
		end
		if ok and any then return true end
	end
	return false
end
Mod.Pass = Pass

-- As guias de todos os idiomas ficam pendentes; só as do idioma escolhido
-- são registradas quando o banco de dados carrega.
local pending = {}
function MagraoRegisterGuide(lang, text)
	if text == nil then text, lang = lang, "pt" end
	if type(text) == "string" then pending[#pending + 1] = { lang, text } end
end

-- {zone:1413=The Barrens}, {area:380=...}, {spell:...}: nome no idioma do jogo
local function Resolve(s)
	return (s:gsub("{(%a+):(%d+)=([^}]*)}", function(kind, id, name)
		id = tonumber(id)
		local v
		if kind == "zone" then
			local info = C_Map.GetMapInfo(id)
			v = info and info.name
		elseif kind == "area" then v = C_Map.GetAreaInfo(id)
		elseif kind == "spell" then
			local ok, n = pcall(M.SpellInfo, id)
			v = ok and n
		end
		return v and v ~= "" and v or name
	end))
end

local function RegisterGuide(text)
	local g = { text = text, next = {}, order = #registry + 1 }
	for raw in text:gmatch("[^\r\n]+") do
		local line = raw:match("^%s*(.-)%s*$")
		if line:match("^step") then break end
		local tag, val = line:match("^#(%w+)%s*(.*)$")
		if tag == "name" then g.name = val
		elseif tag == "key" then g.key = val
		elseif tag == "levels" then
			local a, b = val:match("(%d+)%-(%d+)")
			g.lo, g.hi = tonumber(a), tonumber(b)
		elseif tag == "group" then g.group = val
		elseif tag == "subgroup" then g.subgroup = val
		elseif tag == "defaultfor" then g.defaultfor = val
		elseif tag == "next" then g.next[#g.next + 1] = val
		elseif line:match("^<<") then g.filter = line:match("^<<%s*(.-)$")
		end
	end
	if not g.name then return end
	g.name = Resolve(g.name)
	if byName[g.name] then return end
	if g.filter and not Pass(g.filter) then return end
	if not g.lo then
		local a, b = g.name:gsub("^%d%d (%d)", "%1"):match("(%d+)%D+(%d+)")
		g.lo, g.hi = tonumber(a) or 1, tonumber(b) or 60
	end
	if g.key then byName[g.key] = g end
	g.alt = g.group and (g.group:find("Sendas do Rio") or g.group:find("Riverglades") or g.group:find("Clarofluvial")) and true or false
	g.rank = g.alt and 3 or (g.key and g.lo >= 20) and 2 or 1
	g.section = g.rank == 2 and T("Guias · 22-60") or (g.group and (g.group:find("Sendas do Rio") or g.group:find("Riverglades") or g.group:find("Clarofluvial"))) and M.T(T("Sendas do Rio · 20-38")) or M.T("Guias · 1-22")
	registry[#registry + 1] = g
	byName[g.name] = g
end

local function RegisterPending()
	local lang = M.lang
	local has = false
	for _, p in ipairs(pending) do if p[1] == lang then has = true; break end end
	if not has then lang = "pt" end
	for _, p in ipairs(pending) do
		if p[1] == lang then RegisterGuide(p[2]) end
	end
	wipe(pending) -- libera a memória dos outros idiomas
end

---------------------------------------------------------------------------
-- Estado das missões
---------------------------------------------------------------------------
local recent = { accept = {}, turnin = {} }

local function OnQuest(id)
	if recent.accept[id] and GetTime() - recent.accept[id] < 3 then return true end
	if C_QuestLog.IsOnQuest then return C_QuestLog.IsOnQuest(id) end
	return (GetQuestLogIndexByID and GetQuestLogIndexByID(id) or 0) > 0
end

local function TurnedIn(id)
	if recent.turnin[id] then return true end
	return C_QuestLog.IsQuestFlaggedCompleted(id)
end

local function QuestComplete(id)
	if C_QuestLog.IsComplete then return C_QuestLog.IsComplete(id) end
	if IsQuestComplete then return IsQuestComplete(id) end
end

local function Objective(id, obj)
	local list = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(id)
	return list and list[obj]
end

local function QuestTitle(id)
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(id)
	if t and t ~= "" then return t end
	if C_QuestLog.RequestLoadQuestByID then C_QuestLog.RequestLoadQuestByID(id) end
	return T("missão #") .. id
end

---------------------------------------------------------------------------
-- Conversão de coordenadas
---------------------------------------------------------------------------
local rectCache = {}
local function MapRect(mapID)
	if rectCache[mapID] ~= nil then return rectCache[mapID] end
	local ok, cont, tl = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(0, 0))
	local ok2, _, br = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(1, 1))
	local r = false
	if ok and ok2 and tl and br then
		r = { left = tl.y, top = tl.x, right = br.y, bottom = br.x, cont = cont }
	end
	if r then rectCache[mapID] = r end -- mapa ainda não carregado: tenta de novo depois
	return r
end

local function WorldToMap(wx, wy, mapID)
	for _ = 1, 3 do
		local r = mapID and MapRect(mapID)
		if not r then return nil end
		local x = (r.left - wx) / (r.left - r.right)
		local y = (r.top - wy) / (r.top - r.bottom)
		if x >= 0 and x <= 1 and y >= 0 and y <= 1 then return mapID, x, y end
		local info = C_Map.GetMapInfo(mapID)
		mapID = info and info.parentMapID
	end
end

-- as guias citam as zonas em inglês; o jogo pode estar em outro idioma
local ZONES = {
	["durotar"] = 1411, ["mulgore"] = 1412, ["the barrens"] = 1413, ["tirisfal glades"] = 1420,
	["silverpine forest"] = 1421, ["hillsbrad foothills"] = 1424, ["ashenvale"] = 1440,
	["thousand needles"] = 1441, ["stonetalon mountains"] = 1442, ["moonglade"] = 1450,
	["stranglethorn vale"] = 1434, ["orgrimmar"] = 1454, ["thunder bluff"] = 1456, ["undercity"] = 1458,
}
local nameToMap
local function MapByName(name)
	local known = ZONES[M.Norm(name)]
	if known then return known end
	if not nameToMap then
		nameToMap = {}
		for id = 1, 4000 do
			local info = C_Map.GetMapInfo(id)
			if info and info.name and info.mapType == 3 then nameToMap[M.Norm(info.name)] = nameToMap[M.Norm(info.name)] or id end
		end
	end
	return nameToMap[M.Norm(name)]
end

-- cx, cy: posição na zona anotada na guia ("--c:Mulgore,44.92,77.12"), usada se a conta falhar
local function MakeWaypoint(args, lastMap, cx, cy)
	local map, a, b, radius, flag = args[1], tonumber(args[2]), tonumber(args[3]), tonumber(args[4]), tonumber(args[5])
	if not (a and b) then return nil end
	-- raio 0: só um marcador da área (a seta não vai até ele); negativo: raio padrão
	local wp = { radius = radius and radius > 0 and radius or nil, pinOnly = radius == 0, intermediate = flag == 0 }
	local mapID, inst = (map or ""):match("^(%d+)/(%d+)$")
	if mapID then
		wp.wx, wp.wy, wp.inst = a, b, tonumber(inst)
		local id, x, y = WorldToMap(a, b, tonumber(mapID))
		wp.mapID, wp.x, wp.y = id or tonumber(mapID), x or (cx and cx / 100), y or (cy and cy / 100)
	else
		mapID = tonumber(map) or MapByName(map or "") or lastMap
		if not mapID then return nil end
		wp.mapID, wp.x, wp.y = mapID, a / 100, b / 100
		local ok, cont, v = pcall(C_Map.GetWorldPosFromMapPos, mapID, CreateVector2D(wp.x, wp.y))
		if ok and v then wp.wx, wp.wy, wp.inst = v.y, v.x, cont end
	end
	return wp
end

---------------------------------------------------------------------------
-- Leitura dos passos
---------------------------------------------------------------------------
local COLORS = { FRIENDLY = "40ff70", ENEMY = "ff5a5a", WARN = "ffc040", PICK = "d8a8ff", BUY = "ffe066", LOOT = "66ccff" }
local function Colorize(s)
	if not s then return nil end
	s = Resolve(s)
	s = s:gsub("|cMC_(%u+)_", function(k) return "|cff" .. (COLORS[k] or "ffffff") end)
	s = s:gsub("::%d+", "")
	return s
end

local GOALS = { accept = true, turnin = true, complete = true, train = true, xp = true, collect = true, fp = true, home = true,
	hs = true, fly = true, vendor = true, trainer = true, cast = true, abandon = true, zone = true, subzone = true }
local NEVER = { dungeon = true, itemStat = true }

local function SplitArgs(s)
	local t = {}
	for part in (s .. ","):gmatch("([^,]*),") do t[#t + 1] = part:match("^%s*(.-)%s*$") end
	return t
end

local function ParseGuide(g)
	if g.steps then return g.steps end
	local steps, labels = {}, {}
	local cur, lastMap, pend, lastGoal
	for raw in g.text:gmatch("[^\r\n]+") do
		local line = raw:match("^%s*(.-)%s*$")
		if line:match("^step") then
			cur = { els = {}, goals = {}, conds = {}, wps = {}, texts = {}, filter = line:match("<<%s*(.-)%s*$") }
			cur.index = #steps + 1
			cur.byGoal = g.key and true or nil -- cada objetivo tem os seus destinos
			pend, lastGoal = 1, nil
			steps[cur.index] = cur
			if cur.filter and not Pass(cur.filter) then cur.never = true end
		elseif cur and line ~= "" and not line:match("^%-%-") then
			-- "--c:Zona,x,y" vem colado no último número (ou no texto); sem tirar, o destino se perde
			local cx, cy = line:match("%-%-c:[^,]*,([%d%.]+),([%d%.]+)")
			cx, cy = tonumber(cx), tonumber(cy)
			line = line:gsub("%-%-c:[^<]*", " "):gsub("%s+%-%-.*$", ""):gsub("(<<[^>]-)%-%-.*$", "%1"):gsub("%s+$", "")
			local body, filt = line:match("^(.-)%s*<<%s*(.-)$")
			if not body then body = line end
			if not filt or Pass(filt) then
				local tag, val = body:match("^#(%w+)%s*(.*)$")
				if tag then
					if tag == "completewith" then cur.with = val ~= "" and val or "next"
					elseif tag == "sticky" then cur.with = cur.with or "sticky"
					elseif tag == "label" then cur.label = val; labels[val] = cur.index
					elseif tag == "optional" then cur.optional = true
					elseif tag == "hardcore" then cur.hardcore = true
					elseif tag == "softcore" or tag == "sofcore" then cur.softcore = true
					elseif tag == "ah" then cur.ah = true
					elseif tag == "ssf" then cur.ssf = true
					elseif tag == "requires" then cur.requires = val
					elseif tag == "loop" then cur.loop = true
					elseif tag == "map" then lastMap = MapByName(val) or lastMap
					end
				elseif body:sub(1, 2) == ">>" then
					table.insert(cur.texts, Colorize(body:sub(3)))
				elseif body:sub(1, 1) == "+" then
					table.insert(cur.texts, Colorize(body:sub(2)))
					cur.manual = true
				elseif body:sub(1, 1) == "." then
					local cmd, rest = body:match("^%.(%S+)%s*(.*)$")
					local args, text = rest:match("^(.-)%s*>>%s*(.*)$")
					if not args then args = rest end
					local a = SplitArgs(args)
					local el = { cmd = cmd, args = a, text = Colorize(text ~= "" and text or nil) }
					if NEVER[cmd] then cur.never = true
					elseif cmd == "skill" and tonumber(a[3]) then cur.never = true
					elseif cmd == "goto" then
						local wp = MakeWaypoint(a, lastMap, cx, cy)
						if wp then
							wp.text = el.text
							cur.wps[#cur.wps + 1] = wp
							lastMap = wp.mapID
						end
						el.wp = wp
					elseif cmd == "xp" then
						local op, lvl, extra = (a[1] or ""):gsub(" ", ""):match("(<?)(%d+)([%+%.%-]?%d*)")
						el.level, el.extra, el.reverse = tonumber(lvl), tonumber(extra) or 0, op == "<"
						el.skipstep = tonumber(a[2])
						if el.reverse or el.skipstep then cur.conds[#cur.conds + 1] = el else cur.goals[#cur.goals + 1] = el end
					elseif cmd == "train" and tonumber(a[2]) and tonumber(a[2]) % 2 == 1 then
						el.id, el.flag = tonumber(a[1]), tonumber(a[2])
						cur.conds[#cur.conds + 1] = el
					elseif GOALS[cmd] then
						local id = tonumber(a[1])
						if id and id < 0 then el.id, el.soft = -id, true else el.id = id end
						if cmd == "complete" then el.obj = tonumber(a[2]) end
						if cmd == "collect" then el.count = tonumber(a[2]) or 1; el.quest = tonumber(a[3]) end
						cur.goals[#cur.goals + 1] = el
					elseif cmd == "money" or cmd == "isOnQuest" or cmd == "isNotOnQuest" or cmd == "isQuestTurnedIn"
						or cmd == "isQuestAvailable" or cmd == "isQuestComplete" or cmd == "isQuestNotComplete" or cmd == "zoneskip"
						or cmd == "subzoneskip" or cmd == "bindlocation" or cmd == "maxlevel" or cmd == "itemcount" then
						cur.conds[#cur.conds + 1] = el
					elseif cmd == "se" then
						el.step = cur.index
						cur.conds[#cur.conds + 1] = el
					elseif cmd == "pular" then
						cur.jumps = cur.jumps or {}
						local to = table.remove(a, 1)
						cur.jumps[#cur.jumps + 1] = { to = to, args = a }
					elseif cmd == "req" and lastGoal then
						lastGoal.req = {}
						for k, v in args:gmatch("(%w+)=([^;]*)") do lastGoal.req[k] = v end
					elseif cmd == "use" then
						cur.useItem = tonumber(a[1])
					end
					cur.els[#cur.els + 1] = el
					if cur.byGoal and GOALS[cmd] and not el.reverse and not el.skipstep and not el.flag then
						if #cur.wps >= pend then el.w1, el.w2 = pend, #cur.wps end
						pend, lastGoal = #cur.wps + 1, el
					end
				end
			end
		end
	end
	for _, s in ipairs(steps) do
		if s.byGoal and not s.with and #s.goals == 0 and #s.wps == 0 then s.never = true end
		if (s.hardcore and not Mod.db.hardcore) or (s.softcore and Mod.db.hardcore) then s.never = true end
		if (s.ah and not Mod.db.casaLeiloes) or (s.ssf and Mod.db.casaLeiloes) then s.never = true end
		if #s.goals == 0 then
			for _, wp in ipairs(s.wps) do if wp.radius and not wp.intermediate then s.arrive = true end end
		end
		if #s.goals == 0 and not s.arrive and #s.texts == 0 and #s.wps == 0 and not s.with then s.never = true end
	end
	g.steps, g.labels = steps, labels
	return steps
end

---------------------------------------------------------------------------
-- Avaliação dos passos
---------------------------------------------------------------------------
local flags = {} -- metas marcadas por eventos (voo, pedra de regresso, vendedor...)

local function HasXP(el)
	local lvl = UnitLevel("player")
	if lvl > el.level then return true end
	if lvl < el.level then
		if el.extra < 0 and lvl == el.level - 1 then return UnitXPMax("player") - UnitXP("player") <= -el.extra end
		return false
	end
	if el.extra >= 1 then return UnitXP("player") >= el.extra end
	if el.extra > 0 then return UnitXP("player") >= UnitXPMax("player") * el.extra end
	return true
end

local function CountItem(ids)
	local n = 0
	for id in (ids or ""):gmatch("%d+") do n = n + (M.GetItemCount(tonumber(id)) or 0) end
	return n
end

local guide, steps, prog
local Status

local MAXGAP = 3 -- só manda upar se faltarem até 3 níveis

local function AnyID(list, fn)
	for p in (list or ""):gmatch("%d+") do if fn(tonumber(p)) then return true end end
	return false
end
local function AllID(list, fn)
	for p in (list or ""):gmatch("%d+") do if not fn(tonumber(p)) then return false end end
	return true
end
local function Skill(id) return M.SkillRank and M.SkillRank(tonumber(id) or 0) or 0 end
-- a missão pode ser pega agora? (nível, pré-requisitos, exclusivas)
local function QuestOpen(level, any, all, closed, parent)
	if UnitLevel("player") < (tonumber(level) or 0) then return false end
	if any and any ~= "" and not AnyID(any, TurnedIn) then return false end
	if all and not AllID(all, TurnedIn) then return false end
	if AnyID(closed, function(q) return TurnedIn(q) or OnQuest(q) end) then return false end
	if parent and not OnQuest(tonumber(parent)) then return false end
	return true
end
-- objetivo que não vale para você agora conta como feito (não trava a guia)
local function ReqOK(el)
	local q = el.req
	if q.prof then
		local id, rank = q.prof:match("^(%d+):(%d+)")
		if Skill(id) < (tonumber(rank) or 1) then return false end
	end
	-- missão que começa num item: só conta se o item caiu para você
	if q.item and (M.GetItemCount(tonumber(q.item)) or 0) == 0 then return false end
	if el.cmd == "accept" then
		-- falta pouco nível: o passo espera (a guia manda upar); falta muito: ignora
		local n = tonumber(q.nivel) or 0
		if n - (UnitLevel("player") or 1) <= MAXGAP then n = 0 end
		return QuestOpen(n, q.pre, q.todas, q.fechada, q.pai)
	end
	if q.pronta and el.id and OnQuest(el.id) and not QuestComplete(el.id) then return false end
	return true
end

-- voos conhecidos (gravados quando o mapa de voo abre)
local function KnowsTaxi(node)
	local v = Mod.cdb and Mod.cdb.voos
	if not v or not next(v) then return true end
	return v[tonumber(node)] == true
end
local function InArea(id)
	local area = C_Map.GetAreaInfo(tonumber(id) or 0)
	return area and (GetZoneText() == area or GetSubZoneText() == area) and true or false
end

-- condições das guias 22-60: ".se onquest,123+456", ".se !taxi,40"...
local function Cond(a, from)
	local kind = a[1] or ""
	local neg = kind:sub(1, 1) == "!"
	if neg then kind = kind:sub(2) end
	local b, x = a[2], a[3]
	local v = false
	if kind == "onquest" then v = AnyID(b, OnQuest)
	elseif kind == "complete" then v = OnQuest(tonumber(b)) and QuestComplete(tonumber(b)) and true or false
	elseif kind == "turnedin" then v = TurnedIn(tonumber(b)) and true or false
	elseif kind == "available" then
		local q = tonumber(b)
		v = not OnQuest(q) and not TurnedIn(q) and QuestOpen(x, a[4], a[5], a[6])
	elseif kind == "group" then v = IsInGroup and IsInGroup() and true or false
	elseif kind == "level" or kind == "money" then
		local n = kind == "money" and GetMoney() or UnitLevel("player")
		local m = tonumber(x) or 0
		if kind == "level" and (UnitXPMax("player") or 0) > 0 then n = n + UnitXP("player") / UnitXPMax("player") end
		if b == "<" then v = n < m elseif b == ">" then v = n > m elseif b == "<=" then v = n <= m else v = n >= m end
	elseif kind == "has" then v = (M.GetItemCount(tonumber(b)) or 0) >= (tonumber(x) or 1)
	elseif kind == "skill" then v = Skill(b) >= (tonumber(x) or 1)
	elseif kind == "taxi" then v = KnowsTaxi(b)
	elseif kind == "zone" then v = InArea(b)
	elseif kind == "done" then
		local k = guide.labels[b]
		v = k ~= nil and k ~= from and (prog.done[k] or Status(k) == "done") and true or false
	elseif kind == "rep" then
		local st
		if C_Reputation and C_Reputation.GetFactionDataByID then
			local ok, i = pcall(C_Reputation.GetFactionDataByID, tonumber(b))
			st = ok and i and i.reaction
		elseif GetFactionInfoByID then
			local ok, _, _, sid = pcall(GetFactionInfoByID, tonumber(b))
			st = ok and sid
		end
		v = (tonumber(st) or 0) >= (tonumber(x) or 0)
	elseif kind == "knows" then v = M.IsSpellKnown(tonumber(b))
	end
	if neg then return not v end
	return v
end

local function GoalDone(el)
	local c, id = el.cmd, el.id
	if el.req and not ReqOK(el) then return true end
	if c == "accept" then return id and (OnQuest(id) or TurnedIn(id))
	elseif c == "turnin" then return id and (TurnedIn(id) or (el.soft and not OnQuest(id)))
	elseif c == "complete" then
		if not id then return true end
		if TurnedIn(id) then return true end
		if not OnQuest(id) then return el.soft end
		if QuestComplete(id) then return true end
		local o = el.obj and Objective(id, el.obj)
		return o and o.finished or false
	elseif c == "train" then return id and M.IsSpellKnown(id)
	elseif c == "xp" then return HasXP(el)
	elseif c == "collect" then
		if el.quest and (TurnedIn(el.quest) or (OnQuest(el.quest) and QuestComplete(el.quest))) then return true end
		return id and (M.GetItemCount(id) or 0) >= el.count
	elseif c == "abandon" then return id and not OnQuest(id)
	elseif c == "zone" then
		local mapID = tonumber(el.args[1]) or MapByName(el.args[1] or "")
		return mapID and C_Map.GetBestMapForUnit("player") == mapID
	elseif c == "subzone" then
		local area = C_Map.GetAreaInfo(tonumber(el.args[1]) or 0)
		return area and GetSubZoneText() == area
	end
	if flags[el] then return true end
	if c == "fly" and tonumber(el.args[2]) then return InArea(el.args[2]) end
	if c == "fp" and tonumber(el.args[2]) then
		return Mod.cdb.voos ~= nil and Mod.cdb.voos[tonumber(el.args[2])] == true
	end
	if c == "home" and tonumber(el.args[1]) then
		local area = C_Map.GetAreaInfo(tonumber(el.args[1]))
		return area ~= nil and GetBindLocation() == area
	end
	return false
end

local function CondSkip(el)
	local c, a = el.cmd, el.args
	if c == "train" then
		-- ",1" pula se já sabe; ",3" pula se não sabe
		local known = el.id and M.IsSpellKnown(el.id) and true or false
		if el.flag >= 2 then return not known end
		return known
	end
	if c == "se" then return not Cond(a, el.step) end
	if c == "money" then
		local op, val = (a[1] or ""):match("^([<>])(.+)$")
		local v = tonumber(val or "")
		if not v then return false end
		local money = GetMoney() >= v * 10000
		if op == ">" then return money else return not money end
	elseif c == "isOnQuest" or c == "isNotOnQuest" then
		local on = false
		for _, s in ipairs(a) do local id = tonumber(s); if id and OnQuest(math.abs(id)) then on = true end end
		if c == "isOnQuest" then return not on else return on end
	elseif c == "isQuestTurnedIn" then
		for _, s in ipairs(a) do local id = tonumber(s); if id and TurnedIn(math.abs(id)) then return false end end
		return true
	elseif c == "isQuestAvailable" then
		for _, s in ipairs(a) do local id = tonumber(s); if id and not TurnedIn(math.abs(id)) then return false end end
		return true
	elseif c == "isQuestComplete" or c == "isQuestNotComplete" then
		local id = tonumber(a[1])
		local done = id and OnQuest(id) and QuestComplete(id)
		if c == "isQuestComplete" then return not done else return done end
	elseif c == "zoneskip" then
		local here = C_Map.GetBestMapForUnit("player")
		local inside = false
		for part in (a[1] or ""):gmatch("[^%+/]+") do
			local id = tonumber(part) or MapByName(part)
			if id and id == here then inside = true end
		end
		if tonumber(a[2]) and tonumber(a[2]) % 2 == 1 then return not inside end
		return inside
	elseif c == "subzoneskip" then
		local area = C_Map.GetAreaInfo(tonumber(a[1]) or 0)
		local inside = area and (GetSubZoneText() == area or GetZoneText() == area)
		if tonumber(a[2]) and tonumber(a[2]) % 2 == 1 then return not inside end
		return inside and true or false
	elseif c == "bindlocation" then
		local area = C_Map.GetAreaInfo(tonumber(a[1]) or 0)
		local same = area and GetBindLocation() == area
		if tonumber(a[2]) and tonumber(a[2]) % 2 == 1 then return not same end
		return same and true or false
	elseif c == "maxlevel" then
		local lvl = tonumber((a[1] or ""):match("%d+"))
		return lvl and UnitLevel("player") > lvl
	elseif c == "itemcount" then
		local op, eq, total = (a[2] or ""):gsub(" ", ""):match("([<>]?)(=?)(%d+)")
		total = tonumber(total)
		if not total then return false end
		local n = CountItem(a[1])
		local ok
		if eq == "=" and n == total then ok = true
		elseif op == "<" then ok = n < total
		elseif op == ">" then ok = n > total
		else ok = n >= total end
		return not ok
	elseif c == "xp" then
		-- "<8": pula o passo enquanto você está ABAIXO do nível 8
		if el.reverse then return not HasXP(el) end
		local reached = HasXP(el)
		if el.skipstep and el.skipstep < 0 then return not reached end
		return reached
	end
	return false
end

-- passo exigido (#requires) que ainda está em andamento
local function PendingReq(s)
	local k = s.requires and guide.labels[s.requires]
	if k and k ~= s.index and Status(k) == "active" then return k end
end

Status = function(i)
	local s = steps[i]
	if not s then return "end" end
	if prog.done[i] then return "done" end
	if s.never then return "skip" end
	for _, c in ipairs(s.conds) do if CondSkip(c) then return "skip" end end
	-- companheiro some até o passo exigido terminar; passo normal espera por ele
	-- (antes era pulado e nunca mais aparecia)
	if s.with and PendingReq(s) then return "skip" end
	if s.optional then
		for _, g in ipairs(s.goals) do
			if (g.cmd == "turnin" or g.cmd == "complete") and g.id and not OnQuest(g.id) and not TurnedIn(g.id) then return "skip" end
		end
	end
	if #s.goals > 0 then
		for _, g in ipairs(s.goals) do if not GoalDone(g) then return "active" end end
		return "done"
	end
	if s.arrive and s.arrived then return "done" end
	return "active"
end

---------------------------------------------------------------------------
-- Sem nível para aprender/aceitar: volta para a parte de upar
---------------------------------------------------------------------------
local spellInfo
local function SpellData(id)
	if not spellInfo then
		spellInfo = {}
		local data = M.ClassData[CLASS or ""]
		for level, list in pairs(data and data.spellsByLevel or {}) do
			for _, sp in ipairs(list) do
				local o = spellInfo[sp.id]
				if not o or level < o.level then spellInfo[sp.id] = { level = level, cost = sp.cost or 0 } end
			end
		end
	end
	return spellInfo[id]
end

-- nível que falta para o passo: só quando nada do passo dá para fazer agora
-- retorna nível, objetivo
local function NeedLevel(s)
	if not s or s.with or #s.goals == 0 then return nil end
	local lvl = UnitLevel("player") or 1
	local need, goal
	for _, g in ipairs(s.goals) do
		if not GoalDone(g) then
			local n
			if g.cmd == "train" and g.id then
				local d = SpellData(g.id)
				n = d and d.level
			elseif g.cmd == "accept" and g.id then
				local q = M.QuestDB and M.QuestDB[g.id]
				n = (g.req and tonumber(g.req.nivel)) or (q and q[2])
			end
			if not n or n <= lvl or n - lvl > MAXGAP then return nil end
			if not need or n < need then need, goal = n, g end
		end
	end
	return need, goal
end
Mod.NeedLevel = NeedLevel

-- passo de upar antes de i: "alcance o nível" recente; senão o último de matar monstros
-- (no começo da guia, sem caça antes: a próxima área de caça à frente)
local function IsHunt(s)
	if s.never or s.with or #s.wps == 0 then return false end
	for _, g in ipairs(s.goals) do
		if g.cmd == "xp" then return true, true end
		if g.cmd == "complete" then
			for _, el in ipairs(s.els) do
				if el.cmd == "mob" or (s.byGoal and el == g and (el.text or ""):find(COLORS.ENEMY, 1, true)) then return true end
			end
		end
	end
	return false
end
local function GrindStep(i)
	local kill
	for j = i - 1, 1, -1 do
		local hunt, xp = IsHunt(steps[j])
		if xp and i - j <= 60 then return j end
		if hunt and not kill then kill = j end
		if kill and i - j > 60 then break end
	end
	if kill then return kill end
	for j = i + 1, #steps do
		if IsHunt(steps[j]) then return j end
	end
end
Mod.GrindStep = GrindStep

local function CompanionTarget(j)
	local s = steps[j]
	if s.with == "sticky" then return math.huge end
	if s.with == "next" then
		for k = j + 1, #steps do
			if not steps[k].with and Status(k) ~= "skip" then return k end
		end
		return #steps + 1
	end
	return guide.labels[s.with] or (j + 1)
end

---------------------------------------------------------------------------
-- Interface
---------------------------------------------------------------------------
local win, list, itemButton
local lines = {}
local shown = {} -- passos visíveis agora (companheiros + atual)
local target -- waypoint atual
local detour -- upando: { step = passo que espera, grind = passo de upar, level, goal }

local CHECK = "|TInterface\\RaidFrame\\ReadyCheck-Ready:14|t "
local DOT = "|cffffd100•|r "

local function ElementText(el)
	local c = el.cmd
	local t = el.text
	if c == "complete" and el.id and el.obj then
		local o = Objective(el.id, el.obj)
		if o then
			local count = (o.numRequired and o.numRequired > 1) and (" (" .. (o.numFulfilled or 0) .. "/" .. o.numRequired .. ")") or ""
			return (t or o.text or "") .. (t and count or "")
		end
	end
	if t then return t end
	if c == "accept" and el.id then return T("Aceite ") .. QuestTitle(el.id)
	elseif c == "turnin" and el.id then return T("Entregue ") .. QuestTitle(el.id)
	elseif c == "complete" and el.id then return T("Complete ") .. QuestTitle(el.id)
	elseif c == "train" and el.id then return T("Aprenda ") .. (M.SpellInfo(el.id) or (T("magia #") .. el.id))
	elseif c == "xp" then return T("Alcance o nível ") .. el.level
	elseif c == "collect" and el.id then
		local name = M.GetItemInfo(el.id) or (T("item #") .. el.id)
		return (T("Colete %s (%d/%d)")):format(name, math.min(M.GetItemCount(el.id) or 0, el.count), el.count)
	elseif c == "fp" then return T("Pegue o voo de ") .. (el.args[1] or "")
	elseif c == "home" then return T("Defina sua Pedra de Regresso aqui")
	elseif c == "hs" then return T("Use a Pedra de Regresso")
	elseif c == "fly" then return T("Voe para ") .. (el.args[1] or "")
	end
end

local function StepLines(s, out, companion)
	for _, t in ipairs(s.texts) do out[#out + 1] = (companion and "|cff9a9a9a" or "") .. t .. (companion and "|r" or "") end
	for _, el in ipairs(s.els) do
		if (GOALS[el.cmd] and not el.flag) or ((el.cmd == "mob" or el.cmd == "unitscan" or el.cmd == "goto" or el.cmd == "vendor" or el.cmd == "trainer") and el.text) then
			local txt = ElementText(el)
			if txt and txt ~= "" then
				local done = GOALS[el.cmd] and el.cmd ~= "vendor" and el.cmd ~= "trainer" and GoalDone(el)
				out[#out + 1] = (done and CHECK or DOT) .. (companion and "|cff9a9a9a" or "") .. txt .. (companion and "|r" or "")
			end
		end
	end
end

local function Line(i)
	if lines[i] then return lines[i] end
	local fs = win.body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	fs:SetWidth(282) -- sobra uma coluna à direita para o botão de marcar
	fs:SetJustifyH("LEFT")
	fs:SetSpacing(2)
	lines[i] = fs
	return fs
end

-- botão seguro solto da janela (filho ou preso a ela, o jogo protege a janela e
-- não deixa mudar o tamanho em combate): a posição é calculada
local function PlaceItemButton()
	if not itemButton or InCombatLockdown() then return end
	local x, y = win:GetLeft(), win:GetTop()
	if type(x) ~= "number" or type(y) ~= "number" or M.IsSecret(x) or M.IsSecret(y) then return end
	local sc = win:GetEffectiveScale() / UIParent:GetEffectiveScale()
	itemButton:ClearAllPoints()
	itemButton:SetScale(Mod.db.escala or 1)
	local k = sc / (Mod.db.escala or 1)
	itemButton:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", x * k - 4, y * k - 4)
end

local function UpdateItemButton(itemID)
	if not itemButton or InCombatLockdown() then return end
	if itemID and not win:IsShown() then itemID = nil end
	PlaceItemButton()
	if itemID then
		itemButton:SetAttribute("type", "item")
		itemButton:SetAttribute("item", "item:" .. itemID)
		itemButton.icon:SetTexture(M.GetItemIcon(itemID) or 134400)
		itemButton.itemID = itemID
		itemButton:Show()
	else
		itemButton:Hide()
	end
end

-- passo sem coordenada própria: usa o banco de missões (quem dá, onde entregar, objetivo)
local function AutoWaypoint(s)
	for _, g in ipairs(s and s.goals or {}) do
		if g.id and not GoalDone(g) then
			local fn = (g.cmd == "accept" and M.QuestStartPoint) or (g.cmd == "turnin" and M.QuestTurnInPoint)
				or (g.cmd == "complete" and M.QuestGoalPoint)
			if fn then
				if s.auto and s.autoGoal == g then return s.auto end
				local p = fn(g.id, g.cmd == "complete" and g.obj or nil)
				if p and p.mapID and p.x and p.y then
					local wp = { mapID = p.mapID, x = p.x, y = p.y, text = p.label }
					local ok, cont, v = pcall(C_Map.GetWorldPosFromMapPos, p.mapID, CreateVector2D(p.x, p.y))
					if ok and v then wp.wx, wp.wy, wp.inst = v.y, v.x, cont end
					s.auto, s.autoGoal = wp, g
					return wp
				end
			end
		end
	end
end

-- ponto de caça mais perto do passo de upar, dando a volta sem parar
local function GrindTarget(s)
	s.upVisto = s.upVisto or {}
	local function Pick()
		local best, bd
		for k, wp in ipairs(s.wps) do
			if not wp.pinOnly and not s.upVisto[k] then
				local d = Mod.Distance(wp) or (1e6 + k)
				if not bd or d < bd then best, bd = k, d end
			end
		end
		return best
	end
	local k = s.upPick
	if not k or s.upVisto[k] then
		k = Pick()
		if not k then
			wipe(s.upVisto)
			k = Pick()
		end
		s.upPick = k
	end
	return k and s.wps[k] or s.wps[1]
end

local function ChooseTarget(s)
	if not s or #s.wps == 0 then return nil end
	s.reached = s.reached or {}
	if s.byGoal then
		-- primeiro objetivo que falta; numa área, o ponto mais perto ainda não visitado
		for _, g in ipairs(s.goals) do
			if not GoalDone(g) then
				if not g.w1 then return nil end
				local function Pick()
					local best, bd
					for k = g.w1, g.w2 do
						if not s.reached[k] then
							local d = Mod.Distance(s.wps[k]) or (1e6 + k)
							if not bd or d < bd then best, bd = k, d end
						end
					end
					return best
				end
				-- mantém o ponto escolhido até chegar (a seta não fica pulando)
				local k = s.pick
				if not (k and k >= g.w1 and k <= g.w2 and not s.reached[k]) then
					k = Pick()
					if not k then
						for n = g.w1, g.w2 do s.reached[n] = nil end
						k = Pick()
					end
					s.pick = k
				end
				return s.wps[k], k
			end
		end
	end
	local route = {}
	for k, wp in ipairs(s.wps) do if not wp.pinOnly then route[#route + 1] = k end end
	if #route == 0 then return s.wps[1], 1 end
	if s.loop and not s.looped then
		-- volta numa área: começa pelo ponto mais perto
		local best, bd
		for n, k in ipairs(route) do
			local d = Mod.Distance(s.wps[k])
			if d and (not bd or d < bd) then best, bd = n, d end
		end
		if best then
			s.looped = true
			for n = 1, best - 1 do s.reached[route[n]] = true end
		end
	end
	for _, k in ipairs(route) do
		if not s.reached[k] then return s.wps[k], k end
	end
	if s.loop then
		wipe(s.reached)
		return s.wps[route[1]], route[1]
	end
	local last = route[#route]
	return s.wps[last], last
end

---------------------------------------------------------------------------
-- Marcar um passo no mapa (destino "quest" da Navegação)
---------------------------------------------------------------------------
local marked -- { guide, step, wp }
local blocks = {} -- áreas clicáveis da janela, uma por passo visível
local UpdateMarks, RefreshStepList -- definidos mais abaixo

local function Plain(s)
	s = (s or ""):gsub("|T.-|t", ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("•", "")
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

-- primeira linha do passo, sem cores (para listas e rótulos)
local function StepSummary(j)
	local s = steps and steps[j]
	if not s then return "" end
	local out = {}
	StepLines(s, out, false)
	for _, l in ipairs(out) do
		local p = Plain(l)
		if p ~= "" then return p end
	end
	for _, wp in ipairs(s.wps) do if wp.text then return Plain(wp.text) end end
	return ""
end

-- destino do passo sem mexer no progresso: primeiro não alcançado, senão o último
-- sem destino próprio: banco de missões; companheiro ("enquanto isso..."): o passo que ele acompanha
local function StepWaypoint(s)
	if not s then return nil end
	if s.byGoal then
		local wp = ChooseTarget(s)
		if wp then return wp end
	end
	local first, last
	for k, wp in ipairs(s.wps) do
		if not wp.pinOnly then
			if not first and not (s.reached and s.reached[k]) then first = wp end
			last = wp
		end
	end
	local wp = first or last or s.wps[1] or AutoWaypoint(s)
	if wp or not s.with then return wp end
	local k = CompanionTarget(s.index)
	local o = k ~= s.index and steps[k]
	return o and (ChooseTarget(o) or AutoWaypoint(o)) or nil
end

local function IsMarked(j)
	if not (marked and marked.guide == guide and (not j or marked.step == j)) then return false end
	if not M.NavGetEntry then return true end
	local e = M.NavGetEntry("quest")
	return e ~= nil and e.original == marked.wp
end

local function ClearMark(silent)
	local was = IsMarked()
	marked = nil
	if was and M.NavClear then M.NavClear("quest") end
	if was and not silent then M.Print("destino apagado.") end
	if UpdateMarks then UpdateMarks() end
end

local function MarkStep(j)
	if not guide or not steps or not steps[j] then return end
	if IsMarked(j) then ClearMark(); return end
	local src = StepWaypoint(steps[j])
	if not src then
		M.Print("o passo %d não tem destino no mapa.", j)
		return
	end
	local summary = StepSummary(j)
	local label = (T("Passo %d")):format(j) .. (summary ~= "" and (": " .. summary) or "")
	if #label > 90 then label = label:sub(1, 87):gsub("[\192-\255]*$", "") .. "..." end
	local wp = { mapID = src.mapID, x = src.x, y = src.y, wx = src.wx, wy = src.wy, inst = src.inst, radius = src.radius, label = label }
	local e = M.NavSet and M.NavSet("quest", wp)
	if not e then
		M.Print("ative o módulo Navegação para marcar destinos.")
		return
	end
	marked = { guide = guide, step = j, wp = wp, wasDone = prog.done[j] or Status(j) == "done" }
	PlaySound(856)
	M.Print("destino: %s", label)
	if UpdateMarks then UpdateMarks() end
	return true
end
Mod.MarkStep = MarkStep
Mod.ClearMark = ClearMark
Mod.IsMarked = IsMarked
Mod.StepSummary = StepSummary

-- missão citada no passo (aceitar/entregar/completar)
local function StepQuest(s)
	for _, g in ipairs(s and s.goals or {}) do
		if (g.cmd == "accept" or g.cmd == "turnin" or g.cmd == "complete") and g.id then return g.id end
	end
end

local function LinkQuest(id)
	local link
	local ok, l = pcall(function()
		return (C_QuestLog.GetQuestLink and C_QuestLog.GetQuestLink(id)) or (GetQuestLink and GetQuestLink(id))
	end)
	if ok then link = l end
	if not link or link == "" then
		link = ("|cffffff00|Hquest:%d:%d|h[%s]|h|r"):format(id, UnitLevel("player") or 1, QuestTitle(id))
	end
	if ChatEdit_InsertLink and ChatEdit_InsertLink(link) then return true end
	if M.OpenChat(link) then return true end
	return false
end
Mod.LinkQuest = LinkQuest

local function BlockClick(b, button)
	local j = b.step
	if not j then return end
	if button == "RightButton" then ClearMark(); return end
	if IsShiftKeyDown() then
		local q = StepQuest(steps[j])
		if q and LinkQuest(q) then return end
	end
	MarkStep(j)
end

local function BlockTooltip(owner, b)
	GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
	GameTooltip:AddLine(T("Marcar este passo no mapa"))
	GameTooltip:AddLine(T("Clique: seta e linha até este passo (clique de novo para apagar)"), 1, 1, 1, true)
	GameTooltip:AddLine(T("Botão direito: apagar o destino"), 1, 1, 1)
	if b.step and steps and StepQuest(steps[b.step]) then
		GameTooltip:AddLine(T("Shift + clique: colocar a missão no chat"), 0.7, 0.7, 0.7)
	end
	GameTooltip:Show()
end

local function Block(k)
	if blocks[k] then return blocks[k] end
	local b = CreateFrame("Button", nil, win.body)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:RegisterForDrag("LeftButton")
	b:SetScript("OnDragStart", function() if not Mod.db.travar then Mod.dragging = true; win:StartMoving() end end)
	b:SetScript("OnDragStop", function() local fn = win:GetScript("OnDragStop"); if fn then fn(win) end end)
	b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	b.mark = b:CreateTexture(nil, "BACKGROUND")
	b.mark:SetAllPoints()
	b.mark:SetColorTexture(1, 0.55, 0.1, 0.18)
	b.mark:Hide()
	b.pin = CreateFrame("Button", nil, b)
	b.pin:SetSize(16, 16)
	b.pin:SetPoint("TOPRIGHT", b, "TOPRIGHT", 0, 0)
	b.pin:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b.pin.icon = b.pin:CreateTexture(nil, "OVERLAY")
	b.pin.icon:SetAllPoints()
	b:SetScript("OnClick", BlockClick)
	b.pin:SetScript("OnClick", function(_, button) BlockClick(b, button) end)
	b:SetScript("OnEnter", function(self) BlockTooltip(self, self) end)
	b.pin:SetScript("OnEnter", function(self) BlockTooltip(self, b) end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b.pin:SetScript("OnLeave", function() GameTooltip:Hide() end)
	blocks[k] = b
	return b
end
Mod.blocks = blocks

local PIN_OFF, PIN_ON = "Interface\\Buttons\\UI-GuildButton-PublicNote-Up", "Interface\\GossipFrame\\ActiveQuestIcon"
local function PaintBlock(b)
	local on = b.step and IsMarked(b.step)
	b.isMarked = on
	b.mark:SetShown(on)
	b.pin.icon:SetTexture(on and PIN_ON or PIN_OFF)
	b.pin.icon:SetAlpha(on and 1 or ((b.step and steps and steps[b.step] and StepWaypoint(steps[b.step])) and 0.7 or 0.25))
end

UpdateMarks = function()
	if marked and not IsMarked() then marked = nil end
	for _, b in ipairs(blocks) do if b.step then PaintBlock(b) end end
	if RefreshStepList then RefreshStepList(true) end
end

-- "aprender Ira" / "aceitar A caçada"
function Mod.GoalText(g)
	local n
	if g.cmd == "train" then
		n = M.SpellInfo(g.id) or (T("magia #") .. g.id)
		return (T("aprender %s")):format(n)
	end
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(g.id)
	local q = M.QuestDB and M.QuestDB[g.id]
	n = (t and t ~= "" and t) or Plain(g.text or ""):gsub(" %- .*$", ""):gsub("^%S+ ", "")
	if not n or n == "" then n = q and q[11] or ("#" .. g.id) end
	return (T("aceitar a missão %s")):format(n)
end

local function LeftText(level)
	local lvl = UnitLevel("player") or 1
	if level - lvl == 1 then
		local x = (UnitXPMax("player") or 0) - (UnitXP("player") or 0)
		if x > 0 then return (T("faltam %d de XP")):format(x) end
	end
	return (T("faltam %d níveis")):format(level - lvl)
end

function Mod.DetourText(d)
	return "|cffffc040" .. (T("Você precisa do nível %d para %s.")):format(d.level, Mod.GoalText(d.goal))
		.. "|r |cff40ff70" .. (T("Upe até o nível %d (%s).")):format(d.level, LeftText(d.level)) .. "|r"
end

function Mod.AnnounceDetour(d, was)
	if was and was.step == d.step and was.level == d.level then return end
	M.Print("você precisa do nível %d para %s. Upe até o nível %d (%s); depois a guia volta sozinha.", d.level, Mod.GoalText(d.goal), d.level, LeftText(d.level))
end

-- dinheiro que falta para as magias do passo
function Mod.MissingMoney(s)
	local cost, lvl = 0, UnitLevel("player") or 1
	for _, g in ipairs(s.goals) do
		if g.cmd == "train" and g.id and not GoalDone(g) then
			local d = SpellData(g.id)
			if d and d.level <= lvl then cost = cost + d.cost end
		end
	end
	return math.max(0, cost - (GetMoney() or 0))
end
function Mod.GetDetour() return detour end

local function Render()
	if not win then return end
	if not guide then
		win.title:SetText(T("Nenhuma guia ativa"))
		win.sub:SetText("")
		local fs = Line(1)
		fs:SetText(T("Clique em |cffffd100Guias|r para escolher por onde começar."))
		fs:ClearAllPoints(); fs:SetPoint("TOPLEFT", 0, 0); fs:Show()
		for i = 2, #lines do lines[i]:Hide() end
		for k = 1, #blocks do blocks[k].step = nil; blocks[k]:Hide() end
		win:SetHeight(110)
		return
	end
	win.title:SetText(guide.name)
	local cur = prog.step
	if cur > #steps then
		win.sub:SetText(T("Guia concluída!"))
	else
		win.sub:SetText((T("Passo %d de %d")):format(cur, #steps))
	end
	local out, owner = {}, {}
	local function Add(j, companion)
		local first = #out + 1
		StepLines(steps[j], out, companion)
		for k = first, #out do owner[k] = j end
	end
	if detour and detour.step == cur then
		out[1] = Mod.DetourText(detour)
		owner[1] = detour.grind or cur
		local st = detour.grind and steps[detour.grind]
		if st then
			local any
			for _, t in ipairs(st.texts) do out[#out + 1] = t; owner[#out] = detour.grind; any = true end
			for _, g in ipairs(st.goals) do
				if st.byGoal and g.cmd == "complete" and g.text then out[#out + 1] = DOT .. g.text; owner[#out] = detour.grind; any = true end
			end
			if not any then out[#out + 1] = DOT .. T("Mate os inimigos em volta da seta."); owner[#out] = detour.grind end
		end
	end
	-- passo em outro continente: primeiro o zepelim ou navio
	local travel = steps[cur] and M.NavRouteText and M.NavRouteText("guia")
	if travel then
		out[#out + 1] = "|cffff9020" .. T("Primeiro:") .. " " .. travel .. ".|r"
		owner[#out] = cur
	end
	for _, j in ipairs(shown) do
		if j ~= cur then Add(j, true) end
	end
	if steps[cur] then
		Add(cur, false)
		local miss = Mod.MissingMoney(steps[cur])
		if miss > 0 and not detour then
			out[#out + 1] = "|cffffc040" .. (T("Falta dinheiro para aprender: %s")):format(M.Money(miss)) .. "|r"
			owner[#out] = cur
		end
	end
	if cur > #steps then
		local nextName = Mod:NextGuide()
		out[#out + 1] = nextName and (T("Próxima guia: |cffffd100") .. nextName .. T("|r (clique em Próximo)")) or T("Fim da rota. Escolha outra guia em |cffffd100Guias|r.")
	end
	if #out == 0 then out[1] = T("|cff9a9a9aSiga até o destino da seta.|r") end
	local y, tops = 0, {}
	for i, txt in ipairs(out) do
		local fs = Line(i)
		fs:SetText(txt)
		fs:ClearAllPoints()
		fs:SetPoint("TOPLEFT", 0, -y)
		fs:Show()
		tops[i] = y
		y = y + fs:GetStringHeight() + 4
	end
	tops[#out + 1] = y
	for i = #out + 1, #lines do lines[i]:Hide() end
	-- cada passo visível vira uma área clicável (marcar no mapa)
	local nb, i = 0, 1
	while i <= #out do
		local j = owner[i]
		local last = i
		while j and owner[last + 1] == j do last = last + 1 end
		if j then
			nb = nb + 1
			local b = Block(nb)
			b.step = j
			b:ClearAllPoints()
			b:SetPoint("TOPLEFT", win.body, "TOPLEFT", -4, -tops[i] + 2)
			b:SetSize(304, math.max(14, tops[last + 1] - tops[i]))
			PaintBlock(b)
			b:Show()
		end
		i = last + 1
	end
	for k = nb + 1, #blocks do blocks[k].step = nil; blocks[k]:Hide() end
	win:SetHeight(math.max(90, y + 70))
	win.next:SetText(cur > #steps and T("Próxima guia") or ((steps[cur] and (steps[cur].manual or (Mod.hold == cur and Status(cur) == "done") or (#steps[cur].goals == 0 and not steps[cur].arrive))) and T("Concluir") or T("Pular")))
	UpdateItemButton(steps[cur] and steps[cur].useItem)
end

local function SetTarget(wp)
	target = wp
	-- a seta é do módulo Navegação (destinos manuais/grupo têm prioridade)
	if M.NavSet then
		if wp and (wp.wx or (wp.mapID and wp.x)) then
			M.NavSet("guia", { mapID = wp.mapID, x = wp.x, y = wp.y, wx = wp.wx, wy = wp.wy, inst = wp.inst, radius = wp.radius, label = wp.text or "" })
		else
			M.NavClear("guia")
		end
	end
	if Mod.db.pinoMapa and M.SetGuideMapPin then
		if wp and wp.mapID and wp.x then
			M.SetGuideMapPin(wp.mapID, wp.x, wp.y, guide and guide.name or T("Guia"))
		else
			M.SetGuideMapPin(nil)
		end
	end
end

local updatePending = false
function Mod:Update()
	updatePending = false
	if not guide then Render(); SetTarget(nil); return end
	local i = prog.step
	local guard = 0
	while i <= #steps and guard < 2000 do
		guard = guard + 1
		if i == Mod.hold then
			-- passo que você abriu com Voltar ou clicando na lista: segura, mas solta ao terminar
			if Status(i) ~= "done" then Mod.holdOpen = i
			elseif Mod.holdOpen == i then Mod.hold, Mod.holdOpen = nil, nil end
			if Mod.hold then break end
		end
		local jump
		for _, j in ipairs(steps[i].jumps or {}) do
			local to = guide.labels[j.to]
			if to and to > i and Cond(j.args, i) then jump = to; break end
		end
		local st = jump and "skip" or Status(i)
		if st == "active" and not steps[i].with then break end
		i = jump or (i + 1)
	end
	prog.step = i
	wipe(shown)
	for j = math.max(1, i - 60), i - 1 do
		local s = steps[j]
		if s.with and not prog.done[j] then
			local st = Status(j)
			if st == "active" then
				if CompanionTarget(j) >= i then shown[#shown + 1] = j else prog.done[j] = true end
			end
		end
	end
	local was = detour
	detour = nil
	local need, goal = NeedLevel(steps[i])
	if need then
		detour = { step = i, grind = GrindStep(i), level = need, goal = goal }
		Mod.AnnounceDetour(detour, was)
	elseif was and was.step == i and UnitLevel("player") >= was.level then
		M.Print("nível %d alcançado! Agora: %s", was.level, Mod.GoalText(was.goal))
	end
	if i <= #steps then shown[#shown + 1] = i end
	-- destino da seta: passo atual, senão o último companheiro com waypoint
	local wp
	if steps[i] then
		local req = PendingReq(steps[i])
		wp = (req and ChooseTarget(steps[req])) or ChooseTarget(steps[i])
	end
	if not wp then
		for k = #shown, 1, -1 do
			wp = ChooseTarget(steps[shown[k]])
			if wp then break end
		end
	end
	if not wp and steps[i] then wp = AutoWaypoint(steps[i]) end
	if detour and detour.grind then wp = GrindTarget(steps[detour.grind]) end
	-- passo marcado que já terminou: a seta laranja não fica para trás
	if marked and marked.guide == guide and not marked.wasDone and (prog.done[marked.step] or Status(marked.step) == "done") then Mod.ClearMark(true) end
	if wp ~= target then SetTarget(wp) end
	Render()
	if RefreshStepList then RefreshStepList() end
	if i > #steps and #steps > 0 then Mod.FinishGuide() end
end

local function RequestUpdate()
	if updatePending or not guide then return end
	updatePending = true
	C_Timer.After(0.25, function() Mod:Update() end)
end
Mod.RequestUpdate = RequestUpdate

-- próxima guia escrita na rota (#next), conforme raça e classe
local function NextOf(g)
	for _, n in ipairs(g.next) do
		local name, filt = n:match("^(.-)%s*<<%s*(.-)$")
		if not name then name = n end
		if not filt or Pass(filt) then
			for alt in name:gmatch("[^;]+") do
				local o = byName[alt:match("^%s*(.-)%s*$")]
				if o and o ~= g and (not o.defaultfor or Pass(o.defaultfor)) then return o end
			end
		end
	end
end

local function Finished(g)
	local p = Mod.cdb.progresso[g.name]
	return p and p.fim and true or false
end

-- guia certa para a sua raça, classe e nível (a de menor nota)
local function BestGuide(except)
	local lvl = UnitLevel("player") or 1
	local best, bn
	for _, g in ipairs(registry) do
		if g ~= except and not Finished(g) and (not g.defaultfor or Pass(g.defaultfor)) then
			local n
			if lvl >= g.lo and lvl < g.hi then n = 0
			elseif lvl == g.hi then n = 2
			elseif lvl < g.lo then n = 3 + (g.lo - lvl)
			else n = 100 + (lvl - g.hi) end
			if g.alt then n = n + 2.5 end
			if g.defaultfor then n = n - 0.5 end
			if not bn or n < bn then best, bn = g, n end
		end
	end
	return best, bn
end

function Mod:NextGuide()
	if not guide then return end
	local lvl = UnitLevel("player") or 1
	local g, seen = NextOf(guide), { [guide] = true }
	-- pula as que já foram feitas ou que o seu nível passou
	while g and not seen[g] and (Finished(g) or lvl > g.hi + 1) do
		seen[g] = true
		g = NextOf(g)
	end
	if g and not seen[g] then return g.name end
	-- rota sem continuação: a melhor para o seu nível
	if lvl < 60 then
		local o, n = BestGuide(guide)
		if o and n < 100 then return o.name end
	end
end

-- a que você está fazendo, se serve para o seu nível, raça e classe; senão a melhor
function Mod:RecommendedGuide()
	if guide then
		if Finished(guide) then
			local n = self:NextGuide()
			if n then return n end
		else
			local lvl = UnitLevel("player") or 1
			if lvl >= guide.lo - 1 and lvl <= guide.hi + 1 and (not guide.defaultfor or Pass(guide.defaultfor)) then return guide.name end
		end
	end
	local g = BestGuide()
	return g and g.name
end

-- terminou a guia: avisa e começa a próxima
local function FinishGuide()
	if prog.fim then return end
	prog.fim = true
	local done = guide
	local nextName = Mod:NextGuide()
	M.Print("guia concluída: %s", done.name)
	if not nextName then return end
	M.Print("próxima guia: %s", nextName)
	if Mod.db.autoProxima then
		C_Timer.After(2, function()
			if guide == done and prog.fim and Mod.active and prog.step > #steps then Mod:Start(nextName) end
		end)
	end
end
Mod.FinishGuide = FinishGuide

-- para a análise das guias (GuiaEscolha.lua)
Mod.TurnedIn, Mod.OnQuest, Mod.MapByName, Mod.IsFinished = TurnedIn, OnQuest, MapByName, Finished
function Mod.Registry() return registry end

-- guarda a guia ativa e o progresso só da guia que vai mudar (o resto segue andando)
function Mod.Snapshot(name)
	local p = Mod.cdb.progresso[name]
	local o
	if p then
		o = { done = {} }
		for k, v in pairs(p) do if type(v) ~= "table" then o[k] = v end end
		for k, v in pairs(p.done or {}) do o.done[k] = v end
	end
	return { ativa = Mod.cdb.ativa, nome = name, prog = o }
end

function Mod.Restore(s)
	Mod.cdb.progresso[s.nome] = s.prog
	if s.ativa and byName[s.ativa] then
		Mod:Start(s.ativa)
	else
		guide, steps, prog = nil, nil, nil
		Mod.cdb.ativa = nil
		Mod:Update()
	end
end

-- onde a guia pararia de verdade saindo deste passo (ela tem desvios próprios: ".pular",
-- ".se"). Só simula: guarda e devolve o que está em andamento.
function Mod.Landing(g, from)
	local og, os, op = guide, steps, prog
	local ok, r = pcall(function()
		guide, steps, prog = g, ParseGuide(g), { step = from, done = {} }
		local i, guard = from, 0
		while i <= #steps and guard < 2000 do
			guard = guard + 1
			local jump
			for _, j in ipairs(steps[i].jumps or {}) do
				local to = g.labels[j.to]
				if to and to > i and Cond(j.args, i) then jump = to; break end
			end
			if not jump and Status(i) == "active" and not steps[i].with then return i end
			i = jump or (i + 1)
		end
		return i
	end)
	guide, steps, prog = og, os, op
	return ok and r or from
end

-- começa a guia já num passo, sem marcar nada como feito
function Mod.EnterAt(name, step)
	local g = byName[name]
	if not g then return end
	Mod.cdb.progresso[g.name] = { step = math.max(1, step or 1), done = {} }
	Mod:Start(g.name)
end

function Mod:Start(name)
	local g = byName[name]
	if not g then M.Print("guia não encontrada: %s", tostring(name)); return end
	guide = g
	steps = ParseGuide(g)
	name = g.name
	self.cdb.ativa = name
	self.cdb.progresso[name] = self.cdb.progresso[name] or { step = 1, done = {} }
	prog = self.cdb.progresso[name]
	prog.done = prog.done or {}
	wipe(flags)
	detour = nil
	SetTarget(nil)
	Mod.hold = nil
	Mod:BuildQuestSet()
	if win then win:Show() end
	self:Update()
end

function M.GuideSkip()
	if not guide then return end
	local cur = prog.step
	if cur > #steps then
		local n = Mod:NextGuide()
		if n then Mod:Start(n) end
		return
	end
	prog.done[cur] = true
	Mod.hold = nil
	Mod:Update()
end

local function GuideBack()
	if not guide then return end
	local i = math.min(prog.step, #steps + 1) - 1
	while i >= 1 and (steps[i].never or steps[i].with) do i = i - 1 end
	if i < 1 then return end
	prog.done[i] = nil
	prog.fim = nil
	steps[i].arrived, steps[i].reached = nil, nil
	prog.step = i
	-- segura este passo na tela até o jogador clicar em Pular/Concluir
	Mod.hold, Mod.holdOpen = i, nil
	Mod:Update()
end

-- pula direto para um passo (clique na lista de passos)
local function GoToStep(i)
	if not guide or not steps or not steps[i] or steps[i].never then return end
	prog.done[i] = nil
	prog.fim = nil
	steps[i].arrived, steps[i].reached = nil, nil
	prog.step = i
	Mod.hold, Mod.holdOpen = i, nil
	Mod:Update()
	M.Print("agora no passo %d.", i)
end
Mod.GoToStep = GoToStep

---------------------------------------------------------------------------
-- Lista de passos da guia ativa
---------------------------------------------------------------------------
local stepList
local rows = {}
local ROW = 18

local function RowClick(self, button)
	local i = self.step
	if not i then return end
	if button == "RightButton" then ClearMark(); return end
	if IsShiftKeyDown() then MarkStep(i); return end
	-- a marcação de outro passo não pode ficar na frente da seta deste
	ClearMark(true)
	GoToStep(i)
end

local function RowTooltip(self)
	if not self.step then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:AddLine((T("Passo %d")):format(self.step))
	local sum = StepSummary(self.step)
	if sum ~= "" then GameTooltip:AddLine(sum, 0.9, 0.9, 0.9, true) end
	GameTooltip:AddLine(T("Clique: ir para este passo"), 1, 1, 1)
	GameTooltip:AddLine(T("Shift + clique: só marcar no mapa"), 1, 1, 1)
	GameTooltip:AddLine(T("Botão direito: apagar o destino"), 0.7, 0.7, 0.7)
	GameTooltip:Show()
end

local function Row(n)
	if rows[n] then return rows[n] end
	local b = CreateFrame("Button", nil, stepList.content)
	b:SetSize(366, ROW)
	b:SetPoint("TOPLEFT", 0, -(n - 1) * ROW)
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	b.cur = b:CreateTexture(nil, "BACKGROUND")
	b.cur:SetAllPoints()
	b.cur:SetColorTexture(0.3, 1, 0.4, 0.15)
	b.pin = b:CreateTexture(nil, "OVERLAY")
	b.pin:SetSize(14, 14)
	b.pin:SetPoint("RIGHT", -2, 0)
	b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	b.text:SetPoint("LEFT", 4, 0)
	b.text:SetPoint("RIGHT", -18, 0)
	b.text:SetJustifyH("LEFT")
	if b.text.SetWordWrap then b.text:SetWordWrap(false) end
	b:SetScript("OnClick", RowClick)
	b:SetScript("OnEnter", RowTooltip)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	rows[n] = b
	return b
end
Mod.stepRows = rows

-- marksOnly: só atualiza os ícones de destino (sem refazer os textos)
RefreshStepList = function(marksOnly)
	if not stepList or not stepList:IsShown() then return end
	if marksOnly then
		for _, b in ipairs(rows) do
			if b.step then b.pin:SetShown(IsMarked(b.step)) end
		end
		return
	end
	if not guide then
		stepList.title:SetText(T("Nenhuma guia ativa"))
		for _, b in ipairs(rows) do b.step = nil; b:Hide() end
		stepList.content:SetHeight(10)
		return
	end
	stepList.title:SetText((T("Passos: %s")):format(guide.name))
	local cur, n, curRow = prog.step, 0, nil
	for i, s in ipairs(steps) do
		if not s.never then
			n = n + 1
			local b = Row(n)
			b.step = i
			local st = Status(i)
			local sum = StepSummary(i)
			if sum == "" then sum = T("(sem descrição)") end
			local num = ("%3d. "):format(i)
			if i == cur then
				curRow = n
				b.text:SetText("|cff40ff70" .. num .. "|r" .. sum)
			elseif st == "done" then
				b.text:SetText(CHECK .. "|cff808080" .. num .. sum .. "|r")
			elseif i < cur then
				b.text:SetText("|cff808080" .. num .. sum .. "|r")
			else
				b.text:SetText("|cffffd100" .. num .. "|r" .. sum)
			end
			b.cur:SetShown(i == cur)
			b.pin:SetTexture(PIN_ON)
			b.pin:SetShown(IsMarked(i))
			b:Show()
		end
	end
	for k = n + 1, #rows do rows[k].step = nil; rows[k]:Hide() end
	stepList.content:SetHeight(math.max(10, n * ROW))
	stepList.curRow = curRow
end
Mod.RefreshStepList = function() RefreshStepList() end

local function ScrollToCurrent()
	if not stepList or not stepList.curRow then return end
	local sc = stepList.scroll
	local range = (sc.GetVerticalScrollRange and sc:GetVerticalScrollRange()) or 0
	sc:SetVerticalScroll(math.max(0, math.min(range, (stepList.curRow - 6) * ROW)))
end

function M.ShowStepList()
	if not Mod.active then return end
	if not stepList then
		stepList = CreateFrame("Frame", "MagraoGuideSteps", UIParent, "BasicFrameTemplateWithInset")
		stepList:SetSize(420, 480)
		stepList:SetPoint("CENTER", 120, 0)
		stepList:SetFrameStrata("DIALOG")
		stepList:SetMovable(true)
		stepList:EnableMouse(true)
		stepList:SetClampedToScreen(true)
		stepList:RegisterForDrag("LeftButton")
		stepList:SetScript("OnDragStart", stepList.StartMoving)
		stepList:SetScript("OnDragStop", stepList.StopMovingOrSizing)
		local title = stepList.TitleText or stepList:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		if not stepList.TitleText then title:SetPoint("TOP", 0, -5) end
		stepList.title = title
		local hint = stepList:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		hint:SetPoint("TOPLEFT", 12, -30)
		hint:SetText(T("Clique: ir para o passo · Shift + clique: só marcar no mapa"))
		local scroll = CreateFrame("ScrollFrame", "MagraoGuideStepsScroll", stepList, "UIPanelScrollFrameTemplate")
		scroll:SetPoint("TOPLEFT", 10, -46)
		scroll:SetPoint("BOTTOMRIGHT", -30, 10)
		local content = CreateFrame("Frame", nil, scroll)
		content:SetSize(370, 10)
		scroll:SetScrollChild(content)
		stepList.scroll, stepList.content = scroll, content
		M.Solid(stepList)
		tinsert(UISpecialFrames, "MagraoGuideSteps")
		stepList:Hide()
	end
	if stepList:IsShown() then stepList:Hide(); return end
	stepList:Show()
	RefreshStepList()
	C_Timer.After(0, ScrollToCurrent)
end

-- lista de objetivos do jogo: até onde ela desce e onde começa (na tela); nil = fechada
local function TrackerArea()
	local f = ObjectiveTrackerFrame
	if not f or not f:IsShown() then return nil end
	local collapsed = f.isCollapsed
	if f.IsCollapsed then collapsed = f:IsCollapsed() end
	if collapsed then return nil end
	local s = f:GetEffectiveScale()
	local left, bottom = f:GetLeft(), nil
	-- a moldura tem altura fixa: vale o fim da última parte que tem conteúdo
	if type(f.modules) == "table" then
		for _, m in ipairs(f.modules) do
			if m:IsShown() and (m:GetHeight() or 0) > 1 then
				local b = m:GetBottom()
				if b then b = b * m:GetEffectiveScale(); bottom = math.min(bottom or b, b) end
			end
		end
	else
		bottom = f:GetBottom()
		bottom = bottom and bottom * s
	end
	if not left or not bottom then return nil end
	return left * s, bottom
end

-- padrão: colada na borda direita, abaixo do minimapa; com a lista de objetivos
-- aberta até ali, fica à esquerda dela. Presa por cima: cresce para baixo.
local TOP_SHARE = 0.36
function Mod.PlaceWindow()
	if not win then return end
	local p = Mod.db.pos
	if p then
		win:ClearAllPoints()
		win:SetPoint(p[1], UIParent, p[2], p[3], p[4])
		return
	end
	local scale = Mod.db.escala or 1
	local y, x = -(UIParent:GetHeight() or 768) * TOP_SHARE, 0
	local ok, left, bottom = pcall(TrackerArea)
	if ok and left and not M.IsSecret(left) and not M.IsSecret(bottom) then
		local us = UIParent:GetEffectiveScale()
		local sw, sh = (UIParent:GetWidth() or 1365) * us, (UIParent:GetHeight() or 768) * us
		-- só se a lista estiver no lado direito e chegar até a altura da guia
		if left > sw * 0.6 and bottom < sh + y * us then x = -(sw - left) / us - 8 end
	end
	win:ClearAllPoints()
	win:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", x / scale, y / scale)
	if win:IsShown() then PlaceItemButton() end
end

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoGuideFrame", UIParent, "BackdropTemplate")
	win:SetSize(330, 120)
	win:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	win:SetBackdropColor(0, 0, 0, 0.82)
	win:SetBackdropBorderColor(0.4, 0.85, 0.4, 0.9)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:SetClampedToScreen(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", function(self) if not Mod.db.travar then Mod.dragging = true; self:StartMoving() end end)
	win:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		-- travada: o arraste nem começou, não grava a posição
		if Mod.dragging then Mod.db.pos = { p, rp, x, y } end
		Mod.dragging = nil
		PlaceItemButton()
	end)
	win:SetScale(Mod.db.escala or 1)
	Mod.PlaceWindow()
	-- a lista de objetivos abre, fecha e muda de tamanho sozinha
	C_Timer.NewTicker(2, function()
		if not Mod.db.pos and not Mod.dragging and win:IsShown() and not InCombatLockdown() then Mod.PlaceWindow() end
	end)
	win.title = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	win.title:SetPoint("TOPLEFT", 12, -10)
	win.title:SetPoint("RIGHT", -30, 0)
	win.title:SetJustifyH("LEFT")
	M.OneLine(win.title)
	win.sub = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.sub:SetPoint("TOPLEFT", win.title, "BOTTOMLEFT", 0, -2)
	local close = CreateFrame("Button", nil, win, "UIPanelCloseButton")
	close:SetSize(24, 24)
	close:SetPoint("TOPRIGHT", 0, 0)
	win.body = CreateFrame("Frame", nil, win)
	win.body:SetPoint("TOPLEFT", 14, -40)
	win.body:SetSize(300, 10)
	local function Btn(text, w, point, x)
		local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
		b:SetSize(w, 20)
		b:SetPoint(point, x, 8)
		b:SetText(text)
		return b
	end
	local back = Btn(T("Voltar"), 62, "BOTTOMLEFT", 10)
	back:SetScript("OnClick", GuideBack)
	local stepsB = Btn(T("Passos"), 62, "BOTTOMLEFT", 74)
	stepsB:SetScript("OnClick", function() M.ShowStepList() end)
	stepsB:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Lista de passos da guia"))
		GameTooltip:AddLine(T("Clique: ir para o passo · Shift + clique: só marcar no mapa"), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	stepsB:SetScript("OnLeave", function() GameTooltip:Hide() end)
	win.steps = stepsB
	local listB = Btn(T("Guias"), 62, "BOTTOMLEFT", 138)
	listB:SetScript("OnClick", function() M.ShowGuideList() end)
	win.next = Btn(T("Pular"), 90, "BOTTOMRIGHT", -10)
	win.next:SetScript("OnClick", M.GuideSkip)
	-- botão de item (usar item do passo)
	itemButton = CreateFrame("Button", "MagraoGuideItemButton", UIParent, "SecureActionButtonTemplate")
	itemButton:SetSize(32, 32)
	itemButton:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
	itemButton:SetFrameStrata("MEDIUM")
	itemButton:RegisterForClicks("AnyUp", "AnyDown")
	itemButton.icon = itemButton:CreateTexture(nil, "ARTWORK")
	itemButton.icon:SetAllPoints()
	itemButton:SetScript("OnEnter", function(self)
		if not self.itemID then return end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetItemByID(self.itemID)
		GameTooltip:Show()
	end)
	itemButton:SetScript("OnLeave", function() GameTooltip:Hide() end)
	itemButton:Hide()
	win:Hide()
	local function Sync()
		UpdateItemButton(guide and steps and steps[prog.step] and steps[prog.step].useItem)
	end
	win:SetScript("OnShow", Sync)
	win:SetScript("OnHide", Sync)
end

function M.ToggleGuideWindow()
	if not Mod.active then return end
	if not win then CreateWindow() end
	if win:IsShown() then win:Hide() else win:Show(); Mod:Update() end
end

---------------------------------------------------------------------------
-- Lista de guias
---------------------------------------------------------------------------
local listRows, listHeads = {}, {}
local function ListRow(n)
	if listRows[n] then return listRows[n] end
	local b = CreateFrame("Button", nil, list.content)
	b:SetSize(366, 22)
	b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
	b.bg = b:CreateTexture(nil, "BACKGROUND")
	b.bg:SetAllPoints()
	b.bg:SetColorTexture(0.2, 0.8, 0.3, 0.18)
	b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	b.text:SetPoint("LEFT", 10, 0)
	b.text:SetWidth(270)
	b.text:SetJustifyH("LEFT")
	if b.text.SetWordWrap then b.text:SetWordWrap(false) end
	b.info = b:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	b.info:SetPoint("RIGHT", -6, 0)
	b:SetScript("OnClick", function(self)
		PlaySound(856)
		list:Hide()
		if not win then Mod.CreateWindow() end
		Mod:Start(self.guideName)
	end)
	listRows[n] = b
	return b
end

-- ordem da lista: recomendada, próxima e depois todas por nível
function Mod.GuideOrder()
	local out, used = {}, {}
	local rec = byName[Mod:RecommendedGuide() or ""]
	local nxt = rec and (rec == guide and byName[Mod:NextGuide() or ""] or NextOf(rec))
	local top = T("Recomendada para você")
	if rec then out[1] = { g = rec, section = top, kind = "rec" }; used[rec] = true end
	if nxt and not used[nxt] then out[#out + 1] = { g = nxt, section = top, kind = "next" }; used[nxt] = true end
	local rest = {}
	for _, g in ipairs(registry) do if not used[g] then rest[#rest + 1] = g end end
	table.sort(rest, function(x, y)
		if x.rank ~= y.rank then return x.rank < y.rank end
		return x.order < y.order
	end)
	for _, g in ipairs(rest) do out[#out + 1] = { g = g, section = g.section } end
	return out
end

local function FillGuideList()
	local y, n, h, lastSection = 0, 0, 0, nil
	for _, e in ipairs(Mod.GuideOrder()) do
		local g = e.g
		if e.section ~= lastSection then
			lastSection = e.section
			h = h + 1
			local fs = listHeads[h]
			if not fs then
				fs = list.content:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
				listHeads[h] = fs
			end
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", 4, -y - 6)
			fs:SetText(e.section)
			fs:Show()
			y = y + 30
		end
		n = n + 1
		local b = ListRow(n)
		b.guideName = g.name
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 0, -y)
		b.bg:SetShown(e.kind == "rec")
		local name = g.name
		if e.kind == "rec" then name = "|cff40ff40" .. name .. "|r"
		elseif Finished(g) then name = CHECK .. "|cff808080" .. name .. "|r" end
		b.text:SetText(name)
		local p = Mod.cdb.progresso[g.name]
		if Finished(g) then b.info:SetText(T("concluída"))
		elseif e.kind == "next" then b.info:SetText(T("próxima"))
		elseif p then b.info:SetText(T("passo ") .. (p.step or 1))
		else b.info:SetText(e.kind == "rec" and T("comece aqui") or "") end
		b:Show()
		y = y + 22
	end
	for k = n + 1, #listRows do listRows[k]:Hide() end
	for k = h + 1, #listHeads do listHeads[k]:Hide() end
	if n == 0 and not list.empty then
		list.empty = list.content:CreateFontString(nil, "OVERLAY", "GameFontDisable")
		list.empty:SetPoint("TOPLEFT", 6, -6)
		list.empty:SetText(T("Nenhuma guia disponível para este personagem (as guias são da Horda)."))
	end
	list.content:SetHeight(y + 10)
end

function M.ShowGuideList()
	if not Mod.active then return end
	if not list then
		list = CreateFrame("Frame", "MagraoGuideList", UIParent, "BasicFrameTemplateWithInset")
		list:SetSize(420, 480)
		list:SetPoint("CENTER")
		-- acima da janela de configurações e com fundo sólido (o do modelo é transparente aqui)
		list:SetFrameStrata("FULLSCREEN_DIALOG")
		list:SetToplevel(true)
		local solid = list:CreateTexture(nil, "BACKGROUND", nil, -8)
		solid:SetPoint("TOPLEFT", 3, -3)
		solid:SetPoint("BOTTOMRIGHT", -3, 3)
		solid:SetColorTexture(0.06, 0.06, 0.07, 0.97)
		list:SetMovable(true)
		list:EnableMouse(true)
		list:RegisterForDrag("LeftButton")
		list:SetScript("OnDragStart", list.StartMoving)
		list:SetScript("OnDragStop", list.StopMovingOrSizing)
		local title = list.TitleText or list:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		if not list.TitleText then title:SetPoint("TOP", 0, -5) end
		title:SetText(T("Escolha uma guia"))
		local scroll = CreateFrame("ScrollFrame", "MagraoGuideListScroll", list, "UIPanelScrollFrameTemplate")
		scroll:SetPoint("TOPLEFT", 10, -30)
		scroll:SetPoint("BOTTOMRIGHT", -30, 40)
		local content = CreateFrame("Frame", nil, scroll)
		content:SetSize(370, 10)
		scroll:SetScrollChild(content)
		list.content, list.scroll = content, scroll
		local reset = CreateFrame("Button", nil, list, "UIPanelButtonTemplate")
		reset:SetSize(180, 20)
		reset:SetPoint("BOTTOM", 0, 12)
		reset:SetText(T("Recomeçar guia ativa"))
		reset:SetScript("OnClick", function()
			if guide then Mod.cdb.progresso[guide.name] = nil; guide.steps = nil; Mod:Start(guide.name); list:Hide() end
		end)
		tinsert(UISpecialFrames, "MagraoGuideList")
	end
	FillGuideList()
	if list.scroll.SetVerticalScroll then list.scroll:SetVerticalScroll(0) end
	list:Show()
end

---------------------------------------------------------------------------
-- Chegada aos destinos
---------------------------------------------------------------------------
-- A seta agora é do módulo Navegação, mas o avanço da guia ao chegar num
-- waypoint continua aqui (funciona mesmo com a Navegação desligada).
function Mod.GetSteps() return steps end
Mod.StepWaypoint = StepWaypoint
function Mod.GetTarget() return target end

local function Distance(wp)
	local px, py, inst = M.SafeWorld("player")
	if not px or not wp.wx then return nil end
	if wp.inst and inst and wp.inst ~= inst then return nil end
	local dx, dy = wp.wx - px, wp.wy - py
	return math.sqrt(dx * dx + dy * dy)
end
Mod.Distance = Distance

local function CheckArrival()
	local wp = target
	if not wp or not guide or not steps then return end
	local d = Distance(wp)
	if detour and detour.grind then
		local st = steps[detour.grind]
		for k, w in ipairs(st.wps) do
			if w == wp and d and d <= math.max(w.radius or 0, 15) and not (st.upVisto and st.upVisto[k]) then
				st.upVisto = st.upVisto or {}
				st.upVisto[k] = true
				RequestUpdate()
				return
			end
		end
	end
	if not d or d > (wp.radius or 5) then return end
	local changed
	-- o passo exigido (#requires) também conta, mesmo se não estiver na janela
	local list = { PendingReq(steps[prog.step] or {}) }
	for _, j in ipairs(shown) do list[#list + 1] = j end
	for _, j in ipairs(list) do
		local st = steps[j]
		for k, w in ipairs(st.wps) do
			if w == wp then
				st.reached = st.reached or {}
				if not st.reached[k] and not (st.byGoal and not w.intermediate and #st.goals > 0) then st.reached[k] = true; changed = true end
				if not w.intermediate and w.radius and st.arrive and not st.arrived and (not st.byGoal or k == #st.wps) then st.arrived = true; changed = true end
			end
		end
	end
	if changed then RequestUpdate() end
end
Mod.CheckArrival = CheckArrival
Mod.CreateWindow = CreateWindow

local function CreateArrivalWatcher()
	local f = CreateFrame("Frame")
	local acc = 0
	f:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.2 then return end
		acc = 0
		CheckArrival()
	end)
end

---------------------------------------------------------------------------
-- Automação de missões
---------------------------------------------------------------------------
local acceptSet, turninSet = {}, {}
function Mod:BuildQuestSet()
	wipe(acceptSet); wipe(turninSet)
	if not steps then return end
	for _, s in ipairs(steps) do
		if not s.never then
			for _, g in ipairs(s.goals) do
				if g.cmd == "accept" and g.id then acceptSet[g.id] = true end
				if g.cmd == "turnin" and g.id then turninSet[g.id] = true end
			end
		end
	end
end

-- API usada pelo módulo Missões
-- Retorna: guia ativa?, missões para aceitar, missões para entregar
function M.GuideQuestInfo()
	return guide ~= nil and Mod.active, acceptSet, turninSet
end

-- Destinos de voo dos passos visíveis agora: { {arg = "Crossroads", text = "Voe para A Encruzilhada"}, ... }
function M.GuideFlyTargets()
	local out = {}
	if not guide or not steps then return out end
	for _, j in ipairs(shown) do
		for _, el in ipairs(steps[j].goals) do
			if el.cmd == "fly" and not flags[el] then
				out[#out + 1] = { arg = el.args[1], text = el.text }
			end
		end
	end
	return out
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
local function FlagCurrent(cmd, match)
	if not guide then return end
	for _, j in ipairs(shown) do
		for _, el in ipairs(steps[j].goals) do
			if el.cmd == cmd and (not match or match(el)) then flags[el] = true end
		end
	end
	RequestUpdate()
end

local onTaxi = false
function Mod:OnLoad()
	CreateWindow()
	if M.NavOnChange then M.NavOnChange(function() UpdateMarks() end) end
	CreateArrivalWatcher()
	RegisterPending()
	for _, ev in ipairs({ "QUEST_LOG_UPDATE", "QUEST_REMOVED", "PLAYER_LEVEL_UP", "PLAYER_XP_UPDATE", "BAG_UPDATE_DELAYED",
		"LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA", "PLAYER_MONEY" }) do
		M:On(ev, RequestUpdate)
	end
	M:On("QUEST_ACCEPTED", function(_, a, b)
		local id = b or a
		if type(id) == "number" then recent.accept[id] = GetTime() end
		RequestUpdate()
	end)
	M:On("QUEST_TURNED_IN", function(_, id)
		if id then recent.turnin[id] = true end
		RequestUpdate()
	end)
	M:On("TAXIMAP_OPENED", function()
		-- grava os voos que você conhece (as guias escolhem entre voar e ir a pé)
		pcall(function()
			local map = GetTaxiMapID and GetTaxiMapID()
			local nodes = map and C_TaxiMap and C_TaxiMap.GetAllTaxiNodes and C_TaxiMap.GetAllTaxiNodes(map)
			for _, n in ipairs(nodes or {}) do
				if n.nodeID and (n.state == 0 or n.state == 1) then
					Mod.cdb.voos = Mod.cdb.voos or {}
					Mod.cdb.voos[n.nodeID] = true
				end
			end
		end)
		FlagCurrent("fp")
	end)
	M:On("HEARTHSTONE_BOUND", function() FlagCurrent("home") end)
	M:On("MERCHANT_SHOW", function() FlagCurrent("vendor") end)
	M:On("TRAINER_SHOW", function() FlagCurrent("trainer") end)
	M:On("UNIT_SPELLCAST_SUCCEEDED", function(_, unit, _, spellID)
		if unit ~= "player" then return end
		if spellID == 8690 then FlagCurrent("hs") end
		FlagCurrent("cast", function(el) return el.id == spellID end)
	end)
	M:On("PLAYER_CONTROL_LOST", function() C_Timer.After(0.5, function() if UnitOnTaxi("player") then onTaxi = true end end) end)
	M:On("PLAYER_CONTROL_GAINED", function()
		if onTaxi then onTaxi = false; FlagCurrent("fly") end
	end)
	M:On("PLAYER_REGEN_ENABLED", function()
		if guide and steps and steps[prog.step] then UpdateItemButton(steps[prog.step].useItem) end
	end)
end

function Mod:OnOptionChanged(key)
	if key == "escala" and win then win:SetScale(self.db.escala); if not self.db.pos then Mod.PlaceWindow() end; PlaceItemButton() end
	if key == "hardcore" or key == "casaLeiloes" then
		if guide then guide.steps = nil; self:Start(guide.name) end
	end
	if key == "pinoMapa" then SetTarget(target) end
end

function Mod:OnLogin()
	local name = self.cdb.ativa
	if name and byName[name] then
		self:Start(name)
		if not self.db.mostrarAoEntrar then win:Hide() end
		-- terminou antes de sair do jogo: segue para a próxima
		if prog.fim and prog.step > #steps and self.db.autoProxima then
			C_Timer.After(3, function()
				local n = guide and prog.fim and prog.step > #steps and Mod:NextGuide()
				if n then M.Print("próxima guia: %s", n); Mod:Start(n) end
			end)
		end
	elseif #registry > 0 then
		C_Timer.After(5, function()
			M.Print("guias da Horda prontas! Clique com o botão direito no ícone do minimapa ou digite |cffffd100/magrao guia|r.")
			local rec = Mod:RecommendedGuide()
			if rec then M.Print("guia recomendada para você: %s", rec) end
		end)
	end
end

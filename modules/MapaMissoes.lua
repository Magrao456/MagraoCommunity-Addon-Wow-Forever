-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Missões no mapa
-- Ícones pequenos no mapa: objetivos que faltam, onde entregar as missões
-- prontas e quem tem missão nova para você.
local _, M = ...
local T = M.T

local Mod = M:NewModule("mapaMissoes", T("Missões no mapa"), {
	enabled = true,
	objetivos = true, entregas = true, soEntregar = false, disponiveis = true, baixas = false, soPossiveis = true,
	minimapa = true, areaAzulMini = true, tamMinimapa = 0.8,
	placas = true, dicaUnidade = true,
	tamMonster = 0.7, tamItem = 0.7, tamObject = 0.7, tamTurnin = 1, tamAvailable = 1, agrupar = true, longe = true, moldura = true,
})
Mod.description = T("Ícones das suas missões no mapa: objetivos, onde entregar e quem tem missão nova. Clique num ícone para marcar o caminho até ele.")

Mod.options = {
	{ type = "header", text = "O que mostrar" },
	{ type = "check", key = "objetivos", label = "Objetivos das missões (monstros, itens, objetos)", tip = "Cada objetivo que falta aparece onde ele fica e some quando você completa aquela parte." },
	{ type = "check", key = "entregas", label = "Onde entregar as missões prontas (?)" },
	{ type = "check", key = "soEntregar", label = "Só as missões para entregar", tip = "No mapa grande ficam só os (?) das missões prontas: somem os objetivos, as missões novas (!) e os números das missões que ainda faltam. Também liga e desliga no botão \"Só entregas\" no canto do mapa." },
	{ type = "button", label = "Rota de entrega (ligar/parar)", tip = "A seta leva até a missão pronta mais perto e diz com quem falar. Entregou, ela vai sozinha para a próxima mais perto, até acabar. Também no botão \"Rota de entrega\" no canto do mapa ou com /entregar.", func = function() if M.ToggleTurnInRoute then M.ToggleTurnInRoute() end end },
	{ type = "check", key = "moldura", label = "Bolinha de moldura nos ícones das missões", tip = "O botão redondo de missão do próprio jogo em volta do (?) de entrega e dos objetivos (caveira, bolsa, engrenagem). O (!) de missão nova fica solto, como no jogo." },
	{ type = "check", key = "disponiveis", label = "Missões disponíveis para você (!)", tip = "Só as da sua facção, classe e nível, que você já pode pegar." },
	{ type = "check", key = "soPossiveis", label = "Só as missões que você pode pegar agora", indent = 20, tip = "Esconde missões de NPC inimigo, de evento, de profissão ou reputação que você não tem, de nível máximo passado e as que já não dá para pegar por ter feito outra.", requires = function() return Mod.db.disponiveis end },
	{ type = "check", key = "baixas", label = "Incluir missões de nível bem baixo (cinzas)", indent = 20, requires = function() return Mod.db.disponiveis end },
	{ type = "header", text = "Missões no minimapa" },
	{ type = "check", key = "minimapa", label = "Ícones das missões no minimapa", tip = "Os mesmos ícones do mapa (objetivos, onde entregar e missões novas) aparecem no minimapa, no lugar certo." },
	{ type = "slider", key = "tamMinimapa", label = "Tamanho dos ícones no minimapa", indent = 20, min = 0.4, max = 1.6, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end, requires = function() return Mod.db.minimapa end },
	{ type = "check", key = "areaAzulMini", label = "Esconder a área azul do minimapa", reload = true, tip = "O jogo pinta no minimapa a região dos objetivos. Para ela voltar, desmarque e recarregue a interface." },
	{ type = "header", text = "No mundo" },
	{ type = "check", key = "placas", label = "Ícone pequeno em cima dos monstros da missão", tip = "Aparece acima da placa de nome (as placas de nome precisam estar ligadas, tecla V). Some quando você completa aquela parte da missão." },
	{ type = "check", key = "dicaUnidade", label = "Mostrar a missão no tooltip do monstro", tip = "Passando o mouse no monstro aparece de qual missão ele é e o progresso." },
	{ type = "header", text = "Tamanho dos ícones" },
	{ type = "slider", key = "tamMonster", label = "Caveira (monstros)", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "slider", key = "tamItem", label = "Bolsa (itens)", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "slider", key = "tamObject", label = "Engrenagem (objetos)", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "slider", key = "tamTurnin", label = "Entregar (?)", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "slider", key = "tamAvailable", label = "Missão nova (!)", min = 0.3, max = 1.8, step = 0.05, format = function(v) return math.floor(v * 100 + 0.5) .. "%" end },
	{ type = "check", key = "agrupar", label = "Juntar os ícones amontoados do mesmo objetivo", tip = "Vários pontos do mesmo objetivo viram um ícone só. Aproximando o mapa, eles se separam." },
	{ type = "check", key = "longe", label = "Ícones menores com o mapa afastado" },
	{ type = "text", text = "Clique num ícone para marcar o caminho até ele (seta e linha laranja)." },
}

---------------------------------------------------------------------------
-- Dados
---------------------------------------------------------------------------
local function band(a, b)
	local r, bit = 0, 1
	while a > 0 and b > 0 do
		if a % 2 == 1 and b % 2 == 1 then r = r + bit end
		a, b, bit = math.floor(a / 2), math.floor(b / 2), bit * 2
	end
	return r
end

-- "mapa:x.y,x.y;mapa:..." -> { [mapa] = { {x, y}, ... } } (0-1)
local spawnCache = { n = {}, o = {} }
local function Spawns(kind, id)
	local cache = spawnCache[kind]
	if cache[id] ~= nil then return cache[id] or nil end
	local src = (kind == "n" and M.QuestSpawnN or M.QuestSpawnO)
	local e = src and src[id]
	if not e then cache[id] = false; return nil end
	local out = {}
	for map, list in e[2]:gmatch("(%d+):([^;]+)") do
		local pts = {}
		for x, y in list:gmatch("(%d+)%.(%d+)") do pts[#pts + 1] = { tonumber(x) / 1000, tonumber(y) / 1000 } end
		out[tonumber(map)] = pts
	end
	out.name = e[1]
	out.fac = e[3] -- "A", "H", "AH" ou "" (hostil a todos)
	cache[id] = out
	return out
end

local function SplitRefs(str)
	local out = {}
	for kind, id in (str or ""):gmatch("([no])(%d+)") do out[#out + 1] = { kind, tonumber(id) } end
	return out
end

-- objetivos: { {type = "monster"|"object"|"item", refs = { {kind, id}, ... } } }
local goalCache = {}
local function Goals(qid)
	if goalCache[qid] then return goalCache[qid] end
	local q = M.QuestDB and M.QuestDB[qid]
	local out = {}
	if q then
		for part in (q[6] or ""):gmatch("[^;]+") do
			local item, srcs = part:match("^i(%d+)=(.+)$")
			if item then
				out[#out + 1] = { type = "item", item = tonumber(item), refs = SplitRefs(srcs) }
			else
				local kind, id = part:match("^([no])(%d+)$")
				if kind then out[#out + 1] = { type = kind == "n" and "monster" or "object", refs = { { kind, tonumber(id) } } } end
			end
		end
	end
	goalCache[qid] = out
	return out
end

local function Title(qid)
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(qid)
	if t and t ~= "" then return t end
	if C_QuestLog.RequestLoadQuestByID then pcall(C_QuestLog.RequestLoadQuestByID, qid) end -- o nome no idioma do jogo chega logo depois
	local q = M.QuestDB and M.QuestDB[qid]
	return q and q[11] or ("#" .. qid)
end

local function IsDone(qid)
	if C_QuestLog.IsQuestFlaggedCompleted then return C_QuestLog.IsQuestFlaggedCompleted(qid) end
	return false
end

---------------------------------------------------------------------------
-- Registro de missões
---------------------------------------------------------------------------
local function QuestLog()
	local list = {}
	local n = C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetNumQuestLogEntries() or 0
	for i = 1, n do
		local info = C_QuestLog.GetInfo and C_QuestLog.GetInfo(i)
		if info and not info.isHeader and info.questID and info.questID > 0 then
			local complete = (C_QuestLog.IsComplete and C_QuestLog.IsComplete(info.questID)) or info.isComplete == 1 or info.isComplete == true
			list[info.questID] = { complete = complete and true or false }
		end
	end
	return list
end
Mod.QuestLog = QuestLog

-- quais objetivos ainda faltam: liga os do banco com os do jogo pela ordem de cada tipo
local function MissingGoals(qid)
	local goals = Goals(qid)
	local objs = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(qid) or {}
	local byType = {}
	for _, o in ipairs(objs) do
		local t = o.type == "item" and "item" or (o.type == "object" and "object" or "monster")
		byType[t] = byType[t] or {}
		table.insert(byType[t], o)
	end
	local used, out = {}, {}
	for _, g in ipairs(goals) do
		used[g.type] = (used[g.type] or 0) + 1
		local o = byType[g.type] and byType[g.type][used[g.type]]
		-- objetos do banco às vezes aparecem no jogo como "monster"
		if not o and g.type == "object" and byType.monster then o = byType.monster[used[g.type]] end
		if not (o and o.finished) then out[#out + 1] = { goal = g, obj = o } end
	end
	return out
end
Mod.MissingGoals = MissingGoals

---------------------------------------------------------------------------
-- Missões disponíveis
---------------------------------------------------------------------------
local RACE_BITS = { Human = 1, Orc = 2, Dwarf = 4, NightElf = 8, Scourge = 16, Undead = 16, Tauren = 32, Gnome = 64, Troll = 128 }
local CLASS_BITS = { WARRIOR = 1, PALADIN = 2, HUNTER = 4, ROGUE = 8, PRIEST = 16, SHAMAN = 64, MAGE = 128, WARLOCK = 256, DRUID = 1024 }
local startersByMap -- [mapID] = { {qid, x, y, kind, id}, ... }

local function BuildStarters()
	startersByMap = {}
	for qid, q in pairs(M.QuestDB or {}) do
		for _, ref in ipairs(SplitRefs(q[4])) do
			local sp = Spawns(ref[1], ref[2])
			for map, pts in pairs(sp or {}) do
				if type(map) == "number" then
					local list = startersByMap[map]
					if not list then list = {}; startersByMap[map] = list end
					for i = 1, math.min(#pts, 3) do list[#list + 1] = { qid, pts[i][1], pts[i][2], ref[1], ref[2], sp.fac } end
				end
			end
		end
	end
end

-- profissões: id da habilidade -> nomes (o jogo mostra o nome no idioma do cliente)
local SKILLS = {
	[129] = { "First Aid", "Primeiros Socorros", "Primeros auxilios" }, [164] = { "Blacksmithing", "Ferraria", "Herrería" },
	[165] = { "Leatherworking", "Couraria", "Peletería" }, [171] = { "Alchemy", "Alquimia", "Alquimia" },
	[182] = { "Herbalism", "Herborismo", "Herboristería" }, [185] = { "Cooking", "Culinária", "Cocina" },
	[186] = { "Mining", "Mineração", "Minería" }, [197] = { "Tailoring", "Alfaiataria", "Sastrería" },
	[202] = { "Engineering", "Engenharia", "Ingeniería" }, [333] = { "Enchanting", "Encantamento", "Encantamiento" },
	[356] = { "Fishing", "Pesca", "Pesca" }, [393] = { "Skinning", "Esfolamento", "Desuello" },
}
local function SkillRank(id)
	local names = SKILLS[id]
	if not names or not (GetNumSkillLines and GetSkillLineInfo) then return nil end
	for i = 1, GetNumSkillLines() do
		local name, header, _, rank = GetSkillLineInfo(i)
		if name and not header then
			for _, n in ipairs(names) do if n == name then return rank or 0 end end
		end
	end
	return 0
end

M.SkillRank = SkillRank

local function RepValue(id)
	if not GetFactionInfoByID then return nil end
	local ok, name, _, _, _, _, value = pcall(GetFactionInfoByID, id)
	if ok and name then return value end
end

local function InLogOrDone(list, inLog)
	for p in (list or ""):gmatch("%d+") do
		local id = tonumber(p)
		if inLog[id] or IsDone(id) then return true end
	end
	return false
end

-- a raça e a classe podem fazer esta missão?
function M.QuestMaskOK(q)
	local race = q[9] or 0
	local rb = RACE_BITS[select(2, UnitRace("player")) or ""]
	if race > 0 and rb and band(race % 4294967296, rb) == 0 then return false end
	local cls = q[10] or 0
	local cb = CLASS_BITS[select(2, UnitClass("player")) or ""]
	return not (cls > 0 and cb and band(cls, cb) == 0)
end

local function Available(qid, inLog, level)
	local q = M.QuestDB[qid]
	if not q or inLog[qid] or IsDone(qid) then return false end
	local fac = q[3]
	local my = UnitFactionGroup("player")
	if fac == "H" and my ~= "Horde" then return false end
	if fac == "A" and my ~= "Alliance" then return false end
	-- nível mínimo; algumas missões do Forever vêm sem ele: estima pelo nível
	-- da missão (no jogo, dá para pegar até uns 5 níveis abaixo dela)
	local minL = q[2] or 0
	if minL <= 0 and (q[1] or 0) > 0 then minL = q[1] - 5 end
	if minL > level then return false end
	-- missão muito acima do seu nível (vermelha): ainda não dá para fazer
	if Mod.db.soPossiveis and (q[1] or 0) > level + 5 then return false end
	if not Mod.db.baixas and (q[1] or 0) > 0 and q[1] < level - 6 then return false end
	local race = q[9] or 0
	local _, raceFile = UnitRace("player")
	local rb = RACE_BITS[raceFile or ""]
	if race > 0 and rb and band(race % 4294967296, rb) == 0 then return false end
	local cls = q[10] or 0
	local cb = CLASS_BITS[select(2, UnitClass("player")) or ""]
	if cls > 0 and cb and band(cls, cb) == 0 then return false end
	for p in (q[7] or ""):gmatch("%d+") do
		if not IsDone(tonumber(p)) then return false end
	end
	local any = q[8] or ""
	if any ~= "" then
		local ok = false
		for p in any:gmatch("%d+") do if IsDone(tonumber(p)) then ok = true; break end end
		if not ok then return false end
	end
	if Mod.db.soPossiveis then
		-- nível máximo para pegar
		if (q[13] or 0) > 0 and level > q[13] then return false end
		-- missões de evento (feiras, festas) só aparecem na época
		if band(q[12] or 0, 2) ~= 0 then return false end
		-- já fez (ou está fazendo) uma das que excluem esta
		if InLogOrDone(q[14], inLog) then return false end
		-- profissão exigida
		local sk, sl = (q[15] or ""):match("^(%d+):(%d+)$")
		if sk then
			local rank = SkillRank(tonumber(sk))
			if not rank or rank < tonumber(sl) or rank == 0 then return false end
		end
		-- reputação mínima
		local rf, rv = (q[16] or ""):match("^(%d+):(%-?%d+)$")
		if rf then
			local v = RepValue(tonumber(rf))
			if not v or v < tonumber(rv) then return false end
		end
	end
	return true
end
Mod.Available = Available

---------------------------------------------------------------------------
-- Local de entrega (usado também pela navegação "ir até a missão")
---------------------------------------------------------------------------
-- primeiro objetivo que falta (o mais perto: na sua zona, se tiver)
function M.QuestGoalPoint(qid)
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local first
	for _, m in ipairs(MissingGoals(qid)) do
		for _, ref in ipairs(m.goal.refs or {}) do
			local sp = Spawns(ref[1], ref[2])
			for map, pts in pairs(sp or {}) do
				if type(map) == "number" and pts[1] then
					local p = { mapID = map, x = pts[1][1], y = pts[1][2], label = (sp.name or "") .. " · " .. Title(qid) }
					if map == here then return p end
					first = first or p
				end
			end
		end
	end
	return first
end

local function NpcPoint(qid, field)
	local q = M.QuestDB and M.QuestDB[qid]
	if not q then return nil end
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local first
	for _, ref in ipairs(SplitRefs(q[field])) do
		local sp = Spawns(ref[1], ref[2])
		for map, pts in pairs(sp or {}) do
			if type(map) == "number" and pts[1] then
				local p = { mapID = map, x = pts[1][1], y = pts[1][2], label = (sp.name or "") .. " · " .. Title(qid) }
				if map == here then return p end
				first = first or p
			end
		end
	end
	return first
end
function M.QuestTurnInPoint(qid) return NpcPoint(qid, 5) end
-- quem dá a missão
function M.QuestStartPoint(qid) return NpcPoint(qid, 4) end

---------------------------------------------------------------------------
-- Ícones
---------------------------------------------------------------------------
local Map
local function Child() return Map and Map.ScrollContainer and Map.ScrollContainer.Child end

local ICON = {
	monster = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull",
	item = "Interface\\Icons\\INV_Misc_Bag_10",
	object = "Interface\\Icons\\INV_Misc_Gear_01",
	turnin = "Interface\\GossipFrame\\ActiveQuestIcon",
	available = "Interface\\GossipFrame\\AvailableQuestIcon",
}
local SIZE = { monster = 17, item = 17, object = 17, turnin = 20, available = 20 }

local OPT = { monster = "tamMonster", item = "tamItem", object = "tamObject", turnin = "tamTurnin", available = "tamAvailable" }
-- o desenho pode ser pequeno, mas o mouse precisa de um mínimo para acertar
local HIT = 14
local function SetPinSize(p, kind)
	local sz = (SIZE[kind] or 16) * (Mod.db[OPT[kind] or ""] or 1)
	-- "só para entregar": o "?" fica bem maior, para achar fácil até no continente
	if kind == "turnin" and Mod.db.soEntregar then sz = sz * 1.4 end
	p:SetSize(sz, sz)
	p.size = sz
	p.pad = math.max(0, (HIT - sz) / 2)
	if p.SetHitRectInsets then p:SetHitRectInsets(-p.pad, -p.pad, -p.pad, -p.pad) end
end

local pins, used = {}, 0
local gen, fadeFrom = 0, 0 -- lista refeita; hora em que o mapa abriu ou trocou

local function Acquire()
	used = used + 1
	local p = pins[used]
	if p then return p end
	local c = Child()
	p = CreateFrame("Frame", nil, c)
	p:SetFrameLevel(c:GetFrameLevel() + 720)
	p:EnableMouse(true)
	-- só a dica: clique e arraste passam para o mapa (assim o mapa arrasta por cima dos ícones)
	if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	-- borda escura + anel colorido + símbolo no meio (bem visível sobre o terreno)
	p.edge = p:CreateTexture(nil, "BACKGROUND", nil, -1)
	p.edge:SetPoint("TOPLEFT", -1.5, 1.5)
	p.edge:SetPoint("BOTTOMRIGHT", 1.5, -1.5)
	p.edge:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
	p.edge:SetVertexColor(0, 0, 0, 0.9)
	p.ring = p:CreateTexture(nil, "BORDER")
	p.ring:SetAllPoints()
	p.ring:SetTexture("Interface\\CharacterFrame\\TempPortraitAlphaMask")
	p.icon = p:CreateTexture(nil, "ARTWORK")
	p.icon:SetAllPoints()
	-- brilho em volta do "?" no modo "só para entregar" (pisca de leve)
	p.glow = p:CreateTexture(nil, "BACKGROUND", nil, -2)
	p.glow:SetPoint("CENTER")
	p.glow:Hide()
	p:SetScript("OnEnter", function(self)
		local d = self.data
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		self.hover = true
		GameTooltip:AddLine(d.title, 1, 0.82, 0)
		for _, t in ipairs(self.more or {}) do GameTooltip:AddLine(t, 1, 0.82, 0) end
		if (self.count or 1) > 1 then GameTooltip:AddLine((T("%d lugares aqui")):format(self.count), 0.75, 0.75, 0.75) end
		if d.line then GameTooltip:AddLine(d.line, 1, 1, 1, true) end
		if d.sub then GameTooltip:AddLine(d.sub, 0.75, 0.75, 0.75, true) end
		if d.qid then
			GameTooltip:AddLine(T("Clique: ver os detalhes e marcar o caminho"), 0.5, 0.8, 1)
		else
			GameTooltip:AddLine(T("Clique: marcar o caminho até aqui"), 0.5, 0.8, 1)
		end
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function(self) self.hover = nil; GameTooltip:Hide() end)

	pins[used] = p
	return p
end

-- moldura no estilo do próprio jogo: o botão redondo de missão do mapa
-- (o mesmo do "?" do jogo). As artes vêm do cliente; se faltarem, fica só o ícone
local POI = { ring = "UI-QuestPoi-QuestNumber", turnin = "UI-QuestIcon-TurnIn-Normal", available = "QuestNormal" }
local atlasOK = {}
local function HasAtlas(name)
	if atlasOK[name] == nil then
		local get = C_Texture and C_Texture.GetAtlasInfo
		local ok, info = false, nil
		if type(get) == "function" then ok, info = pcall(get, name) end
		atlasOK[name] = (ok and info ~= nil) and true or false
	end
	return atlasOK[name]
end
local function SetIcon(p, kind)
	-- "?" e "!" com a arte do jogo; objetivos com o ícone de sempre
	local atlas = POI[kind]
	if atlas and p.icon.SetAtlas and HasAtlas(atlas) then
		p.icon:SetAtlas(atlas)
		return
	end
	p.icon:SetTexture(ICON[kind])
	if kind == "monster" or kind == "turnin" or kind == "available" then p.icon:SetTexCoord(0, 1, 0, 1)
	else p.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
end
local function Style(p, kind)
	SetIcon(p, kind)
	p.icon:SetDesaturated(false)
	p.icon:SetVertexColor(1, 1, 1)
	p.icon:ClearAllPoints()
	if p.edge then p.edge:Hide() end
	if p.glow then
		local glow = kind == "turnin" and Mod.db.soEntregar and p.glow.SetAtlas and HasAtlas("UI-QuestPoi-InnerGlow")
		if glow then
			p.glow:SetAtlas("UI-QuestPoi-InnerGlow")
			p.glow:SetBlendMode("ADD")
			p.glow:SetSize((p.size or 20) * 2, (p.size or 20) * 2)
		end
		p.glow:SetShown(glow and true or false)
	end
	-- missão nova (!) fica solta, como no jogo; entrega e objetivos ganham o botão redondo
	local framed = p.ring and kind ~= "available" and Mod.db.moldura ~= false and p.ring.SetAtlas and HasAtlas(POI.ring)
	if framed then
		p.ring:SetAtlas(POI.ring)
		p.ring:SetVertexColor(1, 1, 1, 1)
		p.ring:ClearAllPoints()
		local o = (p.size or 16) * 0.15
		p.ring:SetPoint("TOPLEFT", -o, o)
		p.ring:SetPoint("BOTTOMRIGHT", o, -o)
		p.ring:Show()
		-- o "?" do jogo já é desenhado para caber no botão; os outros ficam menores no meio
		local s = kind == "turnin" and 0 or (p.size or 16) * 0.2
		p.icon:SetPoint("TOPLEFT", s, -s)
		p.icon:SetPoint("BOTTOMRIGHT", -s, s)
	else
		if p.ring then p.ring:Hide() end
		p.icon:SetAllPoints()
	end
end

-- ponto de um mapa no mapa aberto (zona dentro do continente etc.)
local function Project(srcMap, x, y, shown)
	if srcMap == shown then return x, y end
	if M.MapProject then return M.MapProject(srcMap, x, y, shown) end
	local ok, l, r, t, b = pcall(C_Map.GetMapRectOnMap, srcMap, shown)
	if ok and l and r > l and b > t then return l + x * (r - l), t + y * (b - t) end
end

local ourTurnIn = {} -- missões prontas que o Magrão desenhou no mapa aberto (o "?" do jogo delas sai)
Mod.ourTurnIn = ourTurnIn

local MAX = 700

local function AddPoints(sp, shown, isZoneShown, make)
	local wide = isZoneShown and M.WideMaps and M.WideMaps(shown)
	for map, pts in pairs(sp or {}) do
		if type(map) == "number" and (map == shown or not isZoneShown or wide and wide[map]) then
			for _, pt in ipairs(pts) do
				if used >= MAX then return end
				local x, y = Project(map, pt[1], pt[2], shown)
				if x and (wide or x >= 0 and x <= 1 and y >= 0 and y <= 1) then
					local d = make()
					d.x, d.y, d.mapID, d.srcX, d.srcY = x, y, map, pt[1], pt[2]
					local p = Acquire()
					p.data = d
					SetPinSize(p, d.kind)
					Style(p, d.kind) -- depois do tamanho: a moldura usa o tamanho
					p:Show()
				end
			end
		end
	end
end

local function Refresh()
	for i = 1, #pins do pins[i]:Hide() end
	used, gen = 0, gen + 1
	wipe(ourTurnIn)
	if not (Mod.active and Map and Map:IsShown() and M.QuestDB) then return end
	local shown = Map:GetMapID()
	local info = shown and C_Map.GetMapInfo(shown)
	if not info or (info.mapType or 0) < 2 then return end
	local isZoneShown = info.mapType >= 3
	-- continente com zoom (mapa único): mostra tudo das zonas, projetado
	local c = Map.ScrollContainer
	local zoomed = false
	if info.mapType == 2 and c.GetScaleForMinZoom then
		local okm, minS = pcall(c.GetScaleForMinZoom, c)
		local cur = (c.GetCanvasScale and c:GetCanvasScale()) or c.Child:GetScale()
		zoomed = okm and minS and cur and cur > minS * 2.5 or false
	end
	local detailed = isZoneShown or zoomed
	-- "só para entregar": o mapa grande mostra só onde entregar as prontas
	local onlyTurnIn = Mod.db.soEntregar
	local log = QuestLog()
	-- objetivos e entregas
	for qid, st in pairs(log) do
		local q = M.QuestDB[qid]
		if q then
			local title = Title(qid)
			if st.complete then
				if Mod.db.entregas or onlyTurnIn then
					for _, ref in ipairs(SplitRefs(q[5])) do
						local sp = Spawns(ref[1], ref[2])
						AddPoints(sp, shown, isZoneShown, function()
							ourTurnIn[qid] = true
							return { kind = "turnin", qid = qid, title = title, line = T("Pronta para entregar"), sub = sp.name }
						end)
					end
				end
			elseif Mod.db.objetivos and detailed and not onlyTurnIn then
				for _, m in ipairs(MissingGoals(qid)) do
					local g = m.goal
					local line = m.obj and m.obj.text or nil
					for _, ref in ipairs(g.refs) do
						local sp = Spawns(ref[1], ref[2])
						AddPoints(sp, shown, isZoneShown, function()
							return { kind = g.type, qid = qid, title = title, line = line, sub = sp.name }
						end)
					end
				end
			end
		end
	end
	-- missões disponíveis (só no mapa da zona)
	if Mod.db.disponiveis and detailed and not onlyTurnIn then
		if not startersByMap then BuildStarters() end
		local level = UnitLevel("player") or 1
		local seen = {}
		local maps = { shown }
		if not isZoneShown and C_Map.GetMapChildrenInfo then
			for _, z in ipairs(C_Map.GetMapChildrenInfo(shown, 3) or {}) do maps[#maps + 1] = z.mapID end
		end
		-- mapa preso na zona (combate): as missões das vizinhas também
		local wide = isZoneShown and M.WideMaps and M.WideMaps(shown)
		for id in pairs(wide or {}) do maps[#maps + 1] = id end
		for _, src in ipairs(maps) do
		for _, s in ipairs(startersByMap[src] or {}) do
			if used >= MAX then break end
			local qid = s[1]
			local key = qid .. ":" .. s[2] .. ":" .. s[3]
			local px, py = Project(src, s[2], s[3], shown)
			local friendly = true
			if Mod.db.soPossiveis and s[4] == "n" then
				local letter = UnitFactionGroup("player") == "Horde" and "H" or "A"
				friendly = (s[6] or ""):find(letter, 1, true) ~= nil
			end
			if friendly and px and (wide or px >= 0 and px <= 1 and py >= 0 and py <= 1) and not seen[key] and Available(qid, log, level) then
				seen[key] = true
				local q = M.QuestDB[qid]
				local sp = Spawns(s[4], s[5])
				local p = Acquire()
				p.data = { kind = "available", x = px, y = py, mapID = src, srcX = s[2], srcY = s[3],
					title = Title(qid), line = (T("Nível %d")):format(q[1] or 0), sub = sp and sp.name }
				SetPinSize(p, "available")
				Style(p, "available")
				if (q[1] or 0) > 0 and q[1] < level - 6 then p.icon:SetDesaturated(true) end
				p:Show()
			end
		end
		end
	end
end
Mod.Refresh = Refresh
function Mod.Count() return used end

-- abre a página da missão no painel do mapa, sem trocar o mapa
-- (o jogo só faz isso nos ícones dele; os nossos ficam por cima ou onde o jogo não põe ícone)
local function OpenDetails(qid)
	if not qid then return end
	local mapMod = M.byKey and M.byKey.mapa
	if mapMod and mapMod.db and mapMod.db.janelaDetalhes and M.ShowQuestWindow and M.ShowQuestWindow(qid) then return end
	-- a página do jogo é uma janela protegida: addon não abre em combate
	if InCombatLockdown() then return end
	local idx = C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetLogIndexForQuestID(qid)
	if not idx or idx == 0 then return end
	local qf = QuestMapFrame
	if qf and not qf:IsVisible() and Map then
		if Map.HandleUserActionOpenQuestLog then pcall(Map.HandleUserActionOpenQuestLog, Map)
		elseif Map.SetQuestLogPanelShown then pcall(Map.SetQuestLogPanelShown, Map, true) end
	end
	if type(QuestMapFrame_ShowQuestDetails) == "function" then
		pcall(QuestMapFrame_ShowQuestDetails, qid)
	elseif type(QuestMapFrame_OpenToQuestDetails) == "function" then
		pcall(QuestMapFrame_OpenToQuestDetails, qid)
	end
end
M.OpenQuestDetails = OpenDetails

-- clique (sem arrastar) no mapa: se o cursor está num ícone, marca o caminho até ele
-- e, se a missão está no seu diário, abre os detalhes dela
function M.QuestPinClick()
	for i = 1, used do
		local p = pins[i]
		local pad = p.pad or 0
		if p:IsShown() and p:IsMouseOver(pad, -pad, -pad, pad) then
			local d = p.data
			-- um clique: vira a sua marcação (seta amarela); de novo no mesmo ícone: desmarca
			local r = M.NavToggle and M.NavToggle({ mapID = d.mapID, x = d.srcX, y = d.srcY, label = d.title })
			if r == "mark" and d.qid then OpenDetails(d.qid) end
			return true
		end
	end
	return false
end


-- pontos do mesmo objetivo que ficariam um em cima do outro viram um só
local function Group(w, h, s, k)
	local byKey = {}
	for i = 1, used do
		local p = pins[i]
		local d = p.data
		p.count = 1
		p.more = nil
		local show = true
		if d.kind == "turnin" then
			-- várias missões para entregar no mesmo NPC: um "?" só, com todas na dica
			local key = "turnin" .. (d.sub or "") .. tostring(d.mapID) .. ":" .. math.floor((d.srcX or 0) * 1000) .. ":" .. math.floor((d.srcY or 0) * 1000)
			local r = byKey[key]
			if r then
				r.more = r.more or {}
				r.more[#r.more + 1] = d.title
				show = false
			else
				byKey[key] = p
			end
		elseif Mod.db.agrupar and d.kind ~= "available" then
			local key = (d.qid or 0) .. d.kind .. (d.sub or "")
			local reps = byKey[key]
			if not reps then reps = {}; byKey[key] = reps end
			local x, y, near = d.x * w * s, d.y * h * s, math.max(10, (p.size or 16) * k * 1.15)
			for _, r in ipairs(reps) do
				if math.abs(r.data.x * w * s - x) < near and math.abs(r.data.y * h * s - y) < near then
					r.count = r.count + 1
					show = false
					break
				end
			end
			if show then reps[#reps + 1] = p end
		end
		p.out = not show
		p:SetShown(show)
	end
end

local placed = {}
local function Position(_, elapsed)
	local c = Child()
	if not c or used == 0 then return end
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	-- mapa afastado: ícones menores
	local k = 1
	if Mod.db.longe and Map.ScrollContainer.GetScaleForMinZoom then
		local ok, minS = pcall(Map.ScrollContainer.GetScaleForMinZoom, Map.ScrollContainer)
		local info = C_Map.GetMapInfo(Map:GetMapID())
		if ok and minS and minS > 0 and info and info.mapType == 2 then k = math.max(0.6, math.min(1, 0.6 + 0.4 * (s / minS - 2.5) / 5)) end
	end
	-- refazer os grupos só quando o zoom mudou de verdade
	if placed.gen ~= gen or placed.w ~= w or placed.k ~= k and math.abs(placed.k - k) > 0.05 or math.abs(s / (placed.s or s + 1) - 1) > 0.04 then
		Group(w, h, s, k)
		placed.gen, placed.w, placed.s, placed.k = gen, w, s, k
	end
	local anim = M.MapAnim and M.MapAnim()
	local fade = anim and math.min(1, (GetTime() - fadeFrom) / 0.2) or 1
	for i = 1, used do
		local p = pins[i]
		if not p.out then
			local goal = anim and p.hover and 1.2 or 1
			p.grow = M.MapEase and M.MapEase(p.grow or 1, goal, elapsed, 18) or goal
			-- "só para entregar": o "?" não encolhe com o mapa afastado
			local z = (p.data.kind == "turnin" and Mod.db.soEntregar and 1 or k) * p.grow
			if p.glow and p.glow:IsShown() then p.glow:SetAlpha(0.55 + 0.45 * math.sin(GetTime() * 4)) end
			p:SetAlpha(fade)
			p:SetScale(z / s)
			p:ClearAllPoints()
			p:SetPoint("CENTER", c, "TOPLEFT", p.data.x * w * s / z, -p.data.y * h * s / z)
		end
	end
end
function Mod.ShownCount()
	local n = 0
	for i = 1, used do if pins[i]:IsShown() then n = n + 1 end end
	return n
end
Mod.pins = pins
Mod.Position = Position

---------------------------------------------------------------------------
-- Inicialização
---------------------------------------------------------------------------
---------------------------------------------------------------------------
-- Monstros da missão: ícone em cima da placa de nome e linha no tooltip
---------------------------------------------------------------------------
local wanted = {} -- [npcID] = { {title, text}, ... } (só objetivos que faltam)

local function BuildWanted()
	if not M.QuestDB then return end
	local new, ok = {}, true
	local okLog, log = pcall(QuestLog)
	if not okLog then return end -- dado escondido agora: fica com a lista anterior
	for qid, st in pairs(log) do
		if not st.complete then
			local done = pcall(function()
				local title = Title(qid)
				for _, m in ipairs(MissingGoals(qid)) do
					for _, ref in ipairs(m.goal.refs) do
						if ref[1] == "n" then
							new[ref[2]] = new[ref[2]] or {}
							table.insert(new[ref[2]], { title, m.obj and m.obj.text })
						end
					end
				end
			end)
			ok = ok and done
		end
	end
	if ok then wipe(wanted) end
	for id, list in pairs(new) do wanted[id] = list end
end
Mod.BuildWanted = BuildWanted
Mod.wanted = wanted

-- o Forever esconde alguns dados ("valores secretos"): o addon não pode lê-los
local function Secret(v) return issecretvalue and issecretvalue(v) end
local function SafeDead(unit)
	local ok, dead = pcall(UnitIsDead, unit)
	if not ok or Secret(dead) then return false end
	return dead and true or false
end

local function NpcID(unit)
	local ok, guid = pcall(UnitGUID, unit)
	if not ok or not guid or Secret(guid) or type(guid) ~= "string" then return nil end
	local kind, id = guid:match("^(%a+)%-[^%-]*%-[^%-]*%-[^%-]*%-[^%-]*%-(%d+)")
	if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
end
Mod.NpcID = NpcID

-- o próprio jogo diz se o monstro é de uma missão sua (para quando ele esconde
-- o número do monstro ou a missão não está no banco); só se ainda falta algo
local function GameSaysQuest(unit)
	if C_TooltipInfo and C_TooltipInfo.GetUnit and Enum and Enum.TooltipDataLineType and Enum.TooltipDataLineType.QuestObjective then
		local ok, res = pcall(function()
			local data = C_TooltipInfo.GetUnit(unit)
			local found
			for _, line in ipairs(data and data.lines or {}) do
				if not Secret(line.type) and line.type == Enum.TooltipDataLineType.QuestObjective then
					found = true
					if not Secret(line.completed) and not line.completed then
						local t = line.leftText
						local n, total
						if type(t) == "string" and not Secret(t) then n, total = t:match("(%d+)%s*/%s*(%d+)") end
						if not (n and tonumber(n) >= tonumber(total)) then return true end
					end
				end
			end
			if found then return false end
		end)
		if ok and res ~= nil then return res end
	end
	if C_QuestLog.UnitIsRelatedToActiveQuest then
		local ok, v = pcall(C_QuestLog.UnitIsRelatedToActiveQuest, unit)
		if ok and not Secret(v) then return v and true or false end
	end
	return false
end

local function IsQuestMob(unit)
	local id = NpcID(unit)
	if id and wanted[id] then return true, id end
	local okP, player = pcall(UnitIsPlayer, unit)
	if okP and not Secret(player) and player then return false, id end
	return GameSaysQuest(unit), id
end
Mod.IsQuestMob = IsQuestMob

local plateUnits = {} -- [unidade] = true (placas na tela, pelos eventos)

local function PlateMark(plate, unit)
	if not plate or (plate.IsForbidden and plate:IsForbidden()) then return end
	if not (Mod.db.placas and IsQuestMob(unit)) or SafeDead(unit) then
		if plate.magraoQuest then plate.magraoQuest:Hide() end
		return
	end
	local f = plate.magraoQuest
	if not f then
		f = CreateFrame("Frame", nil, plate)
		f:SetSize(18, 18)
		f.icon = f:CreateTexture(nil, "OVERLAY")
		f.icon:SetAllPoints()
		f.icon:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
		plate.magraoQuest = f
	end
	if not f.placed then
		f.placed = true
		pcall(f.SetFrameStrata, f, "HIGH")
		pcall(f.SetFrameLevel, f, 100)
		f:ClearAllPoints()
		-- preso na placa (e não no nome): o jogo protege as partes de dentro dela
		f:SetPoint("BOTTOM", plate, "TOP", 0, -4)
	end
	f:Show()
end

local function RefreshPlates()
	if not (C_NamePlate and C_NamePlate.GetNamePlateForUnit) then return end
	if C_NamePlate.GetNamePlates then
		for _, plate in ipairs(C_NamePlate.GetNamePlates() or {}) do
			local unit = plate.namePlateUnitToken or plate.unitToken or (plate.UnitFrame and plate.UnitFrame.unit)
			if type(unit) == "string" and not Secret(unit) then plateUnits[unit] = true end
		end
	end
	for unit in pairs(plateUnits) do
		local ok, plate = pcall(C_NamePlate.GetNamePlateForUnit, unit)
		if ok and plate then pcall(PlateMark, plate, unit) else plateUnits[unit] = nil end
	end
end
Mod.RefreshPlates = RefreshPlates

-- /magrao icones: mostra no chat por que o ícone aparece (ou não)
function M.QuestIconReport()
	local ids, plates, marks, hidden = 0, 0, 0, 0
	BuildWanted()
	RefreshPlates()
	for _ in pairs(wanted) do ids = ids + 1 end
	for unit in pairs(plateUnits) do
		plates = plates + 1
		local q, id = IsQuestMob(unit)
		if q then marks = marks + 1 end
		if not id then hidden = hidden + 1 end
	end
	local on = GetCVar and GetCVar("nameplateShowEnemies")
	M.Print("ícones: opção %s, placas inimigas %s, monstros de missão na lista: %d", Mod.active and Mod.db.placas and "ON" or "OFF", on == "1" and "ON" or "OFF", ids)
	M.Print("placas na tela: %d, com ícone: %d, sem número do monstro: %d", plates, marks, hidden)
	local okE, exists = pcall(UnitExists, "target")
	if okE and not Secret(exists) and exists then
		local q, id = IsQuestMob("target")
		M.Print("alvo: número %s, é de missão: %s", tostring(id or "?"), q and T("sim") or T("não"))
	end
end

local function UnitTooltip(tip)
	if not (Mod.active and Mod.db.dicaUnidade) then return end
	local ok, _, unit = pcall(tip.GetUnit, tip)
	if not ok or Secret(unit) then return end
	local id = unit and NpcID(unit)
	local list = id and wanted[id]
	if not list then return end
	-- o próprio jogo às vezes já escreve a missão no tooltip: não repete
	local function Already(title)
		local ok2, res = pcall(function()
			for i = 2, tip:NumLines() or 0 do
				local fs = _G["GameTooltipTextLeft" .. i]
				local txt = fs and fs:GetText()
				if not Secret(txt) and type(txt) == "string" and txt:find(title, 1, true) then return true end
			end
		end)
		return ok2 and res
	end
	local new = {}
	for _, q in ipairs(list) do if not Already(q[1]) then new[#new + 1] = q end end
	if #new == 0 then return end
	for _, q in ipairs(new) do
		tip:AddLine("|cffffd100" .. q[1] .. "|r" .. (q[2] and ("  |cffffffff" .. q[2] .. "|r") or ""))
	end
	tip:Show()
end

local Mini
local pending = false
local function Soon()
	if pending then return end
	pending = true
	C_Timer.After(0.3, function() pending = false; Mini.dirty = true; BuildWanted(); RefreshPlates(); Refresh() end)
end

local initialized = false
local function Init()
	if initialized then return true end
	Map = WorldMapFrame
	if not (Map and Map.ScrollContainer and Map.ScrollContainer.Child) then return false end
	initialized = true
	local function Fresh() fadeFrom = GetTime(); Refresh() end
	if Map.OnMapChanged then hooksecurefunc(Map, "OnMapChanged", Fresh) end
	Map:HookScript("OnShow", Fresh)
	local updater = CreateFrame("Frame", nil, Map.ScrollContainer)
	updater:SetScript("OnUpdate", Position)
	local acc = 0
	CreateFrame("Frame", nil, Map.ScrollContainer):SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.25 then return end
		acc = 0
		Mod.FilterGamePins()
	end)
	pcall(Mod.CreateTurnInButton)
	return true
end

-- "só para entregar": os números/pontos que o próprio jogo põe no mapa para as
-- missões que ainda faltam ficam invisíveis (só transparência: o jogo recria os
-- pinos a toda hora, então esconder de vez não adiantaria e poderia quebrar a lista dele)
local hiddenPins = {}
function Mod.FilterGamePins()
	if not (Map and Map.EnumeratePinsByTemplate) then return end
	local want = Mod.active and Mod.db.soEntregar
	local seen = {}
	if Mod.active then
		local ok, iter = pcall(Map.EnumeratePinsByTemplate, Map, "QuestPinTemplate")
		if ok and iter then
			for pin in iter do
				local id = pin.questID
				if type(id) == "number" and not M.IsSecret(id) then
					local okc, done = pcall(C_QuestLog.IsComplete, id)
					-- "só para entregar": some o das que faltam; e o "?" do jogo das
					-- prontas que o Magrão já mostra (senão ficam dois "?" na mesma missão)
					if okc and not M.IsSecret(done) and ((want and not done) or (done and ourTurnIn[id])) then
						seen[pin] = true
						if not hiddenPins[pin] then
							hiddenPins[pin] = true
							pin:SetAlpha(0)
							pcall(pin.EnableMouse, pin, false)
						elseif pin:GetAlpha() ~= 0 then pin:SetAlpha(0) end
					end
				end
			end
		end
	end
	-- devolve os que não precisam mais ficar escondidos (opção desligada, missão pronta, pino reaproveitado)
	for pin in pairs(hiddenPins) do
		if not seen[pin] then
			hiddenPins[pin] = nil
			pin:SetAlpha(1)
			pcall(pin.EnableMouse, pin, true)
		end
	end
end

-- dois botões no mapa, na coluna da esquerda (junto com "Onde estou"):
-- "Só entregas" liga/desliga o modo só para entregar; "Rota de entrega" liga/para
-- a rota (a lógica dela fica em DetalhesMissao). Ficavam embaixo da lista de
-- missões, mas ali tapavam a lista e confundiam.
local function MapButton(name, tip, onClick)
	local b = CreateFrame("Button", name, Map, "UIPanelButtonTemplate")
	b:SetSize(150, 22)
	b:SetFrameStrata("HIGH")
	b:SetFrameLevel(Map.ScrollContainer:GetFrameLevel() + 1000)
	b:SetScript("OnClick", function() PlaySound(856); onClick() end)
	M.MapTip(b, T(tip))
	return b
end
function Mod.CreateTurnInButton()
	if Mod.turnInButton or not Map then return end
	local b = MapButton("MagraoMapaEntregas", "Mostra no mapa só onde entregar as missões prontas, com o ? grande e brilhando. Clique de novo para ver tudo.", function()
		Mod.db.soEntregar = not Mod.db.soEntregar
		Mod:OnOptionChanged("soEntregar")
	end)
	local r = MapButton("MagraoMapaRota", "A seta leva até a missão pronta mais perto e diz com quem falar. Entregou, ela vai sozinha para a próxima mais perto, até acabar. Clique de novo para parar. Também: /entregar", function()
		if M.ToggleTurnInRoute then M.ToggleTurnInRoute() end
	end)
	function Mod.UpdateTurnInButton()
		local on = Mod.db.soEntregar
		b:SetText(on and ("|cff40ff40" .. T("Só entregas: ligado") .. "|r") or T("Só entregas"))
		b:SetShown(Mod.active and true or false)
		local route = M.TurnInRouteActive and M.TurnInRouteActive()
		r:SetText(route and ("|cff40ff40" .. T("Rota de entrega: ligada") .. "|r") or T("Rota de entrega"))
		r:SetShown(Mod.active and true or false)
		if M.LayoutMapButtons then M.LayoutMapButtons() end
	end
	M.OnTurnInRouteChanged = Mod.UpdateTurnInButton
	Map:HookScript("OnShow", Mod.UpdateTurnInButton)
	Mod.turnInButton, Mod.routeButton = b, r
	Mod.UpdateTurnInButton()
end

---------------------------------------------------------------------------
-- Minimapa: os mesmos ícones do mapa, no lugar da área azul do jogo
---------------------------------------------------------------------------
Mini = { list = {}, pins = {}, shown = 0, dirty = true }
Mod.Mini = Mini
local NEAR = 500 -- jardas: um pouco mais que o minimapa mais aberto

-- posição no mundo de um ponto do banco (guardada: não muda)
local function WorldPoint(map, pt)
	if pt.wx == nil then
		local wx, wy, inst = M.MapToWorld(map, pt[1], pt[2])
		if not wx then return nil end -- logo ao entrar pode faltar: tenta de novo depois
		pt.wx, pt.wy, pt.inst = wx, wy, inst
	end
	return pt.wx, pt.wy, pt.inst
end

function Mini.Build(px, py, pinst)
	Mini.list, Mini.dirty, Mini.x, Mini.y, Mini.inst = {}, false, px, py, pinst
	local list = Mini.list
	local function near(wx, wy, inst)
		return wx and not (inst and pinst and inst ~= pinst) and math.abs(wx - px) <= NEAR and math.abs(wy - py) <= NEAR
	end
	-- devolve se o banco conhece algum lugar (mesmo longe)
	local function add(sp, d)
		local known = false
		for map, pts in pairs(sp or {}) do
			if type(map) == "number" then
				for _, pt in ipairs(pts) do
					known = true
					local wx, wy, inst = WorldPoint(map, pt)
					if near(wx, wy, inst) then list[#list + 1] = { d = d, wx = wx, wy = wy, inst = inst } end
				end
			end
		end
		return known
	end
	local log = QuestLog()
	local missing = {} -- missão sem lugar no banco: usa o ponto que o jogo dá
	for qid, st in pairs(log) do
		local q = M.QuestDB[qid]
		local known = false
		local title = Title(qid)
		if st.complete then
			if Mod.db.entregas then
				for _, ref in ipairs(SplitRefs(q and q[5])) do
					local sp = Spawns(ref[1], ref[2])
					if add(sp, { kind = "turnin", qid = qid, title = title, line = T("Pronta para entregar"), sub = sp and sp.name }) then known = true end
				end
			else known = true end
		elseif Mod.db.objetivos then
			for _, m in ipairs(MissingGoals(qid)) do
				for _, ref in ipairs(m.goal.refs) do
					local sp = Spawns(ref[1], ref[2])
					if add(sp, { kind = m.goal.type, qid = qid, title = title, line = m.obj and m.obj.text, sub = sp and sp.name }) then known = true end
				end
			end
		else known = true end
		if not known then missing[qid] = st.complete and "turnin" or "object" end
	end
	local here = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	if here and next(missing) and C_QuestLog.GetQuestsOnMap then
		local ok, quests = pcall(C_QuestLog.GetQuestsOnMap, here)
		for _, e in ipairs(ok and type(quests) == "table" and quests or {}) do
			local id, x, y = e.questID, e.x, e.y
			if not M.IsSecret(id) and not M.IsSecret(x) and not M.IsSecret(y) and id and missing[id] and x and y then
				local wx, wy, inst = M.MapToWorld(here, x, y)
				if near(wx, wy, inst) then list[#list + 1] = { d = { kind = missing[id], qid = id, title = Title(id) }, wx = wx, wy = wy, inst = inst } end
			end
		end
	end
	if here and Mod.db.disponiveis then
		if not startersByMap then BuildStarters() end
		local level = UnitLevel("player") or 1
		local letter = UnitFactionGroup("player") == "Horde" and "H" or "A"
		for _, s in ipairs(startersByMap[here] or {}) do
			local friendly = not Mod.db.soPossiveis or s[4] ~= "n" or (s[6] or ""):find(letter, 1, true)
			if friendly then
				s.pos = s.pos or { s[2], s[3] }
				local wx, wy, inst = WorldPoint(here, s.pos)
				if near(wx, wy, inst) and Available(s[1], log, level) then
					local q, sp = M.QuestDB[s[1]], Spawns(s[4], s[5])
					list[#list + 1] = { d = { kind = "available", title = Title(s[1]), line = (T("Nível %d")):format(q[1] or 0), sub = sp and sp.name,
						gray = (q[1] or 0) > 0 and q[1] < level - 6 }, wx = wx, wy = wy, inst = inst }
				end
			end
		end
	end
end

local function MiniPin(i)
	local p = Mini.pins[i]
	if p then return p end
	p = CreateFrame("Frame", nil, Minimap)
	p:SetFrameLevel(Minimap:GetFrameLevel() + 5)
	p:EnableMouse(true)
	-- só a dica: o clique continua valendo para o minimapa
	if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	p.icon = p:CreateTexture(nil, "OVERLAY")
	p.icon:SetAllPoints()
	p:SetScript("OnEnter", function(self)
		local d = self.d
		if not d then return end
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine(d.title, 1, 0.82, 0)
		if d.line then GameTooltip:AddLine(d.line, 1, 1, 1, true) end
		if d.sub then GameTooltip:AddLine(d.sub, 0.75, 0.75, 0.75, true) end
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	Mini.pins[i] = p
	return p
end

function Mini.Update()
	local n = 0
	local px, py, inst
	if Mod.active and Mod.db.minimapa and M.QuestDB and Minimap and Minimap:IsVisible() then px, py, inst = M.SafeWorld("player") end
	if px then
		-- refaz a lista quando algo mudou ou você andou bastante
		if Mini.dirty or inst ~= Mini.inst or math.abs(px - Mini.x) > 100 or math.abs(py - Mini.y) > 100 then
			local ok = pcall(Mini.Build, px, py, inst)
			-- dado escondido agora: tenta de novo mais tarde, sem insistir a cada quadro
			if not ok then C_Timer.After(2, function() Mini.dirty = true end) end
		end
		local project = M.MinimapProjector()
		local taken = {}
		for _, e in ipairs(project and Mini.list or {}) do
			if n >= 120 then break end
			local x, y, inMap = project(e.wx, e.wy, e.inst)
			if inMap then
				local d = e.d
				local size = (SIZE[d.kind] or 16) * (Mod.db[OPT[d.kind]] or 1) * (Mod.db.tamMinimapa or 0.8)
				-- amontoados do mesmo objetivo viram um só, como no mapa
				local show = true
				if Mod.db.agrupar and d.kind ~= "turnin" and d.kind ~= "available" then
					local key = (d.qid or 0) .. d.kind .. (d.sub or "")
					local t = taken[key]
					if not t then t = {}; taken[key] = t end
					for i = 1, #t do
						if (t[i].x - x) ^ 2 + (t[i].y - y) ^ 2 < (size * 1.1) ^ 2 then show = false; break end
					end
					if show then t[#t + 1] = { x = x, y = y } end
				end
				if show then
					n = n + 1
					local p = MiniPin(n)
					if p.d ~= d then
						p.d = d
						Style(p, d.kind)
						p.icon:SetDesaturated(d.gray and true or false)
					end
					if p.size ~= size then p.size = size; p:SetSize(size, size) end
					p:ClearAllPoints()
					p:SetPoint("CENTER", Minimap, "CENTER", x, y)
					p:Show()
				end
			end
		end
	end
	for i = n + 1, Mini.shown do Mini.pins[i]:Hide() end
	Mini.shown = n
end

-- a área azul é desenhada pelo próprio minimapa: só dá para deixar transparente
function Mini.HideBlob()
	if not (Mod.active and Mod.db.areaAzulMini and Minimap) then return end
	for _, name in ipairs({ "SetQuestBlobInsideAlpha", "SetQuestBlobOutsideAlpha", "SetQuestBlobRingAlpha", "SetQuestBlobRingScalar" }) do
		if type(Minimap[name]) == "function" then pcall(Minimap[name], Minimap, 0) end
	end
end

function Mod:OnOptionChanged()
	BuildWanted(); RefreshPlates(); Refresh(); Mini.dirty = true; Mini.HideBlob()
	Mod.FilterGamePins()
	if Mod.UpdateTurnInButton then Mod.UpdateTurnInButton() end
end

function Mod:OnLoad()
	-- o tamanho antigo era um só para todos: leva para os novos
	if self.db.tamanho then
		if self.db.tamanho ~= 1 then
			for _, key in pairs(OPT) do self.db[key] = math.max(0.3, math.min(1.8, self.db[key] * self.db.tamanho)) end
		end
		self.db.tamanho = nil
	end
	if not Init() then
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then Init() end end)
	end
	M:On("QUEST_LOG_UPDATE", Soon)
	M:On("QUEST_TURNED_IN", Soon)
	M:On("PLAYER_LEVEL_UP", Soon)
	M:On("QUEST_ACCEPTED", Soon)
	M:On("QUEST_REMOVED", Soon)
	M:On("QUEST_WATCH_UPDATE", Soon)
	M:On("UNIT_QUEST_LOG_CHANGED", Soon)
	M:On("PLAYER_REGEN_ENABLED", Soon)
	local mAcc = 0
	CreateFrame("Frame", nil, Minimap):SetScript("OnUpdate", function(_, e)
		mAcc = mAcc + (e or 0)
		if mAcc < 0.05 then return end
		mAcc = 0
		Mini.Update()
	end)
	-- o jogo às vezes só libera os dados do monstro depois que a placa aparece
	local acc = 0
	CreateFrame("Frame"):SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 1 then return end
		acc = 0
		if Mod.db.placas and next(plateUnits) then RefreshPlates() end
	end)
	M:On("NAME_PLATE_UNIT_ADDED", function(_, unit)
		local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and C_NamePlate.GetNamePlateForUnit(unit)
		if type(unit) == "string" and not Secret(unit) then plateUnits[unit] = true end
		if plate then pcall(PlateMark, plate, unit) end
	end)
	M:On("NAME_PLATE_UNIT_REMOVED", function(_, unit)
		local plate = C_NamePlate and C_NamePlate.GetNamePlateForUnit and C_NamePlate.GetNamePlateForUnit(unit)
		if type(unit) == "string" and not Secret(unit) then plateUnits[unit] = nil end
		if plate and plate.magraoQuest then plate.magraoQuest:Hide() end
	end)
	M:On("UNIT_HEALTH", function(_, unit)
		if type(unit) == "string" and not Secret(unit) and unit:find("^nameplate") and SafeDead(unit) then
			local plate = C_NamePlate.GetNamePlateForUnit(unit)
			if plate and plate.magraoQuest then plate.magraoQuest:Hide() end
		end
	end)
	if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tip) if tip == GameTooltip then UnitTooltip(tip) end end)
	elseif GameTooltip:HasScript("OnTooltipSetUnit") then
		GameTooltip:HookScript("OnTooltipSetUnit", UnitTooltip)
	end
end

function Mod:OnLogin()
	Init()
	Mini.HideBlob()
	M:On("PLAYER_ENTERING_WORLD", function() Mini.dirty = true; Mini.HideBlob() end)
	Soon()
	-- sem as placas de nome não há onde pôr o ícone
	C_Timer.After(6, function()
		if Mod.active and Mod.db.placas and GetCVar and GetCVar("nameplateShowEnemies") == "0" then
			M.Print("para ver o ícone nos monstros da missão, ligue as placas de nome (tecla |cffffd100V|r).")
		end
	end)
end

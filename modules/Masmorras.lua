-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Masmorras
-- Dentro de uma masmorra: cronômetro da corrida, lista de chefes (X vermelho
-- nos derrotados), nome de cada chefe sempre visível no mapa e o seu ponto no
-- mapa quando o jogo não mostra. Os chefes vêm do diário de masmorras do
-- próprio jogo; as mortes, dos avisos de chefe derrotado (ENCOUNTER_END/BOSS_KILL).
local _, M = ...
local T = M.T

local Mod = M:NewModule("masmorra", T("Masmorras"), {
	enabled = true,
	cronometro = true, painelMapa = true, chefesNoMapa = true, ondeEstou = true, avisarChat = true, mapaDJ = true,
}, { run = nil })
Mod.description = T("Dentro de uma masmorra: cronômetro, lista de chefes com X nos derrotados, nome dos chefes no mapa e onde você está.")

Mod.options = {
	{ type = "header", text = "Cronômetro" },
	{ type = "check", key = "cronometro", label = "Janelinha com o tempo da masmorra e os chefes", tip = "Aparece ao entrar numa masmorra e conta o tempo até você derrotar o último chefe. Arraste para mover." },
	{ type = "check", key = "avisarChat", label = "Avisar no chat: início, chefe derrotado e tempo final" },
	{ type = "header", text = "Mapa da masmorra" },
	{ type = "check", key = "painelMapa", label = "Lista de chefes e tempo no canto do mapa", tip = "No mapa da masmorra, mostra cada chefe; os derrotados ficam com um X vermelho." },
	{ type = "check", key = "chefesNoMapa", label = "Nome dos chefes sempre visível no mapa (X nos derrotados)" },
	{ type = "check", key = "mapaDJ", label = "Desenhar o mapa da masmorra com as imagens do jogo (precisa do DungeonJournal)", tip = "Dentro da masmorra o jogo não abre o mapa dela. Com o addon DungeonJournal instalado, o nosso mapa usa as imagens do próprio jogo para cada andar, com os chefes no lugar e o X nos derrotados." },
	{ type = "check", key = "ondeEstou", label = "Mostrar onde você está no mapa da masmorra", tip = "Quando o jogo não desenha o seu ponto no mapa da masmorra, o addon desenha uma setinha no lugar." },
	{ type = "button", label = "Recomeçar o cronômetro", func = function() Mod.NewRun(true) end },
}

-- Chefes das masmorras clássicas (para quando o diário do jogo não tem):
-- [id da instância] = { {id do NPC, nome em inglês}, ... } na ordem da corrida.
-- O nome mostrado é o do jogo (no seu idioma) assim que o chefe aparece para você.
local BOSSES = {
	[389] = { { 11517, "Oggleflint" }, { 11520, "Taragaman the Hungerer" }, { 11518, "Jergosh the Invoker" }, { 11519, "Bazzalan" } },
	[43] = { { 3671, "Lady Anacondra" }, { 3669, "Lord Cobrahn" }, { 3653, "Kresh" }, { 3670, "Lord Pythas" }, { 3674, "Skum" },
		{ 3673, "Lord Serpentis" }, { 5775, "Verdan the Everliving" }, { 3654, "Mutanus the Devourer" } },
	[36] = { { 644, "Rhahk'Zor" }, { 642, "Sneed's Shredder" }, { 1763, "Gilnid" }, { 646, "Mr. Smite" }, { 647, "Captain Greenskin" },
		{ 639, "Edwin VanCleef" }, { 645, "Cookie" } },
	[33] = { { 3914, "Rethilgore" }, { 3886, "Razorclaw the Butcher" }, { 3887, "Baron Silverlaine" }, { 4278, "Commander Springvale" },
		{ 4279, "Odo the Blindwatcher" }, { 4274, "Fenrus the Devourer" }, { 3927, "Wolf Master Nandos" }, { 4275, "Archmage Arugal" } },
	[48] = { { 4887, "Ghamoo-ra" }, { 4831, "Lady Sarevess" }, { 6243, "Gelihast" }, { 12902, "Lorgus Jett" }, { 12876, "Baron Aquanis" },
		{ 4832, "Twilight Lord Kelris" }, { 4830, "Old Serra'kis" }, { 4829, "Aku'mai" } },
	[34] = { { 1696, "Targorr the Dread" }, { 1666, "Kam Deepfury" }, { 1717, "Hamhock" }, { 1716, "Bazil Thredd" }, { 1663, "Dextren Ward" } },
	[90] = { { 7361, "Grubbis" }, { 7079, "Viscous Fallout" }, { 6235, "Electrocutioner 6000" }, { 6229, "Crowd Pummeler 9-60" },
		{ 7800, "Mekgineer Thermaplugg" } },
	[47] = { { 4424, "Aggem Thorncurse" }, { 4428, "Death Speaker Jargba" }, { 4420, "Overlord Ramtusk" }, { 4422, "Agathelos the Raging" },
		{ 4421, "Charlga Razorflank" } },
	[189] = { { 3983, "Interrogator Vishas" }, { 4543, "Bloodmage Thalnos" }, { 3974, "Houndmaster Loksey" }, { 6487, "Arcanist Doan" },
		{ 3975, "Herod" }, { 4542, "High Inquisitor Fairbanks" }, { 3976, "Scarlet Commander Mograine" }, { 3977, "High Inquisitor Whitemane" } },
	[129] = { { 7355, "Tuten'kash" }, { 7357, "Mordresh Fire Eye" }, { 8567, "Glutton" }, { 7358, "Amnennar the Coldbringer" } },
	[70] = { { 6910, "Revelosh" }, { 6906, "Baelog" }, { 7228, "Ironaya" }, { 7023, "Obsidian Sentinel" }, { 7206, "Ancient Stone Keeper" },
		{ 7291, "Galgann Firehammer" }, { 4854, "Grimlok" }, { 2748, "Archaedas" } },
	[209] = { { 8127, "Antu'sul" }, { 7272, "Theka the Martyr" }, { 7271, "Witch Doctor Zum'rah" }, { 7796, "Nekrum Gutchewer" },
		{ 7275, "Shadowpriest Sezz'ziz" }, { 7604, "Sergeant Bly" }, { 7795, "Hydromancer Velratha" }, { 7267, "Chief Ukorz Sandscalp" },
		{ 7273, "Gahz'rilla" } },
	[349] = { { 13282, "Noxxion" }, { 12258, "Razorlash" }, { 12236, "Lord Vyletongue" }, { 12225, "Celebras the Cursed" },
		{ 12203, "Landslide" }, { 13601, "Tinkerer Gizlock" }, { 13596, "Rotgrip" }, { 12201, "Princess Theradras" } },
	[109] = { { 8580, "Atal'alarion" }, { 5710, "Jammal'an the Prophet" }, { 5711, "Ogom the Wretched" }, { 5721, "Dreamscythe" },
		{ 5720, "Weaver" }, { 5719, "Morphaz" }, { 5722, "Hazzas" }, { 5709, "Shade of Eranikus" } },
	[230] = { { 9025, "Lord Roccor" }, { 9018, "High Interrogator Gerstahn" }, { 9016, "Bael'Gar" }, { 9319, "Houndmaster Grebmar" },
		{ 9017, "Lord Incendius" }, { 9056, "Fineous Darkvire" }, { 9033, "General Angerforge" }, { 8983, "Golem Lord Argelmach" },
		{ 9156, "Ambassador Flamelash" }, { 9938, "Magmus" }, { 9019, "Emperor Dagran Thaurissan" } },
}
Mod.BOSSES = BOSSES

local KILLED_X = "Interface\\RaidFrame\\ReadyCheck-NotReady"
local BOSS_ICON = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull"

---------------------------------------------------------------------------
-- Onde estou: masmorra atual
---------------------------------------------------------------------------
local function CurrentInstance()
	if not GetInstanceInfo then return nil end
	local ok, name, kind, _, _, _, _, _, instID = pcall(GetInstanceInfo)
	if ok and (kind == "party" or kind == "raid") and instID then return name, instID, kind end
end
Mod.CurrentInstance = CurrentInstance

local function Norm(s) return M.Norm and M.Norm(s or "") or (s or ""):lower() end

local function Clock(sec)
	sec = math.max(0, math.floor(sec or 0))
	local h, m, s = math.floor(sec / 3600), math.floor(sec / 60) % 60, sec % 60
	if h > 0 then return ("%d:%02d:%02d"):format(h, m, s) end
	return ("%d:%02d"):format(m, s)
end
Mod.Clock = Clock

---------------------------------------------------------------------------
-- Corrida (salva por personagem: /reload e morrer não zeram o tempo)
---------------------------------------------------------------------------
local function Run() return Mod.cdb and Mod.cdb.run end

local function Elapsed(run)
	run = run or Run()
	if not run then return 0 end
	return (run.done or run.left or time()) - run.start
end
Mod.Elapsed = Elapsed

-- mapa da masmorra: dentro da instância o jogo não diz em que mapa você está
-- (GetBestMapForUnit = nil), mas o mapa costuma existir. Acha pelo nome.
local mapsByName
-- nome em inglês de cada masmorra pelo número da instância: o jogo dá o nome
-- da instância no seu idioma, mas o mapa (e o DungeonJournal) pode estar em inglês
local INSTANCE_EN = {
	[389] = "Ragefire Chasm", [43] = "Wailing Caverns", [36] = "The Deadmines", [33] = "Shadowfang Keep",
	[48] = "Blackfathom Deeps", [34] = "The Stockade", [90] = "Gnomeregan", [47] = "Razorfen Kraul",
	[189] = "Scarlet Monastery", [129] = "Razorfen Downs", [70] = "Uldaman", [209] = "Zul'Farrak",
	[349] = "Maraudon", [109] = "The Temple of Atal'Hakkar", [230] = "Blackrock Depths", [229] = "Blackrock Spire",
	[429] = "Dire Maul", [289] = "Scholomance", [329] = "Stratholme",
}
Mod.INSTANCE_EN = INSTANCE_EN

-- nomes possíveis da masmorra atual (seu idioma, inglês, sem "The")
local function NameCandidates(name, instID)
	local out, seen = {}, {}
	local function add(n)
		if type(n) ~= "string" or n == "" then return end
		local k = Norm(n)
		if not seen[k] then seen[k] = true; out[#out + 1] = n end
		local short = n:gsub("^The ", "")
		if short ~= n then add(short) end
	end
	add(name)
	add(instID and INSTANCE_EN[instID])
	if instID == 109 then add("Sunken Temple") end
	return out
end
Mod.NameCandidates = NameCandidates

local function InstanceMaps(name, instID)
	if not name and not instID then return {} end
	if not mapsByName then
		mapsByName = {}
		for id = 1, 3000 do
			local info = C_Map.GetMapInfo(id)
			if info and info.name and (info.mapType or 0) >= 3 then
				local k = Norm(info.name)
				mapsByName[k] = mapsByName[k] or {}
				table.insert(mapsByName[k], id)
			end
		end
	end
	for _, n in ipairs(NameCandidates(name, instID)) do
		local l = mapsByName[Norm(n)]
		if l and #l > 0 then return l end
	end
	return {}
end
Mod.InstanceMaps = InstanceMaps

-- o mapa para abrir agora: o que o jogo diz, ou o achado pelo nome da masmorra
function Mod.InstanceMap()
	local best = C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
	local name = CurrentInstance()
	if best then
		local info = C_Map.GetMapInfo(best)
		if info and (info.mapType == 4 or info.mapType == 6) then return best end
	end
	if not name then return nil end
	local _, instID = CurrentInstance()
	local found = InstanceMaps(name, instID)[1]
	if found then return found end
	-- o DungeonJournal sabe o número do mapa do jogo de cada andar
	local data = Mod.DJData and Mod.DJData()
	local fl = data and data.floors and data.floors[Mod.floor or 1]
	if fl and fl.uiMapID and C_Map.GetMapInfo(fl.uiMapID) then return fl.uiMapID end
end

-- masmorra no diário do jogo pelo nome (quando não dá pelo mapa)
local function JournalByName(name)
	if not (name and EJ_GetNumTiers and EJ_SelectTier and EJ_GetInstanceByIndex) then return nil end
	local want = Norm(name)
	local okc, before = pcall(EJ_GetCurrentTier)
	local found
	for tier = 1, (EJ_GetNumTiers() or 0) do
		pcall(EJ_SelectTier, tier)
		for _, raid in ipairs({ false, true }) do
			for i = 1, 80 do
				local ok, id, iname = pcall(EJ_GetInstanceByIndex, i, raid)
				if not ok or not id then break end
				if Norm(iname) == want then found = id; break end
			end
			if found then break end
		end
		if found then break end
	end
	if okc and before then pcall(EJ_SelectTier, before) end
	return found
end

-- chefes da masmorra pelo diário do jogo: { {name, id(s)} } na ordem do diário
local bossCache = {}
local function Bosses(mapID)
	local iname, instID = CurrentInstance()
	mapID = mapID or Mod.InstanceMap()
	local key = tostring(instID) .. ":" .. tostring(mapID)
	-- lista achada fica guardada; sem nada, tenta de novo só a cada 10 s (a busca no diário pesa)
	local cached = bossCache[key]
	for _, b in ipairs(cached or {}) do -- o nome no seu idioma pode chegar depois
		if b.npc and b.name == b.english and M.NpcName then b.name = M.NpcName(b.npc) or b.name end
	end
	if cached and (#cached > 0 or GetTime() - (cached.at or 0) < 10) then return cached end
	local list = {}
	local ej
	if EJ_GetInstanceForMap and mapID then
		local ok, id = pcall(EJ_GetInstanceForMap, mapID)
		if ok and id and id > 0 then ej = id end
	end
	if not ej and EJ_GetInstanceForMap and C_Map.GetBestMapForUnit then
		local best = C_Map.GetBestMapForUnit("player")
		local ok, id = pcall(EJ_GetInstanceForMap, best)
		if ok and id and id > 0 then ej = id end
	end
	if not ej and iname then ej = JournalByName(iname) end
	if ej and EJ_GetEncounterInfoByIndex then
		for i = 1, 30 do
			local ok, name, _, journalID, _, _, _, dungeonID = pcall(EJ_GetEncounterInfoByIndex, i, ej)
			if not ok or not name then break end
			list[#list + 1] = { name = name, journalID = journalID, dungeonID = dungeonID }
		end
	end
	-- o diário do jogo não tem: a nossa lista das masmorras clássicas
	if #list == 0 and instID and BOSSES[instID] then
		local learned = Mod.db.nomesChefes or {}
		for _, b in ipairs(BOSSES[instID]) do
			list[#list + 1] = { name = M.NpcName and M.NpcName(b[1]) or learned[b[1]] or b[2], english = b[2], npc = b[1] }
		end
	end
	list.at = GetTime()
	bossCache[key] = list
	return list
end
Mod.Bosses = Bosses
Mod.ClearBossCache = function() wipe(bossCache) end

local function IsKilled(run, boss)
	if not (run and boss) then return false end
	local k = run.killed or {}
	return (boss.dungeonID and k[boss.dungeonID]) or (boss.journalID and k["j" .. boss.journalID])
		or (boss.npc and k["n" .. boss.npc]) or k[Norm(boss.name)] or (boss.english and k[Norm(boss.english)]) or false
end
Mod.IsKilled = IsKilled

local function Say(fmt, ...)
	if Mod.db.avisarChat then M.Print(fmt, ...) end
end

function Mod.NewRun(manual)
	local name, instID = CurrentInstance()
	if not instID then
		if manual then M.Print("entre numa masmorra para começar o cronômetro.") end
		return
	end
	Mod.cdb.run = { id = instID, name = name, start = time(), killed = {}, order = {} }
	Say("masmorra %s: cronômetro começou.", name or "?")
	if Mod.Refresh then Mod.Refresh() end
end

local function OnZone()
	local name, instID = CurrentInstance()
	local run = Run()
	if instID then
		-- mesma masmorra (voltou do cemitério, /reload): continua a mesma corrida
		local fresh = not run or run.id ~= instID or run.done or (run.left and time() - run.left > 30 * 60)
		if fresh then Mod.NewRun() else run.left = nil end
	elseif run and not run.left and not run.done then
		run.left = time()
		Say("saiu de %s com %s no cronômetro (volte em até 30 min para continuar).", run.name or "?", Clock(Elapsed(run)))
	end
	if Mod.Refresh then Mod.Refresh() end
end
Mod.OnZone = OnZone

local function OnBossKilled(encounterID, name, npc)
	local run = Run()
	if not (run and CurrentInstance()) then return end
	run.killed = run.killed or {}
	local key = Norm(name)
	-- qual chefe da lista é (pelo NPC ou pelo nome)
	local boss
	for _, b in ipairs(Bosses()) do
		if (npc and b.npc == npc) or (key ~= "" and (Norm(b.name) == key or Norm(b.english) == key)) then boss = b; break end
	end
	-- o mesmo chefe avisado duas vezes (aviso do jogo e o monstro morto): conta uma
	if boss and IsKilled(run, boss) then return end
	if not boss and key ~= "" and run.killed[key] then return end
	if boss then
		if boss.npc then run.killed["n" .. boss.npc] = true end
		if boss.dungeonID then run.killed[boss.dungeonID] = true end
		name = boss.name or name
		key = Norm(name)
	end
	if npc then run.killed["n" .. npc] = true end
	if encounterID then run.killed[encounterID] = true end
	if key ~= "" then run.killed[key] = true end
	run.order = run.order or {}
	run.order[#run.order + 1] = { name = name, t = Elapsed(run) }
	Say("chefe derrotado: |cffffd100%s|r (%s).", name or "?", Clock(Elapsed(run)))
	-- todos os chefes da lista derrotados: para o cronômetro
	local list = Bosses()
	if #list > 0 then
		local all = true
		for _, b in ipairs(list) do if not IsKilled(run, b) then all = false; break end end
		if all then
			run.done = time()
			Say("|cff40ff40masmorra concluída em %s!|r", Clock(Elapsed(run)))
		end
	end
	if Mod.Refresh then Mod.Refresh() end
end
Mod.OnBossKilled = OnBossKilled

-- o próprio monstro: chefe da lista visto (guarda o nome no seu idioma) ou morto
local function NpcID(unit)
	local ok, guid = pcall(UnitGUID, unit)
	if not ok or type(guid) ~= "string" or M.IsSecret(guid) then return nil end
	local kind, id = guid:match("^(%a+)%-[^%-]*%-[^%-]*%-[^%-]*%-[^%-]*%-(%d+)")
	if kind == "Creature" or kind == "Vehicle" then return tonumber(id) end
end
Mod.NpcID = NpcID

local function CheckUnit(unit)
	if not unit or not CurrentInstance() then return end
	local npc = NpcID(unit)
	if not npc then return end
	local boss
	for _, b in ipairs(Bosses()) do if b.npc == npc then boss = b; break end end
	if not boss then return end
	local okn, uname = pcall(UnitName, unit)
	if okn and type(uname) == "string" and not M.IsSecret(uname) and uname ~= "" and uname ~= boss.name then
		Mod.db.nomesChefes = Mod.db.nomesChefes or {}
		Mod.db.nomesChefes[npc] = uname
		boss.name = uname
	end
	-- a placa de nome só aparece perto (uns 40 m): você está perto deste chefe
	Mod.near = { npc = npc, name = boss.name, t = GetTime() }
	local okd, dead = pcall(UnitIsDead, unit)
	if okd and dead == true then OnBossKilled(nil, boss.name, npc) end
end
Mod.CheckUnit = CheckUnit

-- perto de qual chefe (visto nos últimos 8 s), ou nil
function Mod.NearBoss()
	local n = Mod.near
	if n and GetTime() - n.t <= 8 then return n end
end

-- placas de nome à vista: confere a cada segundo (fora de combate não há eventos)
local function ScanPlates()
	if not (CurrentInstance() and C_NamePlate and C_NamePlate.GetNamePlates) then return end
	local ok, plates = pcall(C_NamePlate.GetNamePlates)
	if not ok or type(plates) ~= "table" then return end
	for _, plate in ipairs(plates) do
		local unit = plate.namePlateUnitToken or (plate.UnitFrame and plate.UnitFrame.unit)
		if unit then CheckUnit(unit) end
	end
end
Mod.ScanPlates = ScanPlates

---------------------------------------------------------------------------
-- Janelinha do cronômetro
---------------------------------------------------------------------------
local crono
local function CreateCrono()
	crono = CreateFrame("Frame", "MagraoMasmorraCrono", UIParent, "BackdropTemplate")
	crono:SetSize(190, 46)
	crono:SetFrameStrata("MEDIUM")
	crono:SetClampedToScreen(true)
	crono:SetMovable(true)
	crono:EnableMouse(true)
	crono:RegisterForDrag("LeftButton")
	crono:SetScript("OnDragStart", crono.StartMoving)
	crono:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local p, _, rp, x, y = self:GetPoint()
		Mod.db.posCrono = { p, rp, x, y }
	end)
	if crono.SetBackdrop then
		crono:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		crono:SetBackdropColor(0, 0, 0, 0.75)
	end
	local p = Mod.db.posCrono
	if p then crono:SetPoint(p[1], UIParent, p[2], p[3], p[4]) else crono:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -230, -100) end -- ao lado do minimapa, acima da janela da guia
	crono.title = crono:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	crono.title:SetPoint("TOPLEFT", 8, -7)
	crono.title:SetPoint("RIGHT", -8, 0)
	crono.title:SetJustifyH("LEFT")
	M.OneLine(crono.title)
	crono.time = crono:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
	crono.time:SetPoint("BOTTOMLEFT", 8, 7)
	crono.bosses = crono:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	crono.bosses:SetPoint("BOTTOMRIGHT", -8, 9)
	crono:SetScript("OnEnter", function(self)
		local run = Run()
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine(run and run.name or T("Masmorra"))
		for _, b in ipairs(Bosses(C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player"))) do
			if IsKilled(run, b) then GameTooltip:AddLine("|TInterface\\RaidFrame\\ReadyCheck-NotReady:12|t " .. b.name, 0.6, 0.6, 0.6)
			else GameTooltip:AddLine("|TInterface\\TargetingFrame\\UI-TargetingFrame-Skull:12|t " .. b.name, 1, 1, 1) end
		end
		for _, o in ipairs(run and run.order or {}) do GameTooltip:AddDoubleLine(o.name or "?", Clock(o.t), 0.8, 0.8, 0.8, 0.5, 1, 0.5) end
		GameTooltip:AddLine(T("Arraste para mover"), 0.6, 0.6, 0.6)
		GameTooltip:Show()
	end)
	crono:SetScript("OnLeave", function() GameTooltip:Hide() end)
	local acc = 0
	crono:SetScript("OnUpdate", function(self, e)
		acc = acc + (e or 0)
		if acc < 0.5 then return end
		acc = 0
		Mod.UpdateCrono()
	end)
	crono:Hide()
end

local function BossCount(run)
	local list = Bosses(C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player"))
	local dead = 0
	for _, b in ipairs(list) do if IsKilled(run, b) then dead = dead + 1 end end
	if #list == 0 then return #(run and run.order or {}), nil end
	return dead, #list
end
Mod.BossCount = BossCount

function Mod.UpdateCrono()
	if not crono then return end
	local run = Run()
	local inside = CurrentInstance()
	if not (Mod.db.cronometro and run and inside) then crono:Hide(); return end
	crono.title:SetText(run.name or T("Masmorra"))
	crono.time:SetText((run.done and "|cff40ff40" or "|cffffffff") .. Clock(Elapsed(run)) .. "|r")
	local dead, total = BossCount(run)
	crono.bosses:SetText((T("Chefes %s")):format(total and (dead .. "/" .. total) or tostring(dead)))
	crono:Show()
end

---------------------------------------------------------------------------
-- Mapa da masmorra: lista de chefes, nomes no mapa, X nos derrotados, você
---------------------------------------------------------------------------
local Map
local panel, bossPins, decor, arrow = nil, {}, {}, nil

local function Child() return Map and Map.ScrollContainer and Map.ScrollContainer.Child end

local function IsDungeonMap(mapID)
	local info = mapID and C_Map.GetMapInfo(mapID)
	return info and (info.mapType == 4 or info.mapType == 6) or false
end

-- DungeonJournal (outro addon, se estiver instalado): tem mapas próprios das
-- masmorras. Não copiamos nada dele: só abrimos o mapa dele com um botão.
local function DJ()
	local ns = _G.ForeverDungeonJournal_NS
	if type(ns) == "table" and type(ns.DUNGEON_MAPS) == "table" then return ns end
end
-- alas da masmorra atual ("Nome: Ala"), em ordem; vazio se ela não tem alas
function Mod.Wings()
	local ns, out = DJ(), {}
	local _, instID = CurrentInstance()
	local en = instID and INSTANCE_EN[instID]
	if not (ns and en) then return out end
	for key in pairs(ns.DUNGEON_MAPS) do
		if type(key) == "string" and key:sub(1, #en + 2) == en .. ": " then out[#out + 1] = key end
	end
	table.sort(out)
	return out
end
-- a masmorra atual no DungeonJournal: o que ele mesmo diz, ou pelo nome em inglês
local function DJDungeon()
	local ns = DJ()
	if not ns then return nil end
	if ns.CurrentDungeon then
		local ok, name = pcall(ns.CurrentDungeon)
		if ok and type(name) == "string" and ns.DUNGEON_MAPS[name] then Mod.wingKnown = true; return name end
	end
	Mod.wingKnown = nil
	local iname, instID = CurrentInstance()
	if not instID then return nil end
	-- masmorra separada por alas: o jogo não diz a ala, você escolhe no botão do mapa
	local wings = Mod.Wings()
	if #wings > 0 then
		for _, w in ipairs(wings) do if w == Mod.wing then return w end end
		return wings[1]
	end
	for _, n in ipairs(NameCandidates(iname, instID)) do
		if ns.DUNGEON_MAPS[n] then return n end
		for key in pairs(ns.DUNGEON_MAPS) do
			if type(key) == "string" and Norm(key) == Norm(n) then return key end
		end
	end
end
Mod.DJDungeon = DJDungeon

---------------------------------------------------------------------------
-- Mapa da masmorra desenhado por nós, com as imagens do PRÓPRIO JOGO.
-- Dentro da instância o jogo não liga o mapa a você; o DungeonJournal sabe
-- quais arquivos do jogo formam cada andar e onde ficam os chefes. Com ele
-- instalado, lemos isso dele na hora (nada é copiado para o nosso addon) e
-- desenhamos só as peças do jogo (as imagens próprias dele ficam de fora).
---------------------------------------------------------------------------
local view
local function DJData()
	local ns, name = DJ(), DJDungeon()
	local data = ns and name and ns.DUNGEON_MAPS[name]
	if not (type(data) == "table" and type(data.floors) == "table") then return nil end
	-- modo RPG do DungeonJournal: o mapa ainda não foi descoberto (escolha de quem joga)
	if type(ns.IsDungeonMapLocked) == "function" then
		local ok, locked = pcall(ns.IsDungeonMapLocked, name)
		if ok and locked then return nil end
	end
	-- só vale se algum andar usa imagem do próprio jogo
	for _, fl in ipairs(data.floors) do if fl.uiMapID or fl.tiles then return data, name end end
end
Mod.DJData = DJData

-- nome do chefe no seu idioma (pela nossa lista) e se já foi derrotado
local function BossFromDJ(b)
	for _, our in ipairs(Bosses()) do
		if Norm(our.english or our.name) == Norm(b.name) or Norm(our.name) == Norm(b.name) then return our end
	end
	return { name = b.name, english = b.name }
end

local function CreateView()
	view = CreateFrame("Frame", nil, Map.ScrollContainer)
	view:SetAllPoints(Map.ScrollContainer)
	view:SetFrameLevel(Map.ScrollContainer:GetFrameLevel() + 930)
	view:EnableMouse(true) -- o clique fica aqui (não marca nem troca o mapa por baixo)
	view.bg = view:CreateTexture(nil, "BACKGROUND")
	view.bg:SetAllPoints()
	view.bg:SetColorTexture(0, 0, 0, 1)
	view.wing = CreateFrame("Button", nil, view, "UIPanelButtonTemplate")
	view.wing:SetSize(230, 22)
	view.wing:SetPoint("BOTTOMLEFT", view, "BOTTOMLEFT", 168, 27)
	view.wing:SetScript("OnClick", function()
		local wings = Mod.Wings()
		local cur = DJDungeon()
		for i, w in ipairs(wings) do if w == cur then Mod.wing = wings[i % #wings + 1]; break end end
		Mod.floor = 1
		Mod.UpdateView(true)
	end)
	view.art = CreateFrame("Frame", nil, view)
	view.tiles = {}
	for i = 1, 12 do
		local t = view.art:CreateTexture(nil, "ARTWORK")
		view.tiles[i] = t
	end
	view.pins = {}
	view.floorButtons = {}
	view.worldBtn = CreateFrame("Button", nil, view, "UIPanelButtonTemplate")
	view.worldBtn:SetSize(150, 22)
	view.worldBtn:SetPoint("BOTTOMLEFT", view, "BOTTOMLEFT", 12, 27)
	view.worldBtn:SetText(T("Ver o mapa do mundo"))
	view.worldBtn:SetScript("OnClick", function() Mod.viewOff = true; view:Hide() end)
	view.missing = view:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	view.missing:SetPoint("CENTER")
	view.missing:SetText(T("O jogo não tem as imagens deste andar."))
	view:Hide()
end

local function FloorButton(i)
	local b = view.floorButtons[i]
	if b then return b end
	b = CreateFrame("Button", nil, view, "UIPanelButtonTemplate")
	b:SetSize(84, 22)
	b:SetPoint("TOPLEFT", view, "TOPLEFT", 12, -40 - (i - 1) * 24)
	b:SetScript("OnClick", function() Mod.floor = i; Mod.floorManualAt = GetTime(); Mod.UpdateView(true) end)
	view.floorButtons[i] = b
	return b
end

local function ViewPin(i)
	local p = view.pins[i]
	if p then return p end
	p = CreateFrame("Frame", nil, view.art)
	p:SetSize(24, 24)
	p:EnableMouse(true)
	p.icon = p:CreateTexture(nil, "ARTWORK")
	p.icon:SetAllPoints()
	p.icon:SetTexture(BOSS_ICON)
	p.x = p:CreateTexture(nil, "OVERLAY")
	p.x:SetPoint("CENTER")
	p.x:SetSize(22, 22)
	p.x:SetTexture(KILLED_X)
	p.label = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	local font = p.label:GetFont()
	if font then p.label:SetFont(font, 11, "OUTLINE") end
	p.label:SetPoint("TOP", p, "BOTTOM", 0, -1)
	p:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(self.name or "")
		GameTooltip:AddLine(self.dead and T("Derrotado nesta corrida") or T("Ainda não derrotado"), self.dead and 0.5 or 1, self.dead and 1 or 0.8, 0.5)
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	view.pins[i] = p
	return p
end

local lastSig
function Mod.UpdateView(force)
	local data, name = DJData()
	local want = Mod.db.mapaDJ ~= false and data and CurrentInstance() and not Mod.viewOff
	-- o próprio DungeonJournal já está desenhando o mapa dele: não cobre
	local journal = _G.ForeverDungeonJournalFrame
	local djPanel = journal and journal.dungeonMapPanel
	if djPanel and djPanel:IsVisible() and djPanel:GetParent() == Map.ScrollContainer then want = false end
	if not want then
		if view then view:Hide() end
		return false
	end
	if not view then CreateView() end
	local floors = data.floors
	-- perto de um chefe: vai sozinho para o andar dele (se você não escolheu um andar agora há pouco)
	local near = Mod.NearBoss()
	if near and GetTime() - (Mod.floorManualAt or 0) > 20 then
		for _, b in ipairs(data.bosses or {}) do
			if not b.alt and Norm(BossFromDJ(b).name) == Norm(near.name) and (b.floor or 1) ~= Mod.floor then
				Mod.floor = b.floor or 1; force = true; break
			end
		end
	end
	Mod.floor = math.max(1, math.min(Mod.floor or 1, #floors))
	local function Usable(i) local fl = floors[i]; return fl and (fl.uiMapID or fl.tiles) end
	if not Usable(Mod.floor) then
		for i = 1, #floors do if Usable(i) then Mod.floor = i; break end end
	end
	local wings = Mod.Wings()
	view.wing:SetShown(#wings > 1 and not Mod.wingKnown)
	if #wings > 1 then view.wing:SetText((T("Ala: %s")):format(name:match(": (.+)$") or name)) end
	-- tamanho: 1002 x 668 (como o mapa antigo do jogo), centrado
	local W, H = Map.ScrollContainer:GetWidth() or 1002, Map.ScrollContainer:GetHeight() or 668
	local scale = math.min(W / 1002, H / 668)
	local aw, ah = 1002 * scale, 668 * scale
	local sig = name .. Mod.floor .. math.floor(aw)
	if force or sig ~= lastSig then
		lastSig = sig
		view.art:SetSize(aw, ah)
		view.art:ClearAllPoints()
		view.art:SetPoint("CENTER", view, "CENTER")
		local fl = floors[Mod.floor]
		local api
		if fl.uiMapID and C_Map.GetMapArtLayerTextures then
			local ok, t = pcall(C_Map.GetMapArtLayerTextures, fl.uiMapID, 1)
			if ok and type(t) == "table" and #t >= 12 then api = t end
		end
		local missing = false
		for i = 1, 12 do
			local col, row = (i - 1) % 4, math.floor((i - 1) / 4)
			local t = view.tiles[i]
			t:ClearAllPoints()
			t:SetSize(256 * scale, 256 * scale)
			t:SetPoint("TOPLEFT", view.art, "TOPLEFT", col * 256 * scale, -row * 256 * scale)
			local ok = api and t:SetTexture(api[i])
			if not ok and fl.tiles then ok = t:SetTexture(fl.tiles .. i) end
			if ok == false or (t.GetTextureFileID and not t:GetTextureFileID()) then missing = true end
			t:Show()
		end
		view.missing:SetShown(missing)
		-- sem a imagem, não cobre o mapa de preto nem segura o clique
		view.isMissing = missing
		view.bg:SetShown(not missing)
		view.art:SetShown(not missing)
		view:EnableMouse(not missing)
		-- a área visível do mapa antigo é 1002 x 668 de 1024 x 768: corta o excesso
		if view.art.SetClipsChildren then view.art:SetClipsChildren(true) end
		for i, _ in ipairs(floors) do
			local b = FloorButton(i)
			b:SetText((T("Andar %d")):format(i))
			if i == Mod.floor then b:LockHighlight() else b:UnlockHighlight() end
			b:SetShown(#floors > 1 and Usable(i) and true or false)
		end
		for i = #floors + 1, #view.floorButtons do view.floorButtons[i]:Hide() end
	end
	-- chefes deste andar
	local run = Run()
	local n = 0
	local placer = M.NewPlacer()
	view:Show()
	for _, b in ipairs(data.bosses or {}) do
		if not b.alt and (b.floor or 1) == Mod.floor and b.x and b.y then
			n = n + 1
			local p = ViewPin(n)
			local our = BossFromDJ(b)
			p.name = our.name
			p.dead = IsKilled(run, our)
			p.x:SetShown(p.dead)
			p.icon:SetDesaturated(p.dead)
			local here = near and Norm(our.name) == Norm(near.name)
			p.label:SetText((p.dead and "|cff8a8a8a" or "|cffffd100") .. (our.name or b.name) .. "|r"
				.. (here and ("\n|cff40ff40" .. T("Você está perto") .. "|r") or ""))
			if not p.ring then
				p.ring = p:CreateTexture(nil, "BACKGROUND")
				p.ring:SetPoint("CENTER")
				p.ring:SetSize(64, 64)
				p.ring:SetTexture("Interface\\Cooldown\\star4")
				p.ring:SetBlendMode("ADD")
				p.ring:SetVertexColor(1, 0.9, 0.2)
				local ag = p.ring.CreateAnimationGroup and p.ring:CreateAnimationGroup()
				if ag then
					ag:SetLooping("BOUNCE")
					local a = ag:CreateAnimation("Alpha")
					a:SetFromAlpha(1); a:SetToAlpha(0.25); a:SetDuration(0.7)
					p.ring.anim = ag
				end
			end
			p.ring:SetShown(here and true or false)
			if p.ring.anim then if here then p.ring.anim:Play() else p.ring.anim:Stop() end end
			p:ClearAllPoints()
			p:SetPoint("CENTER", view.art, "TOPLEFT", b.x * aw, -b.y * ah)
			p:Show()
			M.PlaceLabel(placer, p.label, p)
		end
	end
	for i = n + 1, #view.pins do view.pins[i]:Hide() end
	view:Show()
	return true
end

local function CreatePanel()
	panel = CreateFrame("Frame", nil, Map.ScrollContainer, "BackdropTemplate")
	panel:SetPoint("TOPRIGHT", Map.ScrollContainer, "TOPRIGHT", -10, -40)
	panel:SetSize(210, 40)
	panel:SetFrameLevel(Map.ScrollContainer:GetFrameLevel() + 950)
	if panel.SetBackdrop then
		panel:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		panel:SetBackdropColor(0, 0, 0, 0.7)
	end
	panel.title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	panel.title:SetPoint("TOPLEFT", 8, -8)
	panel.title:SetPoint("RIGHT", -8, 0)
	panel.title:SetJustifyH("LEFT")
	M.OneLine(panel.title)
	panel.time = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	panel.time:SetPoint("TOPLEFT", panel.title, "BOTTOMLEFT", 0, -3)
	panel.rows = {}
	panel.dj = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	panel.dj:SetSize(194, 22)
	panel.dj:SetText(T("Abrir mapa no DungeonJournal"))
	panel.dj:SetScript("OnClick", function()
		local name, ns = DJDungeon(), DJ()
		if name and ns and type(ns.OpenDungeonMap) == "function" then pcall(ns.OpenDungeonMap, name)
		elseif _G.ForeverDungeonJournal_Toggle then pcall(_G.ForeverDungeonJournal_Toggle) end
	end)
	panel.dj:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine(T("O addon DungeonJournal tem mapas próprios das masmorras. Este botão abre o dele, da masmorra em que você está."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	panel.dj:SetScript("OnLeave", function() GameTooltip:Hide() end)
	panel.dj:Hide()
	panel:Hide()
end

local function UpdatePanel(mapID)
	if not panel then return end
	local run = Run()
	-- no mapa da masmorra; ou em qualquer mapa, se a masmorra não tem mapa no jogo
	if not (Mod.db.painelMapa and CurrentInstance() and (IsDungeonMap(mapID) or not Mod.InstanceMap() or (view and view:IsShown()))) then panel:Hide(); return end
	panel.title:SetText(run and run.name or T("Masmorra"))
	panel.time:SetText(run and ((T("Tempo: %s")):format((run.done and "|cff40ff40" or "|cffffffff") .. Clock(Elapsed(run)) .. "|r")) or "")
	local list = Bosses(mapID)
	local y = -44
	for i, b in ipairs(list) do
		local r = panel.rows[i]
		if not r then
			r = CreateFrame("Frame", nil, panel)
			r:SetSize(194, 16)
			r.icon = r:CreateTexture(nil, "ARTWORK")
			r.icon:SetSize(14, 14)
			r.icon:SetPoint("LEFT")
			r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
			r.text:SetPoint("LEFT", r.icon, "RIGHT", 4, 0)
			r.text:SetPoint("RIGHT")
			r.text:SetJustifyH("LEFT")
			M.OneLine(r.text)
			panel.rows[i] = r
		end
		local dead = IsKilled(run, b)
		r.icon:SetTexture(dead and KILLED_X or BOSS_ICON)
		r.text:SetText(dead and ("|cff8a8a8a" .. b.name .. "|r") or b.name)
		r:ClearAllPoints()
		r:SetPoint("TOPLEFT", 8, y)
		r:Show()
		y = y - 17
	end
	for i = #list + 1, #panel.rows do panel.rows[i]:Hide() end
	if #list == 0 then
		panel.rows[0] = panel.rows[0] or panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		local n = #(run and run.order or {})
		panel.rows[0]:SetText(n > 0 and (T("Chefes derrotados: %d")):format(n) or T("O diário do jogo não tem os chefes desta masmorra."))
		panel.rows[0]:SetPoint("TOPLEFT", 8, y)
		panel.rows[0]:SetWidth(194)
		panel.rows[0]:SetJustifyH("LEFT")
		panel.rows[0]:Show()
		y = y - (panel.rows[0]:GetStringHeight() or 14) - 2
	elseif panel.rows[0] then
		panel.rows[0]:Hide()
	end
	-- perto de qual chefe (pelas placas de nome)
	if not panel.near then
		panel.near = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		panel.near:SetWidth(194)
		panel.near:SetJustifyH("LEFT")
	end
	local nb = Mod.NearBoss()
	if nb then
		panel.near:SetText((T("Você está perto de: %s")):format("|cff40ff40" .. (nb.name or "?") .. "|r"))
		panel.near:ClearAllPoints()
		panel.near:SetPoint("TOPLEFT", 8, y - 4)
		panel.near:Show()
		y = y - 6 - (panel.near:GetStringHeight() or 14)
	else
		panel.near:Hide()
	end
	-- o jogo não diz onde você está (dentro de instância isso é bloqueado)
	if not panel.noPos then
		panel.noPos = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
		panel.noPos:SetWidth(194)
		panel.noPos:SetJustifyH("LEFT")
	end
	if Mod.posKnown == false or not Mod.InstanceMap() then
		panel.noPos:SetText(Mod.InstanceMap() and T("O jogo não informa onde você está dentro desta masmorra.") or T("O jogo não tem mapa desta masmorra."))
		panel.noPos:ClearAllPoints()
		panel.noPos:SetPoint("TOPLEFT", 8, y - 4)
		panel.noPos:Show()
		y = y - 6 - (panel.noPos:GetStringHeight() or 14)
	else
		panel.noPos:Hide()
	end
	if Mod.viewOff and DJData() then
		panel.back = panel.back or CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
		panel.back:SetSize(194, 22)
		panel.back:SetText(T("Ver o mapa da masmorra"))
		panel.back:SetScript("OnClick", function() Mod.viewOff = nil; Mod.UpdateView(true) end)
		panel.back:ClearAllPoints()
		panel.back:SetPoint("TOPLEFT", 8, y - 6)
		panel.back:Show()
		y = y - 28
	elseif panel.back then
		panel.back:Hide()
	end
	if DJDungeon() then
		panel.dj:ClearAllPoints()
		panel.dj:SetPoint("TOPLEFT", 8, y - 6)
		panel.dj:Show()
		y = y - 32
	else
		panel.dj:Hide()
	end
	panel:SetHeight(-y + 8)
	panel:Show()
end

-- pinos de chefe: os do diário do jogo (se o mapa já os desenha, só enfeita)
local function BossPin(i)
	local p = bossPins[i]
	if p then return p end
	local c = Child()
	p = CreateFrame("Frame", nil, c)
	p:SetSize(22, 22)
	p:EnableMouse(true)
	if p.SetMouseClickEnabled then p:SetMouseClickEnabled(false) end
	p.icon = p:CreateTexture(nil, "ARTWORK")
	p.icon:SetAllPoints()
	p.icon:SetTexture(BOSS_ICON)
	p.x = p:CreateTexture(nil, "OVERLAY")
	p.x:SetPoint("CENTER")
	p.x:SetSize(20, 20)
	p.x:SetTexture(KILLED_X)
	p.label = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	local font = p.label:GetFont()
	if font then p.label:SetFont(font, 11, "OUTLINE") end
	p.label:SetPoint("TOP", p, "BOTTOM", 0, -1)
	p:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(self.name or "")
		GameTooltip:AddLine(self.dead and T("Derrotado nesta corrida") or T("Ainda não derrotado"), self.dead and 0.5 or 1, self.dead and 1 or 0.8, 0.5)
		GameTooltip:Show()
	end)
	p:SetScript("OnLeave", function() GameTooltip:Hide() end)
	bossPins[i] = p
	return p
end

local function Decor(i, parent)
	local d = decor[i]
	if not d then
		d = {}
		d.x = parent:CreateTexture(nil, "OVERLAY")
		d.x:SetSize(22, 22)
		d.x:SetTexture(KILLED_X)
		d.label = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		local font = d.label:GetFont()
		if font then d.label:SetFont(font, 11, "OUTLINE") end
		decor[i] = d
	end
	return d
end

local function NameOfEncounter(journalID)
	if not (journalID and EJ_GetEncounterInfo) then return nil end
	local ok, name, _, _, _, _, _, dungeonID = pcall(EJ_GetEncounterInfo, journalID)
	if ok then return name, dungeonID end
end

local decorHolder
local function UpdateBossPins(mapID)
	for _, p in ipairs(bossPins) do p:Hide() end
	for _, d in ipairs(decor) do d.x:Hide(); d.label:Hide() end
	if not (Mod.db.chefesNoMapa and IsDungeonMap(mapID)) then return end
	local run = Run()
	local c = Child()
	local placer = M.NewPlacer()
	if not decorHolder then
		decorHolder = CreateFrame("Frame", nil, Map.ScrollContainer)
		decorHolder:SetAllPoints(Map.ScrollContainer)
	end
	decorHolder:SetFrameLevel(Map.ScrollContainer:GetFrameLevel() + 920)
	-- 1) o mapa do jogo já tem os pinos dos chefes: põe o nome e o X neles
	local n = 0
	local pool = Map.pinPools and Map.pinPools.EncounterJournalPinTemplate
	if pool and pool.EnumerateActive then
		for pin in pool:EnumerateActive() do
			local name, dungeonID = NameOfEncounter(pin.encounterID)
			if name and pin:IsShown() then
				n = n + 1
				local d = Decor(n, decorHolder)
				local dead = IsKilled(run, { name = name, journalID = pin.encounterID, dungeonID = dungeonID })
				d.label:SetText((dead and "|cff8a8a8a" or "|cffffd100") .. name .. "|r")
				M.PlaceLabel(placer, d.label, pin)
				d.x:ClearAllPoints()
				d.x:SetPoint("CENTER", pin, "CENTER")
				d.x:SetShown(dead)
			end
		end
	end
	if n > 0 then return end
	-- 2) senão, desenha os nossos pelas posições do diário do jogo
	if not (C_EncounterJournal and C_EncounterJournal.GetEncountersOnMap) then return end
	local ok, list = pcall(C_EncounterJournal.GetEncountersOnMap, mapID)
	if not ok or type(list) ~= "table" then return end
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	for i, e in ipairs(list) do
		local name, dungeonID = NameOfEncounter(e.encounterID)
		if name and e.mapX and e.mapY then
			local p = BossPin(i)
			p:SetParent(c)
			p:SetFrameLevel(c:GetFrameLevel() + 760)
			p.name = name
			p.dead = IsKilled(run, { name = name, journalID = e.encounterID, dungeonID = dungeonID })
			p.x:SetShown(p.dead)
			p.icon:SetDesaturated(p.dead)
			p.label:SetText((p.dead and "|cff8a8a8a" or "|cffffd100") .. name .. "|r")
			p:SetScale(1 / s)
			p:ClearAllPoints()
			p:SetPoint("CENTER", c, "TOPLEFT", e.mapX * w * s, -e.mapY * h * s)
			p:Show()
			M.PlaceLabel(placer, p.label, p)
		end
	end
end

-- você no mapa da masmorra, quando o jogo não desenha
local function UpdateArrow(mapID)
	if not arrow then
		arrow = CreateFrame("Frame", nil, Child())
		arrow:SetSize(28, 28)
		arrow.tex = arrow:CreateTexture(nil, "OVERLAY")
		arrow.tex:SetAllPoints()
		arrow.tex:SetTexture("Interface\\Minimap\\MinimapArrow")
	end
	arrow:Hide()
	Mod.posKnown = nil
	if not (Mod.db.ondeEstou and IsDungeonMap(mapID) and CurrentInstance()) then return end
	Mod.posKnown = false
	-- o jogo já sabe onde você está neste mapa: ele mesmo desenha
	local okp, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
	if okp and pos then
		local px = pos.GetXY and pos:GetXY()
		if px and not M.IsSecret(px) and px > 0 then Mod.posKnown = true; return end
	end
	local py, wx, _, inst = M.SafeUnitPosition("player")
	if not (py and C_Map.GetMapPosFromWorldPos and CreateVector2D) then return end
	local ok, _, mpos = pcall(C_Map.GetMapPosFromWorldPos, inst, CreateVector2D(py, wx), mapID)
	if not (ok and mpos) then return end
	local x, y = mpos:GetXY()
	if not x or x < 0 or x > 1 or y < 0 or y > 1 then return end
	local c = Child()
	local w, h, s = c:GetWidth(), c:GetHeight(), c:GetScale()
	if not s or s <= 0 then s = 1 end
	arrow:SetParent(c)
	arrow:SetFrameLevel(c:GetFrameLevel() + 980)
	arrow:SetScale(1 / s)
	arrow:ClearAllPoints()
	arrow:SetPoint("CENTER", c, "TOPLEFT", x * w * s, -y * h * s)
	local f = M.SafeFacing()
	if f and arrow.tex.SetRotation then arrow.tex:SetRotation(f) end
	arrow:Show()
	Mod.posKnown = true
end
Mod.UpdateArrow = UpdateArrow

function Mod.UpdateMap()
	if not (Map and Map:IsShown()) then return end
	pcall(Mod.UpdateView)
	local mapID = Map:GetMapID()
	pcall(UpdatePanel, mapID)
	pcall(UpdateBossPins, mapID)
	pcall(UpdateArrow, mapID)
end

local function InitMap()
	if Map then return true end
	if not (WorldMapFrame and WorldMapFrame.ScrollContainer and WorldMapFrame.ScrollContainer.Child) then return false end
	Map = WorldMapFrame
	CreatePanel()
	Map:HookScript("OnShow", function() Mod.viewOff = nil end)
	local acc = 0
	local u = CreateFrame("Frame", nil, Map.ScrollContainer)
	u:SetScript("OnUpdate", function(_, e)
		acc = acc + (e or 0)
		if acc < 0.1 then return end
		acc = 0
		Mod.UpdateMap()
	end)
	return true
end
Mod.InitMap = InitMap

-- para os testes e o /magraodiag
function Mod.Parts() return panel, bossPins, arrow, decor end

function Mod.Diag()
	local name, instID = CurrentInstance()
	local mapID = Mod.InstanceMap()
	local info = mapID and C_Map.GetMapInfo(mapID)
	local onMap = 0
	if C_EncounterJournal and C_EncounterJournal.GetEncountersOnMap and mapID then
		local ok, l = pcall(C_EncounterJournal.GetEncountersOnMap, mapID)
		onMap = ok and type(l) == "table" and #l or -1
	end
	local okp, pos = pcall(C_Map.GetPlayerMapPosition, mapID, "player")
	local py = M.SafeUnitPosition("player")
	M.Print("diag masmorra: %s (id %s), mapa %s tipo %s, diário %s, chefes %d, no mapa %d, posição do jogo %s, posição do mundo %s, mapas pelo nome: %s",
		tostring(name), tostring(instID), tostring(mapID), tostring(info and info.mapType), tostring(EJ_GetInstanceForMap ~= nil),
		#Bosses(mapID), onMap, tostring(okp and pos ~= nil), tostring(py ~= nil), table.concat(InstanceMaps(name), ","))
	local ns = _G.ForeverDungeonJournal_NS
	if type(ns) == "table" then
		local okc, cur = pcall(function() return ns.CurrentDungeon and ns.CurrentDungeon() end)
		cur = okc and cur or nil
		local locked = cur and ns.IsDungeonMapLocked and select(2, pcall(ns.IsDungeonMapLocked, cur))
		local rpg = ns.IsRPGMode and select(2, pcall(ns.IsRPGMode))
		M.Print("diag DungeonJournal: ele acha %s, nós achamos %s, andares %s, mapa trancado %s, modo RPG %s, mapa no mapa-múndi %s, nosso desenho %s",
			tostring(cur), tostring(DJDungeon()), tostring(DJData() and #DJData().floors), tostring(locked), tostring(rpg),
			tostring(not (ForeverDungeonJournalDB and ForeverDungeonJournalDB.worldMapOverlay == false)), tostring(view and view:IsShown()))
	end
end

function Mod.Refresh()
	Mod.UpdateCrono()
	Mod.UpdateMap()
end

function Mod:OnLoad()
	CreateCrono()
	M:On("PLAYER_ENTERING_WORLD", function() C_Timer.After(1, OnZone) end)
	M:On("ZONE_CHANGED_NEW_AREA", function() C_Timer.After(0.5, OnZone) end)
	M:On("ENCOUNTER_END", function(_, id, name, _, _, success)
		if success == 1 or success == true then OnBossKilled(id, name) end
	end)
	M:On("BOSS_KILL", function(_, id, name) OnBossKilled(id, name) end)
	M:On("PLAYER_TARGET_CHANGED", function() CheckUnit("target") end)
	M:On("UPDATE_MOUSEOVER_UNIT", function() CheckUnit("mouseover") end)
	M:On("NAME_PLATE_UNIT_ADDED", function(_, unit) CheckUnit(unit) end)
	M:On("UNIT_HEALTH", function(_, unit)
		if unit == "target" or unit == "mouseover" or (type(unit) == "string" and unit:find("^nameplate")) then CheckUnit(unit) end
	end)
	M:On("LOOT_OPENED", function() CheckUnit("target") end)
	local plateAcc = 0
	local ticker = CreateFrame("Frame")
	ticker:SetScript("OnUpdate", function(_, e)
		plateAcc = plateAcc + (e or 0)
		if plateAcc < 1 then return end
		plateAcc = 0
		pcall(ScanPlates)
	end)
	if not InitMap() then
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_WorldMap" then InitMap() end end)
		M:On("PLAYER_LOGIN", InitMap)
	end
end

function Mod:OnOptionChanged()
	Mod.Refresh()
end

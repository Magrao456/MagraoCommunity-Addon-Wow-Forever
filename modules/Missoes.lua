-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Missões: aceitar, entregar e voar automaticamente
local _, M = ...
local T = M.T

local Mod = M:NewModule("missoes", T("Missões"), {
	enabled = true,
	autoAceitar = true, aceitarSemGuia = true,
	autoEntregar = true, entregarSemGuia = true,
	melhorRecompensa = false, abandonar = false,
	autoVoo = true, abrirMapaVoo = true,
	avisar = true,
	-- Avisos de missões para o grupo
	avisoCanal = "grupo", avisoEstrela = true, avisoLocal = true,
	avisoAceita = false, avisoProgresso = false, avisoObjetivo = true,
	avisoPronta = true, avisoEntregue = true, avisoAbandonada = false,
})
Mod.description = T("Aceita e entrega missões sozinho. Com uma guia ativa, só mexe nas missões da guia e voa para o destino que ela mandar.")

Mod.options = {
	{ type = "header", text = "Aceitar missões" },
	{ type = "check", key = "autoAceitar", label = "Aceitar missões automaticamente" },
	{ type = "text", indent = 20, text = "Com uma guia ativa, só as missões da guia são aceitas." },
	{ type = "check", key = "aceitarSemGuia", label = "Sem guia ativa, aceitar qualquer missão", indent = 20, requires = function() return Mod.db.autoAceitar end },
	{ type = "header", text = "Entregar missões" },
	{ type = "check", key = "autoEntregar", label = "Entregar missões completas automaticamente" },
	{ type = "text", indent = 20, text = "Com uma guia ativa, só as missões que a guia manda entregar." },
	{ type = "check", key = "entregarSemGuia", label = "Sem guia ativa, entregar qualquer missão completa", indent = 20, requires = function() return Mod.db.autoEntregar end },
	{ type = "check", key = "melhorRecompensa", label = "Escolher sozinho a recompensa de maior valor de venda", tip = "Quando houver mais de uma recompensa. Desligado: a janela fica aberta para você escolher." },
	{ type = "header", text = "Voo" },
	{ type = "check", key = "autoVoo", label = "Voar automaticamente para o destino da guia", tip = "Ao falar com o mestre de voo, o addon abre o mapa de voo e escolhe o destino do passo atual." },
	{ type = "check", key = "abrirMapaVoo", label = "Abrir direto o mapa de voo ao falar com o mestre de voo", indent = 20, requires = function() return Mod.db.autoVoo end },
	{ type = "header", text = "Geral" },
	{ type = "check", key = "avisar", label = "Avisar no chat o que foi feito" },
	{ type = "text", text = "Segure |cffffd100Shift|r ao falar com o NPC para fazer tudo manualmente." },
	{ type = "header", text = "Abandonar missões" },
	{ type = "check", key = "abandonar", label = "Permitir abandonar várias missões de uma vez", tip = "Põe um botão no mapa que abre uma lista para escolher por cor (brancas/cinzas, verdes...) ou todas. Também: /magrao abandonar. Sempre pede confirmação." },
	{ type = "button", label = "Escolher missões para abandonar", func = function() M.ShowAbandon() end, visible = function() return Mod.db.abandonar end },
	{ type = "text", text = "Missões prontas ou só de entregar nunca são abandonadas." },
	{ type = "header", text = "Avisos" },
	{ type = "text", text = "Anuncia o andamento das suas missões no chat (grupo, raide ou instância; sozinho não envia nada)." },
	{ type = "cycle", key = "avisoCanal", label = "Canal", values = { { "grupo", "Grupo" }, { "guilda", "Guilda" }, { "nenhum", "Nenhum" } } },
	{ type = "check", key = "avisoAceita", label = "Missão aceita" },
	{ type = "check", key = "avisoProgresso", label = "Progresso de cada objetivo (ex.: Javali morto: 5/10)" },
	{ type = "check", key = "avisoObjetivo", label = "Objetivo concluído" },
	{ type = "check", key = "avisoPronta", label = "Missão pronta para entregar" },
	{ type = "check", key = "avisoEntregue", label = "Missão entregue" },
	{ type = "check", key = "avisoAbandonada", label = "Missão abandonada" },
	{ type = "check", key = "avisoLocal", label = "Mostrar também no meu chat", tip = "Útil quando você está sozinho." },
	{ type = "check", key = "avisoEstrela", label = "Começar as mensagens com a estrela e \"Magrão:\"", tip = "Desligado: envia só o texto do aviso." },
	{ type = "text", text = "Em combate o jogo bloqueia o chat dos addons; os avisos ficam guardados e são enviados ao sair do combate." },
}

local function Info()
	if M.GuideQuestInfo then return M.GuideQuestInfo() end
	return false, {}, {}
end

local function Paused() return IsShiftKeyDown() end

local function Say(msg, ...)
	if Mod.db.avisar then M.Print(msg, ...) end
end

local function ShouldAccept(id)
	if not Mod.db.autoAceitar or not id then return false end
	local active, accept = Info()
	if active then return accept[id] == true end
	return Mod.db.aceitarSemGuia
end

local function ShouldTurnIn(id)
	if not Mod.db.autoEntregar or not id then return false end
	local active, _, turnin = Info()
	if active then return turnin[id] == true end
	return Mod.db.entregarSemGuia
end

local function IsComplete(id)
	if C_QuestLog.IsComplete then return C_QuestLog.IsComplete(id) end
	return IsQuestComplete and IsQuestComplete(id)
end

---------------------------------------------------------------------------
-- Voo
---------------------------------------------------------------------------
-- Nomes em inglês usados nas guias -> pedaços do nome em outros idiomas
local FLY_ALIASES = {
	["crossroads"] = { "encruzilhada", "cruce" },
	["thunder bluff"] = { "penhasco do trovao", "cima del trueno" },
	["orgrimmar"] = { "orgrimmar" },
	["camp taurajo"] = { "taurajo" },
	["undercity"] = { "cidade baixa", "entranas" },
	["ratchet"] = { "catraca", "trinquete" },
	["the sepulcher"] = { "sepulcro" },
	["splintertree post"] = { "lascarvore", "hachazo" },
	["sun rock retreat"] = { "rocha do sol", "roca del sol" },
	["freewind post"] = { "vento livre", "viento libre" },
	["gromgol"] = { "gromgol" },
}

local PREFIXES = { "voe para ", "voa para ", "fly to ", "vuela a ", "vuela hasta ", "vuela al " }
local function DestFromText(text)
	if not text then return nil end
	local t = M.Norm(text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", ""))
	for _, p in ipairs(PREFIXES) do
		local s = t:find(p, 1, true)
		if s then
			t = t:sub(s + #p)
			break
		end
	end
	t = t:gsub("^the ", ""):gsub("^o ", ""):gsub("^a ", ""):gsub("^el ", ""):gsub("^la ", "")
	return t ~= "" and t or nil
end

local function Candidates()
	local list = {}
	for _, f in ipairs(M.GuideFlyTargets and M.GuideFlyTargets() or {}) do
		local keys = {}
		local fromText = DestFromText(f.text)
		if fromText then keys[#keys + 1] = fromText end
		local arg = f.arg and M.Norm(f.arg)
		if arg and arg ~= "" then
			keys[#keys + 1] = arg
			for _, alias in ipairs(FLY_ALIASES[arg] or {}) do keys[#keys + 1] = alias end
		end
		list[#list + 1] = keys
	end
	return list
end

local function TryFly()
	if not Mod.db.autoVoo or Paused() or not NumTaxiNodes then return end
	local targets = Candidates()
	if #targets == 0 then return end
	for _, keys in ipairs(targets) do
		for _, key in ipairs(keys) do
			for i = 1, NumTaxiNodes() do
				local name = TaxiNodeName(i)
				local kind = TaxiNodeGetType and TaxiNodeGetType(i)
				if name and kind ~= "CURRENT" and kind ~= "NONE" and M.Norm(name):find(key, 1, true) then
					Say("voando para %s.", name)
					TakeTaxiNode(i)
					return
				end
			end
		end
	end
	Say("não encontrei o destino da guia no mapa de voo. Escolha manualmente.")
end

local TAXI_ICON = 132057
local TAXI_WORDS = { "voo", "voar", "fly", "flight", "vuelo", "volar", "viaje" }
local function SelectTaxiGossip()
	if not Mod.db.autoVoo or not Mod.db.abrirMapaVoo or Paused() or not C_GossipInfo or not C_GossipInfo.GetOptions then return false end
	if #Candidates() == 0 then return false end
	for _, opt in ipairs(C_GossipInfo.GetOptions() or {}) do
		local isTaxi = opt.icon == TAXI_ICON or opt.type == "taxi"
		if not isTaxi and opt.name then
			local n = M.Norm(opt.name)
			for _, w in ipairs(TAXI_WORDS) do if n:find(w, 1, true) then isTaxi = true; break end end
		end
		if isTaxi and opt.gossipOptionID then
			C_GossipInfo.SelectOption(opt.gossipOptionID)
			return true
		end
	end
	return false
end

---------------------------------------------------------------------------
-- Missões
---------------------------------------------------------------------------
-- nil enquanto o jogo não carregou algum dos itens: sem o preço ele valeria 0 e a
-- escolha, que não tem volta, sairia errada
local function BestReward(n)
	local best, bestValue = 1, -1
	for i = 1, n do
		local link = GetQuestItemLink("choice", i)
		local _, _, count = GetQuestItemInfo("choice", i)
		local price = link and select(11, M.GetItemInfo(link))
		if not price then return nil end
		local value = price * (count or 1)
		if value > bestValue then best, bestValue = i, value end
	end
	return best
end

---------------------------------------------------------------------------
---------------------------------------------------------------------------
local PREFIX = "{rt1} Magrão: "
local MAX_LEN = 255
local DEDUPE_TIME = 10      -- mesma linha dentro de 10 s é enviada uma vez
local QUEUE_MAX = 10        -- avisos guardados durante o combate
local QUEUE_AGE = 120       -- avisos guardados há mais tempo que isso são descartados
local REMOVE_WAIT = 1       -- espera antes de considerar a missão abandonada

local lastSent = {}         -- linha -> GetTime()
local combatQueue = {}      -- { line, time }
local snapshot = nil        -- questID -> { complete = bool, obj = { {text, finished, num, req} } }
local recentTurnIn = {}     -- questID -> GetTime()
local scanPending = false

local function Now() return GetTime and GetTime() or 0 end

-- Texto limpo para outros jogadores (sem cores, texturas nem "|" soltos)
local function Clean(text)
	text = tostring(text or "")
	text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "")
	return (text:gsub("|", ""))
end

local function QuestTitle(id, hint)
	local title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(id)
	if (not title or title == "") then title = hint end
	if (not title or title == "") and snapshot and snapshot[id] then title = snapshot[id].title end
	return (title and title ~= "") and title or ("#" .. tostring(id))
end

local function QuestLink(id)
	for i = 1, 2 do
		local fn = (i == 1) and C_QuestLog.GetQuestLink or GetQuestLink
		if fn then
			local ok, link = pcall(fn, id)
			if ok and type(link) == "string" and link:find("|Hquest:", 1, true) then return link end
		end
	end
	return nil
end

local function ChatType()
	local canal = Mod.db.avisoCanal
	if canal == "nenhum" then return nil end
	if canal == "guilda" then return (IsInGuild and IsInGuild()) and "GUILD" or nil end
	if IsInRaid and IsInRaid() then return "RAID" end
	if LE_PARTY_CATEGORY_INSTANCE and IsInGroup and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
	if IsInGroup and IsInGroup() then return "PARTY" end
	return nil
end

local function RawSend(line)
	local chatType = ChatType()
	if not chatType then return end
	local send = (C_ChatInfo and C_ChatInfo.SendChatMessage) or SendChatMessage
	if send then pcall(send, line, chatType) end
end

local function Fit(line)
	-- corta em bytes sem deixar um caractere UTF-8 pela metade
	if #line > MAX_LEN then line = line:sub(1, MAX_LEN):gsub("[\192-\255][\128-\191]*$", "") end
	return line
end

-- fmt: texto pt-BR com um %s para a missão; extra: texto que vai no lugar do 2º %s
local function Announce(id, fmt, extra, titleHint)
	local title = QuestTitle(id, titleHint)
	local link = QuestLink(id)
	local localText = T(fmt):format(link or ("[" .. title .. "]"), extra or "")

	local now = Now()
	local key = Clean(localText)
	if lastSent[key] and now - lastSent[key] < DEDUPE_TIME then return end
	lastSent[key] = now

	if Mod.db.avisoLocal then M.Print("%s", localText) end
	if not ChatType() then return end

	local prefix = Mod.db.avisoEstrela and PREFIX or ""
	-- a missão entra como link do jogo; o resto do texto é limpo
	local body = Clean(T(fmt):format("\001", Clean(extra or "")))
	local line
	if link then
		line = prefix .. body:gsub("\001", function() return link end)
		if #line > MAX_LEN then line = nil end
	end
	if not line then
		local plain = "[" .. Clean(title) .. "]"
		line = Fit(prefix .. body:gsub("\001", function() return plain end))
	end

	if InCombatLockdown and InCombatLockdown() then
		if #combatQueue < QUEUE_MAX then combatQueue[#combatQueue + 1] = { line = line, time = now } end
		return
	end
	RawSend(line)
end

local function FlushQueue()
	local list = combatQueue
	combatQueue = {}
	local now = Now()
	for _, item in ipairs(list) do
		if now - item.time <= QUEUE_AGE then RawSend(item.line) end
	end
end

-- Lista de missões do diário (APIs novas e antigas)
local function QuestIDs()
	local ids = {}
	if C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
		local n = C_QuestLog.GetNumQuestLogEntries() or 0
		for i = 1, n do
			local info = C_QuestLog.GetInfo(i)
			if info and not info.isHeader and type(info.questID) == "number" and info.questID > 0 then
				ids[#ids + 1] = { id = info.questID, title = info.title }
			end
		end
	elseif GetNumQuestLogEntries and GetQuestLogTitle then
		local n = GetNumQuestLogEntries() or 0
		for i = 1, n do
			local title, _, _, h4, h5, _, _, questID = GetQuestLogTitle(i)
			if h4 ~= true and h5 ~= true and type(questID) == "number" and questID > 0 then
				ids[#ids + 1] = { id = questID, title = title }
			end
		end
	end
	return ids
end

local function ReadQuest(id, title)
	local q = { title = title, obj = {} }
	local objs = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(id)
	for i, o in ipairs(objs or {}) do
		q.obj[i] = { text = o.text, finished = o.finished and true or false, num = tonumber(o.numFulfilled), req = tonumber(o.numRequired) }
	end
	q.complete = IsComplete(id) and true or false
	return q
end

local function ObjectiveText(o)
	local text = o.text or ""
	if o.num and o.req and o.req > 0 and not text:find("%d+%s*/%s*%d+") then
		text = ("%s: %d/%d"):format(text, o.num, o.req)
	end
	return text
end

-- Compara o diário com a última foto e anuncia as mudanças
local function Scan(silent)
	scanPending = false
	local new = {}
	for _, e in ipairs(QuestIDs()) do new[e.id] = ReadQuest(e.id, e.title) end
	local old = snapshot
	snapshot = new
	if silent or not old then return end
	local db = Mod.db
	for id, q in pairs(new) do
		local prev = old[id]
		if prev then
			for i, o in ipairs(q.obj) do
				local p = prev.obj[i]
				if p then
					if o.finished and not p.finished then
						if db.avisoObjetivo then Announce(id, "%s - %s (concluído)", ObjectiveText(o))
						elseif db.avisoProgresso then Announce(id, "%s - %s", ObjectiveText(o)) end
					elseif db.avisoProgresso and o.num and p.num and o.num > p.num then
						Announce(id, "%s - %s", ObjectiveText(o))
					end
				end
			end
			if q.complete and not prev.complete and db.avisoPronta then
				Announce(id, "%s pronta para entregar!")
			end
		end
	end
end

local function ScheduleScan()
	if scanPending or not snapshot then return end
	scanPending = true
	C_Timer.After(0.3, function() Scan(false) end)
end

-- QUEST_ACCEPTED(questLogIndex, questID) ou QUEST_ACCEPTED(questID)
local function AcceptedID(a, b)
	if type(b) == "number" and b > 0 then return b end
	if type(a) == "number" and a > 0 then return a end
	return nil
end

local function SetupAvisos()
	M:On("QUEST_LOG_UPDATE", ScheduleScan)
	M:On("UNIT_QUEST_LOG_CHANGED", function(_, unit) if unit == "player" then ScheduleScan() end end)
	M:On("QUEST_ACCEPTED", function(_, a, b)
		local id = AcceptedID(a, b)
		if id and Mod.db.avisoAceita then Announce(id, "Missão aceita: %s") end
		ScheduleScan()
	end)
	M:On("QUEST_TURNED_IN", function(_, id)
		if type(id) ~= "number" then return end
		recentTurnIn[id] = Now()
		if Mod.db.avisoEntregue then Announce(id, "Missão entregue: %s") end
	end)
	M:On("QUEST_REMOVED", function(_, id)
		if type(id) ~= "number" then return end
		local title = snapshot and snapshot[id] and snapshot[id].title
		C_Timer.After(REMOVE_WAIT, function()
			local t = recentTurnIn[id]
			if t and Now() - t < 10 then return end
			if C_QuestLog.IsQuestFlaggedCompleted and C_QuestLog.IsQuestFlaggedCompleted(id) then return end
			if C_QuestLog.IsOnQuest and C_QuestLog.IsOnQuest(id) then return end
			if Mod.db.avisoAbandonada then Announce(id, "Missão abandonada: %s", nil, title) end
		end)
	end)
	M:On("PLAYER_REGEN_ENABLED", FlushQueue)
end

function Mod:OnLogin()
	Scan(true)
end

-- espera os itens carregarem (até 3 segundos); se não vierem, a escolha fica com o jogador
local rewardOpen = 0
local function TakeBest(id, tries, token)
	token = token or rewardOpen
	if token ~= rewardOpen or Paused() or GetQuestID() ~= id or not ShouldTurnIn(id) or not Mod.db.melhorRecompensa then return end
	local i = BestReward(GetNumQuestChoices())
	if i then
		GetQuestReward(i)
		Say("missão entregue: %s (recompensa: %s)", GetTitleText() or "", GetQuestItemLink("choice", i) or i)
	elseif tries > 0 then
		C_Timer.After(0.3, function() TakeBest(id, tries - 1, token) end)
	else
		Say("não deu para ver o valor das recompensas. Escolha você.")
	end
end

function Mod:OnLoad()
	SetupAvisos()
	M:On("QUEST_FINISHED", function() rewardOpen = rewardOpen + 1 end)
	M:On("QUEST_DETAIL", function()
		if Paused() then return end
		local id = GetQuestID and GetQuestID()
		if ShouldAccept(id) then
			AcceptQuest()
			Say("missão aceita: %s", GetTitleText() or "")
		end
	end)
	M:On("QUEST_ACCEPT_CONFIRM", function()
		if Paused() or not Mod.db.autoAceitar then return end
		local active = Info()
		if not active and Mod.db.aceitarSemGuia then ConfirmAcceptQuest() end
	end)
	M:On("QUEST_PROGRESS", function()
		if Paused() then return end
		local id = GetQuestID and GetQuestID()
		if ShouldTurnIn(id) and IsQuestCompletable() then CompleteQuest() end
	end)
	M:On("QUEST_COMPLETE", function()
		if Paused() then return end
		local id = GetQuestID and GetQuestID()
		if not ShouldTurnIn(id) then return end
		local n = GetNumQuestChoices()
		if n <= 1 then
			GetQuestReward(n == 1 and 1 or 0)
			Say("missão entregue: %s", GetTitleText() or "")
		elseif Mod.db.melhorRecompensa then
			TakeBest(id, 10)
		end
	end)
	M:On("GOSSIP_SHOW", function()
		if Paused() or not C_GossipInfo then return end
		for _, q in ipairs(C_GossipInfo.GetActiveQuests and C_GossipInfo.GetActiveQuests() or {}) do
			if q.questID and q.isComplete and ShouldTurnIn(q.questID) then C_GossipInfo.SelectActiveQuest(q.questID); return end
		end
		for _, q in ipairs(C_GossipInfo.GetAvailableQuests and C_GossipInfo.GetAvailableQuests() or {}) do
			if q.questID and ShouldAccept(q.questID) then C_GossipInfo.SelectAvailableQuest(q.questID); return end
		end
		SelectTaxiGossip()
	end)
	M:On("QUEST_GREETING", function()
		if Paused() then return end
		for i = 1, GetNumActiveQuests() do
			local id = GetActiveQuestID and GetActiveQuestID(i)
			local done = id and IsComplete(id)
			if id == nil and select(2, GetActiveTitle(i)) then done = true end
			if done and (id and ShouldTurnIn(id) or (not id and not Info() and Mod.db.autoEntregar and Mod.db.entregarSemGuia)) then
				SelectActiveQuest(i); return
			end
		end
		for i = 1, GetNumAvailableQuests() do
			local id = GetAvailableQuestInfo and select(5, GetAvailableQuestInfo(i))
			if type(id) ~= "number" then id = nil end
			if (id and ShouldAccept(id)) or (not id and not Info() and Mod.db.autoAceitar and Mod.db.aceitarSemGuia) then
				SelectAvailableQuest(i); return
			end
		end
	end)
	M:On("TAXIMAP_OPENED", function() C_Timer.After(0.1, TryFly) end)
end

-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Janela própria com os detalhes de uma missão do diário: objetivos, texto e
-- recompensas. Abrir por ela não mexe no mapa (a página do jogo leva o mapa
-- até a zona da missão).
local _, M = ...
local T = M.T

local win
local qid
local ITEM_SIZE = 38
local function Ico(path, size) return ("|T%s:%d:%d:0:0|t"):format(path, size or 14, size or 14) end
local ICONS = {
	monster = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull",
	item = "Interface\\Icons\\INV_Misc_Bag_10",
	object = "Interface\\Icons\\INV_Misc_Gear_01",
	event = "Interface\\Icons\\INV_Misc_Note_01",
	reputation = "Interface\\Icons\\INV_Misc_Note_06",
	log = "Interface\\Icons\\INV_Misc_Note_01",
	done = "Interface\\RaidFrame\\ReadyCheck-Ready",
	ready = "Interface\\GossipFrame\\ActiveQuestIcon",
	going = "Interface\\RaidFrame\\ReadyCheck-Waiting",
	objectives = "Interface\\GossipFrame\\ActiveQuestIcon",
	desc = "Interface\\Icons\\INV_Misc_Book_09",
	rewards = "Interface\\Icons\\INV_Box_02",
	xp = "Interface\\Icons\\Spell_Holy_InnerFire",
	follow = "Interface\\WorldMap\\WorldMapArrow",
	mark = "Interface\\Icons\\INV_Misc_Map_01",
	track = "Interface\\Icons\\INV_Misc_Spyglass_02",
	share = "Interface\\Icons\\INV_Letter_15",
	shareAll = "Interface\\Icons\\Ability_Warrior_RallyingCry",
	native = "Interface\\Icons\\INV_Misc_Book_08",
	abandon = "Interface\\Buttons\\UI-GroupLoot-Pass-Up",
}
local unpack = unpack or table.unpack

local function Call(fn, ...)
	if type(fn) ~= "function" then return nil end
	local r = { pcall(fn, ...) }
	if r[1] then return unpack(r, 2) end
end

local function LogIndex(id)
	local idx = C_QuestLog.GetLogIndexForQuestID and C_QuestLog.GetLogIndexForQuestID(id)
	if (not idx or idx == 0) and GetQuestLogIndexByID then idx = GetQuestLogIndexByID(id) end
	if idx and idx > 0 then return idx end
end

-- as funções de texto e recompensa leem a missão selecionada no diário
local function Select(id)
	local idx = LogIndex(id)
	if C_QuestLog.SetSelectedQuest then pcall(C_QuestLog.SetSelectedQuest, id) end
	if idx and SelectQuestLogEntry then pcall(SelectQuestLogEntry, idx) end
	return idx
end

local function Info(id)
	local idx = LogIndex(id)
	return idx and C_QuestLog.GetInfo and C_QuestLog.GetInfo(idx) or nil
end

local function Title(id, info)
	if info and info.title and info.title ~= "" then return info.title end
	local t = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(id)
	if t and t ~= "" then return t end
	if C_QuestLog.RequestLoadQuestByID then pcall(C_QuestLog.RequestLoadQuestByID, id) end -- o nome no idioma do jogo chega logo depois
	local q = M.QuestDB and M.QuestDB[id]
	return q and q[11] or ("#" .. id)
end

local function IsComplete(id, info)
	if C_QuestLog.IsComplete and C_QuestLog.IsComplete(id) then return true end
	return info and (info.isComplete == 1 or info.isComplete == true) or false
end

local function IsWatched(id)
	if C_QuestLog.GetQuestWatchType then return C_QuestLog.GetQuestWatchType(id) ~= nil end
	if QuestUtils_IsQuestWatched then return QuestUtils_IsQuestWatched(id) end
	local idx = LogIndex(id)
	return idx and IsQuestWatched and IsQuestWatched(idx) or false
end

---------------------------------------------------------------------------
-- Janela
---------------------------------------------------------------------------
local function Text(parent, font, r, g, b)
	local f = parent:CreateFontString(nil, "OVERLAY", font)
	f:SetJustifyH("LEFT")
	f:SetJustifyV("TOP")
	f:SetSpacing(2)
	if r then f:SetTextColor(r, g, b) end
	return f
end

local function ItemButton(i)
	local b = win.items[i]
	if b then return b end
	b = CreateFrame("Button", nil, win.content)
	b:SetSize(ITEM_SIZE, ITEM_SIZE)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetAllPoints()
	b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	b.border = b:CreateTexture(nil, "OVERLAY")
	b.border:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
	b.border:SetBlendMode("ADD")
	b.border:SetPoint("CENTER")
	b.border:SetSize(ITEM_SIZE * 1.8, ITEM_SIZE * 1.8)
	b.count = b:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
	b.count:SetPoint("BOTTOMRIGHT", -2, 2)
	b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		local ok = pcall(GameTooltip.SetQuestLogItem, GameTooltip, self.kind, self.index, qid)
		if (not ok or not GameTooltip:NumLines() or GameTooltip:NumLines() == 0) then
			if self.itemID then pcall(GameTooltip.SetItemByID, GameTooltip, self.itemID)
			elseif self.itemName then GameTooltip:AddLine(self.itemName) end
		end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	b:SetScript("OnClick", function(self)
		if IsModifiedClick and IsModifiedClick() and self.link and HandleModifiedItemClick then HandleModifiedItemClick(self.link) end
	end)
	win.items[i] = b
	return b
end

-- botão quadrado só com ícone; o nome e a explicação aparecem passando o mouse
local function IconButton(icon, title, tip, onClick)
	local b = CreateFrame("Button", nil, win)
	b:SetSize(32, 32)
	b.bg = b:CreateTexture(nil, "BACKGROUND")
	b.bg:SetPoint("TOPLEFT", -2, 2)
	b.bg:SetPoint("BOTTOMRIGHT", 2, -2)
	b.bg:SetColorTexture(0, 0, 0, 0.8)
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetAllPoints()
	b.icon:SetTexture(icon)
	if icon:find("Icons", 1, true) then b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93) end
	b.on = b:CreateTexture(nil, "OVERLAY")
	b.on:SetPoint("TOPLEFT", -3, 3)
	b.on:SetPoint("BOTTOMRIGHT", 3, -3)
	b.on:SetTexture("Interface\\Buttons\\CheckButtonHilight")
	b.on:SetBlendMode("ADD")
	b.on:SetVertexColor(0.3, 1, 0.3)
	b.on:Hide()
	b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	b:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
	b.title, b.tip = title, tip
	b:SetScript("OnClick", function(self) PlaySound(856); onClick(self) end)
	b:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T(type(self.title) == "function" and self.title() or self.title))
		if self.tip then GameTooltip:AddLine(T(self.tip), 1, 1, 1, true) end
		if not self:IsEnabled() and self.whyOff then GameTooltip:AddLine(T(self.whyOff), 1, 0.3, 0.3, true) end
		GameTooltip:Show()
	end)
	b:SetScript("OnLeave", function() GameTooltip:Hide() end)
	hooksecurefunc(b, "SetEnabled", function(self, on) self.icon:SetDesaturated(not on); self.icon:SetAlpha(on and 1 or 0.45) end)
	return b
end

local function Button(label, w, onClick)
	local b = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	b:SetSize(w, 22)
	b:SetText(T(label))
	b:SetScript("OnClick", onClick)
	return b
end

local Fill

---------------------------------------------------------------------------
-- Seguir uma missão: rastreia, deixa em destaque no jogo e a seta amarela
-- vai para o próximo objetivo; quando fica pronta, para o NPC de entrega
---------------------------------------------------------------------------
local follow = { last = nil, point = nil }
local function CharDB()
	MagraoCharDB = MagraoCharDB or {}
	return MagraoCharDB
end
local function Following() return CharDB().seguirMissao end
function M.QuestFollowing() return Following() end

local function NextPoint(id)
	local info = Info(id)
	if IsComplete(id, info) then
		return M.QuestTurnInPoint and M.QuestTurnInPoint(id), true
	end
	return M.QuestGoalPoint and M.QuestGoalPoint(id), false
end

local function Watch(id)
	if IsWatched(id) then return end
	if C_QuestLog.AddQuestWatch then pcall(C_QuestLog.AddQuestWatch, id)
	elseif AddQuestWatch then pcall(AddQuestWatch, LogIndex(id)) end
end

local function SameSpot(a, b)
	return a and b and a.mapID == b.mapID and math.abs((a.x or 0) - (b.x or 0)) < 1e-4 and math.abs((a.y or 0) - (b.y or 0)) < 1e-4
end

local route = { on = false } -- rota de entrega (mais abaixo)

function M.StopFollowQuest(silent, keepRoute)
	-- qualquer parada que não seja "entregou a missão" também para a rota de entrega
	if route.on and not keepRoute then
		route.on = false
		M.Print(T("Rota de entrega parada."))
		if M.OnTurnInRouteChanged then M.OnTurnInRouteChanged() end
	end
	local id = Following()
	if not id then return end
	CharDB().seguirMissao = nil
	if follow.last and M.NavGetEntry and M.NavGetEntry("quest") == follow.last and M.NavClear then M.NavClear("quest") end
	follow.last, follow.point = nil, nil
	if not silent then M.Print(T("Parou de seguir a missão.")) end
	if win and win:IsShown() then Fill() end
end

-- põe (ou atualiza) a seta no ponto certo da missão seguida
local function UpdateFollow(announce, explicit)
	local id = Following()
	if not id then return end
	if not LogIndex(id) then
		-- entregou ou abandonou: na rota de entrega, vai para a próxima
		M.StopFollowQuest(true, route.on)
		if route.on and M.TurnInRouteNext then C_Timer.After(0.3, M.TurnInRouteNext) end
		return
	end
	if M.NavGetEntry and M.NavGetEntry("corpo") then return end -- morto: a seta está no corpo, espera
	if not follow.last and not explicit then
		-- acabou de entrar no jogo: se você já tem outra marcação, ela vale (não troca sozinho)
		local own = M.NavGetPersonal and M.NavGetPersonal()
		if own and own.source ~= "quest" then M.StopFollowQuest(true); return end
		local cur = M.NavGetEntry and M.NavGetEntry("quest")
		if cur then follow.last = cur; follow.point = { mapID = cur.mapID, x = cur.x, y = cur.y, label = cur.label } end
	end
	local p, ready = NextPoint(id)
	if not p then
		if announce then M.Print(T("Não sei onde fica essa missão.")) end
		return
	end
	if follow.last and SameSpot(p, follow.point) then return end
	local was = follow.point
	follow.point = p
	follow.setting = true
	-- keep: chegar perto de um objetivo não apaga a seta (ela muda quando o objetivo termina)
	local e = M.NavSet and M.NavSet("quest", { mapID = p.mapID, x = p.x, y = p.y, label = p.label or Title(id, Info(id)), keep = true }) or nil
	follow.setting = false
	follow.last = e
	if was or announce then
		if ready then M.Print((T("Missão pronta: a seta foi para a entrega (%s).")):format(p.label or ""))
		else M.Print((T("Seta no próximo objetivo: %s")):format(p.label or "")) end
	end
end

-- qualquer mudança na seta feita por você (marcar outro lugar, apagar com o
-- botão direito, seguir alguém do grupo) para de seguir a missão na hora
if M.NavOnChange then
	M.NavOnChange(function()
		if follow.setting or not Following() or not follow.last then return end
		if M.NavGetEntry("quest") == follow.last then return end
		if M.NavGetEntry("corpo") then return end -- morreu: volta depois
		local cur = M.NavGetEntry("quest")
		if cur and follow.point and cur.label == follow.point.label and cur.mapID == follow.point.mapID then
			follow.last = cur -- a seta voltou para a missão (reviveu)
			return
		end
		-- a seta sumiu porque a missão foi entregue: na rota de entrega, segue para a próxima
		if route.on and not LogIndex(Following()) then
			M.StopFollowQuest(true, true)
			C_Timer.After(0.3, M.TurnInRouteNext)
			return
		end
		M.StopFollowQuest(true)
	end)
end

function M.FollowQuest(id, quiet)
	if not id or not LogIndex(id) then return false end
	CharDB().seguirMissao = id
	follow.last, follow.point = nil, nil
	Watch(id)
	if C_SuperTrack and C_SuperTrack.SetSuperTrackedQuestID then pcall(C_SuperTrack.SetSuperTrackedQuestID, id) end
	UpdateFollow(not quiet, true)
	if win and win:IsShown() then Fill() end
	return true
end

---------------------------------------------------------------------------
-- Rota de entrega: a seta vai até a missão pronta com entrega mais perto;
-- entregou, vai sozinha para a próxima mais perto, até acabar. Usa o mesmo
-- "seguir missão" (que já cuida de morte, troca de continente etc.)
---------------------------------------------------------------------------
local function ReadyQuests()
	local list = {}
	local n = C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetNumQuestLogEntries() or 0
	for i = 1, n do
		local info = C_QuestLog.GetInfo and C_QuestLog.GetInfo(i)
		local id = info and not info.isHeader and info.questID
		if id and id > 0 and IsComplete(id, info) then list[#list + 1] = id end
	end
	return list
end

-- distância em jardas até o ponto; outro continente conta como "bem longe"
local FAR = 1e7
local function Distance(p)
	local px, py, inst = M.SafeWorld("player")
	local wx, wy, winst
	if M.MapToWorld then wx, wy, winst = M.MapToWorld(p.mapID, p.x, p.y) end
	if not (px and wx) then return FAR * 2 end
	local d = math.sqrt((wx - px) ^ 2 + (wy - py) ^ 2)
	if winst ~= inst then d = d + FAR end
	return d
end

function M.TurnInRouteActive() return route.on end

function M.TurnInRouteNext()
	if not route.on then return end
	-- chamada repetida (entrega avisa por dois caminhos): já está indo para uma
	local cur = Following()
	if cur and cur == route.id and LogIndex(cur) then return end
	local best, bestD, bestP, total, unknown = nil, nil, nil, 0, 0
	for _, id in ipairs(ReadyQuests()) do
		local p = M.QuestTurnInPoint and M.QuestTurnInPoint(id)
		if p then
			total = total + 1
			local d = Distance(p)
			if not bestD or d < bestD then best, bestD, bestP = id, d, p end
		else
			unknown = unknown + 1
		end
	end
	if not best then
		route.on = false
		if unknown > 0 then M.Print(T("Rota de entrega: não sei onde entregar as missões prontas que faltam (%d)."), unknown)
		else M.Print(T("Rota de entrega terminada: nenhuma missão pronta para entregar.")) end
		if M.OnTurnInRouteChanged then M.OnTurnInRouteChanged() end
		return
	end
	route.id = best
	M.FollowQuest(best, true)
	-- o que fazer, bem explicado: com quem falar, qual missão e onde fica
	local npc = (bestP.label or ""):match("^(.-) · ") or ""
	local zone = C_Map.GetMapInfo and C_Map.GetMapInfo(bestP.mapID)
	zone = zone and zone.name or "?"
	local dist = bestD < FAR and (" (" .. M.FormatDistance(bestD) .. ")") or ""
	M.Print(T("Rota de entrega (%d pronta(s)): vá até %s em %s%s e entregue \"%s\"."), total, npc ~= "" and npc or T("o NPC"), zone, dist, Title(best, Info(best)))
	if M.OnTurnInRouteChanged then M.OnTurnInRouteChanged() end
end

-- liga/desliga (botão no mapa, /entregar e botão nas opções)
function M.ToggleTurnInRoute()
	if route.on then
		M.StopFollowQuest(true) -- também para a rota e avisa
		return
	end
	route.on = true
	M.TurnInRouteNext()
end
SLASH_MAGRAOENTREGAR1 = "/entregar"
SlashCmdList.MAGRAOENTREGAR = function() M.ToggleTurnInRoute() end

-- objetivos mudam: confere de novo (meio segundo depois, junta vários eventos)
local followFrame = CreateFrame("Frame")
local pendingCheck = false
local function Check()
	if pendingCheck or not Following() then return end
	pendingCheck = true
	C_Timer.After(0.5, function() pendingCheck = false; UpdateFollow(false) end)
end
for _, ev in ipairs({ "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED", "QUEST_TURNED_IN", "QUEST_REMOVED", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD" }) do
	pcall(followFrame.RegisterEvent, followFrame, ev)
end
followFrame:SetScript("OnEvent", function(_, ev, a)
	if ev == "UNIT_QUEST_LOG_CHANGED" and a ~= "player" then return end
	Check()
end)

local function CreateWindow()
	win = CreateFrame("Frame", "MagraoQuestDetails", UIParent, "BasicFrameTemplateWithInset")
	win:SetSize(380, 500)
	win:SetPoint("CENTER", UIParent, "CENTER", 260, 20)
	win:SetFrameStrata("FULLSCREEN_DIALOG")
	win:SetToplevel(true)
	win:SetClampedToScreen(true)
	local solid = win:CreateTexture(nil, "BACKGROUND", nil, -8)
	solid:SetPoint("TOPLEFT", 3, -3)
	solid:SetPoint("BOTTOMRIGHT", -3, 3)
	solid:SetColorTexture(0.06, 0.06, 0.07, 0.97)
	win:SetMovable(true)
	win:EnableMouse(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", win.StopMovingOrSizing)
	local title = win.TitleText or win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not win.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(T("Detalhes da missão"))

	local sf = CreateFrame("ScrollFrame", nil, win, "UIPanelScrollFrameTemplate")
	sf:SetPoint("TOPLEFT", 12, -30)
	sf:SetPoint("BOTTOMRIGHT", -32, 92)
	win.scroll = sf
	local c = CreateFrame("Frame", nil, sf)
	c:SetSize(330, 10)
	sf:SetScrollChild(c)
	win.content = c
	local W = 326
	win.name = Text(c, "GameFontNormalLarge"); win.name:SetWidth(W)
	win.level = Text(c, "GameFontHighlightSmall", 0.75, 0.75, 0.75); win.level:SetWidth(W)
	win.hObj = Text(c, "GameFontNormal"); win.hObj:SetText(Ico(ICONS.objectives, 16) .. " " .. T("Objetivos"))
	win.obj = Text(c, "GameFontHighlight"); win.obj:SetWidth(W)
	win.hDesc = Text(c, "GameFontNormal"); win.hDesc:SetText(Ico(ICONS.desc, 16) .. " " .. T("Descrição"))
	win.desc = Text(c, "GameFontHighlight", 0.92, 0.88, 0.78); win.desc:SetWidth(W)
	win.hRew = Text(c, "GameFontNormal"); win.hRew:SetText(Ico(ICONS.rewards, 16) .. " " .. T("Recompensas"))
	win.rew = Text(c, "GameFontHighlight"); win.rew:SetWidth(W)
	win.hChoice = Text(c, "GameFontNormalSmall", 1, 0.82, 0); win.hChoice:SetWidth(W)
	win.hItems = Text(c, "GameFontNormalSmall", 1, 0.82, 0); win.hItems:SetWidth(W)
	win.items = {}

	win.mark = IconButton(ICONS.mark, "Marcar caminho", "Põe a seta amarela no próximo objetivo (ou na entrega, se a missão está pronta), uma vez só.", function()
		if not qid then return end
		local p
		local info = Info(qid)
		if IsComplete(qid, info) then p = M.QuestTurnInPoint and M.QuestTurnInPoint(qid)
		else p = M.QuestGoalPoint and M.QuestGoalPoint(qid) end
		if p and M.NavSet then
			M.NavSet("quest", { mapID = p.mapID, x = p.x, y = p.y, label = p.label or Title(qid, info) })
		else
			M.Print(T("Não sei onde fica essa missão."))
		end
	end)
	win.track = IconButton(ICONS.track, function() return qid and IsWatched(qid) and "Parar de rastrear" or "Rastrear" end, "Mostra (ou tira) a missão no rastreador do lado direito da tela.", function()
		if not qid then return end
		if IsWatched(qid) then
			if C_QuestLog.RemoveQuestWatch then pcall(C_QuestLog.RemoveQuestWatch, qid)
			elseif RemoveQuestWatch then pcall(RemoveQuestWatch, LogIndex(qid)) end
		else
			if C_QuestLog.AddQuestWatch then pcall(C_QuestLog.AddQuestWatch, qid)
			elseif AddQuestWatch then pcall(AddQuestWatch, LogIndex(qid)) end
		end
		C_Timer.After(0.1, function() if win:IsShown() then Fill() end end)
	end)
	win.share = IconButton(ICONS.share, "Compartilhar", "Manda esta missão para o grupo.", function()
		if not qid then return end
		-- o jogo bloqueia o compartilhamento feito por addon no meio da luta
		if InCombatLockdown() then M.Print("saia do combate para compartilhar a missão.") return end
		Select(qid)
		Call(QuestLogPushQuest, LogIndex(qid))
	end)
	win.share.whyOff = "Só em grupo e com missão que dá para compartilhar."
	win.shareAll = IconButton(ICONS.shareAll, "Compartilhar missões", "Escolha a região (ou todas): manda para o grupo as missões que podem ser compartilhadas, da de nível mais alto para a mais baixa.", function(self) M.ShowShareMenu(self) end)
	win.native = IconButton(ICONS.native, "Página do jogo", "Abre a página normal da missão no mapa do jogo (o mapa vai até a zona da missão).", function()
		if not qid then return end
		if InCombatLockdown() then M.Print("saia do combate para abrir o mapa.") return end
		local id = qid
		win:Hide()
		M.questWindowNative = GetTime() + 1 -- desta vez, a página do jogo fica
		if type(QuestMapFrame_OpenToQuestDetails) == "function" then pcall(QuestMapFrame_OpenToQuestDetails, id) end
	end)
	win.abandon = IconButton(ICONS.abandon, "Abandonar", "Abandona a missão (pede confirmação antes).", function()
		if not qid then return end
		Select(qid)
		if C_QuestLog.SetAbandonQuest then pcall(C_QuestLog.SetAbandonQuest) elseif SetAbandonQuest then pcall(SetAbandonQuest) end
		-- o jogo tem que ter marcado exatamente esta missão, senão abandonaria outra
		local sel = C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest()
		local drop = C_QuestLog.GetAbandonQuest and C_QuestLog.GetAbandonQuest()
		if (sel and sel ~= qid) or (drop and drop ~= qid) then
			M.Print("o jogo não marcou a missão certa. Nada foi abandonado.")
			return
		end
		local name = Title(qid, Info(qid))
		if StaticPopup_Show then StaticPopup_Show("ABANDON_QUEST", name) end
	end)
	-- fileira de ícones embaixo, centralizada; abandonar separado à direita
	local row = { win.mark, win.track, win.share, win.shareAll, win.native }
	for i, b in ipairs(row) do b:SetPoint("BOTTOMLEFT", 16 + (i - 1) * 40, 12) end
	win.abandon:SetPoint("BOTTOMRIGHT", -16, 12)
	-- botão grande: seguir a missão
	win.follow = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.follow:SetHeight(28)
	win.follow:SetPoint("BOTTOMLEFT", 14, 52)
	win.follow:SetPoint("BOTTOMRIGHT", -14, 52)
	win.follow.arrow = win.follow:CreateTexture(nil, "OVERLAY")
	win.follow.arrow:SetSize(18, 18)
	win.follow.arrow:SetPoint("LEFT", 10, 0)
	win.follow.arrow:SetTexture(ICONS.follow)
	win.follow:SetScript("OnClick", function()
		if not qid then return end
		PlaySound(856)
		if Following() == qid then M.StopFollowQuest() else M.FollowQuest(qid) end
	end)
	win.follow:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Seguir esta missão"))
		GameTooltip:AddLine(T("Rastreia a missão, deixa ela em destaque e põe a seta amarela no próximo objetivo. Quando um objetivo termina, a seta vai sozinha para o próximo; quando a missão fica pronta, vai para o NPC de entrega."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	win.follow:SetScript("OnLeave", function() GameTooltip:Hide() end)

	win:SetScript("OnEvent", function()
		if win:IsShown() and qid then
			if not LogIndex(qid) then win:Hide() else Fill() end
		end
	end)
	win:SetScript("OnShow", function() win:RegisterEvent("QUEST_LOG_UPDATE") end)
	win:SetScript("OnHide", function() win:UnregisterEvent("QUEST_LOG_UPDATE") end)
	tinsert(UISpecialFrames, "MagraoQuestDetails")
	win:Hide()
end

local function Money(c)
	if not c or c <= 0 then return nil end
	if GetCoinTextureString then return GetCoinTextureString(c) end
	return ("%dg %ds %dc"):format(math.floor(c / 10000), math.floor(c / 100) % 100, c % 100)
end

local function Place(f, y, gap)
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", win.content, "TOPLEFT", 2, y - (gap or 0))
	f:Show()
	return y - (gap or 0) - (f:GetStringHeight() or 12)
end

function Fill()
	local id = qid
	local info = Info(id)
	Select(id)
	local done = IsComplete(id, info)
	win.name:SetText(Title(id, info))
	local lvl = info and info.level or (M.QuestDB and M.QuestDB[id] and M.QuestDB[id][1])
	local status = done and (Ico(ICONS.ready, 14) .. " |cff40ff40" .. T("Pronta para entregar") .. "|r") or (Ico(ICONS.going, 14) .. " " .. T("Em andamento"))
	local lvlText = ""
	if lvl and lvl > 0 then
		local c = GetQuestDifficultyColor and GetQuestDifficultyColor(lvl)
		local hex = c and ("|cff%02x%02x%02x"):format(c.r * 255, c.g * 255, c.b * 255) or "|cffffd100"
		lvlText = hex .. (T("Nível %d")):format(lvl) .. "|r   "
	end
	win.level:SetText(lvlText .. status)

	-- objetivos
	local lines = {}
	local objs = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(id) or {}
	for _, o in ipairs(objs) do
		if o.text and o.text ~= "" then
			local text = o.text
			if o.finished then
				lines[#lines + 1] = Ico(ICONS.done, 14) .. " |cff7f9f7f" .. text .. "|r"
			else
				-- o número do progresso em destaque
				text = text:gsub("(%d+%s*/%s*%d+)", "|cffffd100%1|r")
				lines[#lines + 1] = Ico(ICONS[o.type] or ICONS.log, 14) .. " |cffffffff" .. text .. "|r"
			end
		end
	end
	local desc, objText = Call(GetQuestLogQuestText, LogIndex(id))
	if #lines == 0 and objText and objText ~= "" then lines[1] = objText end
	if #lines == 0 then lines[1] = done and T("Tudo feito: volte para entregar.") or "-" end
	win.obj:SetText(table.concat(lines, "\n"))
	win.desc:SetText((desc and desc ~= "") and desc or T("(o texto aparece assim que o jogo carregar a missão)"))

	-- recompensas
	local rew = {}
	local xp = Call(GetQuestLogRewardXP, id)
	if (not xp or xp == 0) and M.QuestDBXP then xp = M.QuestDBXP(id) end
	if xp and xp > 0 then rew[#rew + 1] = Ico(ICONS.xp, 14) .. " |cffc080ff" .. (BreakUpLargeNumbers and BreakUpLargeNumbers(xp) or tostring(xp)) .. " XP|r" end
	local money = Money(Call(GetQuestLogRewardMoney, id))
	if money then rew[#rew + 1] = money end
	win.rew:SetText(#rew > 0 and table.concat(rew, "     ") or "-")

	local y = 0
	y = Place(win.name, y)
	y = Place(win.level, y, 4)
	y = Place(win.hObj, y, 12)
	y = Place(win.obj, y, 4)
	y = Place(win.hDesc, y, 12)
	y = Place(win.desc, y, 4)
	y = Place(win.hRew, y, 12)
	y = Place(win.rew, y, 4)

	for _, b in ipairs(win.items) do b:Hide() end
	local n = 0
	local function AddList(kind, count, getter, header)
		if not count or count <= 0 then header:Hide(); return end
		y = Place(header, y, 8) - 4
		local col = 0
		for i = 1, count do
			local name, tex, num, quality, _, itemID = Call(getter, i, id)
			if name or tex then
				n = n + 1
				local b = ItemButton(n)
				b.kind, b.index, b.itemID, b.itemName = kind, i, itemID, name
				b.link = Call(GetQuestLogItemLink, kind, i)
				b.icon:SetTexture(tex or 134400)
				if M.PaintUpgrade then M.PaintUpgrade(b, b.link, "missao") end
				b.count:SetText((num and num > 1) and num or "")
				local r, g, bl = 1, 1, 1
				if quality and GetItemQualityColor then r, g, bl = GetItemQualityColor(quality) end
				b.border:SetVertexColor(r or 1, g or 1, bl or 1)
				b.border:SetShown(quality and quality >= 2 or false)
				b:ClearAllPoints()
				b:SetPoint("TOPLEFT", win.content, "TOPLEFT", 4 + col * (ITEM_SIZE + 8), y)
				b:Show()
				col = col + 1
				if col == 7 then col = 0; y = y - ITEM_SIZE - 6 end
			end
		end
		if col > 0 then y = y - ITEM_SIZE - 6 end
	end
	local nChoices = Call(GetNumQuestLogChoices, id) or 0
	win.hChoice:SetText(T("Escolha um:"))
	AddList("choice", nChoices, GetQuestLogChoiceInfo, win.hChoice)
	local nRewards = Call(GetNumQuestLogRewards, id) or 0
	win.hItems:SetText(T("Você recebe:"))
	AddList("reward", nRewards, GetQuestLogRewardInfo, win.hItems)

	win.content:SetHeight(-y + 10)
	win.track.on:SetShown(IsWatched(id) and true or false)
	if Following() == id then
		win.follow:SetText("|cff40ff40" .. T("Seguindo") .. "|r  ·  " .. T("clique para parar"))
	else
		win.follow:SetText(T("Seguir esta missão"))
	end
	local pushable = C_QuestLog.IsPushableQuest and C_QuestLog.IsPushableQuest(id)
	if pushable == nil and GetQuestLogPushable then pushable = GetQuestLogPushable() end
	win.share:SetEnabled((pushable and IsInGroup and IsInGroup()) and true or false)
end

-- abre a janela com a missão (só as do diário). Devolve true se abriu.
function M.ShowQuestWindow(id)
	if not id or not LogIndex(id) then return false end
	if not win then CreateWindow() end
	qid = id
	win:Show()
	win.scroll:SetVerticalScroll(0)
	Fill()
	-- o texto às vezes chega um instante depois
	C_Timer.After(0.3, function() if win:IsShown() and qid == id then Fill() end end)
	return true
end

---------------------------------------------------------------------------
-- Compartilhar todas as missões com o grupo (nível mais alto primeiro)
---------------------------------------------------------------------------
local sharing
local function Pushable(id, idx)
	if C_QuestLog.IsPushableQuest then
		local ok, r = pcall(C_QuestLog.IsPushableQuest, id)
		if ok then return r and true or false end
	end
	if GetQuestLogPushable then
		Select(id)
		local ok, r = pcall(GetQuestLogPushable, idx)
		return ok and r and true or false
	end
	return false
end

-- missões que dá para compartilhar, por região (os títulos do diário)
function M.ShareableByRegion()
	local regions, byName = {}, {}
	local region = T("Outras")
	local n = C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetNumQuestLogEntries() or 0
	for i = 1, n do
		local info = C_QuestLog.GetInfo and C_QuestLog.GetInfo(i)
		if info and info.isHeader then
			region = info.title or region
		elseif info and info.questID and info.questID > 0 and Pushable(info.questID, i) then
			local r = byName[region]
			if not r then r = { name = region, quests = {} }; byName[region] = r; regions[#regions + 1] = r end
			r.quests[#r.quests + 1] = { id = info.questID, level = info.level or 0, title = Title(info.questID, info) }
		end
	end
	return regions
end

-- region: nome da região (só as dela) ou nil (todas)
function M.ShareAllQuests(region)
	if not (IsInGroup and IsInGroup()) then M.Print(T("Você precisa estar num grupo para compartilhar missões.")); return end
	if sharing then M.Print(T("Já estou compartilhando, espere terminar.")); return end
	local list = {}
	for _, r in ipairs(M.ShareableByRegion()) do
		if not region or r.name == region then
			for _, q in ipairs(r.quests) do list[#list + 1] = q end
		end
	end
	if #list == 0 then M.Print(T("Nenhuma missão do seu diário pode ser compartilhada.")); return end
	table.sort(list, function(a, b) if a.level ~= b.level then return a.level > b.level end return a.title < b.title end)
	local prev = C_QuestLog.GetSelectedQuest and C_QuestLog.GetSelectedQuest()
	sharing = true
	M.Print((T("Compartilhando %d missões com o grupo...")):format(#list))
	local i = 0
	local waiting = false
	local function Next()
		-- em combate espera, sem pular nenhuma missão
		if InCombatLockdown() and IsInGroup and IsInGroup() then
			if not waiting then waiting = true; M.Print("o compartilhamento continua quando o combate acabar.") end
			C_Timer.After(1.2, Next)
			return
		end
		waiting = false
		i = i + 1
		local q = list[i]
		if not q or not (IsInGroup and IsInGroup()) then
			sharing = nil
			if prev and prev > 0 and C_QuestLog.SetSelectedQuest then pcall(C_QuestLog.SetSelectedQuest, prev) end
			M.Print((T("Pronto: %d missões compartilhadas.")):format(i - 1))
			return
		end
		local idx = Select(q.id)
		if idx then Call(QuestLogPushQuest, idx) end
		-- uma de cada vez: o servidor ignora quando vêm todas juntas
		C_Timer.After(1.2, Next)
	end
	Next()
end

-- menu: escolher a região das missões para compartilhar
local shareMenu
local shareRows = {}
function M.ShowShareMenu(anchor)
	if not (IsInGroup and IsInGroup()) then M.Print(T("Você precisa estar num grupo para compartilhar missões.")); return end
	if not shareMenu then
		shareMenu = CreateFrame("Frame", "MagraoShareMenu", UIParent, "BackdropTemplate")
		shareMenu:SetFrameStrata("DIALOG")
		shareMenu:SetClampedToScreen(true)
		shareMenu:EnableMouse(true)
		if shareMenu.SetBackdrop then
			shareMenu:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
			shareMenu:SetBackdropColor(0, 0, 0, 0.95)
		end
		shareMenu.title = shareMenu:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		shareMenu.title:SetPoint("TOPLEFT", 10, -8)
		shareMenu.title:SetText(T("Compartilhar missões de qual região?"))
		tinsert(UISpecialFrames, "MagraoShareMenu")
		shareMenu:Hide()
	end
	if shareMenu:IsShown() then shareMenu:Hide(); return end
	local regions = M.ShareableByRegion()
	local total = 0
	for _, r in ipairs(regions) do total = total + #r.quests end
	if total == 0 then M.Print(T("Nenhuma missão do seu diário pode ser compartilhada.")); return end
	local items = { { label = (T("Todas as regiões (%d)")):format(total), region = nil } }
	for _, r in ipairs(regions) do items[#items + 1] = { label = ("%s (%d)"):format(r.name, #r.quests), region = r.name } end
	local width = 240
	for i, it in ipairs(items) do
		local b = shareRows[i]
		if not b then
			b = CreateFrame("Button", nil, shareMenu)
			b:SetHeight(20)
			b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
			b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
			b.text:SetPoint("LEFT", 6, 0)
			b.text:SetJustifyH("LEFT")
			b:SetScript("OnClick", function(self)
				shareMenu:Hide()
				PlaySound(856)
				M.ShareAllQuests(self.region)
			end)
			shareRows[i] = b
		end
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 6, -26 - (i - 1) * 21)
		b:SetPoint("RIGHT", -6, 0)
		b.region = it.region
		b.text:SetText(i == 1 and ("|cffffd100" .. it.label .. "|r") or it.label)
		width = math.max(width, (b.text:GetStringWidth() or 0) + 30)
		b:Show()
	end
	for i = #items + 1, #shareRows do shareRows[i]:Hide() end
	shareMenu:SetSize(width, 34 + #items * 21)
	shareMenu:ClearAllPoints()
	if anchor then shareMenu:SetPoint("TOPLEFT", anchor, "TOPRIGHT", 4, 0) else shareMenu:SetPoint("CENTER") end
	shareMenu:Show()
end

function M.QuestWindowShown() return win and win:IsShown() and qid end

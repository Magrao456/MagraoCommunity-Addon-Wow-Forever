-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Aviso de versão nova
-- O jogo não deixa addon acessar a internet: quem usa o addon conta a versão para
-- a guilda, o grupo e quem está perto. Quem está atrasado recebe um aviso no chat.
local _, M = ...
local T = M.T
local Mod = M.byKey.sobre

local PREFIX = "MagraoVer"
local KEEP = 7 * 86400   -- sem ninguém confirmar, o aviso guardado vale uma semana
local GAP = 60           -- segundos entre dois envios no mesmo canal

-- "1.3.4" -> número que dá para comparar; nil se não é uma versão
local function Parse(v)
	if M.IsSecret(v) or type(v) ~= "string" then return nil end
	local a, b, c = v:match("^v?(%d%d?)%.(%d%d?)%.(%d%d?%d?)$")
	if not a then return nil end
	a, b, c = tonumber(a), tonumber(b), tonumber(c)
	return a * 100000 + b * 1000 + c, ("%d.%d.%d"):format(a, b, c), a
end
Mod.ParseVersion = Parse

-- cópia de desenvolvimento: a versão é a das novidades, e não é anunciada
local released = Parse(M.VERSION) ~= nil
local function Mine()
	local n, text, major = Parse(M.VERSION)
	if n then return n, text, major end
	return Parse(M.NewsVersion and M.NewsVersion() or nil)
end

local told -- versão já avisada nesta sessão
local function Tell(text)
	if told == text or not Mod.active or not Mod.db.avisarVersao then return end
	told = text
	local _, mine = Mine()
	M.Print("|cffffd100versão %s disponível|r (você tem a %s). Atualize no CurseForge.", text, mine or "?")
end

local function Found(text)
	local n = Parse(text)
	MagraoDB.versaoNova = { text = text, at = time() }
	local mine = Mine()
	if n and mine and n > mine then Tell(text) end
end

-- ao entrar: a versão nova que alguém já contou
function Mod.CheckSaved()
	local s = MagraoDB.versaoNova
	if type(s) ~= "table" then return end
	local n, text = Parse(s.text)
	local mine = Mine()
	if not n or not mine or n <= mine or time() - (tonumber(s.at) or 0) > KEEP then
		MagraoDB.versaoNova = nil
		return
	end
	Tell(text)
end

local sentAt = {}
local function Send(channel)
	if not released or not Mod.active or InCombatLockdown() then return end
	if sentAt[channel] and GetTime() - sentAt[channel] < GAP then return end
	local send = C_ChatInfo and C_ChatInfo.SendAddonMessage or SendAddonMessage
	if not send then return end
	sentAt[channel] = GetTime()
	local _, text = Mine()
	pcall(send, PREFIX, "1;" .. text, channel)
end

local function GroupChannel()
	if not (IsInGroup and IsInGroup()) then return nil end
	if LE_PARTY_CATEGORY_INSTANCE and IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
	return IsInRaid and IsInRaid() and "RAID" or "PARTY"
end

function Mod.Announce()
	if IsInGuild and IsInGuild() then Send("GUILD") end
	local g = GroupChannel()
	if g then Send(g) end
	-- quem está perto (dentro de masmorra o jogo não deixa)
	if not (IsInInstance and IsInInstance()) then Send("YELL") end
end

local CHANNELS = { GUILD = true, PARTY = true, RAID = true, INSTANCE_CHAT = true, YELL = true }
function Mod.ReceiveVersion(prefix, text, channel, sender)
	if M.IsSecret(prefix) or M.IsSecret(text) or M.IsSecret(channel) or M.IsSecret(sender) then return end
	if prefix ~= PREFIX or type(text) ~= "string" or not CHANNELS[channel] then return end
	local me = UnitName("player")
	if not M.IsSecret(me) and type(sender) == "string" and sender:match("^[^%-]+") == me then return end
	local n, v, major = Parse(text:match("^1;(.+)$"))
	local mine, _, myMajor = Mine()
	if not n or not mine then return end
	-- número absurdo: alguém mandando versão falsa
	if major > myMajor + 1 then return end
	if n > mine then
		Found(v)
	elseif n < mine then
		-- ele está atrasado: conta a nossa (com um atraso, para não responder todo mundo junto)
		C_Timer.After(2 + math.random() * 6, function() Send(channel) end)
	end
end

M:On("CHAT_MSG_ADDON", function(_, prefix, text, channel, sender) Mod.ReceiveVersion(prefix, text, channel, sender) end)
M:On("GROUP_JOINED", function() C_Timer.After(4, function() local g = GroupChannel(); if g then Send(g) end end) end)
M:On("PLAYER_LOGIN", function()
	if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX) end
	C_Timer.After(3, function()
		if not Mod.active then return end
		Mod.CheckSaved()
		Mod.Announce()
	end)
end)

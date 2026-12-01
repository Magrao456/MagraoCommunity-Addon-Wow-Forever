-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Em grupo: caveira no monstro que você está batendo
-- (desligado por padrão; opção na aba Procurar grupo)
local _, M = ...
local T = M.T
local Mod = M.byKey.grupo

local SKULL = 8
local AGAIN, TRIES = 5, 3 -- se a caveira sair do monstro: espera e quantas vezes põe de novo
local tries, lastMark = 0, -100 -- deste alvo
local lastGUID   -- último monstro que marcamos
local calling    -- a marca está saindo agora
local blocked    -- o jogo não deixou: não insiste
local lastCast = -100 -- último golpe ou magia sua com este alvo

-- valor de função do jogo, ou nil se não existe, deu erro ou veio escondido
local function Get(fn, ...)
	if not fn then return nil end
	local ok, v = pcall(fn, ...)
	if not ok then return nil end
	if M.IsSecret(v) then return nil, true end
	return v
end

-- em raide só líder e assistente marcam; em grupo de 5, qualquer um
local function Allowed()
	if not (IsInGroup and IsInGroup()) then return false end
	if IsInRaid and IsInRaid() then
		return Get(UnitIsGroupLeader, "player") or Get(UnitIsGroupAssistant, "player") or false
	end
	return true
end

-- você está batendo nele: na lista de ameaça do monstro ou, quando o jogo esconde
-- ou não informa isso, os dois em combate e você atacando este alvo
local function Hitting()
	if not Get(UnitAffectingCombat, "player") then return false end
	local threat, secret = Get(UnitThreatSituation, "player", "target")
	if threat ~= nil then return true end
	if not secret and UnitThreatSituation and Get(UnitAffectingCombat, "target") == false then return false end
	if not Get(UnitAffectingCombat, "target") then return false end
	local melee = Get(IsCurrentSpell or (C_Spell and C_Spell.IsCurrentSpell), 6603)
	return melee or GetTime() - lastCast < 3 or false
end

local function Enemy()
	if not Get(UnitExists, "target") then return false end
	if Get(UnitIsDead, "target") or Get(UnitIsPlayer, "target") or Get(UnitPlayerControlled, "target") then return false end
	return Get(UnitCanAttack, "player", "target") or false
end

local function Check()
	if blocked or not Mod.active or not Mod.db.marcarCaveira or not SetRaidTarget then return end
	if tries >= TRIES or GetTime() - lastMark < AGAIN then return end
	if not Allowed() or not Enemy() or not Hitting() then return end
	-- já tem marca (a caveira ou a de alguém do grupo): não mexe
	local index, secret = Get(GetRaidTargetIndex, "target")
	if (index or 0) > 0 then return end
	-- o jogo escondeu a marca: põe uma vez só por alvo (repetir poderia tirar)
	if secret and tries > 0 then return end
	local guid = Get(UnitGUID, "target")
	-- só muda de monstro se a opção deixa, ou se o anterior já morreu
	if not Mod.db.marcarTroca and Mod.markAlive and not (guid and guid == lastGUID) then return end
	tries, lastMark = tries + 1, GetTime()
	lastGUID, Mod.markAlive = guid, true
	calling = true
	pcall(SetRaidTarget, "target", SKULL)
	calling = false
end
Mod.CheckMark = Check

-- o monstro marcado morreu ou a luta acabou
local function Cleared() Mod.markAlive = nil end

local function OnBlocked(_, addon, func)
	if M.IsSecret(addon) or addon ~= "MagraoCommunityAddon" then return end
	local mine = calling or (not M.IsSecret(func) and type(func) == "string" and func:find("SetRaidTarget", 1, true))
	if not mine or blocked then return end
	blocked = true
	M.Print("o jogo não deixa addons marcarem o alvo agora. A caveira automática fica parada até o próximo /reload.")
end

local function NewTarget() tries, lastMark, lastCast = 0, -100, -100 end

M:On("PLAYER_TARGET_CHANGED", function() NewTarget(); Check() end)
M:On("UNIT_SPELLCAST_SUCCEEDED", function(_, unit)
	if not M.IsSecret(unit) and unit == "player" then lastCast = GetTime(); Check() end
end)
M:On("UNIT_HEALTH", function(_, unit)
	if M.IsSecret(unit) or unit ~= "target" or not Mod.markAlive then return end
	if Get(UnitIsDead, "target") and lastGUID and Get(UnitGUID, "target") == lastGUID then Cleared() end
end)
M:On("PLAYER_REGEN_ENABLED", function() Cleared(); lastGUID = nil; NewTarget() end)
M:On("ADDON_ACTION_BLOCKED", OnBlocked)
M:On("ADDON_ACTION_FORBIDDEN", OnBlocked)

-- o jogo nem sempre avisa quando você começa a bater: confere várias vezes por segundo
local acc = 0
CreateFrame("Frame"):SetScript("OnUpdate", function(_, e)
	acc = acc + (e or 0)
	if acc < 0.2 then return end
	acc = 0
	Check()
end)

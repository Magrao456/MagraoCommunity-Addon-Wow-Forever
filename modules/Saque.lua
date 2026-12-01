-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Saque: saque instantâneo e tecla de interação
-- O jogo não deixa addons saquearem sozinhos sem uma ação sua (seria um bot).
-- O mais perto disso: a tecla de interação escolhe o corpo mais próximo e o
-- saque rápido pega tudo de uma vez, sem abrir a janela.
local _, M = ...
local T = M.T

local Mod = M:NewModule("saque", T("Saque"), {
	enabled = true,
	rapido = true,
	interacao = true, tecla = "G",
	antigos = {},
})
Mod.description = T("Saque rápido e uma tecla para saquear o corpo mais perto sem precisar clicar nele.")

local KEYS = { { "G", "G" }, { "F", "F" }, { "E", "E" }, { "V", "V" }, { "BUTTON4", T("Botão 4 do mouse") }, { "BUTTON5", T("Botão 5 do mouse") }, { "NONE", T("Nenhuma") } }

Mod.options = {
	{ type = "header", text = "Saque rápido" },
	{ type = "check", key = "rapido", label = "Saque rápido: pega todos os itens na hora", tip = "Liga o saque automático do jogo e pega tudo assim que o corpo abre. Segure Shift para abrir a janela normal." },
	{ type = "header", text = "Tecla de interação" },
	{ type = "check", key = "interacao", label = "Saquear o corpo mais perto com uma tecla", tip = "O jogo escolhe sozinho o corpo, NPC ou objeto mais próximo à sua frente. Aperte a tecla e pronto, sem mirar nem clicar." },
	{ type = "cycle", key = "tecla", label = "Tecla", indent = 20, values = KEYS, keepValues = false, requires = function() return Mod.db.interacao end },
	{ type = "text", text = "O jogo não permite saquear só passando perto, sem nenhuma ação (isso seria um bot). Com a tecla de interação, um toque saqueia o corpo mais próximo." },
}

local owner = CreateFrame("Frame", "MagraoSaqueBinding")
local GetCV = (C_CVar and C_CVar.GetCVar) or GetCVar
local SetCV = (C_CVar and C_CVar.SetCVar) or SetCVar

local function SetCVarSaving(name, value)
	if not (GetCV and SetCV) then return end
	local cur = GetCV(name)
	if cur == nil then return end
	if Mod.db.antigos[name] == nil then Mod.db.antigos[name] = cur end
	if cur ~= value then pcall(SetCV, name, value) end
end

local function RestoreCVar(name)
	if not SetCV then return end
	local old = Mod.db.antigos[name]
	if old ~= nil then pcall(SetCV, name, old); Mod.db.antigos[name] = nil end
end

local pending = false
function Mod:Apply()
	if InCombatLockdown() then pending = true; return end
	pending = false
	-- saque rápido usa o saque automático do jogo
	if self.db.rapido then SetCVarSaving("autoLootDefault", "1") else RestoreCVar("autoLootDefault") end
	-- tecla de interação
	if not (ClearOverrideBindings and SetOverrideBinding) then return end
	ClearOverrideBindings(owner)
	if self.db.interacao then
		SetCVarSaving("softTargetInteract", "3")
		if self.db.tecla and self.db.tecla ~= "NONE" then
			SetOverrideBinding(owner, false, self.db.tecla, "INTERACTTARGET")
		end
	else
		RestoreCVar("softTargetInteract")
	end
end

-- módulo desligado: devolve as opções do jogo que ele tinha mudado
local function RestoreAll()
	if InCombatLockdown() then return end
	RestoreCVar("autoLootDefault")
	RestoreCVar("softTargetInteract")
end
M:On("PLAYER_LOGIN", function() if not Mod.active then RestoreAll() end end)
M:On("PLAYER_REGEN_ENABLED", function() if not Mod.active then RestoreAll() end end)

function Mod:OnOptionChanged() self:Apply() end

local function FastLoot()
	if not Mod.db.rapido or IsShiftKeyDown() then return end
	local n = GetNumLootItems and GetNumLootItems() or 0
	for i = n, 1, -1 do
		if not LootSlotHasItem or LootSlotHasItem(i) then LootSlot(i) end
	end
end

function Mod:OnLogin()
	self:Apply()
	M:On("PLAYER_REGEN_ENABLED", function() if pending then Mod:Apply() end end)
	-- LOOT_READY chega antes da janela aparecer (mais rápido); LOOT_OPENED é o reserva
	M:On("LOOT_READY", FastLoot)
	M:On("LOOT_OPENED", FastLoot)
end

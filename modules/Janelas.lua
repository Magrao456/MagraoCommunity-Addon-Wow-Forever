-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Janelas: mover e aumentar as janelas do próprio jogo
-- (personagem, inspecionar, grimório, missões, vendedor...) como já dá com as bolsas.
-- Arrastar pela janela move; o cantinho de baixo à direita aumenta ou diminui.
-- Cada janela lembra o lugar e o tamanho.
local _, M = ...
local T = M.T

local Mod = M:NewModule("janelas", T("Janelas"), {
	enabled = true, mover = true, shift = false, alca = true, pos = {},
})
Mod.description = T("Arraste as janelas do jogo para onde quiser e aumente ou diminua pelo cantinho, como nas bolsas.")

Mod.options = {
	{ type = "header", text = "Mover e aumentar janelas" },
	{ type = "check", key = "mover", label = "Arrastar as janelas do jogo para onde quiser", tip = "Personagem, Inspecionar, grimório, missões, vendedor, correio, amigos e outras. Clique na barra do título da janela (onde aparece o nome) e arraste." },
	{ type = "check", key = "shift", label = "Só arrastar segurando Shift", tip = "Para não mover a janela sem querer." },
	{ type = "check", key = "alca", label = "Cantinho para aumentar e diminuir a janela", tip = "Arraste o cantinho de baixo à direita. Botão direito nele volta ao tamanho normal. A rodinha do mouse em cima do título também aumenta e diminui." },
	{ type = "button", label = "Voltar todas ao lugar e ao tamanho normal", func = function() Mod.ResetAll() end },
	{ type = "text", text = "O lugar e o tamanho de cada janela ficam guardados. A posição normal volta na próxima vez que a janela abrir." },
}

-- Janelas do jogo que podem ser movidas. As que vêm de addons do próprio jogo
-- (Inspecionar, talentos, leilão...) só existem depois de carregadas, por isso
-- tentamos de novo a cada ADDON_LOADED. Ficam de fora o mapa (o addon tem o seu,
-- com opção própria de mover), as bolsas (já se movem) e o menu do jogo.
local NAMES = {
	"CharacterFrame", "InspectFrame", "SpellBookFrame", "PlayerSpellsFrame", "TalentFrame", "PlayerTalentFrame",
	"ClassTalentFrame", "QuestLogFrame", "QuestLogDetailFrame", "QuestFrame", "GossipFrame", "MerchantFrame",
	"TradeFrame", "MailFrame", "OpenMailFrame", "FriendsFrame", "CommunitiesFrame", "GuildFrame", "LFGParentFrame",
	"PVEFrame", "PVPFrame", "PVPParentFrame", "HonorFrame", "BankFrame", "GuildBankFrame", "AuctionFrame",
	"AuctionHouseFrame", "ClassTrainerFrame", "TradeSkillFrame", "CraftFrame", "ProfessionsFrame", "MacroFrame",
	"AchievementFrame", "CollectionsJournal", "EncounterJournal", "DressUpFrame", "TaxiFrame", "FlightMapFrame",
	"PetStableFrame", "TabardFrame", "GuildRegistrarFrame", "PetitionFrame", "ItemTextFrame", "TimeManagerFrame",
	"ChannelFrame", "RaidParentFrame", "ItemSocketingFrame", "AddonList", "WorldStateScoreFrame",
	"KeyBindingFrame", "HelpFrame", "QuestLogPopupDetailFrame",
}
Mod.NAMES = NAMES

local hooked = {}   -- frame -> nome
local pending = {}  -- frame -> true: aplicar quando o combate acabar
local MIN, MAX = 0.5, 2

-- janela protegida não pode ser mexida em combate (daria "ação bloqueada")
local function Locked(f)
	return InCombatLockdown() and f.IsProtected and f:IsProtected()
end

local function Save(f)
	local name = hooked[f]
	if not name then return end
	local l, t = f:GetLeft(), f:GetTop()
	if not l or not t or M.IsSecret(l) or M.IsSecret(t) then return end
	-- GetLeft/GetTop vêm na escala da própria janela: ao reaplicar, a escala vai antes do ponto
	Mod.db.pos[name] = { l = l, t = t, s = f:GetScale() }
end

local function Apply(f)
	local s = hooked[f] and Mod.db.pos[hooked[f]]
	if not s or f.magraoArrastando then return end
	if Locked(f) then pending[f] = true return end
	if s.s and s.s ~= f:GetScale() then f:SetScale(s.s) end
	if s.l and s.t then
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", s.l, s.t)
	end
end
Mod.Apply = Apply

local function StartMove(f)
	if not Mod.db.mover or (Mod.db.shift and not IsShiftKeyDown()) or Locked(f) then return end
	f.magraoArrastando = true
	f:StartMoving()
end

local function StopMove(f)
	if not f.magraoArrastando then return end
	f.magraoArrastando = nil
	f:StopMovingOrSizing()
	-- quem guarda a posição é o addon; o "lugar do usuário" do jogo atrapalharia o reset
	pcall(f.SetUserPlaced, f, false)
	Save(f)
end

---------------------------------------------------------------------------
-- Cantinho de aumentar e diminuir
---------------------------------------------------------------------------
-- A janela do jogo tem tudo desenhado num tamanho fixo: mudar a largura deixaria
-- buracos ou cortaria os botões. Por isso o cantinho muda a escala (tudo cresce junto),
-- mantendo o canto de cima à esquerda parado.
local function GripUpdate(grip)
	local f = grip.owner
	local d = grip.drag
	local cx, cy = GetCursorPosition()
	local rx = (cx - d.l) / math.max(1, d.cx - d.l)
	local ry = (d.t - cy) / math.max(1, d.t - d.cy)
	local s = math.floor(d.s * (rx + ry) / 2 * 100 + 0.5) / 100
	s = math.max(MIN, math.min(MAX, s))
	if s == f:GetScale() then return end
	f:SetScale(s)
	local eff = f:GetEffectiveScale()
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", d.l / eff, d.t / eff)
end

local function GripDown(grip, button)
	local f = grip.owner
	if button ~= "LeftButton" or Locked(f) then return end
	local eff = f:GetEffectiveScale()
	local l, t = f:GetLeft(), f:GetTop()
	if not l or not t then return end
	local cx, cy = GetCursorPosition()
	grip.drag = { l = l * eff, t = t * eff, cx = cx, cy = cy, s = f:GetScale() }
	grip:SetScript("OnUpdate", GripUpdate)
end

local function GripUp(grip)
	if not grip.drag then return end
	grip.drag = nil
	grip:SetScript("OnUpdate", nil)
	Save(grip.owner)
end

-- muda o tamanho mantendo o canto de cima à esquerda parado, e guarda
local function ScaleTo(f, s)
	if Locked(f) then return end
	s = math.max(MIN, math.min(MAX, math.floor(s * 100 + 0.5) / 100))
	local l, t = f:GetLeft(), f:GetTop()
	local eff = f:GetEffectiveScale()
	f:SetScale(s)
	if l and t then
		local e2 = f:GetEffectiveScale()
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", l * eff / e2, t * eff / e2)
	end
	Save(f)
end
Mod.ScaleTo = ScaleTo

local function GripClick(grip, button)
	if button == "RightButton" then ScaleTo(grip.owner, 1) end
end

-- A moldura de algumas janelas (como a do personagem) fica numa camada bem alta
-- e escondia o cantinho: ele vai para cima de todas as partes da janela.
local function Topo(f, skip)
	local lvl = f:GetFrameLevel() or 1
	if f.GetChildren then
		for _, c in ipairs({ f:GetChildren() }) do
			-- partes protegidas pelo jogo (como na janela de Troca) dão erro só de
			-- perguntar a camada ("forbidden object"): pula essas
			local forbidden = c.IsForbidden and c:IsForbidden()
			if c ~= skip and not forbidden and c.GetFrameLevel then
				local ok, cl = pcall(c.GetFrameLevel, c)
				if ok and type(cl) == "number" and cl > lvl then lvl = cl end
			end
		end
	end
	return math.min(lvl + 10, 9000)
end

local function MakeGrip(f)
	local g = CreateFrame("Button", nil, f)
	g:SetSize(20, 20)
	g:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -3, 3)
	g:SetFrameLevel(Topo(f))
	-- partes da janela criadas depois (ao abrir) podem passar por cima: confere ao mostrar
	f:HookScript("OnShow", function() g:SetFrameLevel(Topo(f, g)) end)
	g:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
	g:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
	g:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
	g:RegisterForClicks("RightButtonUp")
	g:SetScript("OnMouseDown", GripDown)
	g:SetScript("OnMouseUp", GripUp)
	g:SetScript("OnClick", GripClick)
	g:SetScript("OnHide", GripUp)
	g:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(T("Aumentar ou diminuir"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Arraste para mudar o tamanho da janela."), 1, 1, 1, true)
		GameTooltip:AddLine(T("Botão direito: tamanho normal."), 0.7, 0.7, 0.7, true)
		GameTooltip:Show()
	end)
	g:SetScript("OnLeave", function() GameTooltip:Hide() end)
	g:SetShown(Mod.db.alca)
	g.owner = f
	f.magraoGrip = g
	return g
end

---------------------------------------------------------------------------
-- Preparar cada janela
---------------------------------------------------------------------------
local function Hook(name)
	local f = _G[name]
	if type(f) ~= "table" or hooked[f] or type(f.SetMovable) ~= "function" then return end
	if f.IsForbidden and f:IsForbidden() then return end
	if Locked(f) then return end -- tenta de novo quando o combate acabar
	hooked[f] = name
	f:SetMovable(true)
	pcall(f.SetClampedToScreen, f, true)
	pcall(f.RegisterForDrag, f, "LeftButton")
	f:HookScript("OnDragStart", StartMove)
	f:HookScript("OnDragStop", StopMove)
	f:HookScript("OnHide", StopMove)
	-- o jogo põe a janela no lugar padrão ao abrir: reaplica logo depois
	f:HookScript("OnShow", function(self)
		Apply(self)
		C_Timer.After(0, function() if self:IsShown() then Apply(self) end end)
	end)
	-- Faixa invisível na barra do título: em muitas janelas o fundo fica todo coberto
	-- por partes que pegam o clique (modelo do personagem, atributos, listas), e aí
	-- arrastar "pela janela" não chega nela. O título sempre fica livre. Começa depois
	-- do retrato e para antes do X de fechar.
	local bar = CreateFrame("Frame", nil, f)
	bar:SetPoint("TOPLEFT", f, "TOPLEFT", 56, 0)
	bar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -32, 0)
	bar:SetHeight(24)
	bar:SetFrameLevel((f:GetFrameLevel() or 1) + 15)
	bar:EnableMouse(true)
	bar:RegisterForDrag("LeftButton")
	bar:SetScript("OnDragStart", function() StartMove(f) end)
	bar:SetScript("OnDragStop", function() StopMove(f) end)
	-- rodinha do mouse em cima do título: aumenta (para cima) ou diminui (para baixo)
	bar:EnableMouseWheel(true)
	bar:SetScript("OnMouseWheel", function(_, delta) ScaleTo(f, f:GetScale() + (delta > 0 and 0.05 or -0.05)) end)
	bar:SetShown(Mod.db.mover)
	f.magraoTitulo = bar
	MakeGrip(f)
	if f:IsShown() then Apply(f) end
end

local erros = {}
function Mod.HookAll()
	if not Mod.active then return end
	for _, name in ipairs(NAMES) do
		local ok, err = pcall(Hook, name)
		-- sem isto um erro sumia calado e a janela só "não arrastava"
		if not ok and not erros[name] then
			erros[name] = true
			M.Print(T("não deu para preparar a janela %s: %s"), name, tostring(err))
		end
	end
end

function Mod.ResetAll()
	wipe(Mod.db.pos)
	for f in pairs(hooked) do
		if not Locked(f) then f:SetScale(1) end
	end
	M.Print(T("janelas de volta ao tamanho normal; cada uma volta ao lugar normal na próxima vez que abrir."))
end

function Mod:OnOptionChanged(key)
	if key == "alca" then
		for f in pairs(hooked) do if f.magraoGrip then f.magraoGrip:SetShown(Mod.db.alca) end end
	elseif key == "mover" then
		-- desligado, a faixa do título some para não pegar cliques à toa
		for f in pairs(hooked) do if f.magraoTitulo then f.magraoTitulo:SetShown(Mod.db.mover) end end
	end
end

function Mod:OnLogin()
	Mod.HookAll()
	-- depois que o jogo arruma as janelas (abrir outra empurra a primeira), volta cada uma ao seu lugar
	local function Again()
		for f in pairs(hooked) do if f:IsShown() then Apply(f) end end
	end
	if type(ShowUIPanel) == "function" then hooksecurefunc("ShowUIPanel", Again) end
	if type(UpdateUIPanelPositions) == "function" then hooksecurefunc("UpdateUIPanelPositions", Again) end
end

M:On("ADDON_LOADED", function() if Mod.active and M.db then Mod.HookAll() end end)
M:On("PLAYER_REGEN_ENABLED", function()
	if not Mod.active then return end
	for f in pairs(pending) do
		pending[f] = nil
		if f:IsShown() then Apply(f) end
	end
	Mod.HookAll()
end)

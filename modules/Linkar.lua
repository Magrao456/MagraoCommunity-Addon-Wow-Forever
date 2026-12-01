-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Linkar item no chat (Alt + botão direito no item)
-- O clique direito sozinho usa, equipa ou vende: não pode ser trocado. O jogo chama
-- HandleModifiedItemClick em qualquer item clicado com uma tecla segurada; aqui só
-- se escuta essa chamada, sem trocar nada.
local _, M = ...
local T = M.T
local Mod = M.byKey.chat

local menu, rows = nil, {}
local link

-- item, e nada além disso: o texto vai para a caixa de digitar
local function ItemLink(v)
	if M.IsSecret(v) or type(v) ~= "string" then return nil end
	return v:match("|c[^|]*|Hitem:[^|]+|h%[[^%]|]+%]|h|r")
end

local function Insert(v)
	local fn = (ChatFrameUtil and ChatFrameUtil.InsertLink) or ChatEdit_InsertLink
	local ok, done = pcall(fn or function() end, v)
	-- nenhuma caixa aberta: abre a do jogo já com o item
	if not (ok and done) and not M.OpenChat(v) then M.Print("não deu para abrir o chat.") end
end

local ITEMS = {
	{ label = "Na caixa de digitar", func = Insert },
	{ key = "geral", label = "Região" }, { key = "comercio", label = "Comércio" }, { key = "grupoProcura", label = "LFG" },
	{ key = "guilda", label = "Guilda" }, { key = "grupo", label = "Grupo" }, { key = "dizer", label = "Dizer" },
}

local function Pick(it)
	local v = link
	menu:Hide()
	if not v then return end
	if it.func then it.func(v) return end
	local p = Mod.Prefix(it.key)
	-- só abre a caixa no canal certo, com o item: quem envia é o jogador
	if not p or not M.OpenChat(p .. v .. " ") then M.Print("não deu para abrir o chat.") end
end

local function Create()
	menu = CreateFrame("Frame", "MagraoLinkarMenu", UIParent, "BackdropTemplate")
	menu:SetFrameStrata("TOOLTIP")
	menu:SetClampedToScreen(true)
	menu:EnableMouse(true)
	if menu.SetBackdrop then
		menu:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
		menu:SetBackdropColor(0, 0, 0, 0.95)
	end
	menu.title = menu:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	menu.title:SetPoint("TOPLEFT", 10, -8)
	menu.title:SetPoint("RIGHT", -10, 0)
	menu.title:SetJustifyH("LEFT")
	M.OneLine(menu.title)
	tinsert(UISpecialFrames, "MagraoLinkarMenu")
	-- some sozinho quando o mouse fica longe por um instante
	local away = 0
	menu:SetScript("OnShow", function() away = 0 end)
	menu:SetScript("OnUpdate", function(self, e)
		if self:IsMouseOver(20, -20, -20, 20) then away = 0 else away = away + (e or 0) end
		if away > 1.5 then self:Hide() end
	end)
	menu:Hide()
end

function Mod.ShowLinkMenu(v)
	link = ItemLink(v)
	if not link then return end
	if not menu then Create() end
	menu.title:SetText(T("Linkar") .. " " .. link)
	local n = 0
	for _, it in ipairs(ITEMS) do
		-- canal que não está disponível agora não aparece
		if it.func or Mod.Prefix(it.key) then
			n = n + 1
			local b = rows[n]
			if not b then
				b = CreateFrame("Button", nil, menu)
				b:SetHeight(19)
				b:SetPoint("TOPLEFT", 6, -24 - (n - 1) * 19)
				b:SetPoint("RIGHT", -6, 0)
				b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
				b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
				b.text:SetPoint("LEFT", 6, 0)
				b:SetScript("OnClick", function(self) PlaySound(856); Pick(self.it) end)
				rows[n] = b
			end
			b.it = it
			b.text:SetText(T(it.label))
			b:Show()
		end
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	menu:SetSize(190, 32 + n * 19)
	local x, y = GetCursorPosition()
	local s = UIParent:GetEffectiveScale() or 1
	menu:ClearAllPoints()
	menu:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", x / s - 10, y / s + 10)
	GameTooltip:Hide()
	menu:Show()
end
Mod.LinkRows = function() return rows end

local function OnClick(v)
	if not Mod.active or not Mod.db.linkar then return end
	if not IsAltKeyDown() or IsShiftKeyDown() or IsControlKeyDown() then return end
	local button = GetMouseButtonClicked and GetMouseButtonClicked()
	if button ~= "RightButton" then return end
	-- depois que o jogo terminar de tratar o clique
	C_Timer.After(0, function() pcall(Mod.ShowLinkMenu, v) end)
end
Mod.OnItemClick = OnClick

local hooked
M:On("PLAYER_LOGIN", function()
	if hooked or not HandleModifiedItemClick then return end
	hooked = true
	hooksecurefunc("HandleModifiedItemClick", OnClick)
end)

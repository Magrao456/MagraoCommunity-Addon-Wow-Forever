-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - janela de configurações
local _, M = ...
local T = M.T

local WIDTH, HEIGHT = 780, 670
local CW = 520 -- largura útil do conteúdo
local frame, scroll, reloadBar, credit
local pages, catButtons = {}, {}
local current, layoutMenu, resultsPage, clearingSearch

---------------------------------------------------------------------------
-- Acesso a valores (chaves com ponto: "qualidades.0")
---------------------------------------------------------------------------
local function Resolve(db, key)
	local t, last = db, key
	for part in key:gmatch("([^%.]+)%.") do
		local k = tonumber(part) or part
		if type(t[k]) ~= "table" then t[k] = {} end
		t = t[k]
	end
	last = key:match("([^%.]+)$")
	return t, tonumber(last) or last
end

local function GetValue(opt)
	if opt.get then return opt.get() end
	local t, k = Resolve(opt.db(), opt.key)
	return t[k]
end

local function SetValue(opt, value)
	if opt.set then
		opt.set(value)
	else
		local t, k = Resolve(opt.db(), opt.key)
		t[k] = value
	end
	if opt.reload then
		reloadBar:Show()
		credit:Hide()
	end
	if opt.onChange then pcall(opt.onChange, value) end
	if opt.key ~= "enabled" and opt.mod and opt.mod.OnOptionChanged then pcall(opt.mod.OnOptionChanged, opt.mod, opt.key, value) end
end

local function Tooltip(widget, opt)
	if not opt.tip then return end
	widget:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(opt.label or "", 1, 1, 1)
		GameTooltip:AddLine(opt.tip, nil, nil, nil, true)
		if opt.reload then GameTooltip:AddLine(T("Requer recarregar a interface."), 1, 0.3, 0.3) end
		GameTooltip:Show()
	end)
	widget:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

---------------------------------------------------------------------------
-- Widgets
---------------------------------------------------------------------------
local Build = {}

-- Título de seção: clique para abrir ou fechar
function Build.header(page, opt)
	local f = CreateFrame("Button", nil, page)
	f:SetSize(CW, 26)
	f.spaceBefore = 8
	local bg = f:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	bg:SetColorTexture(1, 1, 1, 0.05)
	local t = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	t:SetPoint("LEFT", page.collapsible and 26 or 8, 0)
	t:SetPoint("RIGHT", -8, 0)
	t:SetJustifyH("LEFT")
	M.OneLine(t)
	t:SetText(opt.text)
	if page.collapsible then
		local hl = f:CreateTexture(nil, "HIGHLIGHT")
		hl:SetAllPoints()
		hl:SetColorTexture(1, 0.5, 0, 0.12)
		local sign = f:CreateTexture(nil, "ARTWORK")
		sign:SetSize(14, 14)
		sign:SetPoint("LEFT", 7, 0)
		f.Refresh = function()
			sign:SetTexture(page:IsOpen(f) and "Interface\\Buttons\\UI-MinusButton-Up" or "Interface\\Buttons\\UI-PlusButton-Up")
		end
		f:SetScript("OnClick", function()
			PlaySound(856)
			page:SetOpen(f, not page:IsOpen(f))
			page:Layout()
		end)
	end
	return f
end

function Build.text(page, opt)
	local f = CreateFrame("Frame", nil, page)
	local t = f:CreateFontString(nil, "OVERLAY", opt.font or "GameFontHighlightSmall")
	t:SetPoint("TOPLEFT")
	t:SetWidth(CW - 10 - (opt.indent or 0))
	t:SetJustifyH("LEFT")
	t:SetText(opt.text)
	f:SetSize(CW, math.max(14, t:GetStringHeight() + 4))
	f.Refresh = function()
		if opt.dynamic then t:SetText(opt.dynamic()) end
		f:SetHeight(math.max(14, t:GetStringHeight() + 4))
	end
	return f
end

function Build.check(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(opt.half and CW / 2 or CW, 26)
	local cb = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	cb:SetSize(24, 24)
	cb:SetPoint("LEFT")
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("LEFT", cb, "RIGHT", 4, 1)
	-- texto comprido quebra em duas linhas em vez de passar da borda
	local lw = (opt.half and CW / 2 or CW) - 34 - (opt.indent or 0)
	label:SetWidth(lw)
	label:SetJustifyH("LEFT")
	label:SetText(opt.label .. (opt.reload and " |cffff6060*|r" or ""))
	-- clicar no texto também marca
	if cb.SetHitRectInsets then cb:SetHitRectInsets(0, -math.min(label:GetStringWidth() + 8, lw), 0, 0) end
	cb:SetScript("OnClick", function(self)
		PlaySound(self:GetChecked() and 856 or 857)
		SetValue(opt, self:GetChecked() and true or false)
		page:Layout()
	end)
	Tooltip(cb, opt)
	f.Refresh = function()
		cb:SetChecked(GetValue(opt) and true or false)
		local enabled = not opt.requires or opt.requires()
		cb:SetEnabled(enabled)
		label:SetFontObject(enabled and "GameFontHighlight" or "GameFontDisable")
		f:SetHeight(math.max(26, label:GetStringHeight() + 8))
	end
	return f
end

function Build.slider(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 42)
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("TOPLEFT", 4, 0)
	label:SetText(opt.label)
	local s = CreateFrame("Slider", nil, f, "BackdropTemplate")
	s:SetOrientation("HORIZONTAL")
	s:SetSize(220, 16)
	s:SetPoint("TOPLEFT", 4, -18)
	s:SetBackdrop({
		bgFile = "Interface\\Buttons\\UI-SliderBar-Background",
		edgeFile = "Interface\\Buttons\\UI-SliderBar-Border",
		tile = true, tileSize = 8, edgeSize = 8,
		insets = { left = 3, right = 3, top = 6, bottom = 6 },
	})
	s:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
	s:SetMinMaxValues(opt.min, opt.max)
	s:SetValueStep(opt.step or 1)
	s:SetObeyStepOnDrag(true)
	local value = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	value:SetPoint("LEFT", s, "RIGHT", 10, 0)
	local function Fmt(v)
		if opt.format then return opt.format(v) end
		return tostring(v)
	end
	local updating
	s:SetScript("OnValueChanged", function(_, v)
		local st = opt.step or 1
		v = math.floor(v / st + 0.5) * st
		if st < 1 then v = tonumber(string.format("%.2f", v)) end
		value:SetText(Fmt(v))
		if not updating then SetValue(opt, v) end
	end)
	Tooltip(s, opt)
	f.Refresh = function()
		updating = true
		local v = GetValue(opt) or opt.min
		s:SetValue(v)
		value:SetText(Fmt(v))
		updating = false
	end
	return f
end

-- Botão que alterna entre valores (substitui menus suspensos)
function Build.cycle(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 28)
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("LEFT", 4, 0)
	label:SetText(opt.label)
	local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	b:SetSize(160, 22)
	b:SetPoint("LEFT", label, "RIGHT", 10, 0)
	local function Index()
		local v = GetValue(opt)
		for i, item in ipairs(opt.values) do if item[1] == v then return i end end
		return 1
	end
	b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	b:SetScript("OnClick", function(_, button)
		local i = Index() + (button == "RightButton" and -1 or 1)
		if i > #opt.values then i = 1 elseif i < 1 then i = #opt.values end
		SetValue(opt, opt.values[i][1])
		page:Layout()
	end)
	Tooltip(b, opt)
	f.Refresh = function() b:SetText(opt.values[Index()][2]) end
	return f
end

function Build.money(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 28)
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("LEFT", 4, 0)
	label:SetText(opt.label)
	local boxes = {}
	local icons = { "Interface\\MoneyFrame\\UI-GoldIcon", "Interface\\MoneyFrame\\UI-SilverIcon", "Interface\\MoneyFrame\\UI-CopperIcon" }
	local anchor = label
	local function Save()
		local g = tonumber(boxes[1]:GetText()) or 0
		local s = tonumber(boxes[2]:GetText()) or 0
		local c = tonumber(boxes[3]:GetText()) or 0
		SetValue(opt, g * 10000 + s * 100 + c)
	end
	for i = 1, 3 do
		local e = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
		e:SetSize(i == 1 and 46 or 28, 20)
		e:SetPoint("LEFT", anchor, "RIGHT", i == 1 and 14 or 6, 0)
		e:SetAutoFocus(false)
		e:SetNumeric(true)
		e:SetMaxLetters(i == 1 and 5 or 2)
		e:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
		e:SetScript("OnEditFocusLost", Save)
		local ic = f:CreateTexture(nil, "OVERLAY")
		ic:SetTexture(icons[i])
		ic:SetSize(12, 12)
		ic:SetPoint("LEFT", e, "RIGHT", 2, 0)
		boxes[i] = e
		anchor = ic
	end
	Tooltip(boxes[1], opt)
	f.Refresh = function()
		local v = GetValue(opt) or 0
		boxes[1]:SetText(math.floor(v / 10000))
		boxes[2]:SetText(math.floor(v / 100) % 100)
		boxes[3]:SetText(v % 100)
	end
	return f
end

function Build.button(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 28)
	local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
	b:SetText(opt.label)
	b:SetSize(math.max(140, b:GetFontString():GetStringWidth() + 30), 22)
	b:SetPoint("LEFT", 4, 0)
	b:SetScript("OnClick", function() opt.func(); page:Layout() end)
	Tooltip(b, opt)
	return f
end

-- Lista de itens (arraste um item para adicionar)
function Build.itemlist(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 60)
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	label:SetPoint("TOPLEFT", 4, 0)
	label:SetText(opt.label)
	local drop = CreateFrame("Button", nil, f, "BackdropTemplate")
	drop:SetSize(300, 26)
	drop:SetPoint("TOPLEFT", 4, -18)
	drop:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 10, insets = { left = 2, right = 2, top = 2, bottom = 2 } })
	drop:SetBackdropColor(0.1, 0.1, 0.1, 0.8)
	drop:SetBackdropBorderColor(1, 0.82, 0, 0.6)
	local dt = drop:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	dt:SetPoint("CENTER")
	dt:SetText(T("Arraste um item aqui para adicionar"))
	local function List() return opt.list() end
	local function AddCursor()
		local kind, id = GetCursorInfo()
		if kind == "item" and id then
			List()[id] = true
			ClearCursor()
			if opt.onChange then pcall(opt.onChange) end
			page:Layout()
		end
	end
	drop:SetScript("OnReceiveDrag", AddCursor)
	drop:SetScript("OnClick", AddCursor)
	local rows = {}
	f.Refresh = function()
		local ids = {}
		for id in pairs(List()) do ids[#ids + 1] = id end
		table.sort(ids)
		for i, id in ipairs(ids) do
			local r = rows[i]
			if not r then
				r = CreateFrame("Frame", nil, f)
				r:SetSize(300, 18)
				r.icon = r:CreateTexture(nil, "ARTWORK")
				r.icon:SetSize(16, 16)
				r.icon:SetPoint("LEFT")
				r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
				r.text:SetPoint("LEFT", r.icon, "RIGHT", 4, 0)
				r.text:SetPoint("RIGHT", -24, 0)
				r.text:SetJustifyH("LEFT")
				M.OneLine(r.text)
				r.del = CreateFrame("Button", nil, r, "UIPanelCloseButton")
				r.del:SetSize(20, 20)
				r.del:SetPoint("RIGHT")
				rows[i] = r
			end
			r:SetPoint("TOPLEFT", 8, -48 - (i - 1) * 18)
			local name, link, quality = M.GetItemInfo(id)
			if not name and C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(id) end
			r.icon:SetTexture(M.GetItemIcon(id) or 134400)
			r.text:SetText(link or name or (T("Item #") .. id))
			r.del:SetScript("OnClick", function()
				List()[id] = nil
				if opt.onChange then pcall(opt.onChange) end
				page:Layout()
			end)
			r:Show()
		end
		for i = #ids + 1, #rows do rows[i]:Hide() end
		f:SetHeight(52 + #ids * 18)
	end
	return f
end

-- Caixa de texto: Enter ou clicar fora salva, Esc cancela
function Build.input(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(CW, 46)
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("TOPLEFT", 4, 0)
	label:SetText(opt.label)
	local e = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
	e:SetSize(CW - 40, 20)
	e:SetPoint("TOPLEFT", 10, -18)
	e:SetAutoFocus(false)
	e:SetMaxLetters(opt.max or 255)
	e:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
	e:SetScript("OnEscapePressed", function(self)
		self:SetText(GetValue(opt) or "")
		self:ClearFocus()
	end)
	e:SetScript("OnEditFocusLost", function(self)
		local v = self:GetText() or ""
		if v ~= (GetValue(opt) or "") then SetValue(opt, v) end
	end)
	Tooltip(e, opt)
	f.box = e
	f.Refresh = function()
		-- não troca o texto enquanto o jogador escreve
		if not (e.HasFocus and e:HasFocus()) then e:SetText(GetValue(opt) or "") end
	end
	return f
end

---------------------------------------------------------------------------
-- Páginas
---------------------------------------------------------------------------
local function CreatePage(cat)
	local page = CreateFrame("Frame", nil, scroll)
	page:SetSize(CW, 10)
	page.widgets = {}
	local sections = 0
	for _, opt in ipairs(cat.options) do if opt.type == "header" then sections = sections + 1 end end
	-- aba com muitas seções: abre só a primeira, o resto fica a um clique
	page.collapsible = sections >= 4 or (sections >= 2 and #cat.options > 14)
	local section
	for _, opt in ipairs(cat.options) do
		if not opt.translated then
			opt.translated = true
			opt.id = opt.text or opt.label -- texto original: não muda com o idioma
			opt.label, opt.text, opt.tip = T(opt.label), T(opt.text), T(opt.tip)
			for _, v in ipairs(opt.values or {}) do if not opt.keepValues then v[2] = T(v[2]) end end
		end
		opt.db = opt.db or function() return cat.mod and cat.mod.db or M.db end
		opt.mod = opt.mod or cat.mod
		local builder = Build[opt.type]
		if builder then
			local w = builder(page, opt)
			w.opt = opt
			if opt.type == "header" then
				w.first = section == nil
				section = w
			else
				w.section = section
			end
			page.widgets[#page.widgets + 1] = w
		end
	end
	-- seções abertas e fechadas ficam salvas
	function page:IsOpen(header)
		if not self.collapsible or not header then return true end
		local saved = (M.db.secoes or {})[(cat.key or "") .. ":" .. (header.opt.id or "")]
		if saved == nil then return header.first end
		return saved
	end
	function page:SetOpen(header, open)
		M.db.secoes = M.db.secoes or {}
		M.db.secoes[(cat.key or "") .. ":" .. (header.opt.id or "")] = open
	end
	function page:RefreshAll()
		local hasOptions = {}
		for _, w in ipairs(self.widgets) do
			local show = (not cat.mod or cat.mod.db.enabled ~= false or w.opt.key == "enabled")
				and (not w.opt.visible or w.opt.visible()) and (not w.opt.requires or w.opt.requires())
			if show and w.section then hasOptions[w.section] = true end
			show = show and self:IsOpen(w.section)
			if show and w.Refresh then w.Refresh() end
			w:SetShown(show)
		end
		for _, w in ipairs(self.widgets) do
			if w.opt.type == "header" and not hasOptions[w] then w:Hide() end
		end
	end
	function page:Layout()
		self:RefreshAll()
		local y = -2
		local left -- meia linha já ocupada, esperando o par
		for _, w in ipairs(self.widgets) do
			if w:IsShown() then
				w:ClearAllPoints()
				if w.opt.half and left then
					w:SetPoint("TOPLEFT", CW / 2, left)
					left = nil
				else
					y = y - (w.spaceBefore or 0)
					left = w.opt.half and y or nil
					w:SetPoint("TOPLEFT", (w.opt.type == "header" and 0 or 8) + (w.opt.indent or 0), y)
					y = y - w:GetHeight() - 4
				end
			end
		end
		self:SetHeight(-y + 10)
	end
	page:Hide()
	return page
end

-- marca a aba escolhida (nil = nenhuma); módulo desligado fica apagado no menu
local function MarkMenu(index)
	for i, b in ipairs(catButtons) do
		local mod = M.configCategories[i].mod
		local off = mod and mod.db.enabled == false
		b.sel:SetShown(i == index)
		b.bar:SetShown(i == index)
		b.text:SetFontObject(i == index and "GameFontHighlight" or off and "GameFontDisable" or "GameFontNormal")
		b.icon:SetDesaturated(off and true or false)
		b.icon:SetAlpha(off and 0.5 or 1)
	end
end

-- cabeçalho fixo: ícone, nome e descrição da aba
local function SetHead(icon, title, desc, tutorial)
	local h = frame.head
	h.icon:SetTexture(icon)
	h.title:SetText(title)
	h.desc:SetText(desc or "")
	h.tutorialKey = tutorial
	h.tutorial:SetShown(tutorial ~= nil)
	h:SetHeight(36 + (desc and (h.desc:GetStringHeight() or 12) + 8 or 0))
end

local function Select(index, keepSearch)
	if resultsPage then resultsPage:Hide() end
	if not keepSearch and frame.search:GetText() ~= "" then
		clearingSearch = true
		frame.search:SetText("")
		clearingSearch = false
	end
	if not keepSearch then frame.search:ClearFocus() end
	current = index
	layoutMenu(M.configCategories[index].menuGroup)
	MarkMenu(index)
	for _, p in pairs(pages) do p:Hide() end
	local cat = M.configCategories[index]
	if not pages[index] then pages[index] = CreatePage(cat) end
	local page = pages[index]
	SetHead(cat.icon, cat.title, cat.desc, cat.tutorial)
	scroll:SetScrollChild(page)
	page:Show()
	page:Layout()
	scroll:SetVerticalScroll(0)
	-- primeira vez nesta aba: abre o tutorial dela
	if M.ShowTutorialIfNew and cat.key then M.ShowTutorialIfNew(cat.key) end
end

-- chave do tutorial da aba (botão "Tutorial" ao lado do título)
local function TutorialKey(key)
	return M.Tutorials and M.Tutorials[key] and key or nil
end

---------------------------------------------------------------------------
-- Categorias
---------------------------------------------------------------------------
-- menu em grupos, na ordem em que aparecem
local GROUPS = {
	{ keys = { "geral", "janelas" } },
	{ title = "Mapa e caminho", keys = { "mapa", "mapaMissoes", "navegacao", "raros", "transportes" } },
	{ title = "Missões e nível", keys = { "guias", "missoes", "experiencia", "tempo", "treino" } },
	{ title = "Grupo e conversa", keys = { "grupo", "guilda", "chat" } },
	{ title = "Itens e ouro", keys = { "bolsas", "saque", "melhorias", "vendas", "destruir", "leilao" } },
}
local ICONS = {
	geral = "INV_Misc_Gear_01", janelas = "INV_Misc_Spyglass_03", mapa = "INV_Misc_Map_01", mapaMissoes = "INV_Misc_Note_02", navegacao = "Ability_Hunter_Pathfinding",
	raros = "INV_Misc_Head_Dragon_01", guias = "INV_Misc_Book_09", missoes = "INV_Scroll_03", experiencia = "Spell_ChargePositive",
	tempo = "INV_Misc_PocketWatch_01", treino = "INV_Misc_Book_11", grupo = "INV_Misc_GroupLooking",
	bolsas = "INV_Misc_Bag_08", saque = "INV_Misc_Bag_10", vendas = "INV_Misc_Coin_01", destruir = "INV_Misc_Bone_HumanSkull_01",
	leilao = "INV_Hammer_15", melhorias = "INV_Chest_Plate06", transportes = "INV_Misc_EngGizmos_03", chat = "INV_Misc_Note_04", guilda = "INV_Shirt_GuildTabard_01", sobre = "INV_Misc_QuestionMark",
}
local function Icon(key) return "Interface\\Icons\\" .. (ICONS[key] or "INV_Misc_Gear_01") end

local function BuildCategories()
	local cats = {}
	local general = {
		title = T("Geral"), key = "geral", icon = Icon("geral"), tutorial = TutorialKey("geral"),
		desc = T("Abra um grupo à esquerda ou use a busca para encontrar uma opção."),
		options = {
			{ type = "header", text = "Idioma e botão" },
			{ type = "cycle", label = "Idioma / Language", reload = true, keepValues = true, values = M.LANGS,
				tip = "Idioma de todo o addon, das configurações e das guias.",
				get = function() return M.db.idioma or "pt" end,
				set = function(v) M.db.idioma = v end },
			{ type = "check", label = "Mostrar botão no minimapa", get = function() return not M.db.minimap.hide end,
				set = function(v) M.db.minimap.hide = not v; M:UpdateMinimapButton() end },
			{ type = "header", text = "Tutoriais" },
			{ type = "button", label = "Ver o tutorial do addon (tudo que ele tem)", func = function() if M.ShowTutorial then M.ShowTutorial("inicio") end end,
				tip = "Passo a passo de tudo que o addon faz. Também: /magrao tutorial." },
			{ type = "check", label = "Abrir os tutoriais sozinhos na primeira vez",
				tip = "Ligado: o tutorial do addon abre na primeira vez que você entra no jogo, e o de cada aba na primeira vez que você abre a aba.",
				get = function() return not M.TutorialAuto or M.TutorialAuto() end,
				set = function(v) if M.SetTutorialAuto then M.SetTutorialAuto(v) end end },
			{ type = "button", label = "Mostrar todos os tutoriais de novo", func = function() if M.ResetTutorials then M.ResetTutorials() end end,
				tip = "Cada tutorial volta a abrir sozinho na primeira vez de cada aba." },
		},
	}
	cats[1] = general
	for _, mod in ipairs(M.modules) do
		if mod.options then
			local opts = {}
			opts[1] = { type = "check", label = "Ativar este módulo", reload = true, key = "enabled",
				onChange = function() MarkMenu(current) end }
			for _, o in ipairs(mod.options) do opts[#opts + 1] = o end
			cats[#cats + 1] = { title = T(mod.title), key = mod.key, mod = mod, options = opts,
				icon = Icon(mod.key), desc = mod.description and T(mod.description), tutorial = TutorialKey(mod.key) }
		end
	end
	-- arruma na ordem do menu; o que não está em grupo nenhum (Sobre) vai para o fim
	local byKey, sorted = {}, {}
	for _, cat in ipairs(cats) do byKey[cat.key] = cat end
	for _, g in ipairs(GROUPS) do
		local first = true
		for _, key in ipairs(g.keys) do
			local cat = byKey[key]
			if cat then
				cat.group = first and g.title and T(g.title) or nil
				cat.menuGroup = g.title
				first = false
				sorted[#sorted + 1] = cat
				byKey[key] = nil
			end
		end
	end
	local gap = true
	for _, cat in ipairs(cats) do
		if byKey[cat.key] then
			cat.gap, gap = gap, false
			sorted[#sorted + 1] = cat
		end
	end
	return sorted
end

---------------------------------------------------------------------------
-- Busca nas opções
---------------------------------------------------------------------------
local function Plain(str)
	if type(str) ~= "string" then return "" end
	str = str:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "")
	return M.Norm(str)
end

-- leva até a opção: abre a categoria, rola até ela e pisca o fundo
local function GoTo(index, opt)
	Select(index)
	local page = pages[index]
	if not (page and opt) then return end
	for _, w in ipairs(page.widgets) do
		if w.opt == opt then
			-- a opção pode estar numa seção fechada
			if w.section and not page:IsOpen(w.section) then
				page:SetOpen(w.section, true)
				page:Layout()
			end
			if not w:IsShown() then return end
			C_Timer.After(0, function()
				local top, wtop = page:GetTop(), w:GetTop()
				if top and wtop then
					local off = math.max(0, top - wtop - 30)
					scroll:SetVerticalScroll(math.min(off, scroll:GetVerticalScrollRange() or off))
				end
				if not w.flash then
					w.flash = w:CreateTexture(nil, "BACKGROUND")
					w.flash:SetPoint("TOPLEFT", -6, 2)
					w.flash:SetPoint("BOTTOMRIGHT", 6, -2)
					w.flash:SetColorTexture(1, 0.82, 0, 0.22)
				end
				w.flash:Show()
				C_Timer.After(1.6, function() w.flash:Hide() end)
			end)
			return
		end
	end
end

local function ShowResults(query)
	local q = Plain(query)
	if #q < 2 then
		-- Uma letra ainda não inicia a busca. Preserve o foco para continuar digitando.
		if resultsPage and resultsPage:IsShown() then Select(current or 1, true) end
		return
	end
	if not resultsPage then
		resultsPage = CreateFrame("Frame", nil, scroll)
		resultsPage:SetSize(CW, 10)
		resultsPage.rows = {}
	end
	for _, p in pairs(pages) do p:Hide() end
	MarkMenu(nil)
	local found = {}
	for i, cat in ipairs(M.configCategories) do
		local catHit = Plain(cat.title .. " " .. (cat.desc or "")):find(q, 1, true)
		local any = false
		for _, opt in ipairs(cat.options) do
			if opt.type ~= "header" and opt.key ~= "enabled" and (not opt.visible or opt.visible())
				and (not opt.requires or opt.requires()) then
				local hay = Plain(T(opt.label)) .. " " .. Plain(T(opt.text)) .. " " .. Plain(T(opt.tip))
				if hay:find(q, 1, true) then
					local label = T(opt.label) or T(opt.text) or ""
					label = label:gsub("\n.*", "")
					local disabled = cat.mod and cat.mod.db.enabled == false
					if not disabled or not any then
						found[#found + 1] = { i = i, opt = disabled and cat.options[1] or opt, cat = cat.title,
							label = disabled and T("Ativar este módulo") or label }
					end
					any = true
				end
			end
		end
		if catHit and not any then found[#found + 1] = { i = i, cat = cat.title, label = T("(abrir a categoria)") } end
	end
	local rp = resultsPage
	SetHead("Interface\\Icons\\INV_Misc_Spyglass_03", (T("Resultados para \"%s\": %d")):format(query, #found))
	local y = -4
	for n, r in ipairs(found) do
		local b = rp.rows[n]
		if not b then
			b = CreateFrame("Button", nil, rp)
			b:SetSize(CW - 8, 22)
			b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
			b.cat = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
			b.cat:SetPoint("LEFT", 6, 0)
			b.cat:SetWidth(120)
			b.cat:SetJustifyH("LEFT")
			M.OneLine(b.cat)
			b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
			b.text:SetPoint("LEFT", b.cat, "RIGHT", 6, 0)
			b.text:SetPoint("RIGHT", -6, 0)
			b.text:SetJustifyH("LEFT")
			M.OneLine(b.text)
			b:SetScript("OnClick", function(self)
				PlaySound(856)
				rp:Hide()
				GoTo(self.index, self.opt)
			end)
			rp.rows[n] = b
		end
		b.index, b.opt = r.i, r.opt
		b.cat:SetText(r.cat)
		b.text:SetText(r.label)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 6, y)
		b:Show()
		y = y - 24
	end
	for n = #found + 1, #rp.rows do rp.rows[n]:Hide() end
	if not rp.empty then
		rp.empty = rp:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		rp.empty:SetPoint("TOPLEFT", 8, -16)
		rp.empty:SetText(T("Nenhuma opção encontrada. Tente outra palavra."))
	end
	rp.empty:SetShown(#found == 0)
	if #found == 0 then y = y - 36 end
	rp:SetHeight(-y + 10)
	scroll:SetScrollChild(rp)
	rp:Show()
	scroll:SetVerticalScroll(0)
end

M.ConfigSearch = function(q) ShowResults(q) end

local function CreateConfig()
	M.configCategories = BuildCategories()
	frame = CreateFrame("Frame", "MagraoConfigFrame", UIParent, "BasicFrameTemplateWithInset")
	frame:SetSize(WIDTH, HEIGHT)
	frame:SetPoint("CENTER")
	frame:SetFrameStrata("DIALOG")
	frame:SetMovable(true)
	frame:EnableMouse(true)
	frame:SetClampedToScreen(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", frame.StopMovingOrSizing)
	M.Solid(frame)
	tinsert(UISpecialFrames, "MagraoConfigFrame")
	local title = frame.TitleText or frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	if not frame.TitleText then title:SetPoint("TOP", 0, -5) end
	title:SetText(M.COLOR .. "Magrão|r Community Addon  |cff888888" .. M.VERSION_TEXT .. "|r")

	-- menu lateral
	local side = CreateFrame("Frame", nil, frame, "BackdropTemplate")
	side:SetPoint("TOPLEFT", 10, -30)
	side:SetPoint("BOTTOMLEFT", 10, 10)
	side:SetWidth(184)
	side:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	side:SetBackdropColor(0, 0, 0, 0.5)
	local search = CreateFrame("EditBox", "MagraoConfigSearch", side, "SearchBoxTemplate")
	search:SetSize(160, 20)
	search:SetPoint("TOPLEFT", 12, -8)
	search:SetAutoFocus(false)
	if search.Instructions then search.Instructions:SetText(T("Buscar opção...")) end
	search:HookScript("OnTextChanged", function(self)
		if not clearingSearch then ShowResults(self:GetText() or "") end
	end)
	search:SetScript("OnEnterPressed", function(self)
		self:ClearFocus()
		local first = resultsPage and resultsPage:IsShown() and resultsPage.rows[1]
		if first and first:IsShown() then first:Click() end
	end)
	frame.search = search
	-- Só um grupo aberto por vez deixa espaço para a última aba, mesmo sem rolagem.
	local groups, expanded = {}, nil
	layoutMenu = function(group)
		expanded = group
		local y = -40
		for i, cat in ipairs(M.configCategories) do
			local g = groups[i]
			if g then
				y = y - 6
				g:ClearAllPoints()
				g:SetPoint("TOPLEFT", 6, y)
				g.sign:SetText(expanded == cat.menuGroup and "-" or "+")
				y = y - 30
			elseif cat.gap then y = y - 10 end
			local b = catButtons[i]
			local visible = not cat.menuGroup or cat.menuGroup == expanded
			b:SetShown(visible)
			if visible then
				b:ClearAllPoints()
				b:SetPoint("TOPLEFT", 5, y)
				y = y - 30
			end
		end
	end
	for i, cat in ipairs(M.configCategories) do
		if cat.group then
			local g = CreateFrame("Button", nil, side)
			g:SetSize(172, 28)
			local bg = g:CreateTexture(nil, "BACKGROUND")
			bg:SetAllPoints()
			bg:SetColorTexture(1, 0.82, 0.45, 0.08)
			g:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
			g.sign = g:CreateFontString(nil, "OVERLAY", "GameFontNormal")
			g.sign:SetPoint("RIGHT", -8, 0)
			local name = g:CreateFontString(nil, "OVERLAY", "GameFontNormal")
			name:SetPoint("LEFT", 8, 0)
			name:SetPoint("RIGHT", -22, 0)
			name:SetJustifyH("LEFT")
			name:SetText(cat.group)
			g:SetScript("OnClick", function()
				PlaySound(856)
				if expanded == cat.menuGroup then layoutMenu(nil) else layoutMenu(cat.menuGroup) end
			end)
			groups[i] = g
		end
		local b = CreateFrame("Button", nil, side)
		b:SetSize(174, 29)
		b.sel = b:CreateTexture(nil, "BACKGROUND")
		b.sel:SetAllPoints()
		b.sel:SetColorTexture(1, 0.5, 0, 0.2)
		b.bar = b:CreateTexture(nil, "ARTWORK")
		b.bar:SetPoint("TOPLEFT")
		b.bar:SetPoint("BOTTOMLEFT")
		b.bar:SetWidth(3)
		b.bar:SetColorTexture(1, 0.5, 0, 1)
		local hl = b:CreateTexture(nil, "HIGHLIGHT")
		hl:SetAllPoints()
		hl:SetColorTexture(1, 1, 1, 0.07)
		b.icon = b:CreateTexture(nil, "ARTWORK")
		b.icon:SetSize(16, 16)
		b.icon:SetPoint("LEFT", cat.menuGroup and 18 or 10, 0)
		b.icon:SetTexture(cat.icon)
		b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		b.text = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		b.text:SetPoint("LEFT", b.icon, "RIGHT", 8, 0)
		b.text:SetPoint("RIGHT", -4, 0)
		b.text:SetJustifyH("LEFT")
		M.OneLine(b.text)
		b.text:SetText(cat.title)
		b:SetScript("OnClick", function()
			PlaySound(856)
			Select(i)
		end)
		catButtons[i] = b
	end

	-- cabeçalho fixo da aba
	local head = CreateFrame("Frame", nil, frame)
	frame.head = head
	head:SetPoint("TOPLEFT", side, "TOPRIGHT", 12, -2)
	head:SetSize(CW, 36)
	head.icon = head:CreateTexture(nil, "ARTWORK")
	head.icon:SetSize(26, 26)
	head.icon:SetPoint("TOPLEFT", 0, -2)
	head.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	head.desc = head:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	head.desc:SetPoint("TOPLEFT", 0, -34)
	head.desc:SetWidth(CW)
	head.desc:SetJustifyH("LEFT")
	head.desc:SetTextColor(0.75, 0.75, 0.75)
	local line = head:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.5, 0, 0.4)
	line:SetHeight(1)
	line:SetPoint("BOTTOMLEFT")
	line:SetPoint("BOTTOMRIGHT")

	-- novidades: o "!" aparece enquanto a versão atual não foi vista
	local news = CreateFrame("Button", "MagraoConfigNews", head)
	news:SetSize(24, 24)
	news:SetPoint("TOPRIGHT", -4, -3)
	news:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	news:SetNormalTexture("Interface\\Icons\\INV_Letter_15")
	news:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	news.badge = news:CreateTexture(nil, "OVERLAY")
	news.badge:SetTexture("Interface\\GossipFrame\\AvailableQuestIcon")
	news.badge:SetSize(18, 18)
	news.badge:SetPoint("CENTER", news, "TOPRIGHT", -1, -1)
	news:SetScript("OnClick", function(_, button)
		PlaySound(856)
		GameTooltip:Hide()
		if button == "RightButton" then M.ShowWelcome(2) else M.ShowNews() end
	end)
	news:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
		GameTooltip:AddLine(T("Novidades"))
		GameTooltip:AddLine(T("Clique: o que mudou nesta versão"), 1, 1, 1)
		GameTooltip:AddLine(T("Botão direito: todas as versões"), 1, 1, 1)
		GameTooltip:Show()
	end)
	news:SetScript("OnLeave", function() GameTooltip:Hide() end)
	function M.UpdateNewsIcon()
		news.badge:SetShown(M.NewsUnseen and M.NewsUnseen() or false)
	end
	frame:HookScript("OnShow", M.UpdateNewsIcon)
	M.UpdateNewsIcon()

	head.tutorial = CreateFrame("Button", nil, head, "UIPanelButtonTemplate")
	head.tutorial:SetText(T("Tutorial"))
	head.tutorial:SetSize(86, 22)
	head.tutorial:SetPoint("RIGHT", news, "LEFT", -10, 0)
	head.tutorial:SetScript("OnClick", function() if head.tutorialKey then M.ShowTutorial(head.tutorialKey) end end)
	Tooltip(head.tutorial, { label = T("Tutorial: passo a passo desta aba"), tip = T("Explica, passo a passo, tudo que esta aba tem e como usar.") })
	head.title = head:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	head.title:SetPoint("LEFT", head.icon, "RIGHT", 10, 0)
	head.title:SetPoint("RIGHT", head.tutorial, "LEFT", -8, 0)
	head.title:SetJustifyH("LEFT")
	M.OneLine(head.title)

	-- conteúdo
	scroll = CreateFrame("ScrollFrame", "MagraoConfigScroll", frame, "UIPanelScrollFrameTemplate")
	scroll.scrollBarHideable = true -- sem barra quando tudo cabe na tela
	scroll:SetPoint("TOPLEFT", head, "BOTTOMLEFT", 0, -4)
	scroll:SetPoint("BOTTOMRIGHT", -34, 40)

	-- barra de recarregar
	reloadBar = CreateFrame("Frame", nil, frame)
	reloadBar:SetPoint("BOTTOMLEFT", side, "BOTTOMRIGHT", 12, 0)
	reloadBar:SetPoint("BOTTOMRIGHT", -14, 10)
	reloadBar:SetHeight(24)
	local rt = reloadBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	rt:SetPoint("LEFT")
	rt:SetPoint("RIGHT", -150, 0)
	rt:SetJustifyH("LEFT")
	rt:SetText(T("|cffff6060*|r Algumas mudanças só valem depois de recarregar a interface."))
	local rb = CreateFrame("Button", nil, reloadBar, "UIPanelButtonTemplate")
	rb:SetSize(140, 22)
	rb:SetPoint("RIGHT")
	rb:SetText(T("Recarregar agora"))
	rb:SetScript("OnClick", ReloadUI)
	reloadBar:Hide()
	credit = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	credit:SetPoint("LEFT", reloadBar, "LEFT")
	credit:SetText(T("Criado pela Magrão Community. Todos os direitos reservados."))

	frame:Hide()
end

function M:ToggleConfig(categoryTitle)
	if not frame then CreateConfig() end
	if categoryTitle then
		for i, cat in ipairs(M.configCategories) do
			if cat.title == categoryTitle or cat.title == T(categoryTitle) or cat.key == categoryTitle then frame:Show(); Select(i); return end
		end
	end
	if frame:IsShown() then
		frame:Hide()
	else
		frame:Show()
		Select(current or 1)
	end
end

-- Painel na lista de AddOns do jogo
M:On("PLAYER_LOGIN", function()
	local panel = CreateFrame("Frame")
	panel.name = M.NAME
	local t = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	t:SetPoint("TOPLEFT", 16, -16)
	t:SetText(M.NAME)
	local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
	b:SetSize(200, 26)
	b:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -12)
	b:SetText(T("Abrir configurações"))
	b:SetScript("OnClick", function()
		-- em combate o jogo não deixa addon fechar as janelas dele: a nossa abre por cima
		if not InCombatLockdown() then
			if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
			if InterfaceOptionsFrame and InterfaceOptionsFrame:IsShown() then HideUIPanel(InterfaceOptionsFrame) end
		end
		M:ToggleConfig()
	end)
	if Settings and Settings.RegisterCanvasLayoutCategory then
		local cat = Settings.RegisterCanvasLayoutCategory(panel, M.NAME)
		Settings.RegisterAddOnCategory(cat)
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(panel)
	end
end)

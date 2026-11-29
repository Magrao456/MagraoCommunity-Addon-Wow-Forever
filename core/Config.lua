-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - janela de configurações
local _, M = ...
local T = M.T

local WIDTH, HEIGHT = 720, 560
local frame, scroll, reloadBar
local pages, catButtons = {}, {}
local current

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
	end
	if opt.onChange then pcall(opt.onChange, value) end
	if opt.mod and opt.mod.OnOptionChanged then pcall(opt.mod.OnOptionChanged, opt.mod, opt.key, value) end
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

function Build.header(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(470, 30)
	local t = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	t:SetPoint("BOTTOMLEFT", 0, 6)
	t:SetText(opt.text)
	local line = f:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.82, 0, 0.35)
	line:SetHeight(1)
	line:SetPoint("BOTTOMLEFT", 0, 2)
	line:SetPoint("BOTTOMRIGHT", 0, 2)
	f.spaceBefore = 10
	if opt.tutorial then
		f.spaceBefore = 0
		local b = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
		b:SetText(T("Tutorial"))
		b:SetSize(100, 22)
		b:SetPoint("BOTTOMRIGHT", 0, 6)
		b:SetScript("OnClick", function() M.ShowTutorial(opt.tutorial) end)
		Tooltip(b, { label = T("Tutorial: passo a passo desta aba"), tip = T("Explica, passo a passo, tudo que esta aba tem e como usar.") })
	end
	return f
end

function Build.text(page, opt)
	local f = CreateFrame("Frame", nil, page)
	local t = f:CreateFontString(nil, "OVERLAY", opt.font or "GameFontHighlightSmall")
	t:SetPoint("TOPLEFT")
	t:SetWidth(460 - (opt.indent or 0))
	t:SetJustifyH("LEFT")
	t:SetText(opt.text)
	f:SetSize(460, math.max(14, t:GetStringHeight() + 4))
	f.Refresh = function()
		if opt.dynamic then t:SetText(opt.dynamic()) end
		f:SetHeight(math.max(14, t:GetStringHeight() + 4))
	end
	return f
end

function Build.check(page, opt)
	local f = CreateFrame("Frame", nil, page)
	f:SetSize(460, 26)
	local cb = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
	cb:SetSize(24, 24)
	cb:SetPoint("LEFT")
	local label = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	label:SetPoint("LEFT", cb, "RIGHT", 4, 1)
	-- texto comprido quebra em duas linhas em vez de passar da borda
	label:SetWidth(426 - (opt.indent or 0))
	label:SetJustifyH("LEFT")
	label:SetText(opt.label .. (opt.reload and " |cffff6060*|r" or ""))
	-- clicar no texto também marca
	if cb.SetHitRectInsets then cb:SetHitRectInsets(0, -math.min(label:GetStringWidth() + 8, 426), 0, 0) end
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
	f:SetSize(460, 42)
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
	f:SetSize(460, 28)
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
	f:SetSize(460, 28)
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
	f:SetSize(460, 28)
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
	f:SetSize(460, 60)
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

---------------------------------------------------------------------------
-- Páginas
---------------------------------------------------------------------------
local function CreatePage(cat)
	local page = CreateFrame("Frame", nil, scroll)
	page:SetSize(480, 10)
	page.widgets = {}
	for _, opt in ipairs(cat.options) do
		if not opt.translated then
			opt.translated = true
			opt.label, opt.text, opt.tip = T(opt.label), T(opt.text), T(opt.tip)
			for _, v in ipairs(opt.values or {}) do if not opt.keepValues then v[2] = T(v[2]) end end
		end
		opt.db = opt.db or function() return cat.mod and cat.mod.db or M.db end
		opt.mod = opt.mod or cat.mod
		local builder = Build[opt.type]
		if builder then
			local w = builder(page, opt)
			w.opt = opt
			page.widgets[#page.widgets + 1] = w
		end
	end
	function page:RefreshAll()
		for _, w in ipairs(self.widgets) do
			if w.Refresh then w.Refresh() end
			-- opção que depende de outra desligada não aparece: menos coisa na tela
			local show = (not w.opt.visible or w.opt.visible()) and (not w.opt.requires or w.opt.requires())
			w:SetShown(show)
		end
	end
	function page:Layout()
		self:RefreshAll()
		local y = -8
		for _, w in ipairs(self.widgets) do
			if w:IsShown() then
				y = y - (w.spaceBefore or 0)
				w:ClearAllPoints()
				w:SetPoint("TOPLEFT", 12 + (w.opt.indent or 0), y)
				y = y - w:GetHeight() - 4
			end
		end
		self:SetHeight(-y + 10)
	end
	page:Hide()
	return page
end

local function Select(index)
	current = index
	for i, b in ipairs(catButtons) do
		if i == index then b:LockHighlight() else b:UnlockHighlight() end
	end
	for _, p in pairs(pages) do p:Hide() end
	local cat = M.configCategories[index]
	if not pages[index] then pages[index] = CreatePage(cat) end
	local page = pages[index]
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
local function BuildCategories()
	local cats = {}
	local general = {
		title = T("Geral"), key = "geral",
		options = {
			{ type = "header", text = M.NAME, tutorial = TutorialKey("geral") },
			{ type = "text", font = "GameFontHighlight", text = "Tudo em um só addon: mapa, vendas, destruir itens, bolsas, treino, missões e guias da Horda. Escolha uma categoria à esquerda." },
			{ type = "header", text = "Tutoriais" },
			{ type = "button", label = "Ver o tutorial do addon (tudo que ele tem)", func = function() if M.ShowTutorial then M.ShowTutorial("inicio") end end,
				tip = "Passo a passo de tudo que o addon faz. Também: /magrao tutorial." },
			{ type = "check", label = "Abrir os tutoriais sozinhos na primeira vez",
				tip = "Ligado: o tutorial do addon abre na primeira vez que você entra no jogo, e o de cada aba na primeira vez que você abre a aba.",
				get = function() return not M.TutorialAuto or M.TutorialAuto() end,
				set = function(v) if M.SetTutorialAuto then M.SetTutorialAuto(v) end end },
			{ type = "button", label = "Mostrar todos os tutoriais de novo", func = function() if M.ResetTutorials then M.ResetTutorials() end end,
				tip = "Cada tutorial volta a abrir sozinho na primeira vez de cada aba." },
			{ type = "header", text = "Idioma e botão" },
			{ type = "cycle", label = "Idioma / Language", reload = true, keepValues = true, values = M.LANGS,
				tip = "Idioma de todo o addon, das configurações e das guias.",
				get = function() return M.db.idioma or "pt" end,
				set = function(v) M.db.idioma = v end },
			{ type = "check", label = "Mostrar botão no minimapa", get = function() return not M.db.minimap.hide end,
				set = function(v) M.db.minimap.hide = not v; M:UpdateMinimapButton() end },
			{ type = "header", text = "Módulos" },
			{ type = "text", text = "Ligue ou desligue cada parte do addon. As mudanças valem depois de recarregar." },
		},
	}
	for _, mod in ipairs(M.modules) do
		table.insert(general.options, { type = "check", label = T(mod.title), reload = true,
			get = function() return mod.db.enabled ~= false end,
			set = function(v) mod.db.enabled = v end })
	end
	table.insert(general.options, { type = "header", text = "Créditos" })
	table.insert(general.options, { type = "text", text = "Criado pela Magrão Community. Todos os direitos reservados." })
	cats[1] = general
	for _, mod in ipairs(M.modules) do
		if mod.options then
			local opts = { { type = "header", text = T(mod.title), tutorial = TutorialKey(mod.key) } }
			if mod.description then opts[#opts + 1] = { type = "text", font = "GameFontHighlight", text = T(mod.description) } end
			-- ligar e desligar fica em Geral > Módulos; aqui só aparece se estiver desligado
			local wasOff = mod.db.enabled == false
			opts[#opts + 1] = { type = "check", label = "Ativar este módulo", reload = true, key = "enabled",
				visible = function() return wasOff or mod.db.enabled == false end }
			for _, o in ipairs(mod.options) do opts[#opts + 1] = o end
			cats[#cats + 1] = { title = T(mod.title), key = mod.key, mod = mod, options = opts }
		end
	end
	return cats
end

---------------------------------------------------------------------------
-- Busca nas opções
---------------------------------------------------------------------------
local resultsPage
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
		if w.opt == opt and w:IsShown() then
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
		if resultsPage then resultsPage:Hide() end
		Select(current or 1)
		return
	end
	if not resultsPage then
		resultsPage = CreateFrame("Frame", nil, scroll)
		resultsPage:SetSize(480, 10)
		resultsPage.rows = {}
		resultsPage.title = resultsPage:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
		resultsPage.title:SetPoint("TOPLEFT", 12, -8)
	end
	for _, p in pairs(pages) do p:Hide() end
	for _, b in ipairs(catButtons) do b:UnlockHighlight() end
	local found = {}
	for i, cat in ipairs(M.configCategories) do
		local catHit = Plain(cat.title):find(q, 1, true)
		local any = false
		for _, opt in ipairs(cat.options) do
			if opt.type ~= "header" then
				local hay = Plain(T(opt.label)) .. " " .. Plain(T(opt.text)) .. " " .. Plain(T(opt.tip))
				if hay:find(q, 1, true) then
					local label = T(opt.label) or T(opt.text) or ""
					label = label:gsub("\n.*", "")
					found[#found + 1] = { i = i, opt = opt, cat = cat.title, label = label }
					any = true
				end
			end
		end
		if catHit and not any then found[#found + 1] = { i = i, cat = cat.title, label = T("(abrir a categoria)") } end
	end
	local rp = resultsPage
	rp.title:SetText((T("Resultados para \"%s\": %d")):format(query, #found))
	local y = -36
	for n, r in ipairs(found) do
		local b = rp.rows[n]
		if not b then
			b = CreateFrame("Button", nil, rp)
			b:SetSize(470, 22)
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
	if #found == 0 then y = y - 4 end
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
	title:SetText(M.COLOR .. "Magrão|r Community Addon  |cff888888v" .. M.VERSION .. "|r")

	-- menu lateral
	local side = CreateFrame("Frame", nil, frame, "BackdropTemplate")
	side:SetPoint("TOPLEFT", 10, -30)
	side:SetPoint("BOTTOMLEFT", 10, 40)
	side:SetWidth(170)
	side:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
	side:SetBackdropColor(0, 0, 0, 0.5)
	local search = CreateFrame("EditBox", "MagraoConfigSearch", side, "SearchBoxTemplate")
	search:SetSize(150, 20)
	search:SetPoint("TOPLEFT", 12, -8)
	search:SetAutoFocus(false)
	if search.Instructions then search.Instructions:SetText(T("Buscar opção...")) end
	search:HookScript("OnTextChanged", function(self) ShowResults(self:GetText() or "") end)
	search:SetScript("OnEnterPressed", function(self)
		self:ClearFocus()
		local first = resultsPage and resultsPage:IsShown() and resultsPage.rows[1]
		if first and first:IsShown() then first:Click() end
	end)
	frame.search = search
	for i, cat in ipairs(M.configCategories) do
		local b = CreateFrame("Button", nil, side)
		b:SetSize(158, 25)
		b:SetPoint("TOPLEFT", 6, -34 - (i - 1) * 26)
		b:SetNormalFontObject("GameFontNormal")
		b:SetHighlightFontObject("GameFontHighlight")
		b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
		b:SetText(cat.title)
		b:GetFontString():ClearAllPoints()
		b:GetFontString():SetPoint("LEFT", 10, 0)
		b:GetFontString():SetWidth(142)
		b:GetFontString():SetJustifyH("LEFT")
		M.OneLine(b:GetFontString())
		b:SetScript("OnClick", function()
			PlaySound(856)
			if resultsPage then resultsPage:Hide() end
			if search:GetText() ~= "" then search:SetText("") end
			Select(i)
		end)
		catButtons[i] = b
	end

	-- conteúdo
	scroll = CreateFrame("ScrollFrame", "MagraoConfigScroll", frame, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", side, "TOPRIGHT", 10, -4)
	scroll:SetPoint("BOTTOMRIGHT", -32, 44)

	-- barra de recarregar
	reloadBar = CreateFrame("Frame", nil, frame)
	reloadBar:SetPoint("BOTTOMLEFT", 14, 10)
	reloadBar:SetPoint("BOTTOMRIGHT", -14, 10)
	reloadBar:SetHeight(24)
	local rt = reloadBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	rt:SetPoint("LEFT")
	rt:SetPoint("RIGHT", -150, 0)
	rt:SetJustifyH("LEFT")
	M.OneLine(rt)
	rt:SetText(T("|cffff6060*|r Algumas mudanças só valem depois de recarregar a interface."))
	local rb = CreateFrame("Button", nil, reloadBar, "UIPanelButtonTemplate")
	rb:SetSize(140, 22)
	rb:SetPoint("RIGHT")
	rb:SetText(T("Recarregar agora"))
	rb:SetScript("OnClick", ReloadUI)
	reloadBar:Hide()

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
		if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
		if InterfaceOptionsFrame and InterfaceOptionsFrame:IsShown() then HideUIPanel(InterfaceOptionsFrame) end
		M:ToggleConfig()
	end)
	if Settings and Settings.RegisterCanvasLayoutCategory then
		local cat = Settings.RegisterCanvasLayoutCategory(panel, M.NAME)
		Settings.RegisterAddOnCategory(cat)
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(panel)
	end
end)

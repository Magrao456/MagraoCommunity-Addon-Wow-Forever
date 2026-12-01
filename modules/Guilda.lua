-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Guilda
-- Melhora a janela da guilda do próprio jogo: a lista com busca, filtros e notas fica
-- dentro dela. De propósito não promove, rebaixa nem expulsa: o jogo reserva essas
-- ações para a interface dele (de um addon podem abrir a janela "ação bloqueada").
local _, M = ...
local T = M.T

local Mod = M:NewModule("guilda", T("Guilda"), {
	enabled = true,
	melhorar = true, ordem = "online", inverso = false, soOnline = false, diasInativo = 30,
})
Mod.description = T("Melhora a janela da guilda do jogo: busca, filtros, ordenação, função pela nota e quem está sumido.")

Mod.options = {
	{ type = "check", key = "melhorar", label = "Melhorar a lista de membros da janela da guilda", tip = "Na própria janela da guilda (tecla J), na aba de membros. O botão embaixo dela volta para a lista do jogo." },
	{ type = "check", key = "soOnline", label = "Mostrar só quem está online" },
	{ type = "slider", key = "diasInativo", label = "Considerar sumido depois de (dias)", min = 7, max = 120, step = 1 },
	{ type = "text", text = "A função (tanque, cura, dano) vem da nota pública do membro, quando ela diz. Para promover, rebaixar, expulsar ou mudar notas, use a lista do jogo, no botão embaixo da janela." },
}

---------------------------------------------------------------------------
-- Dados
---------------------------------------------------------------------------
-- valor do jogo que o addon pode ler, do tipo certo; senão nil
local function Val(v, kind)
	if M.IsSecret(v) or type(v) ~= kind then return nil end
	return v
end

local ROLES = {
	tank = { "tank", "tanque", "tanker", "prot", "urso", "bear" },
	heal = { "heal", "healer", "cura", "curandeiro", "curador", "resto", "holy", "disc", "sanador" },
	dps = { "dps", "dano", "dd", "dano", "feral", "fury", "fire", "frost", "shadow", "enh", "melee", "ranged" },
}
-- funções escritas na nota: palavra inteira, para "protetor" não virar tanque
function Mod.RolesOf(note)
	local out = {}
	local s = " " .. M.Norm(note or ""):gsub("[^%w]", " ") .. " "
	for role, words in pairs(ROLES) do
		for _, w in ipairs(words) do
			if s:find(" " .. w .. " ", 1, true) then out[role] = true break end
		end
	end
	return out
end

local function DaysAway(i)
	if not GetGuildRosterLastOnline then return nil end
	local ok, y, mo, d, h = pcall(GetGuildRosterLastOnline, i)
	if not ok then return nil end
	y, mo, d, h = Val(y, "number"), Val(mo, "number"), Val(d, "number"), Val(h, "number")
	if not (y and mo and d) then return nil end
	return y * 365 + mo * 30 + d + (h or 0) / 24
end

local members = {}
function Mod.Read()
	wipe(members)
	if not (IsInGuild and IsInGuild() and GetNumGuildMembers and GetGuildRosterInfo) then return members end
	local n = Val((GetNumGuildMembers()), "number") or 0
	for i = 1, n do
		local ok, name, rank, rankIndex, level, _, zone, note, officer, online, status, class = pcall(GetGuildRosterInfo, i)
		name = ok and Val(name, "string")
		if name then
			local m = {
				full = name, name = name:match("^([^%-]+)") or name,
				rank = Val(rank, "string") or "", rankIndex = Val(rankIndex, "number") or 99,
				level = Val(level, "number") or 0, zone = Val(zone, "string") or "",
				note = Val(note, "string") or "", officer = Val(officer, "string") or "",
				online = Val(online, "boolean") or false, class = Val(class, "string"),
				away = Val(status, "number") == 1,
			}
			m.days = m.online and 0 or DaysAway(i)
			m.roles = Mod.RolesOf(m.note)
			m.key = M.Norm(m.name .. " " .. m.rank .. " " .. m.note .. " " .. m.zone .. " " .. (m.class and LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[m.class] or ""))
			members[#members + 1] = m
		end
	end
	return members
end

local filter = { query = "", role = nil, class = nil, away = false }
Mod.filter = filter

local SORT = {
	name = function(a, b) return M.Norm(a.name) < M.Norm(b.name) end,
	level = function(a, b) if a.level ~= b.level then return a.level > b.level end end,
	rank = function(a, b) if a.rankIndex ~= b.rankIndex then return a.rankIndex < b.rankIndex end end,
	class = function(a, b) if a.class ~= b.class then return (a.class or "~") < (b.class or "~") end end,
	online = function(a, b)
		if a.online ~= b.online then return a.online end
		local x, y = a.days or 99999, b.days or 99999
		if x ~= y then return x < y end
	end,
}

function Mod.List()
	local out = {}
	local limit = Mod.db.diasInativo or 30
	for _, m in ipairs(members) do
		local ok = (filter.query == "" or m.key:find(filter.query, 1, true))
			and (not filter.role or m.roles[filter.role])
			and (not filter.class or m.class == filter.class)
			and (not Mod.db.soOnline or m.online)
			and (not filter.away or (not m.online and m.days and m.days >= limit))
		if ok then out[#out + 1] = m end
	end
	local cmp = SORT[Mod.db.ordem] or SORT.online
	table.sort(out, function(a, b)
		local r = cmp(a, b)
		if r == nil then return a.full < b.full end -- empate: sempre na mesma ordem
		if r == false and cmp(b, a) ~= true then return a.full < b.full end
		if Mod.db.inverso then return cmp(b, a) == true end
		return r
	end)
	return out
end

---------------------------------------------------------------------------
-- Ações (as mesmas da janela de procurar grupo, que só abrem o chat ou convidam)
---------------------------------------------------------------------------
local function Whisper(m)
	M.OpenChat("/w " .. m.full .. " ")
end
local function Invite(m)
	if C_PartyInfo and C_PartyInfo.InviteUnit then pcall(C_PartyInfo.InviteUnit, m.full)
	elseif InviteUnit then pcall(InviteUnit, m.full) end
end
-- o jogo limita a frequência: pede a lista no máximo a cada 15 segundos
local asked = -100
local function Ask()
	if GetTime() - asked < 15 then return end
	asked = GetTime()
	local fn = (C_GuildInfo and C_GuildInfo.GuildRoster) or GuildRoster
	if fn then pcall(fn) end
end

---------------------------------------------------------------------------
-- Painel dentro da janela da guilda do jogo
---------------------------------------------------------------------------
-- fica por cima da lista de membros. Não muda a lista do jogo nem os dados dela:
-- trocar os dados "contaminaria" o menu de promover e expulsar
local win, host, toggle
local MAXROWS, ROW = 24, 20
local shownRows = 10
local offset, selected = 0, nil
local ROLE_TEX = "Interface\\LFGFrame\\UI-LFG-ICON-PORTRAITROLES"
local ROLE_CUT = { tank = { 0, 19 / 64, 22 / 64, 41 / 64 }, heal = { 20 / 64, 39 / 64, 1 / 64, 20 / 64 }, dps = { 20 / 64, 39 / 64, 22 / 64, 41 / 64 } }
local ROLE_NAME = { tank = "Tanque", heal = "Cura", dps = "Dano" }
local CLASS_ORDER = { "WARRIOR", "PALADIN", "HUNTER", "ROGUE", "PRIEST", "SHAMAN", "MAGE", "WARLOCK", "DRUID" }

local function ClassColor(class)
	local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
	return c and ("|c" .. (c.colorStr or "ffffffff")) or "|cffffffff"
end
local function ClassName(class) return LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[class] or class end
local function SetClassIcon(tex, class)
	local co = class and CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[class]
	tex:SetTexture("Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES")
	if co then tex:SetTexCoord(co[1], co[2], co[3], co[4]) end
	tex:SetShown(co ~= nil)
end

local function Since(m)
	if m.online then return m.away and ("|cffffd100" .. T("ausente") .. "|r") or ("|cff40ff40" .. T("online") .. "|r") end
	if not m.days then return "?" end
	local text
	if m.days < 1 then text = T("hoje") else text = (T("há %d d")):format(math.floor(m.days)) end
	return (m.days >= (Mod.db.diasInativo or 30) and "|cffff6060" or "|cff999999") .. text .. "|r"
end

local function Details()
	local d, m = win.details, selected
	d.whisper:SetEnabled(m and m.online or false)
	d.invite:SetEnabled(m and m.online or false)
	if not m then
		d.text:SetText("|cff999999" .. T("Clique num membro para ver as notas.") .. "|r")
		return
	end
	local text = ClassColor(m.class) .. m.name .. "|r  " .. (T("Nível %d")):format(m.level) .. "  ·  " .. m.rank
	if m.note ~= "" then text = text .. "\n|cffffd100" .. T("Nota pública") .. ":|r " .. m.note end
	if m.officer ~= "" then text = text .. "  |cffffd100" .. T("Nota de oficial") .. ":|r " .. m.officer end
	d.text:SetText(text)
end

function Mod.Refresh()
	if not win or not win:IsShown() then return end
	local list = Mod.List()
	local online, away = 0, 0
	for _, m in ipairs(members) do
		if m.online then online = online + 1
		elseif m.days and m.days >= (Mod.db.diasInativo or 30) then away = away + 1 end
	end
	offset = math.max(0, math.min(offset, #list - shownRows))
	for i = 1, MAXROWS do
		local r, m = win.rows[i], i <= shownRows and list[i + offset] or nil
		r.m = m
		r:SetShown(m ~= nil)
		if m then
			SetClassIcon(r.icon, m.class)
			r.name:SetText(m.online and (ClassColor(m.class) .. m.name .. "|r") or ("|cff8a8a8a" .. m.name .. "|r"))
			r.level:SetText(m.level > 0 and m.level or "")
			r.rank:SetText(m.rank)
			r.zone:SetText(m.online and m.zone or m.note)
			r.since:SetText(Since(m))
			r.sel:SetShown(selected ~= nil and selected.full == m.full)
			local x = 0
			for _, role in ipairs({ "tank", "heal", "dps" }) do
				local t = r.roles[role]
				t:SetShown(m.roles[role] or false)
				if m.roles[role] then
					t:ClearAllPoints()
					t:SetPoint("LEFT", (win.colRole or 0) + x, 0)
					x = x + 16
				end
			end
		end
	end
	win.sum:SetText((T("%d membros  ·  %d online  ·  %d sumidos  ·  mostrando %d")):format(#members, online, away, #list))
	win.empty:SetShown(#list == 0)
	win.online:SetChecked(Mod.db.soOnline)
	win.away:SetChecked(filter.away)
	for role, b in pairs(win.roleButtons) do b.sel:SetShown(filter.role == role) end
	win.class:SetText(filter.class and (ClassColor(filter.class) .. ClassName(filter.class) .. "|r") or T("Todas as classes"))
	for key, h in pairs(win.heads) do
		h.text:SetText(T(h.label) .. (Mod.db.ordem == key and (Mod.db.inverso and " ^" or " v") or ""))
		h.text:SetFontObject(Mod.db.ordem == key and "GameFontHighlightSmall" or "GameFontNormalSmall")
	end
	Details()
end

-- as colunas e o número de linhas seguem o tamanho da lista do jogo
local TOP, BOTTOM = 50, 64
local function Layout()
	local w, h = host:GetWidth() or 0, host:GetHeight() or 0
	if w == win.lastW and h == win.lastH then return end
	win.lastW, win.lastH = w, h
	shownRows = math.max(1, math.min(MAXROWS, math.floor((h - TOP - BOTTOM) / ROW)))
	local free = math.max(200, w - 22 - 34 - 52 - 66 - 16)
	local name, rank = math.floor(free * 0.36), math.floor(free * 0.30)
	local zone = free - name - rank
	local x = { icon = 4, name = 26 }
	x.level = x.name + name
	x.rank = x.level + 34
	x.role = x.rank + rank
	x.zone = x.role + 52
	x.since = x.zone + zone
	win.colRole = x.role
	for i = 1, MAXROWS do
		local r = win.rows[i]
		r:SetSize(w - 8, ROW)
		local function Put(t, at, width)
			t:ClearAllPoints()
			t:SetPoint("LEFT", at, 0)
			t:SetWidth(width - 4)
		end
		Put(r.name, x.name, name)
		Put(r.level, x.level, 34)
		Put(r.rank, x.rank, rank)
		Put(r.zone, x.zone, zone)
		Put(r.since, x.since, 66)
	end
	for key, at in pairs({ class = x.icon, name = x.name, level = x.level, rank = x.rank, online = x.since }) do
		win.heads[key]:ClearAllPoints()
		win.heads[key]:SetPoint("TOPLEFT", 4 + at, -30)
	end
	win.headRole:ClearAllPoints()
	win.headRole:SetPoint("TOPLEFT", 4 + x.role, -32)
	win.headZone:ClearAllPoints()
	win.headZone:SetPoint("TOPLEFT", 4 + x.zone, -32)
	win.details.text:SetWidth(math.max(120, w - 240))
end
function Mod.RowCount() return shownRows end

local function CreatePanel()
	win = CreateFrame("Frame", "MagraoGuildaPainel", host)
	win:SetAllPoints(host)
	win:SetFrameLevel((host:GetFrameLevel() or 1) + 60)
	win:EnableMouse(true) -- o clique não passa para a lista de baixo
	local bg = win:CreateTexture(nil, "BACKGROUND")
	bg:SetAllPoints()
	bg:SetColorTexture(0.06, 0.05, 0.04, 1)

	local search = CreateFrame("EditBox", "MagraoGuildaBusca", win, "SearchBoxTemplate")
	search:SetSize(130, 20)
	search:SetPoint("TOPLEFT", 10, -5)
	search:SetAutoFocus(false)
	if search.Instructions then search.Instructions:SetText(T("Buscar")) end
	search:HookScript("OnTextChanged", function(self)
		filter.query = M.Norm(self:GetText() or "")
		offset = 0
		Mod.Refresh()
	end)
	local function Check(x, label, fn)
		local c = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
		c:SetSize(20, 20)
		c:SetPoint("TOPLEFT", x, -5)
		local t = c:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		t:SetPoint("LEFT", c, "RIGHT", 1, 0)
		t:SetText(T(label))
		c:SetScript("OnClick", function(self) fn(self:GetChecked() and true or false); offset = 0; Mod.Refresh() end)
		return c
	end
	win.online = Check(146, "Online", function(v) Mod.db.soOnline = v end)
	win.away = Check(212, "Sumidos", function(v) filter.away = v end)
	win.roleButtons = {}
	for i, role in ipairs({ "tank", "heal", "dps" }) do
		local b = CreateFrame("Button", nil, win)
		b:SetSize(22, 22)
		b:SetPoint("TOPLEFT", 286 + (i - 1) * 24, -4)
		b.sel = b:CreateTexture(nil, "BACKGROUND")
		b.sel:SetAllPoints()
		b.sel:SetColorTexture(1, 0.5, 0, 0.5)
		local t = b:CreateTexture(nil, "ARTWORK")
		t:SetPoint("TOPLEFT", 3, -3)
		t:SetPoint("BOTTOMRIGHT", -3, 3)
		t:SetTexture(ROLE_TEX)
		local c = ROLE_CUT[role]
		t:SetTexCoord(c[1], c[2], c[3], c[4])
		b:SetScript("OnClick", function()
			PlaySound(856)
			filter.role = filter.role ~= role and role or nil
			offset = 0
			Mod.Refresh()
		end)
		b:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_TOP")
			GameTooltip:AddLine(T(ROLE_NAME[role]))
			GameTooltip:AddLine(T("Pela nota pública do membro."), 0.8, 0.8, 0.8)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function() GameTooltip:Hide() end)
		win.roleButtons[role] = b
	end
	win.class = CreateFrame("Button", nil, win, "UIPanelButtonTemplate")
	win.class:SetSize(116, 20)
	win.class:SetPoint("TOPLEFT", 362, -5)
	win.class:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	win.class:SetScript("OnClick", function(_, button)
		PlaySound(856)
		local at = 0
		for i, c in ipairs(CLASS_ORDER) do if c == filter.class then at = i end end
		at = (at + (button == "RightButton" and -1 or 1)) % (#CLASS_ORDER + 1)
		filter.class = CLASS_ORDER[at]
		offset = 0
		Mod.Refresh()
	end)

	win.heads = {}
	for key, h in pairs({ class = { "Cl.", 20 }, name = { "Nome", 90 }, level = { "Nv.", 32 }, rank = { "Patente", 90 }, online = { "Visto", 62 } }) do
		local b = CreateFrame("Button", nil, win)
		b:SetSize(h[2], 16)
		b.label = h[1]
		b.text = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		b.text:SetPoint("LEFT")
		b:SetScript("OnClick", function()
			PlaySound(856)
			if Mod.db.ordem == key then Mod.db.inverso = not Mod.db.inverso else Mod.db.ordem, Mod.db.inverso = key, false end
			offset = 0
			Mod.Refresh()
		end)
		win.heads[key] = b
	end
	win.headRole = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.headRole:SetText(T("Função"))
	win.headZone = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.headZone:SetText(T("Zona ou nota"))

	win.rows = {}
	for i = 1, MAXROWS do
		local r = CreateFrame("Button", nil, win)
		r:SetPoint("TOPLEFT", 4, -TOP - (i - 1) * ROW)
		local rb = r:CreateTexture(nil, "BACKGROUND")
		rb:SetAllPoints()
		rb:SetColorTexture(1, 1, 1, i % 2 == 0 and 0.03 or 0.07)
		r.sel = r:CreateTexture(nil, "BACKGROUND", nil, 1)
		r.sel:SetAllPoints()
		r.sel:SetColorTexture(1, 0.5, 0, 0.22)
		r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
		r.icon = r:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(16, 16)
		r.icon:SetPoint("LEFT", 4, 0)
		local function Text(font)
			local t = r:CreateFontString(nil, "OVERLAY", font or "GameFontHighlightSmall")
			t:SetJustifyH("LEFT")
			M.OneLine(t)
			return t
		end
		r.name, r.level, r.rank, r.zone, r.since = Text(), Text(), Text(), Text("GameFontDisableSmall"), Text()
		r.roles = {}
		for role, c in pairs(ROLE_CUT) do
			local t = r:CreateTexture(nil, "ARTWORK")
			t:SetSize(15, 15)
			t:SetTexture(ROLE_TEX)
			t:SetTexCoord(c[1], c[2], c[3], c[4])
			r.roles[role] = t
		end
		r:SetScript("OnClick", function(self)
			PlaySound(856)
			selected = self.m
			Mod.Refresh()
		end)
		win.rows[i] = r
	end
	win:EnableMouseWheel(true)
	win:SetScript("OnMouseWheel", function(_, d)
		offset = math.max(0, offset - d * 3)
		Mod.Refresh()
	end)
	win.empty = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	win.empty:SetPoint("CENTER")
	win.empty:SetText(T("Nenhum membro com esses filtros."))

	local d = CreateFrame("Frame", nil, win)
	d:SetPoint("BOTTOMLEFT", 4, 20)
	d:SetPoint("BOTTOMRIGHT", -4, 20)
	d:SetHeight(40)
	local line = d:CreateTexture(nil, "ARTWORK")
	line:SetColorTexture(1, 0.82, 0, 0.3)
	line:SetHeight(1)
	line:SetPoint("TOPLEFT")
	line:SetPoint("TOPRIGHT")
	d.text = d:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	d.text:SetPoint("TOPLEFT", 6, -6)
	d.text:SetJustifyH("LEFT")
	if d.text.SetMaxLines then d.text:SetMaxLines(2) end
	local function B(text, w, x, fn)
		local b = CreateFrame("Button", nil, d, "UIPanelButtonTemplate")
		b:SetSize(w, 22)
		b:SetPoint("RIGHT", x, -2)
		b:SetText(T(text))
		b:SetScript("OnClick", function() PlaySound(856); fn() end)
		return b
	end
	d.invite = B("Convidar", 100, -4, function() if selected then Invite(selected) end end)
	d.whisper = B("Sussurrar", 100, -108, function() if selected then Whisper(selected) end end)
	win.details = d
	win.sum = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	win.sum:SetPoint("BOTTOMLEFT", 10, 5)
	win:Hide()
end

local function Reload()
	if not win or not win:IsShown() then return end
	Mod.Read()
	if selected then
		local now
		for _, m in ipairs(members) do if m.full == selected.full then now = m end end
		selected = now
	end
	Mod.Refresh()
end
Mod.Reload = Reload

-- a lista aberta é a da guilda (não a de uma comunidade), na aba de membros?
local function OnGuildList()
	local f = CommunitiesFrame
	if not f or not f:IsShown() or not host:IsVisible() then return false end
	-- na aba de conversa a lista é estreita: fica a do jogo
	if (host:GetWidth() or 0) < 440 then return false end
	local ok, same = pcall(function()
		local club = f.GetSelectedClubId and f:GetSelectedClubId()
		local guild = C_Club and C_Club.GetGuildClubId and C_Club.GetGuildClubId()
		return club ~= nil and not M.IsSecret(club) and not M.IsSecret(guild) and club == guild
	end)
	return ok and same or false
end

function Mod.Check()
	if not host then return end
	local here = Mod.active and OnGuildList()
	toggle:SetShown(here)
	local show = here and Mod.db.melhorar
	if show and not win:IsShown() then
		offset, selected = 0, nil
		win:Show()
		Layout()
		Ask()
		Reload()
	elseif not show and win:IsShown() then
		win:Hide()
	elseif show then
		local w, h = win.lastW, win.lastH
		Layout()
		if w ~= win.lastW or h ~= win.lastH then Mod.Refresh() end
	end
	toggle:SetText(Mod.db.melhorar and T("Lista do jogo") or T("Lista do Magrão"))
end

local function Attach()
	if host then return true end
	local f = CommunitiesFrame
	if not f or type(f.MemberList) ~= "table" then return false end
	host = f.MemberList
	CreatePanel()
	-- pendurado embaixo da janela, para não cobrir nenhum botão do jogo
	toggle = CreateFrame("Button", "MagraoGuildaAlternar", f, "UIPanelButtonTemplate")
	toggle:SetSize(140, 22)
	toggle:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 10, 2)
	toggle:SetScript("OnClick", function()
		PlaySound(856)
		Mod.db.melhorar = not Mod.db.melhorar
		Mod.Check()
	end)
	toggle:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
		GameTooltip:AddLine(T("Promover, expulsar e mudar notas: use a lista do jogo."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	toggle:SetScript("OnLeave", function() GameTooltip:Hide() end)
	toggle:Hide()
	-- confere em vez de prender nas funções do jogo
	local watch, acc, ask = CreateFrame("Frame", nil, f), 0, 0
	watch:SetScript("OnUpdate", function(_, e)
		acc, ask = acc + (e or 0), ask + (e or 0)
		if acc < 0.2 then return end
		acc = 0
		Mod.Check()
		if ask > 20 and win:IsShown() then ask = 0; Ask() end
	end)
	return true
end
Mod.Attach = Attach

function Mod:OnOptionChanged()
	if host then Mod.Check() end
	Mod.Refresh()
end

function Mod:OnLoad()
	if not Attach() then
		M:On("ADDON_LOADED", function(_, name) if name == "Blizzard_Communities" then Attach() end end)
	end
	M:On("GUILD_ROSTER_UPDATE", Reload)
	M:On("PLAYER_GUILD_UPDATE", Reload)
end

function Mod:OnLogin() Attach() end

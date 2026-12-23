-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Melhorias: setinha nos itens melhores que os seus
-- Cada item ganha uma nota pelos atributos, com pesos da classe e da função, e
-- é comparado com o que você usa naquele lugar do corpo.
local _, M = ...
local T = M.T

local Mod = M:NewModule("melhorias", T("Melhorias"), {
	enabled = true,
	bolsas = true, vendedor = true, missao = true, saque = true, dica = true,
	futuros = true, proteger = true, minimo = 2, compararFuncoes = true,
}, { funcao = "auto" })
Mod.description = T("Uma setinha para cima nos itens melhores que os seus: verde dá para usar agora, amarela falta nível.")

---------------------------------------------------------------------------
-- Pesos de cada função
---------------------------------------------------------------------------
-- DPS = dano por segundo da arma, SP = dano mágico, HEAL = cura, FAP = poder de ataque em forma
local W = {
	forca = { STR = 2, AGI = 1.2, STA = 0.6, AP = 1, CRIT = 1.8, HIT = 1.8, HASTE = 1.2, EXP = 1.2, DPS = 10, ARMOR = 0.02 },
	ladino = { STR = 1, AGI = 2, STA = 0.6, AP = 1, CRIT = 1.8, HIT = 2, HASTE = 1.3, EXP = 1.2, DPS = 10, ARMOR = 0.02 },
	cacador = { STR = 0.3, AGI = 2.2, STA = 0.6, INT = 0.4, SPI = 0.2, AP = 1, RAP = 1, CRIT = 1.8, HIT = 2, MP5 = 0.6, DPS = 0.5, RDPS = 10, ARMOR = 0.02 },
	tanque = { STR = 1, AGI = 1, STA = 2, AP = 0.4, HIT = 0.8, CRIT = 0.4, DEF = 1.8, DODGE = 1.6, PARRY = 1.5, BLOCK = 1, BLOCKV = 0.6, DPS = 4, ARMOR = 0.12 },
	paladinoTanque = { STR = 1, AGI = 0.8, STA = 2, INT = 0.5, SP = 0.6, HIT = 0.5, DEF = 1.8, DODGE = 1.6, PARRY = 1.5, BLOCK = 1, BLOCKV = 0.6, DPS = 4, ARMOR = 0.12 },
	gato = { STR = 2.2, AGI = 2, STA = 0.6, AP = 1, FAP = 1, CRIT = 1.8, HIT = 1.6, HASTE = 0.6, ARMOR = 0.02 },
	urso = { STR = 1, AGI = 1.5, STA = 2.2, AP = 0.4, FAP = 0.4, HIT = 0.6, CRIT = 0.5, DEF = 1.4, DODGE = 1.6, ARMOR = 0.25 },
	cura = { STA = 0.5, INT = 1.3, SPI = 1, HEAL = 1.2, SP = 1.2, MP5 = 3, CRIT = 0.7, HASTE = 0.7, ARMOR = 0.02 },
	magia = { STA = 0.5, INT = 1, SPI = 0.6, SP = 1.4, MP5 = 1.2, CRIT = 1.1, HIT = 1.4, HASTE = 1, ARMOR = 0.02 },
	bruxo = { STA = 1, INT = 0.7, SPI = 0.3, SP = 1.4, MP5 = 0.8, CRIT = 1, HIT = 1.4, HASTE = 1, ARMOR = 0.02 },
}
-- por classe: { função, nome nas opções }; tabs = função de cada árvore de talentos; base = sem talentos
local CLASSES = {
	WARRIOR = { list = { { "forca", "Dano" }, { "tanque", "Tanque" } }, tabs = { "forca", "forca", "tanque" }, base = "forca" },
	PALADIN = { list = { { "forca", "Dano" }, { "cura", "Cura" }, { "paladinoTanque", "Tanque" } }, tabs = { "cura", "paladinoTanque", "forca" }, base = "forca" },
	HUNTER = { list = { { "cacador", "Dano" } }, tabs = {}, base = "cacador" },
	ROGUE = { list = { { "ladino", "Dano" } }, tabs = {}, base = "ladino" },
	PRIEST = { list = { { "cura", "Cura" }, { "magia", "Dano mágico" } }, tabs = { "cura", "cura", "magia" }, base = "magia" },
	SHAMAN = { list = { { "magia", "Dano mágico" }, { "forca", "Dano corpo a corpo" }, { "cura", "Cura" } }, tabs = { "magia", "forca", "cura" }, base = "forca" },
	MAGE = { list = { { "magia", "Dano mágico" } }, tabs = {}, base = "magia" },
	WARLOCK = { list = { { "bruxo", "Dano mágico" } }, tabs = {}, base = "bruxo" },
	DRUID = { list = { { "gato", "Fera: gato (dano)" }, { "urso", "Fera: urso (tanque)" }, { "cura", "Cura" }, { "magia", "Equilíbrio (dano mágico)" } }, tabs = { "magia", "gato", "cura" }, base = "gato" },
}
local className, CLASS = UnitClass("player")
local C = CLASSES[CLASS] or CLASSES.WARRIOR

Mod.options = {
	{ type = "header", text = "Sua função" },
	{ type = "text", text = " ", dynamic = function()
		return (T("%s · Nível %d · Função ativa: %s")):format(className, UnitLevel("player"), "|cffffd100" .. Mod.RoleName() .. "|r")
	end },
	{ type = "check", key = "compararFuncoes", label = "Mostrar também as outras funções na dica do item",
		visible = function() return #C.list > 1 and Mod.db.dica end },
	{ type = "header", text = "Onde mostrar a setinha" },
	{ type = "check", key = "bolsas", label = "Bolsas e banco" },
	{ type = "check", key = "vendedor", label = "Itens do vendedor" },
	{ type = "check", key = "missao", label = "Recompensas de missão" },
	{ type = "check", key = "saque", label = "Janela de saque" },
	{ type = "check", key = "dica", label = "Mostrar a comparação na dica do item" },
	{ type = "header", text = "Ajustes" },
	{ type = "check", key = "futuros", label = "Setinha amarela nos que ainda falta nível para usar" },
	{ type = "slider", key = "minimo", label = "Só mostrar se for melhor em pelo menos", min = 1, max = 20, step = 1, format = function(v) return v .. "%" end },
	{ type = "check", key = "proteger", label = "Nunca vender nem sugerir destruir um item melhor que o seu", tip = "Vale mesmo com a setinha escondida. A lista \"Sempre vender\" continua valendo." },
	{ type = "text", text = "É uma estimativa pelos atributos. Efeitos especiais (chance ao acertar, ao usar) não entram na conta; a dica do item avisa." },
}

-- Todos os botões leem a mesma escolha por personagem. Marcar outra função
-- substitui a anterior sem mudar os talentos nem a função do procurador de grupo.
if #C.list > 1 then
	local function Choice(key, label, half)
		return { type = "check", key = "funcao", label = label, half = half,
			get = function() return Mod.cdb.funcao == key end,
			set = function() Mod.cdb.funcao = key end }
	end
	table.insert(Mod.options, 3, Choice("auto", "Automática (pelos talentos)"))
	for i = #C.list, 1, -1 do
		table.insert(Mod.options, 3, Choice(C.list[i][1], C.list[i][2], true))
	end
end

---------------------------------------------------------------------------
-- Função pelos talentos
---------------------------------------------------------------------------
local function Num(v)
	if M.IsSecret(v) or type(v) ~= "number" then return nil end
	return v
end

local function TabPoints()
	local pts = {}
	-- talentos no sistema novo (árvore única com três grupos)
	local TR, S = C_Traits, C_SpecializationInfo
	local cfg = C_ClassTalents and C_ClassTalents.GetActiveConfigID and Num(C_ClassTalents.GetActiveConfigID())
	if not cfg and S and S.GetActiveSpecGroup and S.GetCombatConfigIDForSpecGroup then
		cfg = Num(S.GetCombatConfigIDForSpecGroup(S.GetActiveSpecGroup()))
	end
	local info = cfg and TR and TR.GetConfigInfo and TR.GetConfigInfo(cfg)
	local tree = info and info.treeIDs and info.treeIDs[1]
	if tree and TR.GetGroupDisplayInfoByTreeID and TR.GetTreeNodes then
		local groups = {}
		for _, g in ipairs(TR.GetGroupDisplayInfoByTreeID(tree) or {}) do groups[#groups + 1] = g end
		table.sort(groups, function(a, b) return (a.orderIndex or 0) < (b.orderIndex or 0) end)
		local index = {}
		for i, g in ipairs(groups) do index[g.groupID] = i; pts[i] = 0 end
		for _, node in ipairs(TR.GetTreeNodes(tree) or {}) do
			local n = TR.GetNodeInfo(cfg, node)
			local rank = n and Num(n.ranksPurchased) or 0
			if rank > 0 then
				for _, id in ipairs(n.groupIDs or {}) do
					if index[id] then pts[index[id]] = pts[index[id]] + rank; break end
				end
			end
		end
		if #pts > 0 then return pts end
	end
	if GetNumTalentTabs and GetNumTalents and GetTalentInfo then
		for tab = 1, GetNumTalentTabs() or 0 do
			local sum = 0
			for i = 1, GetNumTalents(tab) or 0 do sum = sum + (Num((select(5, GetTalentInfo(tab, i)))) or 0) end
			pts[tab] = sum
		end
	end
	return pts
end

local autoRole
local function Role()
	local f = Mod.cdb and Mod.cdb.funcao
	for _, v in ipairs(C.list) do if v[1] == f then return f end end
	if not autoRole then
		autoRole = C.base
		local ok, pts = pcall(TabPoints)
		local best = 0
		for i, n in ipairs(ok and pts or {}) do
			if n > best and C.tabs[i] then best, autoRole = n, C.tabs[i] end
		end
	end
	return autoRole
end

function Mod.RoleName(role)
	role = role or Role()
	for _, v in ipairs(C.list) do if v[1] == role then return T(v[2]) end end
	return ""
end

---------------------------------------------------------------------------
-- O que a classe usa
---------------------------------------------------------------------------
local function Set(...)
	local t = {}
	for _, v in ipairs({ ... }) do t[v] = true end
	return t
end
-- subtipos de arma: 0/1 machado, 2 arco, 3 arma de fogo, 4/5 maça, 6 arma de haste, 7/8 espada,
-- 10 cajado, 13 punho, 15 adaga, 16 arremesso, 18 besta, 19 varinha
local WEAPONS = {
	WARRIOR = Set(0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18), PALADIN = Set(0, 1, 4, 5, 6, 7, 8),
	HUNTER = Set(0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18), ROGUE = Set(2, 3, 4, 7, 13, 15, 16, 18),
	PRIEST = Set(4, 10, 15, 19), SHAMAN = Set(0, 1, 4, 5, 10, 13, 15), MAGE = Set(7, 10, 15, 19),
	WARLOCK = Set(7, 10, 15, 19), DRUID = Set(4, 5, 10, 13, 15),
}
local SHIELD = Set("WARRIOR", "PALADIN", "SHAMAN")
local RELIC = { PALADIN = 7, DRUID = 8, SHAMAN = 9 }
local function MaxArmor()
	local lvl = UnitLevel("player") or 1
	if CLASS == "WARRIOR" or CLASS == "PALADIN" then return lvl >= 40 and 4 or 3 end
	if CLASS == "HUNTER" or CLASS == "SHAMAN" then return lvl >= 40 and 3 or 2 end
	if CLASS == "ROGUE" or CLASS == "DRUID" then return 2 end
	return 1
end
local function CanUse(classID, sub, loc)
	if classID == 2 then return WEAPONS[CLASS] ~= nil and WEAPONS[CLASS][sub] or false end
	if classID ~= 4 then return false end
	if sub == 6 then return SHIELD[CLASS] or false end
	if loc == "INVTYPE_RELIC" or (sub and sub >= 7) then return RELIC[CLASS] == sub end
	if sub == 0 or loc == "INVTYPE_CLOAK" then return true end
	return sub ~= nil and sub <= MaxArmor()
end

local SLOTS = {
	INVTYPE_HEAD = { 1 }, INVTYPE_NECK = { 2 }, INVTYPE_SHOULDER = { 3 }, INVTYPE_CHEST = { 5 }, INVTYPE_ROBE = { 5 },
	INVTYPE_WAIST = { 6 }, INVTYPE_LEGS = { 7 }, INVTYPE_FEET = { 8 }, INVTYPE_WRIST = { 9 }, INVTYPE_HAND = { 10 },
	INVTYPE_FINGER = { 11, 12 }, INVTYPE_TRINKET = { 13, 14 }, INVTYPE_CLOAK = { 15 },
	INVTYPE_WEAPON = { 16, 17 }, INVTYPE_WEAPONMAINHAND = { 16 }, INVTYPE_2HWEAPON = { 16 },
	INVTYPE_WEAPONOFFHAND = { 17 }, INVTYPE_SHIELD = { 17 }, INVTYPE_HOLDABLE = { 17 },
	INVTYPE_RANGED = { 18 }, INVTYPE_RANGEDRIGHT = { 18 }, INVTYPE_THROWN = { 18 }, INVTYPE_RELIC = { 18 },
}

---------------------------------------------------------------------------
-- Atributos do item
---------------------------------------------------------------------------
-- nome do atributo no jogo (pedaço) -> o nosso; a ordem importa
local KEYS = {
	{ "DAMAGE_PER_SECOND", "DPS" }, { "FERAL_ATTACK_POWER", "FAP" }, { "RANGED_ATTACK_POWER", "RAP" }, { "ATTACK_POWER", "AP" },
	{ "STRENGTH", "STR" }, { "AGILITY", "AGI" }, { "STAMINA", "STA" }, { "INTELLECT", "INT" }, { "SPIRIT", "SPI" },
	{ "HEALING", "HEAL" }, { "SPELL_POWER", "SP" }, { "SPELL_DAMAGE", "SD" }, { "MANA_REGEN", "MP5" }, { "POWER_REGEN", "MP5" },
	{ "BLOCK_VALUE", "BLOCKV" }, { "DEFENSE", "DEF" }, { "DODGE", "DODGE" }, { "PARRY", "PARRY" }, { "BLOCK", "BLOCK" },
	{ "CRIT", "CRIT" }, { "HASTE", "HASTE" }, { "EXPERTISE", "EXP" }, { "HIT", "HIT" },
	{ "RESISTANCE0", "ARMOR" }, { "ARMOR", "ARMOR" },
}
-- Estimativa: o mesmo bônus em % vale menos pontos nos níveis iniciais.
-- Não multiplique índices ("rating") nem guarde a conversão depois de subir de nível.
local PERCENT = Set("CRIT", "HIT", "DODGE", "PARRY", "BLOCK", "HASTE")
local function PerPoint()
	return math.max(1, math.min(60, UnitLevel("player") or 1) * 14 / 60)
end

local function Has(s, ...)
	for i = 1, select("#", ...) do
		if s:find((select(i, ...)), 1, true) then return true end
	end
	return false
end

-- efeito "Equipar:" escrito na dica (pt, en, es, sem acento) -> atributo, valor
local function ParseEquip(text)
	local s = M.Norm(text)
	local n = tonumber(s:match("%d+"))
	if not n then return nil end
	-- só contra um tipo de inimigo ou por chance: não dá para comparar
	if Has(s, "undead", "mortos vivos", "no muertos", "demon", "besta", "beast", "bestia", "chance to strike", "chance on", "chance de causar") then return nil end
	local percent = s:find("%", 1, true)
	local pct = percent and PerPoint() or 1
	local spell = Has(s, "spell", "magi", "feitico", "hechizo")
	local prefix = spell and "spell" or Has(s, "melee", "corpo a corpo", "cuerpo a cuerpo", "fisic", "physical") and "physical" or ""
	if Has(s, "attack power", "poder de ataque") then
		if Has(s, " cat", "felin", "forma de") then return "FAP", n end
		if Has(s, "ranged", "longo alcance", "a distancia") then return "RAP", n end
		return "AP", n
	end
	if Has(s, "critic") then return prefix .. "CRIT", n * pct end
	if Has(s, "mana") and Has(s, "5 s") then return "MP5", n end
	if Has(s, "defes", "defens") then return "DEF", n end
	if Has(s, "dodge", "esquiv") then return "DODGE", n * pct end
	if Has(s, "parry", "aparar", "aparo", "parar") then return "PARRY", n * pct end
	if Has(s, "block", "bloque") then
		if Has(s, "value", "valor") then return "BLOCKV", n end
		return "BLOCK", n * pct
	end
	if Has(s, "chance to hit", "acert", "golpear", "chance for your spells to hit") and percent then return prefix .. "HIT", n * pct end
	local heal, dmg = Has(s, "healing", "cura", "sanacion"), Has(s, "damage", "dano")
	-- dano de uma escola só
	if dmg and Has(s, "fire", "fogo", "fuego", "frost", "gelo", "gelid", "escarcha", "shadow", "sombr", "nature", "natur", "arcan", "holy", "sagrad") then return nil end
	if spell and dmg then return heal and "SP" or "SD", n end
	if heal and not dmg then return "HEAL", n end
	return nil
end

-- "Equipar:", "Uso:", "Chance ao acertar:" no idioma do jogo
local function GS(name, default)
	local v = _G[name]
	return type(v) == "string" and v ~= "" and v or default
end
local EQUIP = GS("ITEM_SPELL_TRIGGER_ONEQUIP", "Equip:")
local SPECIAL = { GS("ITEM_SPELL_TRIGGER_ONUSE", "Use:"), GS("ITEM_SPELL_TRIGGER_ONPROC", "Chance on hit:") }
local CLASS_LINE = GS("ITEM_CLASSES_ALLOWED", "Classes: %s"):match("^(.-)%%s") or ""
local BASIC = { STR = "ITEM_MOD_STRENGTH_SHORT", AGI = "ITEM_MOD_AGILITY_SHORT", STA = "ITEM_MOD_STAMINA_SHORT", INT = "ITEM_MOD_INTELLECT_SHORT", SPI = "ITEM_MOD_SPIRIT_SHORT" }

local function TooltipLines(link)
	if not (C_TooltipInfo and C_TooltipInfo.GetHyperlink) then return {} end
	local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
	local out = {}
	for _, l in ipairs(ok and type(data) == "table" and data.lines or {}) do
		local t = l.leftText
		if not M.IsSecret(t) and type(t) == "string" then out[#out + 1] = t end
	end
	return out
end

-- sem encantamento: compara item com item
local function Plain(link)
	link = link:match("|H(item:[^|]+)|h") or link
	return (link:gsub("^(item:%d+:)%d+", "%1"))
end

local statCache = {}
-- atributos { STR = n, ... }, ou nil se o jogo ainda não carregou o item
local function Stats(link)
	local c = statCache[link]
	if c then return c end
	if not M.GetItemInfo(link) then return nil end
	local s = {}
	local fn = (C_Item and C_Item.GetItemStats) or GetItemStats
	local ok, raw = false, nil
	if fn then ok, raw = pcall(fn, link) end
	local any = false
	for key, value in pairs(ok and type(raw) == "table" and raw or {}) do
		value = Num(value)
		if value and type(key) == "string" and not key:find("RESISTANCE[1-9]") then
			for _, k in ipairs(KEYS) do
				if key:find(k[1], 1, true) then
					local stat = k[2]
					if PERCENT[stat] and not key:find("RATING", 1, true) and value <= 4 then value = value * PerPoint() end
					if stat == "CRIT" or stat == "HIT" then
						if Has(key, "SPELL") then stat = "spell" .. stat
						elseif Has(key, "MELEE", "RANGED") then stat = "physical" .. stat end
					end
					s[stat] = math.max(s[stat] or 0, value)
					any = true
					break
				end
			end
		end
	end
	local lines = TooltipLines(link)
	-- Em uma varredura, o nome pode chegar antes dos atributos e da dica.
	-- Não grave nota zero na comparação enquanto o cliente carrega o item.
	if not any and #lines == 0 and C_TooltipInfo and C_TooltipInfo.GetHyperlink then return nil end
	local texts = {}
	for _, t in ipairs(lines) do
		if not any then
			-- o jogo não deu os atributos: lê da dica
			local n, name = t:match("^%+(%d+) (.+)$")
			for k, g in pairs(BASIC) do
				if n and _G[g] and name == _G[g] then s[k] = tonumber(n) end
			end
			local armorName = GS("RESISTANCE0_NAME")
			local armor = armorName and t:find(armorName, 1, true) and t:match("^%D*(%d+)%D*$")
			if armor then s.ARMOR = tonumber(armor) end
			local dps = t:match("^%((%d+[%.,]%d+)")
			if dps then s.DPS = tonumber((dps:gsub(",", "."))) end
		end
		if t:find(EQUIP, 1, true) == 1 then
			local k, v = ParseEquip(t:sub(#EQUIP + 1))
			if k then texts[k] = (texts[k] or 0) + v else s.special = true end
		end
		for _, p in ipairs(SPECIAL) do
			if t:find(p, 1, true) == 1 then s.special = true end
		end
		if CLASS_LINE ~= "" and t:find(CLASS_LINE, 1, true) == 1 and type(className) == "string" and not t:find(className, 1, true) then s.otherClass = true end
	end
	-- o que veio do jogo vale; a dica só completa o que faltou (não soma duas vezes)
	for k, v in pairs(texts) do if not s[k] then s[k] = v end end
	-- dica ainda não carregada: usa agora, mas lê de novo na próxima
	if #lines > 0 or not C_TooltipInfo then statCache[link] = s end
	return s
end

local function Score(s, slot, role)
	local w = W[role]
	local tank = role == "urso" or role == "tanque" or role == "paladinoTanque"
	local magic = role == "cura" or role == "magia" or role == "bruxo"
	local total, extra = 0, 0
	for k, v in pairs(s) do
		if k == "DPS" then
			if slot == 18 then total = total + v * (w.RDPS or math.min(w.DPS or 0, 1))
			else total = total + v * (w.DPS or 0) * (slot == 17 and 0.5 or 1) end
		elseif k == "SP" or k == "HEAL" or k == "CRIT" or k == "HIT" then
			-- Bônus genérico e específico podem descrever o mesmo efeito.
		elseif not tank and (k == "STA" or k == "ARMOR") then
			extra = extra + v * (w[k] or 0)
		elseif w[k] and type(v) == "number" then
			total = total + v * w[k]
		end
	end
	local prefix = magic and "spell" or "physical"
	total = total + math.max(s.CRIT or 0, s[prefix .. "CRIT"] or 0) * (w.CRIT or 0)
	total = total + math.max(s.HIT or 0, s[prefix .. "HIT"] or 0) * (w.HIT or 0)
	local power = role == "cura" and (s.HEAL or 0) or (s.SD or 0)
	total = total + math.max(s.SP or 0, power) * (w.SP or 0)
	-- Para dano e cura, só vigor ou armadura não justifica a seta.
	return total + math.min(extra, total * 0.15)
end

---------------------------------------------------------------------------
-- Comparação
---------------------------------------------------------------------------
local cache = {}
local pending = false -- algum item ainda não carregou

-- o que está no lugar: nota, itemID (nil = vazio), é de duas mãos?  nota nil = carregando
local function Equipped(slot, role)
	local link = GetInventoryItemLink("player", slot)
	if M.IsSecret(link) then return nil end
	if not link then
		if GetInventoryItemID and GetInventoryItemID("player", slot) then return nil end
		return 0
	end
	local s = Stats(Plain(link))
	if not s then return nil end
	return Score(s, slot, role), tonumber(link:match("item:(%d+)")), select(9, M.GetItemInfo(link)) == "INVTYPE_2HWEAPON", s.special
end

local function Compare(link, role)
	local name, _, _, _, minLevel, _, _, _, loc, _, _, classID, sub = M.GetItemInfo(link)
	if not name then return nil, true end
	local slots = SLOTS[loc or ""]
	if not slots or not CanUse(classID, sub, loc) then return nil end
	local s = Stats(link)
	if not s then return nil, true end
	if s.otherClass then return nil end
	local id = tonumber(link:match("item:(%d+)"))
	local hands = slots[1] == 16 or slots[1] == 17
	local mainTwo
	if hands then
		local main, _, two = Equipped(16, role)
		if not main then return nil, true end
		mainTwo = two
	end
	local best
	for _, slot in ipairs(slots) do
		-- mão secundária: não com arma de duas mãos; arma só para quem usa duas
		if not (slot == 17 and (mainTwo or (classID == 2 and not M.IsSpellKnown(674)))) then
			local old, eqID, _, special = Equipped(slot, role)
			if not old then return nil, true end
			local score = Score(s, slot, role)
			-- A mesma peça pode ter outros atributos aleatórios. Ignore a
			-- cópia equipada, mas compare a variante que muda a nota.
			if eqID and eqID == id and score == old then return nil end
			local empty = eqID == nil
			if loc == "INVTYPE_2HWEAPON" then
				local off, offID, _, offSpecial = Equipped(17, role)
				if not off then return nil, true end
				old, empty = old + off, empty and offID == nil
				special = special or offSpecial
			end
			local gain = score - old
			if not best or gain > best.gain then
				best = { gain = gain, pct = old > 0 and gain / old * 100 or nil, empty = empty, special = s.special or special }
			end
		end
	end
	if not best then return nil end
	best.level = (minLevel or 0) > (UnitLevel("player") or 1) and minLevel or nil
	return best
end

local function Evaluate(link, role)
	if not Mod.active or M.IsSecret(link) or type(link) ~= "string" then return nil end
	if not link:find("item:%d") then return nil end
	link = Plain(link)
	cache[role] = cache[role] or {}
	local c = cache[role][link]
	if c ~= nil then return c or nil end
	local ok, r, wait = pcall(Compare, link, role)
	if not ok then return nil, true end
	if wait then pending = true; return nil, true end
	cache[role][link] = r or false
	return r
end

local function Better(r)
	return r and r.gain > 0.05 and (not r.pct or r.pct >= (Mod.db.minimo or 2))
end

-- As outras funções são só informativas. Setas e proteção usam a ativa.
function M.Upgrade(link)
	local r, wait = Evaluate(link, Role())
	return Better(r) and r or nil, wait
end

-- proteção para Vendas e Destruir (na dúvida, protege)
function M.KeepUpgrade(link)
	if not Mod.active or not Mod.db.proteger then return false end
	local up, wait = M.Upgrade(link)
	return (up or wait) and true or false
end

---------------------------------------------------------------------------
-- Setinha
---------------------------------------------------------------------------
local ARROW = "Interface\\AddOns\\MagraoCommunityAddon\\media\\seta_melhor.tga"
-- fora dos botões do jogo, para não mexer nos campos deles
local arrows = setmetatable({}, { __mode = "k" })

function M.PaintUpgrade(button, link, where)
	if not button then return end
	local up = link and Mod.active and Mod.db[where] and M.Upgrade(link) or nil
	if up and up.level and not Mod.db.futuros then up = nil end
	local t = arrows[button]
	if not up then
		if t then t:Hide() end
		return
	end
	if not t then
		t = button:CreateTexture(nil, "OVERLAY", nil, 7)
		t:SetTexture(ARROW)
		t:SetSize(16, 16)
		t:SetPoint("BOTTOMLEFT", 1, 1)
		arrows[button] = t
	end
	if up.level then t:SetVertexColor(1, 0.82, 0) else t:SetVertexColor(0.15, 1, 0.15) end
	t:Show()
end
function Mod.ArrowOf(button) return arrows[button] end

local function PaintMerchant(clear)
	if not MerchantFrame or not MerchantFrame:IsShown() then return end
	for i = 1, math.max(MERCHANT_ITEMS_PER_PAGE or 10, BUYBACK_ITEMS_PER_PAGE or 12) do
		local b = _G["MerchantItem" .. i .. "ItemButton"]
		if b then
			local link = not clear and b:IsShown() and GetMerchantItemLink and GetMerchantItemLink(b:GetID()) or nil
			M.PaintUpgrade(b, link, "vendedor")
		end
	end
end

local function PaintQuest()
	local inLog = QuestInfoFrame and QuestInfoFrame.questLog
	for _, name in ipairs({ "QuestInfoRewardsFrame", "MapQuestInfoRewardsFrame" }) do
		local f = _G[name]
		for _, b in ipairs(f and type(f.RewardButtons) == "table" and f.RewardButtons or {}) do
			local link
			if b:IsShown() and (b.type == "choice" or b.type == "reward") and (b.objectType == nil or b.objectType == "item") then
				local fn = inLog and GetQuestLogItemLink or GetQuestItemLink
				link = fn and fn(b.type, b:GetID())
			end
			M.PaintUpgrade(b, link, "missao")
		end
	end
end

local function PaintLoot()
	if not LootFrame or not LootFrame:IsShown() or not GetLootSlotLink then return end
	local box = LootFrame.ScrollBox
	if type(box) == "table" and box.ForEachFrame then
		box:ForEachFrame(function(f)
			local data = f.GetElementData and f:GetElementData()
			local slot = type(data) == "table" and Num(data.slotIndex)
			M.PaintUpgrade(f.Item or f, slot and GetLootSlotLink(slot), "saque")
		end)
	else
		for i = 1, 4 do
			local b = _G["LootButton" .. i]
			if b then M.PaintUpgrade(b, b:IsShown() and Num(b.slot) and GetLootSlotLink(b.slot) or nil, "saque") end
		end
	end
end

local function Safe(fn, ...) pcall(fn, ...) end

local queued = false
local function QueueRefresh()
	if queued then return end
	queued = true
	C_Timer.After(0.2, function()
		queued = false
		if M.RefreshBags then Safe(M.RefreshBags) end
		Safe(PaintMerchant, MerchantFrame and MerchantFrame.selectedTab == 2)
		Safe(PaintQuest)
		Safe(PaintLoot)
	end)
end

local function Invalidate()
	wipe(cache)
	autoRole = nil
	local auction = M.byKey.leilao
	if auction and auction.RefreshGear then auction.RefreshGear() end
	QueueRefresh()
end

local function TooltipLine(tt, itemID, link)
	if not Mod.db.dica then return end
	if M.IsSecret(link) or type(link) ~= "string" then
		if not Num(itemID) then return end
		link = "item:" .. itemID
	end
	local active = Role()
	local first = Evaluate(link, active)
	if not first or (first.level and not Mod.db.futuros) then return end
	local function Line(role, result)
		if not result then return end
		local selected = role == active
		local prefix, value = "", T("Sem ganho")
		local color = "|cffaaaaaa"
		if selected and Better(result) then
			prefix = "|T" .. ARROW .. ":14:14:0:0:32:32:0:32:0:32:" .. (result.level and "255:209:0" or "38:255:38") .. "|t "
		end
		if result.pct then
			local n = math.floor(math.abs(result.pct) + 0.5)
			if n > 0 then
				if result.pct < 0 then
					value, color = "-" .. n .. "%", "|cffff7070"
				else
					value = selected and Better(result) and ("+" .. T("%d%% melhor que o seu"):format(n)) or ("+" .. n .. "%")
				end
			end
		elseif result.gain > 0 then
			value = result.empty and T("Espaço vazio") or T("Ganha atributos")
		end
		if result.gain > 0.05 then color = result.level and "|cffffd100" or "|cff40ff40" end
		local suffix = selected and first.level and (" " .. T("(no nível %d)"):format(first.level)) or ""
		tt:AddLine(prefix .. Mod.RoleName(role) .. "   " .. color .. value .. "|r" .. suffix,
			selected and 1 or 0.75, selected and 0.82 or 0.75, selected and 0 or 0.75, true)
	end
	Line(active, first)
	if Mod.db.compararFuncoes then
		for _, v in ipairs(C.list) do
			if v[1] ~= active then Line(v[1], Evaluate(link, v[1])) end
		end
	end
	if first.special then tt:AddLine(T("O efeito especial não entra na conta."), 0.6, 0.6, 0.6) end
	tt:Show()
end

function Mod:OnOptionChanged() Invalidate() end

function Mod:OnLoad()
	M:OnItemTooltip(TooltipLine)
	for _, ev in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED", "SKILL_LINES_CHANGED" }) do
		M:On(ev, function(event)
			if event == "PLAYER_LEVEL_UP" then wipe(statCache) end
			Invalidate()
		end)
	end
	-- item que faltava carregar chegou
	M:On("GET_ITEM_INFO_RECEIVED", function()
		if pending then pending = false; QueueRefresh() end
	end)
	M:On("LOOT_OPENED", function() C_Timer.After(0.05, function() Safe(PaintLoot) end) end)
	M:On("LOOT_SLOT_CLEARED", function() C_Timer.After(0.05, function() Safe(PaintLoot) end) end)
	if MerchantFrame_UpdateMerchantInfo then hooksecurefunc("MerchantFrame_UpdateMerchantInfo", function() Safe(PaintMerchant) end) end
	if MerchantFrame_UpdateBuybackInfo then hooksecurefunc("MerchantFrame_UpdateBuybackInfo", function() Safe(PaintMerchant, true) end) end
	if QuestInfo_Display then hooksecurefunc("QuestInfo_Display", function() Safe(PaintQuest) end) end
end

function Mod:OnLogin()
	C_Timer.After(2, Invalidate)
end

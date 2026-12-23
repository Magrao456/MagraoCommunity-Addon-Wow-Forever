-- ============================================================================
-- Magrão Community Addon
-- Criado por Magrão Community · Discord: magrao_. · Instagram: @Oliveirareal7
-- Todos os direitos reservados. © Magrão Community
-- ============================================================================
-- Magrão Community Addon - Leilão
-- Ao abrir o leilão consulta sozinho o preço dos itens equipados e das bolsas;
-- o botão "Escanear tudo" lê o leilão inteiro. O preço aparece na dica do item.
local _, M = ...
local T = M.T
local AH -- C_AuctionHouse (definido no OnLoad)

local Mod = M:NewModule("leilao", T("Leilão"), {
	enabled = true,
	aoAbrir = true, equipados = true, botoes = true,
	dica = true, pilha = true, idade = true, lucro = true,
	venderModo = "igual", venderDuracao = 2, venderGuardar = 0,
	venderQualidades = { [0] = false, [1] = true, [2] = true, [3] = true, [4] = true }, nuncaAnunciar = {},
	carrinho = {}, -- { id, qty, max, lvl, suf }: o carrinho de compras (fica guardado até comprar)
})
Mod.description = T("Preço do leilão na dica de cada item. Ao abrir o leilão, consulta sozinho seus itens equipados e das bolsas; o botão \"Escanear tudo\" lê o leilão inteiro.")

-- nomes das durações no próprio jogo (podem mudar de um cliente para outro)
local function Dur(global, default)
	local v = _G[global]
	return type(v) == "string" and v ~= "" and v or default
end
local DURATIONS = { { 1, Dur("AUCTION_DURATION_ONE", "12 h") }, { 2, Dur("AUCTION_DURATION_TWO", "24 h") }, { 3, Dur("AUCTION_DURATION_THREE", "48 h") } }

Mod.options = {
	{ type = "header", text = "Ao abrir o leilão" },
	{ type = "check", key = "aoAbrir", label = "Consultar sozinho o preço dos itens das bolsas", tip = "Consulta as bolsas ao abrir o leilão e, com ele aberto, cada item novo que entrar nelas. Repete a cada 10 minutos. Ignora os que não podem ser vendidos." },
	{ type = "check", key = "equipados", label = "Consultar também os itens equipados", tip = "Mostra por quanto itens iguais aos que você usa estão à venda." },
	{ type = "check", key = "botoes", label = "Botões embaixo da janela do leilão" },
	{ type = "text", text = "\"Escanear tudo\" usa a varredura completa do jogo, que tem espera de 15 minutos. Durante a espera ele lê o leilão por páginas." },
	{ type = "header", text = "Dica do item" },
	{ type = "check", key = "dica", label = "Mostrar o preço do leilão na dica do item" },
	{ type = "check", key = "pilha", label = "Mostrar também o total da pilha", requires = function() return Mod.db.dica end },
	{ type = "check", key = "idade", label = "Mostrar há quanto tempo o preço foi visto", requires = function() return Mod.db.dica end },
	{ type = "check", key = "lucro", label = "Mostrar o lucro: leilão ou vendedor?", tip = "Compara o que sobra do leilão (menor preço menos a taxa de 5%) com o preço do vendedor. Com lucro, anuncie; com prejuízo, venda no vendedor. Não conta o depósito, que volta quando o item vende.", requires = function() return Mod.db.dica end },
	{ type = "header", text = "Vender meus itens" },
	{ type = "text", text = "No leilão, o botão \"Vender meus itens\" lista a bolsa com o menor preço. O jogo exige uma ação sua por anúncio: clique em \"Anunciar todos\" e gire a rodinha até acabar, ou clique em \"Anunciar próximo\" para cada um." },
	{ type = "cycle", key = "venderModo", label = "Preço", values = { { "igual", "Igual ao menor" }, { "cobre", "1 cobre abaixo" }, { "pct1", "1% abaixo" }, { "pct5", "5% abaixo" } }, tip = "Se o mais barato já puder ser seu, o addon usa o mesmo preço. Alguns leilões só aceitam prata cheia: o valor é arredondado para baixo." },
	{ type = "cycle", key = "venderDuracao", label = "Duração", keepValues = true, values = DURATIONS },
	{ type = "slider", key = "venderGuardar", label = "Guardar de cada comida, bebida e poção", min = 0, max = 40, step = 1 },
	{ type = "check", key = "venderQualidades.0", label = "|cff9d9d9dCinza|r", half = true },
	{ type = "check", key = "venderQualidades.1", label = "|cffffffffBrancos|r", half = true },
	{ type = "check", key = "venderQualidades.2", label = "|cff1eff00Verdes|r", half = true },
	{ type = "check", key = "venderQualidades.3", label = "|cff0070ddAzuis|r", half = true },
	{ type = "check", key = "venderQualidades.4", label = "|cffa335eeRoxos|r", half = true },
	{ type = "itemlist", label = "Nunca anunciar", list = function() return Mod.db.nuncaAnunciar end },
	{ type = "header", text = "Carrinho de compras" },
	{ type = "text", text = "No leilão, o botão \"Carrinho\" abre a lista do que você quer comprar. Abra um item no leilão e clique em \"Pôr no carrinho\" (ou Shift + clique num item). Depois clique em \"Comprar\" uma vez por item: o jogo exige um clique seu por compra. Itens de pilha pedem um segundo clique para confirmar o preço." },
	{ type = "button", label = "Esvaziar o carrinho", func = function() if Mod.CartClear then Mod.CartClear() end end },
	{ type = "header", text = "Preços guardados" },
	{ type = "button", label = "Apagar os preços guardados", func = function() Mod.Clear() end },
}

---------------------------------------------------------------------------
-- Preços guardados: MagraoDB.leilao[reino-facção][item] = "sufixo,preço,visto,vazio;..."
-- (visto = quando estava à venda; vazio = quando não havia nenhum; em minutos)
---------------------------------------------------------------------------
local EPOCH = 1600000000
local COOLDOWN = 15 * 60
local realm, place, open, market
local MAX_AGE = 24 * 60 -- minutos. Um anúncio antigo não é uma cotação atual.

local NEVER = { [1] = true, [4] = true, [7] = true, [8] = true, [9] = true } -- vínculos que nunca vão a leilão
Mod.NEVER = NEVER

Mod.own = {} -- itens que já têm anúncio seu entre os resultados

local function Now() return math.floor((time() - EPOCH) / 60) end
Mod.Now = Now
local function Realm()
	local name = GetRealmName and GetRealmName()
	if name and name ~= "" then return name end
	-- No Forever o nome pode vir vazio ao entrar no mundo.
	local id = GetRealmID and GetRealmID()
	return id and id > 0 and ("#" .. id) or "?"
end
local function Store(faction, create)
	local key = realm .. "-" .. faction
	if create then Mod.data[key] = Mod.data[key] or {} end
	return Mod.data[key]
end
local function MyFaction()
	return UnitFactionGroup and UnitFactionGroup("player") or "Neutral"
end

local function Decode(s)
	local t = {}
	for sub, price, seen, gone in (s or ""):gmatch("([b:%-%d]+),(%d+),(%d+),(%d+)") do
		t[tonumber(sub) or sub] = { price = tonumber(price), seen = tonumber(seen), gone = tonumber(gone) }
	end
	return t
end
-- avisa quem mostra valores (janela do personagem, Inspecionar)
local function Changed()
	if M.AuctionPricesChanged then M.AuctionPricesChanged() end
	if not Mod.Busy() then Mod.RefreshGear() end
end
local function Encode(t)
	local out = {}
	for sub, e in pairs(t) do out[#out + 1] = ("%s,%.0f,%d,%d"):format(sub, e.price, e.seen, e.gone) end
	return table.concat(out, ";")
end

-- part = varredura interrompida: só troca um preço recente se achou mais barato
local function Save(id, subs, part)
	local t, now = Decode(place[id]), Now()
	for sub, price in pairs(subs) do
		local old = t[sub]
		if not (part and old and old.price > 0 and old.price <= price and now - old.seen < 1440) then
			t[sub] = { price = price, seen = now, gone = 0 }
		end
	end
	place[id] = Encode(t)
end
local function SaveGone(id, sub)
	local t = Decode(place[id])
	local e = t[sub] or { price = 0, seen = 0 }
	-- A consulta sem ofertas pode ocorrer no mesmo minuto da última venda.
	e.price, e.seen, e.gone = 0, 0, Now()
	t[sub] = e
	place[id] = Encode(t)
	Changed()
end
local function Put(seen, id, sub, price)
	local s = seen[id]
	if not s then s = {}; seen[id] = s end
	if not s[sub] or price < s[sub] then s[sub] = price end
end
local function SaveAll(seen, part)
	local n = 0
	for id, subs in pairs(seen) do Save(id, subs, part); n = n + 1 end
	if n > 0 then Changed() end
	return n
end

-- sufixo do item pelo link ("do Urso" etc.). Se o cliente o guardar nos bônus, usa
-- o que foi aprendido com os itens das bolsas (chave do leilão x bônus do link)
local function LinkParts(link)
	local body = link:match("item:([%-%d:]+)")
	if not body then return 0 end
	local f = {}
	for v in (body .. ":"):gmatch("([^:]*):") do f[#f + 1] = v end
	local n = tonumber(f[13]) or 0
	local bonus = {}
	for i = 14, 13 + n do bonus[#bonus + 1] = f[i] or "" end
	return tonumber(f[7]) or 0, (f[1] or "") .. ":" .. table.concat(bonus, ":"), n
end
local function SubOf(link)
	local sub, sig, n = LinkParts(link)
	-- Na primeira varredura ainda não sabemos o sufixo de todos os bônus.
	-- Preserve cada combinação sem misturar o preço com o do item básico.
	if sub == 0 and n and n > 0 then sub = Mod.alias[sig] or ("b" .. sig) end
	return sub
end
local function Learn(link, sub)
	local s, sig, n = LinkParts(link)
	if s == 0 and n and n > 0 then Mod.alias[sig] = sub end
end

local function Current(price, seen, gone)
	local now = Now()
	return price and price > 0 and gone == 0 and seen <= now and now - seen < MAX_AGE
end

-- Nunca misture o mercado neutro com o da facção nem use o preço de
-- outra variante para valorar equipamento, pilhas ou o carrinho.
local function Lookup(id, link, suffix)
	local sub = suffix or (link and SubOf(link)) or 0
	local data = open and place or Store(MyFaction())
	local e = data and Decode(data[id])[sub]
	if e then return e.price, e.seen, e.gone end
end
Mod.Lookup = Lookup
Mod.SubOf = SubOf
-- só do leilão aberto e só deste sufixo: preço, visto, vazio
function Mod.PlacePrice(id, link)
	local e = Decode(place and place[id])[SubOf(link)]
	if e then return e.price, e.seen, e.gone end
	return nil, 0, 0
end
-- preço por unidade para outros módulos (nil = não sabe)
function M.AuctionPrice(id, link, suffix)
	if not Mod.data then return nil end
	local price, seen, gone = Lookup(id, link, suffix)
	if Current(price, seen, gone) then return price, seen * 60 + EPOCH end
end

function Mod.Clear()
	if not Mod.data then return end
	wipe(Mod.data)
	wipe(Mod.alias)
	MagraoDB.leilaoEquipamentos = nil
	place = Store(open and market or MyFaction(), true)
	Changed()
	M.Print("preços do leilão apagados.")
end

---------------------------------------------------------------------------
-- Dica do item
---------------------------------------------------------------------------
local function Age(min)
	local d = math.max(0, Now() - min)
	if d < 1 then return T("agora") end
	if d < 60 then return T("há %d min"):format(d) end
	if d < 1440 then return T("há %d h"):format(math.floor(d / 60)) end
	return T("há %d d"):format(math.floor(d / 1440))
end

-- quanto o leilão paga a mais que o vendedor (negativo = prejuízo), já sem a taxa.
-- O depósito fica de fora: depende da duração e volta quando o item vende.
local CUT = 0.95
function M.AuctionGain(price, vendor) return math.floor(price * CUT) - (vendor or 0) end
function M.GainText(gain)
	if gain > 0 then return "|cff40ff40+|r " .. M.Money(gain) end
	if gain < 0 then return "|cffff4040-|r " .. M.Money(-gain) end
	return M.Money(0)
end

-- tamanho da pilha de que a dica está falando e se o item está vinculado
local function StackOf(tt, id)
	local info = tt.GetPrimaryTooltipInfo and tt:GetPrimaryTooltipInfo()
	local args = info and info.getterArgs
	if not args or M.IsSecret(info.getterName) or info.getterName ~= "GetBagItem" then return 1 end
	local bag, slot = args[1], args[2]
	if not bag or not slot or M.IsSecret(bag) or M.IsSecret(slot) then return 1 end
	local c = M.ContainerInfo(bag, slot)
	if not c or M.IsSecret(c.itemID) or M.IsSecret(c.stackCount) or c.itemID ~= id then return 1 end
	local bound = c.isBound
	if M.IsSecret(bound) then bound = true end
	return c.stackCount or 1, bound
end

local function OnTooltip(tt, id, link)
	if not Mod.db.dica or M.IsSecret(id) then return end
	if M.IsSecret(link) then link = nil end
	-- receitas mostram dois itens na mesma dica: o link tem que ser deste
	if link and tonumber(link:match("item:(%d+)")) ~= id then link = nil end
	local price, seen, gone = Lookup(id, link)
	if not price then return end
	local age = function(min) return Mod.db.idade and ("  |cff999999" .. Age(min) .. "|r") or "" end
	local title = M.COLOR .. T("Leilão") .. "|r"
	local ageMinutes = Now() - math.max(seen, gone)
	if ageMinutes < 0 or ageMinutes >= MAX_AGE then
		tt:AddLine(T("Preço desatualizado. Consulte o item no leilão."), 0.7, 0.7, 0.7)
	elseif gone > 0 then
		tt:AddLine(title .. ": |cff999999" .. T("nenhum à venda") .. "|r" .. age(gone), 1, 1, 1)
	elseif price > 0 then
		local each = T("cada")
		tt:AddDoubleLine(title .. " (" .. each .. ")" .. age(seen), M.Money(price), 1, 1, 1, 1, 1, 1)
		local ok, n, bound = pcall(StackOf, tt, id)
		if ok and n > 1 and Mod.db.pilha then
			tt:AddDoubleLine(title .. " (" .. T("pilha de %d"):format(n) .. ")", M.Money(price * n), 1, 1, 1, 1, 1, 1)
		end
		local name, _, _, _, _, _, _, _, _, _, vendor, _, _, bind = M.GetItemInfo(link or id)
		-- item vinculado não vai a leilão; sem os dados do item a conta sairia errada
		if Mod.db.lucro and name and not (ok and bound) and not NEVER[bind or 0] then
			local count = ok and n or 1
			local gain = M.AuctionGain(price * count, (vendor or 0) * count)
			local label = gain > 0 and "|cff40ff40" .. T("Lucro no leilão") or gain < 0 and "|cffff4040" .. T("Prejuízo no leilão") or T("Leilão e vendedor pagam igual")
			if count > 1 then label = label .. " (" .. T("pilha de %d"):format(count) .. ")" end
			tt:AddDoubleLine(label .. "|r", M.GainText(gain), 1, 1, 1, 1, 1, 1)
			if gain ~= 0 and gone <= seen then
				tt:AddLine(gain > 0 and T("Melhor vender no leilão") or T("Melhor vender no vendedor"), 0.7, 0.7, 0.7)
			end
		end
	end
	tt:Show()
end
Mod.OnTooltip = OnTooltip

---------------------------------------------------------------------------
-- Consultas
---------------------------------------------------------------------------
local driver, ui
local job             -- lista por consulta: { kind = "meus" | "paginas", ... }
local rep             -- varredura completa do jogo
local ours            -- a chamada que está saindo agora é nossa
local lastUser = -100 -- última consulta feita pelo jogador
local userWait        -- o jogador espera o resultado da busca dele
local stale = 0      -- respostas nossas que ainda chegam depois de interrompidas
local muted
local status = ""

function Mod.IsOpen() return open or false end
function Mod.Busy() return (rep or job) and true or false end

local LIST_EVENTS = { "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_ADDED", "AUCTION_HOUSE_BROWSE_FAILURE" }
-- enquanto a consulta é nossa, a lista da tela não recebe os resultados
local function Mute(on)
	local f = AuctionHouseFrame and AuctionHouseFrame.BrowseResultsFrame
	if not f or (muted or false) == on then return end
	muted = on
	for _, ev in ipairs(LIST_EVENTS) do
		if on then pcall(f.UnregisterEvent, f, ev) else pcall(f.RegisterEvent, f, ev) end
	end
end

local function Status(text)
	status = text or ""
	if Mod.UpdateUI then Mod.UpdateUI() end
end

local function Ours(name, ...)
	ours = true
	local ok = pcall(AH[name], ...)
	ours = false
	return ok
end

local function EndJob(text, now)
	job = nil
	Mod.RefreshGear()
	Status(text)
	if Mod.RefreshSell then C_Timer.After(0, Mod.RefreshSell) end
	-- no quadro seguinte: o evento que terminou a consulta ainda está sendo entregue
	if now then Mute(false) else C_Timer.After(0, function() if not job then Mute(false) end end) end
end

-- só classes com sufixo precisam do link; nil = ainda não sabe
local equip = {}
local function IsEquip(id)
	if equip[id] == nil then
		local fn = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
		local class
		if fn then class = select(6, fn(id)) end
		if not class then return nil end
		equip[id] = class == 2 or class == 4
	end
	return equip[id]
end

local function Collect()
	local keys, has = {}, {}
	local function Add(loc, link, id)
		if not link or not id then return end
		if NEVER[select(14, M.GetItemInfo(link)) or 0] then return end
		local ok, key = pcall(AH.GetItemKeyFromItem, loc)
		if not ok or not key or not key.itemID or key.itemID == 0 then key = AH.MakeItemKey(id) end
		Learn(link, key.itemSuffix or 0)
		local k = key.itemID .. ":" .. (key.itemLevel or 0) .. ":" .. (key.itemSuffix or 0)
		if not has[k] then has[k] = true; keys[#keys + 1] = key end
	end
	for _, bag in ipairs(M.BAGS) do
		for slot = 1, M.NumSlots(bag) do
			local info = M.ContainerInfo(bag, slot)
			if info and not info.isBound and not M.IsQuestItem(bag, slot) then
				Add(ItemLocation:CreateFromBagAndSlot(bag, slot), info.hyperlink, info.itemID)
			end
		end
	end
	if Mod.db.equipados then
		for slot = 1, 19 do
			local link = GetInventoryItemLink("player", slot)
			local id = link and tonumber(link:match("item:(%d+)"))
			if id then Add(ItemLocation:CreateFromEquipmentSlot(slot), link, id) end
		end
	end
	return keys
end
Mod.Collect = Collect

local BATCH = 50
local scanned = {}    -- chave -> minuto da última consulta (com o leilão aberto)
local RESCAN = 10      -- minutos até consultar o mesmo item de novo
local bagCheck         -- hora de conferir se há item novo nas bolsas
local function KeyID(k) return k.itemID .. ":" .. (k.itemLevel or 0) .. ":" .. (k.itemSuffix or 0) end

-- itens que ainda não foram consultados (ou já faz tempo)
local function NewKeys()
	local keys = {}
	for _, k in ipairs(Collect()) do
		local at = scanned[KeyID(k)]
		if not at or Now() - at >= RESCAN then keys[#keys + 1] = k end
	end
	return keys
end

-- manual: pelo botão; onlyNew: só o que falta; first: a consulta de abrir o leilão
function Mod.ScanMine(manual, onlyNew, first)
	if not open then return end
	if job then job.manual = job.manual or manual; return end
	local keys = onlyNew and NewKeys() or Collect()
	if #keys == 0 and onlyNew then return end
	if #keys == 0 then Status(T("nenhum item para consultar")) return end
	job = { kind = "meus", keys = keys, i = 0, tries = 0, manual = manual, first = first, found = 0 }
	Status(T("Meus itens: %d/%d"):format(0, #keys))
end

local function ScanPages()
	if job and job.kind == "meus" then EndJob("", true) end
	if job then return end
	job = { kind = "paginas", tries = 0, n = 0, pages = 0, manual = true, gear = {} }
	Status(T("Escaneando por páginas..."))
end

function Mod.CooldownLeft()
	return math.max(0, (MagraoDB.leilaoEspera or 0) + COOLDOWN - time())
end

function Mod.ScanAll()
	if not open or rep or (job and job.kind == "paginas") then return end
	local left = Mod.CooldownLeft()
	if left > 0 then
		M.Print("a varredura completa do jogo libera em %d min. Enquanto isso, escaneando por páginas.", math.ceil(left / 60))
		ScanPages()
		return
	end
	rep = { state = "fila", t = GetTime(), gear = {} }
	Status(T("Pedindo o leilão inteiro..."))
end

local function FinishRep(part)
	local r = rep
	rep = nil
	-- Só uma lista completa substitui anúncios antigos que já desapareceram.
	if not part and r.late and #r.late == 0 then wipe(place) end
	local n = r.seen and SaveAll(r.seen, part) or 0
	if part then Status(T("Cancelado")) else
		Mod.SaveGear(r.gear)
		Status(T("Pronto: %d itens"):format(n))
		M.Print("leilão escaneado: %d itens com preço.", n)
	end
end

function Mod.Cancel()
	if rep then FinishRep(true) end
	if job then EndJob(T("Cancelado"), true) end
end

local function Budget()
	if not debugprofilestop then
		local n = 0
		return function() n = n + 1; return n <= 250 end
	end
	local t0, n = debugprofilestop(), 0
	return function()
		n = n + 1
		return n <= 2000 and debugprofilestop() - t0 < 6
	end
end

-- lê um leilão da varredura; false = falta o link (o jogo ainda está carregando o item)
local function ReadRow(i)
	local _, _, count, _, _, _, _, _, _, buyout, _, _, _, _, _, sale, id = AH.GetReplicateItemInfo(i)
	if not M.IsSecret(sale) and sale == 1 then return true end
	if M.IsSecret(id) or M.IsSecret(buyout) or M.IsSecret(count) or not id or id <= 0 or not buyout or buyout <= 0 or not count or count <= 0 then return true end
	local sub = 0
	local gear = IsEquip(id)
	if gear == nil then return false end
	if gear then
		local link = AH.GetReplicateItemLink(i)
		if M.IsSecret(link) or not link then return false end
		sub = SubOf(link)
		Mod.RecordGear(rep.gear, id, sub, link, math.max(1, math.floor(buyout / count)))
	end
	Put(rep.seen, id, sub, math.max(1, math.floor(buyout / count)))
	return true
end

local function TickRep()
	local r, now = rep, GetTime()
	if r.state == "fila" then
		if AH.IsThrottledMessageSystemReady() then
			r.state, r.t = "espera", now
			MagraoDB.leilaoEspera = time()
			Ours("ReplicateItems")
		elseif now - r.t > 30 then
			rep = nil
			Status(T("O leilão não respondeu"))
		end
	elseif r.state == "espera" then
		if now - r.t > 30 then -- não veio nada: lê por páginas
			rep = nil
			M.Print("o jogo não liberou a varredura completa agora. Escaneando por páginas.")
			ScanPages()
		end
	elseif r.state == "lendo" then
		local more = Budget()
		while r.i < r.n and more() do
			if not ReadRow(r.i) then r.late[#r.late + 1] = r.i end
			r.i = r.i + 1
		end
		Status(T("Escaneando: %d%%"):format(math.floor(r.i / r.n * 100)))
		if r.i >= r.n then r.state, r.t, r.pass, r.j, r.left = "links", now, 0, 1, {} end
	elseif r.state == "links" then
		if #r.late == 0 or r.pass >= 5 then FinishRep() return end
		if r.j == 1 and now - r.t < 1 then return end
		local more = Budget()
		while r.j <= #r.late and more() do
			if not ReadRow(r.late[r.j]) then r.left[#r.left + 1] = r.late[r.j] end
			r.j = r.j + 1
		end
		if r.j > #r.late then r.late, r.left, r.j, r.pass, r.t = r.left, {}, 1, r.pass + 1, now end
	end
end

local function SendJob(now)
	local sorts = { { sortOrder = Enum.AuctionHouseSortOrder and Enum.AuctionHouseSortOrder.Price or 0, reverseSort = false } }
	Mute(true)
	job.sent, job.userAt = now, lastUser
	local ok
	if job.more then
		ok = Ours("RequestMoreBrowseResults")
	elseif job.kind == "meus" then
		job.batch = {}
		for k = job.i + 1, math.min(job.i + BATCH, #job.keys) do job.batch[#job.batch + 1] = job.keys[k] end
		job.seen = {}
		ok = Ours("SearchForItemKeys", job.batch, sorts)
	else
		ok = Ours("SendBrowseQuery", { searchString = "", sorts = sorts, filters = {}, itemClassFilters = {} })
	end
	if not ok then EndJob(T("O leilão não respondeu"), true) end
end

local function TickJob()
	local now = GetTime()
	if job.sent then
		if now - job.sent > 10 then
			job.sent, job.tries = nil, job.tries + 1
			if job.tries >= 3 then EndJob(T("O leilão não respondeu"), true) end
		end
		return
	end
	if not AH.IsThrottledMessageSystemReady() then return end
	-- a vez é do jogador: espera a busca dele chegar
	if now - lastUser < 1 then return end
	if userWait and now - userWait < 5 then return end
	-- ao abrir, a lista inicial do jogo pode ficar pela metade para sempre: espera um pouco e vai
	if job.first and now - lastUser > 3 then SendJob(now) return end
	-- com a lista dele pela metade, uma consulta nossa cortaria o "carregar mais"
	if not job.manual and not job.more and not AH.HasFullBrowseResults() and Mod.HasList() then return end
	SendJob(now)
end

-- o jogador tem uma lista na tela?
function Mod.HasList()
	local f = AuctionHouseFrame and AuctionHouseFrame.BrowseResultsFrame
	return f and f.browseResults and #f.browseResults > 0 or false
end

function Mod.Tick()
	if not open then return end
	if rep then TickRep() end
	if job then TickJob() end
	-- com o leilão aberto: item novo nas bolsas, ou preço que já ficou velho
	if bagCheck and GetTime() >= bagCheck then
		bagCheck = GetTime() + 60
		if Mod.db.aoAbrir and not rep then
			if job then bagCheck = GetTime() + 2 else Mod.ScanMine(nil, true) end
		end
	end
end

local function ReadResults(list)
	local seen = {}
	for _, r in ipairs(list or {}) do
		local k = r.itemKey
		if k and r.minPrice and r.minPrice > 0 and (r.totalQuantity or 0) > 0 then
			if job and job.kind == "paginas" and IsEquip(k.itemID) then
				local link = Mod.SampleLink(k)
				if not M.IsSecret(link) then
					if link then Learn(link, k.itemSuffix or 0) end
					Mod.RecordGear(job.gear, k.itemID, k.itemSuffix or 0, link, r.minPrice, k.itemLevel)
				end
			end
			Put(seen, k.itemID, k.itemSuffix or 0, r.minPrice)
			Mod.own[k.itemID .. ":" .. (k.itemSuffix or 0)] = r.containsOwnerItem == true or nil
		end
	end
	return seen
end

-- O resumo da busca não traz os dados de cada anúncio. Ao abrir um item
-- no Forever, use a lista detalhada do jogo, sem fazer consultas extras.
-- Mercadoria já vem por unidade. Item comum traz a compra da pilha inteira.
local function DetailPrice(key, commodity)
	if not open or M.IsSecret(key) then return end
	local id, sub
	if commodity then id, sub = key, 0
	elseif type(key) == "table" then id, sub = key.itemID, key.itemSuffix or 0 end
	if M.IsSecret(id) or M.IsSecret(sub) or not id or id <= 0 then return end
	local count, get, full
	if commodity then
		count, get, full = AH.GetNumCommoditySearchResults, AH.GetCommoditySearchResultInfo, AH.HasFullCommoditySearchResults
	else
		count, get, full = AH.GetNumItemSearchResults, AH.GetItemSearchResultInfo, AH.HasFullItemSearchResults
	end
	if not count or not get or not full or not full(key) then return end
	local best, own
	for i = 1, count(key) do
		local r = get(key, i)
		if not r or M.IsSecret(r.quantity) then return end
		local price = r.buyoutAmount
		if commodity then price = r.unitPrice end
		if M.IsSecret(price) then return end
		if price and price > 0 and r.quantity and r.quantity > 0 then
			if not commodity then price = math.max(1, math.floor(price / r.quantity)) end
			if not best or price < best then best = price end
			if not M.IsSecret(r.containsOwnerItem) and r.containsOwnerItem then own = true end
		end
	end
	Mod.own[id .. ":" .. sub] = own
	if best then Save(id, { [sub] = best }); Changed() else SaveGone(id, sub) end
end

local function OnResults(_, added)
	if not open then return end
	local list = added or AH.GetBrowseResults()
	local seen = ReadResults(list)
	if not (job and job.sent) then
		if stale > 0 then stale = stale - 1; return else userWait = nil end
		SaveAll(seen) -- a busca do próprio jogador também atualiza os preços
		return
	end
	job.sent, job.tries = nil, 0
	local full = AH.HasFullBrowseResults()
	if job.kind == "meus" then
		for id, subs in pairs(seen) do for sub, p in pairs(subs) do Put(job.seen, id, sub, p) end end
		if not full then job.more = true; return end
		job.more = nil
		for _, k in ipairs(job.batch) do
			scanned[KeyID(k)] = Now()
			local s = job.seen[k.itemID]
			if s and s[k.itemSuffix or 0] then
				job.found = job.found + 1
			elseif job.userAt == lastUser then
				SaveGone(k.itemID, k.itemSuffix or 0)
			end
		end
		SaveAll(job.seen)
		job.i = job.i + #job.batch
		Status(T("Meus itens: %d/%d"):format(math.min(job.i, #job.keys), #job.keys))
		if job.i >= #job.keys then EndJob(T("Meus itens: %d à venda"):format(job.found)) end
	else
		-- níveis diferentes do mesmo item podem vir em páginas diferentes
		job.seen = job.seen or {}
		for id, subs in pairs(seen) do
			for sub, p in pairs(subs) do Put(job.seen, id, sub, p); subs[sub] = job.seen[id][sub] end
		end
		if full then wipe(place); SaveAll(job.seen) else SaveAll(seen) end
		job.n, job.more, job.pages = job.n + #list, true, job.pages + 1
		Status(T("Escaneando: %d itens"):format(job.n))
		if full then
			local n = job.n
			Mod.SaveGear(job.gear)
			EndJob(T("Pronto: %d itens"):format(n))
			M.Print("leilão escaneado: %d itens com preço.", n)
		end
	end
end

-- consultas do jogador (ou de outro addon)
local function OnUserList()
	if ours or not open then return end
	lastUser, userWait = GetTime(), GetTime()
	if not job then return end
	if job.sent then stale = stale + 1 end
	if job.kind == "paginas" then
		EndJob(T("Parado pela sua busca"), true)
	else
		job.sent, job.more = nil, nil -- este grupo é refeito depois da busca dele
		Mute(false)
	end
end
local function OnUserOther()
	if not ours and open then lastUser = GetTime() end
end

---------------------------------------------------------------------------
-- Botões embaixo da janela do leilão
---------------------------------------------------------------------------
local function CreateUI()
	if ui or not AuctionHouseFrame then return end
	ui = CreateFrame("Frame", "MagraoLeilao", AuctionHouseFrame, "BackdropTemplate")
	ui:SetSize(654, 30)
	ui:SetPoint("TOPRIGHT", AuctionHouseFrame, "BOTTOMRIGHT", -4, 0)
	if ui.SetBackdrop then
		ui:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 10, insets = { left = 2, right = 2, top = 2, bottom = 2 } })
		ui:SetBackdropColor(0, 0, 0, 0.85)
	end
	ui.all = CreateFrame("Button", nil, ui, "UIPanelButtonTemplate")
	ui.all:SetSize(120, 22)
	ui.all:SetPoint("RIGHT", -5, 0)
	ui.all:SetScript("OnClick", function()
		PlaySound(856)
		if rep or (job and job.kind == "paginas") then Mod.Cancel() else Mod.ScanAll() end
	end)
	ui.all:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Escanear tudo"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Lê o leilão inteiro e guarda o preço de cada item."), 1, 1, 1, true)
		local left = Mod.CooldownLeft()
		if left > 0 then
			GameTooltip:AddLine(T("Varredura completa libera em %d min. Até lá, escaneia por páginas (a lista da busca para de carregar)."):format(math.ceil(left / 60)), 1, 0.5, 0.2, true)
		end
		GameTooltip:Show()
	end)
	ui.all:SetScript("OnLeave", function() GameTooltip:Hide() end)
	ui.mine = CreateFrame("Button", nil, ui, "UIPanelButtonTemplate")
	ui.mine:SetSize(100, 22)
	ui.mine:SetPoint("RIGHT", ui.all, "LEFT", -4, 0)
	ui.mine:SetText(T("Meus itens"))
	ui.mine:SetScript("OnClick", function() PlaySound(856); Mod.ScanMine(true) end)
	ui.cart = CreateFrame("Button", nil, ui, "UIPanelButtonTemplate")
	ui.cart:SetSize(90, 22)
	ui.cart:SetPoint("RIGHT", ui.mine, "LEFT", -4, 0)
	ui.cart:SetText(T("Carrinho"))
	ui.cart:SetScript("OnClick", function() PlaySound(856); if Mod.ToggleCart then Mod.ToggleCart() end end)
	ui.cart:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:AddLine(T("Carrinho"), 1, 0.82, 0)
		GameTooltip:AddLine(T("Junte o que quer comprar e compre em sequência, um clique por item, sempre o mais barato."), 1, 1, 1, true)
		GameTooltip:Show()
	end)
	ui.cart:SetScript("OnLeave", function() GameTooltip:Hide() end)
	ui.sell = CreateFrame("Button", nil, ui, "UIPanelButtonTemplate")
	ui.sell:SetSize(140, 22)
	ui.sell:SetPoint("RIGHT", ui.cart, "LEFT", -4, 0)
	ui.sell:SetText(T("Vender meus itens"))
	ui.sell:SetScript("OnClick", function() PlaySound(856); Mod.ToggleSell() end)
	ui.gear = CreateFrame("Button", nil, ui, "UIPanelButtonTemplate")
	ui.gear:SetSize(86, 22)
	ui.gear:SetPoint("RIGHT", ui.sell, "LEFT", -4, 0)
	ui.gear:SetText(T("Para mim"))
	ui.gear:SetScript("OnClick", function() PlaySound(856); Mod.ToggleGear() end)
	ui.text = ui:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	ui.text:SetPoint("LEFT", 8, 0)
	ui.text:SetPoint("RIGHT", ui.gear, "LEFT", -6, 0)
	ui.text:SetJustifyH("LEFT")
	M.OneLine(ui.text)
	Mod.ui = ui
end

-- a barra fica na mesma altura das abas do leilão (e outros addons põem abas ali): começa
-- depois da última. Se não sobrar lugar para os botões, desce para baixo delas.
local BAR, ROOM = 744, 664 -- largura cheia; mínimo para os cinco botões e o texto
function Mod.PlaceUI()
	local f = AuctionHouseFrame
	if not (ui and f) then return end
	local function Num(o, fn)
		local ok, v = pcall(function() return o[fn](o) end)
		return ok and type(v) == "number" and not M.IsSecret(v) and v or nil
	end
	local es = Num(f, "GetEffectiveScale") or 1
	local right, bottom = Num(f, "GetRight"), Num(f, "GetBottom")
	local last, low
	local tabs = {}
	for _, t in ipairs(type(f.Tabs) == "table" and f.Tabs or {}) do tabs[#tabs + 1] = t end
	for _, n in ipairs({ "BuyTab", "SellTab", "AuctionsTab" }) do if type(f[n]) == "table" then tabs[#tabs + 1] = f[n] end end
	for i = 1, 12 do local t = _G["AuctionHouseFrameTab" .. i]; if type(t) == "table" then tabs[#tabs + 1] = t end end
	for _, t in ipairs(tabs) do
		local ok, shown = pcall(function() return t:IsShown() end)
		if ok and shown and not M.IsSecret(shown) then
			local k = (Num(t, "GetEffectiveScale") or es) / es
			local r, b = Num(t, "GetRight"), Num(t, "GetBottom")
			if r and (not last or r * k > last) then last = r * k end
			if b and (not low or b * k < low) then low = b * k end
		end
	end
	local width, y = BAR, 0
	if right and last then
		local room = right - 4 - (last + 6)
		if room >= ROOM then width = math.min(BAR, room)
		elseif low and bottom then y = math.min(0, low - bottom - 2) end
	end
	ui:SetWidth(width)
	ui:ClearAllPoints()
	ui:SetPoint("TOPRIGHT", f, "BOTTOMRIGHT", -4, y)
end

function Mod.UpdateUI()
	if not ui then return end
	Mod.PlaceUI()
	ui:SetShown(Mod.db.botoes and true or false)
	ui.text:SetText(status)
	local scanning = rep or (job and job.kind == "paginas")
	ui.all:SetText(scanning and T("Cancelar") or T("Escanear tudo"))
	ui.mine:SetEnabled(not (job and job.kind == "paginas"))
end

function Mod:OnOptionChanged()
	Mod.UpdateUI()
	if Mod.RefreshSell then Mod.RefreshSell() end
end

---------------------------------------------------------------------------
-- Eventos
---------------------------------------------------------------------------
function Mod:OnLoad()
	AH = C_AuctionHouse
	MagraoDB.leilao = MagraoDB.leilao or {}
	MagraoDB.leilaoSufixos = MagraoDB.leilaoSufixos or {}
	Mod.data, Mod.alias = MagraoDB.leilao, MagraoDB.leilaoSufixos
	realm = Realm()
end

local function OnShow()
	open, lastUser, status, stale = true, -100, "", 0
	realm = Realm()
	-- leiloeiro neutro (goblin) tem preços próprios
	local faction = MyFaction()
	if UnitExists and UnitExists("npc") then
		local ok, f = pcall(UnitFactionGroup, "npc")
		if ok and not M.IsSecret(f) and (f == nil or f == "Neutral") then faction = "Neutral" end
	end
	market, place = faction, Store(faction, true)
	Mod.placeName = realm .. "-" .. faction
	wipe(Mod.own)
	wipe(scanned)
	bagCheck = nil
	-- janela carregada sob demanda: espera o jogo terminar de abrir
	C_Timer.After(0.2, function()
		if not open then return end
		CreateUI()
		if Mod.db.aoAbrir and not job then Mod.ScanMine(nil, nil, true) end
		bagCheck = GetTime() + 60
		Mod.UpdateUI()
	end)
	driver:Show()
end

local function OnClose()
	if not open then return end
	if rep then FinishRep(true) end
	job, userWait = nil, nil
	Mute(false)
	status = ""
	Mod.UpdateUI()
	open = false
	place = Store(MyFaction(), true)
	Changed()
	driver:Hide()
end

function Mod:OnLogin()
	realm = Realm()
	place = Store(MyFaction(), true)
	M:OnItemTooltip(OnTooltip)
	if not AH then return end
	driver = CreateFrame("Frame")
	driver:Hide()
	driver:SetScript("OnUpdate", function() Mod.Tick() end)
	for _, n in ipairs({ "SendBrowseQuery", "SearchForFavorites", "SearchForItemKeys", "RequestMoreBrowseResults" }) do
		if AH[n] then hooksecurefunc(AH, n, OnUserList) end
	end
	for _, n in ipairs({ "SendSearchQuery", "SendSellSearchQuery", "QueryOwnedAuctions", "QueryBids" }) do
		if AH[n] then hooksecurefunc(AH, n, OnUserOther) end
	end
	-- outro addon pediu a varredura completa: a espera de 15 min é a mesma
	if AH.ReplicateItems then
		hooksecurefunc(AH, "ReplicateItems", function() if not ours then MagraoDB.leilaoEspera = time() end end)
	end
	M:On("AUCTION_HOUSE_SHOW", OnShow)
	M:On("AUCTION_HOUSE_CLOSED", OnClose)
	M:On("COMMODITY_SEARCH_RESULTS_UPDATED", function(_, id) DetailPrice(id, true) end)
	M:On("ITEM_SEARCH_RESULTS_UPDATED", function(_, key) DetailPrice(key, false) end)
	M:On("BAG_UPDATE_DELAYED", function()
		if open and bagCheck then bagCheck = GetTime() + 1 end
	end)
	M:On("AUCTION_HOUSE_BROWSE_RESULTS_UPDATED", function() OnResults() end)
	M:On("AUCTION_HOUSE_BROWSE_RESULTS_ADDED", function(_, list) OnResults(nil, list or {}) end)
	M:On("AUCTION_HOUSE_BROWSE_FAILURE", function()
		userWait = nil
		if job and job.sent then
			job.sent, job.tries = nil, job.tries + 1
			if job.tries >= 3 then EndJob(T("O leilão não respondeu")) end
		end
	end)
	M:On("REPLICATE_ITEM_LIST_UPDATE", function()
		if not (rep and rep.state == "espera") then return end
		local n = AH.GetNumReplicateItems() or 0
		if n > 0 then rep.state, rep.n, rep.i, rep.seen, rep.late = "lendo", n, 0, {}, {} end
	end)
end

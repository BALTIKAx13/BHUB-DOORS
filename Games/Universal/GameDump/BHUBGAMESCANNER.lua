local CFG = {
	MAX_DEPTH       = 600,    -- макс. глубина дерева
	MAX_PER_PARENT  = 6000,   -- макс. детей на одного родителя (дальше note-узел)
	SHOW_ATTRIBUTES = true,  -- GetAttributes()
	SHOW_VALUES     = true,  -- Value у StringValue/IntValue/...
	SHOW_TEXT       = true,  -- Text у TextLabel/TextButton/TextBox
	SHOW_HUMANOID   = true,  -- Health/WalkSpeed у хуманоидов
}

local SERVICES = {
	"Workspace", "ReplicatedStorage", "ReplicatedFirst", "Lighting",
	"StarterGui", "StarterPack", "StarterPlayer", "Players",
	"Teams", "SoundService", "MaterialService", "TextChatService",
}


local function jsonStr(s)
	return '"' .. tostring(s):gsub('[%z\1-\31\\"]', function(c)
		if c == '"' then return '\\"' end
		if c == '\\' then return '\\\\' end
		if c == '\n' then return '\\n' end
		if c == '\r' then return '\\r' end
		if c == '\t' then return '\\t' end
		return string.format('\\u%04x', string.byte(c))
	end) .. '"'
end

local jsonEncode
jsonEncode = function(v)
	local t = type(v)
	if t == "nil" then
		return "null"
	elseif t == "boolean" or t == "number" then
		if t == "number" and (v ~= v or v == math.huge or v == -math.huge) then
			return jsonStr(tostring(v)) -- inf/nan не валидны в JSON
		end
		return tostring(v)
	elseif t == "string" then
		return jsonStr(v)
	elseif t == "table" then
		-- массив или объект?
		local n = 0
		local isArr = true
		for k in pairs(v) do
			n = n + 1
			if type(k) ~= "number" then isArr = false break end
		end
		if isArr and n == #v and n > 0 then
			local parts = {}
			for i = 1, n do parts[i] = jsonEncode(v[i]) end
			return "[" .. table.concat(parts, ",") .. "]"
		else
			local parts = {}
			for k, val in pairs(v) do
				parts[#parts + 1] = jsonStr(k) .. ":" .. jsonEncode(val)
			end
			return "{" .. table.concat(parts, ",") .. "}"
		end
	else
		-- Color3, Vector3 и прочие userdata/типы -> строка
		return jsonStr(tostring(v))
	end
end


local remotes = {}
local prompts = {}
local clickers = {}
local classCount = {}
local total = 0

local function safeStr(v)
	local ok, s = pcall(tostring, v)
	if not ok then return nil end
	if type(s) ~= "string" then return nil end
	return s
end

local function extras(inst, cls, node)
	if CFG.SHOW_VALUES and cls:sub(-5) == "Value" then
		local ok, v = pcall(function() return inst.Value end)
		if ok and v ~= nil and type(v) ~= "userdata" and type(v) ~= "table" then
			node.value = safeStr(v) or v
		elseif ok and v ~= nil then
			node.value = safeStr(v)
		end
	end

	if cls == "ProximityPrompt" then
		local p = {}
		local ok, at = pcall(function() return inst.ActionText end)
		local ok2, ot = pcall(function() return inst.ObjectText end)
		local ok3, hd = pcall(function() return inst.HoldDuration end)
		local ok4, md = pcall(function() return inst.MaxActivationDistance end)
		if ok and type(at) == "string" and at ~= "" then p.action = at end
		if ok2 and type(ot) == "string" and ot ~= "" then p.object = ot end
		if ok3 and type(hd) == "number" then p.hold = hd end
		if ok4 and type(md) == "number" then p.maxDist = md end
		if next(p) then node.prompt = p end
	end

	if CFG.SHOW_TEXT and (cls == "TextLabel" or cls == "TextButton" or cls == "TextBox") then
		local ok, t = pcall(function() return inst.Text end)
		if ok and type(t) == "string" and t ~= "" then
			if #t > 120 then t = t:sub(1, 120) .. "…" end
			node.text = t
		end
	end

	if CFG.SHOW_HUMANOID and cls == "Humanoid" then
		local h = {}
		local ok, hp = pcall(function() return inst.Health end)
		local ok2, ws = pcall(function() return inst.WalkSpeed end)
		local ok3, mhp = pcall(function() return inst.MaxHealth end)
		if ok and type(hp) == "number" then h.hp = hp end
		if ok3 and type(mhp) == "number" then h.maxHp = mhp end
		if ok2 and type(ws) == "number" then h.ws = ws end
		if next(h) then node.humanoid = h end
	end

	if CFG.SHOW_ATTRIBUTES then
		local ok, attrs = pcall(function() return inst:GetAttributes() end)
		if ok and type(attrs) == "table" and next(attrs) then
			local a = {}
			for k, v in pairs(attrs) do
				if type(v) == "number" or type(v) == "boolean" then
					a[k] = v
				else
					a[k] = safeStr(v) or "?"
				end
			end
			node.attrs = a
		end
	end
end

local function fullPath(inst)
	local ok, p = pcall(function()
		local parts = {}
		local cur = inst
		while cur and cur ~= game do
			local nm = cur.Name
			if type(nm) ~= "string" then nm = "?" end
			table.insert(parts, 1, nm)
			cur = cur.Parent
		end
		return table.concat(parts, ".")
	end)
	return ok and p or "?"
end

local function scan(inst)
	total = total + 1
	local cls = "?"
	pcall(function() cls = inst.ClassName end)
	if type(cls) ~= "string" then cls = "?" end
	classCount[cls] = (classCount[cls] or 0) + 1

	local nm = "?"
	pcall(function() nm = inst.Name end)
	if type(nm) ~= "string" then nm = "?" end

	local node = { name = nm, class = cls }
	extras(inst, cls, node)

	if cls == "RemoteEvent" or cls == "RemoteFunction" or cls == "BindableEvent"
		or cls == "BindableFunction" or cls == "UnreliableRemoteEvent" then
		remotes[#remotes + 1] = { path = fullPath(inst), class = cls }
	end
	if cls == "ProximityPrompt" then
		prompts[#prompts + 1] = { path = fullPath(inst), action = node.prompt and node.prompt.action, object = node.prompt and node.prompt.object, hold = node.prompt and node.prompt.hold }
	end
	if cls == "ClickDetector" then
		clickers[#clickers + 1] = fullPath(inst)
	end

	return node
end

local function scanTree(inst, depth)
	local node = scan(inst)

	if depth >= CFG.MAX_DEPTH then
		node.note = "max depth"
		return node
	end

	local ok, children = pcall(function() return inst:GetChildren() end)
	if not ok or type(children) ~= "table" or #children == 0 then
		return node
	end

	table.sort(children, function(a, b)
		local _, an = pcall(function() return a.Name end)
		local _, bn = pcall(function() return b.Name end)
		return tostring(an) < tostring(bn)
	end)

	node.children = {}
	local n = #children
	local limit = math.min(n, CFG.MAX_PER_PARENT)
	for i = 1, limit do
		local okc, childNode = pcall(scanTree, children[i], depth + 1)
		if okc and type(childNode) == "table" then
			node.children[#node.children + 1] = childNode
		else
			node.children[#node.children + 1] = { name = "<scan error>", class = "?" }
		end
	end
	if n > limit then
		node.children[#node.children + 1] = { name = "... +" .. (n - limit) .. " more", class = "Note" }
	end
	return node
end


local dump = { scanner = "BHUB Game Scanner v2", services = {}, remotes = {}, prompts = {}, clickDetectors = {}, classStats = {}, totals = {} }

pcall(function() dump.gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name end)
pcall(function() dump.placeId = game.PlaceId end)
pcall(function() dump.jobId = game.JobId end)
pcall(function() dump.player = game:GetService("Players").LocalPlayer.Name end)
pcall(function() dump.date = os.date("%Y-%m-%d %H:%M:%S") end)

for _, svcName in ipairs(SERVICES) do
	local ok, svc = pcall(function() return game:GetService(svcName) end)
	if ok and svc then
		print("[BHUB SCANNER] Сканирую " .. svcName .. "...")
		local oks, tree = pcall(scanTree, svc, 0)
		if oks and type(tree) == "table" then
			dump.services[#dump.services + 1] = tree
		end
	end
end

pcall(function()
	local lp = game:GetService("Players").LocalPlayer
	if lp.Character then
		dump.services[#dump.services + 1] = scanTree(lp.Character, 0)
	end
	local bp = lp:FindFirstChild("Backpack")
	if bp then
		dump.services[#dump.services + 1] = scanTree(bp, 0)
	end
	local pg = lp:FindFirstChild("PlayerGui")
	if pg then
		dump.services[#dump.services + 1] = scanTree(pg, 0)
	end
end)

dump.remotes = remotes
dump.prompts = prompts
dump.clickDetectors = clickers

local stats = {}
for cls, cnt in pairs(classCount) do stats[#stats + 1] = { class = cls, count = cnt } end
table.sort(stats, function(a, b) return a.count > b.count end)
dump.classStats = stats
dump.totals = { instances = total, remotes = #remotes, prompts = #prompts, clickDetectors = #clickers }


local placeId = "unknown"
pcall(function() placeId = tostring(game.PlaceId) end)

local base = "BHUB rework"
local dir = base .. "/Games/GameDump/" .. placeId
pcall(function()
	makefolder(base)
	makefolder(base .. "/Games")
	makefolder(base .. "/Games/GameDump")
	makefolder(dir)
end)

local outPath = dir .. "/dump.json"
local json = jsonEncode(dump)
writefile(outPath, json)

print("[BHUB SCANNER] Готово! Инстансов: " .. total .. " | Ремоутов: " .. #remotes .. " | Промптов: " .. #prompts)
print("[BHUB SCANNER] Файл: " .. outPath .. " (" .. #json .. " байт)")
print("[BHUB SCANNER] Забери файл из папки workspace executor'а.")
print("[BHUB] ty for use")

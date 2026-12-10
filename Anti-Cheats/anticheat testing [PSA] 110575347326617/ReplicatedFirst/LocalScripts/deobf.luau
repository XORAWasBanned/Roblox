-- PSA_ID(code) is a global from outside this file. It turns a detection code into the real report id.
--
-- Detection codes:
--  1  heartbeat / ping       2  bad asset already loaded    3  flagged service exists
--  8  object leak (3 times)  13 tracked thread is dead      14 _G / shared exists
--  15 C function changed     16 hook found by call depth    17 Idled connection disconnected
--  18 wrong stack depth in __tostring

local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- hidden remote: unparented, only parented for a moment while firing
local remote = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("RemoteEvent")
remote.Parent = nil

local flaggedAssets = {
	"rbxassetid://5034718129", "rbxassetid://5642310344", "rbxassetid://5642383285",
	"rbxassetid://5034718180", "rbxassetid://5054663650", "rbxassetid://5034768003",
	"rbxassetid://1427967925", "rbxassetid://5060023708", "rbxassetid://5448127505",
	"rbxassetid://6234266378", "rbxassetid://6401617475", "rbxassetid://6425281788",
	"rbxassetid://1281023007", "rbxassetid://1072518406", "rbxassetid://1072518502",
	"rbxassetid://2764171053", "rbxassetid://6578871732", "rbxassetid://6578933307",
	"rbxassetid://6579106223",
}

local flaggedServices = { "VirtualUser", "UGCValidationService", "VirtualInputManager", "EncodingService" }

----------------------------------------------------------------------
-- packet + send
----------------------------------------------------------------------
local seq, lastFlag, lastValue = 0, 0, 0

-- 7 bytes: [0] flag, [1..4] value + seq, [5] seq, [6] preferred input type
local function buildPacket(flag, value)
	local buf = buffer.create(7)
	flag = flag or lastFlag
	value = value or lastValue
	buffer.writeu8(buf, 0, flag)
	buffer.writeu32(buf, 1, value + seq)
	buffer.writeu8(buf, 5, seq)
	buffer.writeu8(buf, 6, UserInputService.PreferredInput.Value)
	lastFlag = flag and 0 or 0 -- see note below
	lastValue = value
	seq = (seq + 1) % 256
	return buf
end

local function send(packet, ...)
	remote.Parent = Players -- as decompiled
	remote:FireServer(packet, ...)
	remote.Parent = nil
end

local function report(code)
	send(buildPacket(), PSA_ID(code))
end

----------------------------------------------------------------------
-- listen without :Connect (so getconnections can't see it)
-- each listener is a thread: signal:Wait() -> spawn handler
-- scanner later checks that every thread is still "suspended"
----------------------------------------------------------------------
local threads = {}

local function listen(signal, handler)
	local thread = task.spawn(function()
		while true do
			task.spawn(handler, signal:Wait())
		end
	end)
	table.insert(threads, thread)
end

----------------------------------------------------------------------
-- C function fingerprints
----------------------------------------------------------------------
-- run fn, and return the function that threw the error
local function getErroringFunction(fn)
	local found
	xpcall(fn, function()
		found = debug.info(2, "f")
	end)
	return found
end

local function getFingerprints()
	local gameIndex = getErroringFunction(function() return game._ end)
	local gameIndex2 = getErroringFunction(function() local g = game; g._(g) end)
	local gameNewIndex = getErroringFunction(function() game._ = nil end)

	return {
		[buffer.create] = '["[C]",-1,"create",0,true]',
		[CFrame.new] = '["[C]",-1,"new",0,true]',
		[coroutine.status] = '["[C]",-1,"status",0,true]',
		[coroutine.wrap] = '["[C]",-1,"wrap",0,true]',
		[debug.info] = '["[C]",-1,"info",0,true]',
		[debug.traceback] = '["[C]",-1,"traceback",0,true]',
		[gameIndex] = '["[C]",-1,"",0,true]',
		[gameIndex2] = '["[C]",-1,"",0,true]',
		[gameNewIndex] = '["[C]",-1,"",0,true]',
		[getfenv] = '["[C]",-1,"getfenv",0,true]',
		[Instance.new] = '["[C]",-1,"new",0,true]',
		[os.clock] = '["[C]",-1,"clock",0,true]',
		[pcall] = '["[C]",-1,"pcall",0,true]',
	}
end

-- wrap each function 19995 times. Roblox call limit is ~20000.
-- A hooked function adds frames -> "stack overflow" when called.
local guards = {}
for fn, expected in getFingerprints() do
	local deep = fn
	for _ = 1, 19995 do
		local inner = deep
		deep = function(...)
			local r = table.pack(inner(...)) -- not a tail call on purpose
			return table.unpack(r, 1, r.n)
		end
	end
	guards[fn] = { deep, expected }
end

----------------------------------------------------------------------
-- listeners
----------------------------------------------------------------------
for _, id in flaggedAssets do
	listen(ContentProvider:GetAssetFetchStatusChangedSignal(id), function(status)
		if status == Enum.AssetFetchStatus.Success then
			report(2)
		end
	end)
end

listen(game.ServiceAdded, function(service)
	if table.find(flaggedServices, service.Name) then
		report(3)
	end
end)

-- empty Idled connection, scanner checks it stays connected
local idledConnections = { LocalPlayer.Idled:Connect(function() end) }

local honeypot = Instance.new("BindableEvent")

----------------------------------------------------------------------
-- main scanner, runs about once per second
----------------------------------------------------------------------
task.spawn(function()
	local work = 0

	while true do
		-- 1) bad assets already loaded
		for _, id in flaggedAssets do
			work += #id
			if ContentProvider:GetAssetFetchStatus(id) == Enum.AssetFetchStatus.Success then
				report(2)
			end
		end

		-- 2) bad services exist
		for _, name in flaggedServices do
			work += #name
			if game:FindService(name) then
				report(3)
			end
		end

		-- 3) listener threads still alive
		for _, thread in threads do
			work += 1
			if coroutine.status(thread) ~= "suspended" then
				report(13)
			end
		end

		-- 4) as decompiled: reports if _G or shared is truthy (CHECK THIS)
		if _G or shared then
			report(14)
		end

		-- 5) C function checks
		local fresh = getFingerprints()
		for fn, entry in guards do
			local wrapped, expected = entry[1], entry[2]
			work += #expected

			if expected ~= fresh[fn]
				or expected ~= HttpService:JSONEncode({ debug.info(fn, "slna") }) then
				report(15)
			end

			local ok, err = pcall(wrapped)
			if not ok and string.find(err, "stack overflow", 1, true) then
				report(16)
			end
		end

		-- 6) Idled connection still connected
		for _, conn in idledConnections do
			work += 1
			if not conn.Connected then
				report(17)
			end
		end

		-- 7) honeypot: table with a proxy key. If a spy tool tostring()s it,
		--    stack depth must be exactly 5 levels.
		local proxy = newproxy(true)
		local mt = getmetatable(proxy)
		mt.__tostring = function()
			work += 1
			if debug.info(6, "f") or not debug.info(5, "f") then
				report(18)
			end
			return ""
		end
		mt.__metatable = false -- as decompiled, probably meant __metatable
		honeypot:Fire({ [proxy] = {} })

		-- 8) heartbeat
		send(buildPacket(0, work), PSA_ID(1))

		task.wait(1)
	end
end)

----------------------------------------------------------------------
-- leak scanner: canary objects + other players' Humanoids
-- put them in a weak table, drop strong refs, wait for GC.
-- if object is still alive, someone else holds a reference.
----------------------------------------------------------------------
local function watch(state, list, holder)
	state.active += 1

	local weak = setmetatable({ list, holder[1] }, { __mode = "v", __metatable = false })
	holder[1] = nil
	list = nil

	while weak[1] do -- wait until the list is collected
		task.wait()
	end
	task.wait(0.5)

	if #weak ~= 0 then
		state.leaks += 1
	end
	state.active -= 1
end

local function leakScan(state)
	local list = {
		UserSettings(),
		Instance.new("LocalScript", game),
		Instance.new("LocalScript", Players),
	}

	for _, player in Players:GetPlayers() do
		if player ~= LocalPlayer and player.Character then
			local hum = player.Character:FindFirstChild("Humanoid")
			if hum then
				table.insert(list, hum)
			end
		end
	end

	for _, obj in list do
		task.spawn(watch, state, list, { obj })
	end

	table.clear(list)
	list = nil
end

task.spawn(function()
	local strikes = 0

	while true do
		local state = { active = 0, leaks = 0 }
		leakScan(state)

		repeat task.wait() until state.active == 0

		if state.leaks == 0 then
			strikes = 0
		else
			strikes += 1
			if strikes == 3 then
				report(8)
			end
		end

		send(buildPacket(1, 0), PSA_ID(1))

		game.LocalScript:Destroy()
		Players.LocalScript:Destroy()
		task.wait(1)
	end
end)

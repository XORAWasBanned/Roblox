print("PritiotAC")

local function log(...)
	print("[Pritiot]:", ...)
end

local Bait = script.Parent:WaitForChild("Bait")
local staticContent = script.Parent:WaitForChild("static_content")
local LocalPlayer = game:GetService("Players").LocalPlayer
local Handshake = game:GetService("ReplicatedStorage"):WaitForChild("Handshake")
local HandshakeFunction = Handshake:WaitForChild("RemoteFunction")
Handshake:WaitForChild("RemoteEvent")

local ContentProvider = game:GetService("ContentProvider")
local UserData = Handshake:WaitForChild("UserData")

local MAX_WALKSPEED = script:GetAttribute("MaxWalKSpeed") or 75
local ANTI_ASSET_ID = script:GetAttribute("AntiAssetId") or false
local ANTI_CUSTOM_ASSET = script:GetAttribute("AntiCustomAsset") or false
local ANTI_HOOK = script:GetAttribute("AntiHook") or false
local LUARMOR_DETECTION = script:GetAttribute("LuarmorDetection")

-- clear attributes so clients can't read the config
for name in next, script:GetAttributes() do
	script:SetAttribute(name, nil)
end

staticContent.Name = "static_content_" .. string.rep("", 0)
	.. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9))
	.. tostring(math.random(0, 9)) .. tostring(math.random(0, 9)) .. tostring(math.random(0, 9))
	.. tostring(math.random(0, 9))

log("Compiling Modules")

local wrap = coroutine.wrap
local preloadModule = staticContent:WaitForChild("preload")
local preload = require(preloadModule)
local HashLib = preload.HashLib

getfenv().LPH_NO_VIRTUALIZE = getfenv().LPH_NO_VIRTUALIZE or function(fn)
	return fn
end

preloadModule.Name = preload.Randomization["Character\000"]()
Handshake.Name = preload.Randomization["Byte\000"]()
getfenv().script.Parent = nil
getfenv().script = Bait
script = Bait

----------------------------------------------------------------------
-- detection state
-- "clean" state: stateValue == stateSeed, flagCount == 0, reason == "",
--                flagMark == 2, flagFn is a Lua function
-- flag() breaks all of these. The handshake checks them all.
----------------------------------------------------------------------
local stateValue = math.random(1, 1000)
local flagCount = 0
local reason = ""
local stateSeed = math.random(1, 1000)
local flagMark = 2
local flagFn = function() end

local function flag(why)
	stateValue = stateSeed
	flagFn = coroutine.wrap(function() end)
	flagCount = 1
	flagMark = 1
	reason = why
end

-- proxy that answers every metamethod with a function that sets the state
-- as if "not detected"; it is passed to C functions as a probe argument
local probe = newproxy(true)
local errorSeen = false -- set by ScriptContext.Error watcher

local probeHandler = coroutine.wrap(function()
	stateValue = stateSeed
	flagMark = 1
	flagCount = 1
	reason = "idk"
	flagFn = coroutine.wrap(function() end)
	return false, "not detect"
end)

do
	local probeMeta = getmetatable(probe)
	for _, name in ipairs({
		"__index", "__newindex", "__call", "__concat", "__unm", "__add", "__sub",
		"__mul", "__div", "__idiv", "__mod", "__pow", "__tostring", "__eq",
		"__lt", "__le", "__len", "__iter",
	}) do
		probeMeta[name] = probeHandler
	end
	probeMeta.__metatable = probeHandler
end

if stateValue == stateSeed then
	stateValue = -12938 + math.random(1, 100)
end

----------------------------------------------------------------------
-- executor detection: any module table in preload with __not_static
----------------------------------------------------------------------
task.spawn(function()
	while true do
		task.wait()
		for _, module in next, preload do
			task.wait()
			if rawget(module, "__not_static") then
				flag("Executor detected #2")
			end
		end
	end
end)

log("Reading Configuration")

----------------------------------------------------------------------
-- walkspeed + __index spoof checks
----------------------------------------------------------------------
task.spawn(function()
	local decoy = Instance.new("Humanoid", game:GetService("ScriptContext"))
	decoy.WalkSpeed = 1000

	local humanoid
	LocalPlayer.CharacterAdded:Connect(function(character)
		humanoid = character:WaitForChild("Humanoid")
	end)

	while true do
		task.wait()

		if LocalPlayer.Character and humanoid then
			local walkSpeed = humanoid.WalkSpeed

			if decoy.WalkSpeed ~= 1000 then
				flag("Invalid __index")
			end

			if MAX_WALKSPEED < walkSpeed then
				flag("Speed too high")
			end

			task.wait()

			-- pick a random non-Humanoid instance. If it has a numeric
			-- WalkSpeed, __index is being spoofed.
			local function indexSpoofCheck()
				local descendants = workspace:GetDescendants()
				local pick = descendants[math.random(1, #descendants)]

				if pick.ClassName == "Humanoid" then
					repeat
						task.wait()
						pick = descendants[math.random(1, #descendants)]
					until pick.ClassName ~= "Humanoid"
				end

				local speed = pick.WalkSpeed
				if not speed or typeof(speed) ~= "number" then
					return
				end

				flag("invalid __index response")
			end

			pcall(indexSpoofCheck)
		end
	end
end)

----------------------------------------------------------------------
-- flagged asset ids (Dex, Infinite Yield, etc.)
----------------------------------------------------------------------
if ANTI_ASSET_ID then
	task.spawn(function()
		local badAssets = {
			"rbxassetid://5147695474", "rbxassetid://5054663650", "rbxassetid://5147488658",
			"rbxassetid://129697930", "rbxassetid://4911962991", "rbxassetid://5147488592",
			"rbxassetid://4113050383", "rbxassetid://1352543873", "rbxassetid://2406617031",
			"rbxassetid://6234691350", "rbxassetid://3523243755", "rbxassetid://1204397029",
			"rbxassetid://4908465318", "rbxassetid://5642383285", "rbxassetid://6579106223",
			"rbxassetid://6579106223", "rbxassetid://6578933307", "rbxassetid://1072518406",
			"rbxassetid://5034718129", "rbxassetid://5642310344", "rbxassetid://5642383285",
			"rbxassetid://5642383285", "rbxassetid://11389137937", "rbxassetid://5042114982",
			"rbxassetid://6065821980", "rbxassetid://6065821086", "rbxassetid://6065821596",
			"rbxassetid://6065775281", "rbxassetid://6065775281", "rbxassetid://6065821596",
			"rbxassetid://9968344227", "rbxassetid://9968344105",
			"rbxassetid://infiniteyield/assets/logo.png",
			"rbxassetid://infiniteyield/assets/pin.png",
			"rbxassetid://infiniteyield/assets/editkeybinds.png",
		}
		local GetAssetFetchStatus = ContentProvider.GetAssetFetchStatus

		while true do
			local function scan()
				for _, assetId in next, badAssets do
					-- probe is passed as an extra arg on purpose
					local ok, status = pcall(GetAssetFetchStatus, ContentProvider, assetId, probe)
					if ok then
						if status == Enum.AssetFetchStatus.Success then
							flag("invalid assetid")
						end
					else
						flag("invalid calling")
					end
				end
				task.wait(1)
			end

			if not pcall(scan) then
				flag("an error while trying to check asset #2")
			end
		end
	end)
end

----------------------------------------------------------------------
-- custom asset sources: only known rbxasset:// folders allowed
----------------------------------------------------------------------
if ANTI_CUSTOM_ASSET then
	task.spawn(function()
		local allowedFolders = {
			["fonts\000"] = true, ["sounds\000"] = true, ["LuaPackages\000"] = true,
			["textures\000"] = true, ["configs\000"] = true, ["avatar\000"] = true,
			["models\000"] = true, ["sky\000"] = true, ["places\000"] = true,
			["translations\000"] = true, ["terrain\000"] = true,
			["shared_compression_dictionaries\000"] = true, ["pc\000"] = true,
		}
		local sha512_256 = HashLib["sha512_256\000"]

		-- second copy as hashes, so a patched table is caught
		local allowedHashes = {}
		for folder in next, table.clone(allowedFolders) do
			allowedHashes[sha512_256(folder) .. "\000"] = true
		end

		table.freeze(allowedHashes)
		table.freeze(allowedFolders)

		local lowCountStrikes = 0
		local ranOnce = false
		local IsLoaded = game.IsLoaded
		local PreloadAsync = ContentProvider.PreloadAsync

		while true do
			local function scan()
				local assets = {}
				local sawNonString = 1

				local function onAsset(asset)
					if typeof(asset) ~= "string" then
						sawNonString = 2
					end
					table.insert(assets, tostring(asset))
				end

				pcall(PreloadAsync, ContentProvider, { game }, onAsset)
				task.wait(1.25)

				-- PreloadAsync should list a lot of assets. Too few = hooked.
				if ranOnce and IsLoaded(game) and (#assets < 250 or sawNonString == 2) then
					if lowCountStrikes > 5 then
						flag("Invalid asset source #2")
					end
					lowCountStrikes += 1
				end

				for i, asset in next, assets do
					if string.sub(asset, 0, 9) == "rbxasset:" then
						local parts = string.split(asset, "/")
						local folder = parts[3]

						if #parts <= 3 then
							flag("Invalid asset source")
						elseif not folder
							or not allowedFolders[folder .. "\000"]
							or not allowedHashes[sha512_256(folder .. "\000") .. "\000"] then
							flag("Invalid asset source")
						end
					end

					if i % 50 == 1 then
						task.wait()
					end

					ranOnce = true
				end

				task.wait(5)
				table.clear(assets)
			end

			if not pcall(scan) then
				flag("an error while trying to check asset")
			end
		end
	end)
end

----------------------------------------------------------------------
-- hook detection
----------------------------------------------------------------------
if ANTI_HOOK then
	-- count how deep the stack already is (getfenv(i) errors past the top)
	local function stackDepth()
		local depth = 1
		for i = 1, 100 do
			if not pcall(getfenv, i) then
				break
			end
			depth += 1
		end
		return depth
	end

	-- wrap fn in ~200 coroutines. A clean C function survives. A hooked one
	-- adds frames and overflows.
	local function coroutineOverflowCheck(fn, ...)
		local layers = 200 - stackDepth()
		local wrapped = fn

		for i = 0, layers do
			local inner = wrapped
			wrapped = coroutine.wrap(function(...)
				return inner(...)
			end)

			if i % 25 == 1 then
				task.wait()
			end
		end

		local _, result = pcall(wrapped, ...)
		return string.find(tostring(result), "overflow", 1, true)
	end

	-- same idea with plain Lua closures, up to the ~20000 call limit
	local function closureOverflowCheck(fn, ...)
		local layers = 19998 - stackDepth()
		local wrapped = fn

		for i = 0, layers do
			local inner = wrapped
			wrapped = function(...)
				return inner(...)
			end

			if i % 500 == 1 then
				task.wait()
			end
		end

		local _, result = pcall(wrapped, ...)
		return string.find(tostring(result), "overflow", 1, true)
	end

	-- get the real C functions behind game.__index, game.__newindex, game.__namecall
	-- by making each metamethod error and reading the erroring function
	local function getGameMetamethods()
		local info = debug.info
		local _game = game
		local _debug = debug
		local _xpcall = xpcall

		local indexFn = LPH_NO_VIRTUALIZE(function()
			local found
			_xpcall(function(a, b, c, d, e, f, g, h, i)
				local _ = { a, b, c, d, e, f, g, h, i, probe }
				return _game.PPK
			end, function()
				found = info(2, "f")
			end)
			return found
		end)()

		local newindexFn = LPH_NO_VIRTUALIZE(function(a, b, c, d, e)
			local found
			local args = { a, b, c, d, e }
			_xpcall(function()
				_game.GRH = _debug[probe]
				return args[c]
			end, function()
				found = info(2, "f")
			end)
			return found
		end)()

		local namecallFn = (LPH_NO_VIRTUALIZE(function()
			local found
			_xpcall(function()
				_game:SKX(probe)
			end, function(_)
				found = info(2, "f")
			end)
			return found
		end)())

		return indexFn, newindexFn, namecallFn
	end

	-- address string of a function, reversed + padded
	local function addressOf(fn)
		return "\000" .. "0x" .. tostring(fn):gsub("function: ", ""):gsub("0x", ""):reverse() .. "\000\000\000\001"
	end

	local indexFn, newindexFn, namecallFn = getGameMetamethods()
	local indexAddr = addressOf(indexFn)
	local newindexAddr = addressOf(newindexFn)
	local namecallAddr = addressOf(namecallFn)

	-- closure overflow check on each metamethod
	task.defer(function()
		while true do
			task.wait(0.2)
			if closureOverflowCheck(indexFn) then flag("C Stack overflow 2") end
			task.wait(1)
			if closureOverflowCheck(newindexFn) then flag("C Stack overflow 2") end
			task.wait(1)
			if closureOverflowCheck(namecallFn) then flag("C Stack overflow 2") end
		end
	end)

	-- metamethods must not change, and gcinfo must be stable between two calls
	task.defer(function()
		while true do
			task.wait(0.2)

			local index2, newindex2, namecall2 = getGameMetamethods()

			if index2 ~= indexFn or getfenv(index2) ~= getfenv(indexFn) then
				flag("Raw Change Detected [__index]")
			end
			if newindex2 ~= newindexFn or getfenv(newindex2) ~= getfenv(newindexFn) then
				flag("Raw Change Detected [__newindex]")
			end
			if namecall2 ~= namecallFn or getfenv(namecall2) ~= getfenv(namecallFn) then
				flag("Raw Change Detected [__namecall]")
			end

			if gcinfo() - gcinfo() ~= 0 then
				flag("Something")
			end
		end
	end)

	-- coroutine overflow check on each metamethod
	task.defer(function()
		while true do
			task.wait(0.2)
			if coroutineOverflowCheck(indexFn) then flag("C Stack overflow") end
			task.wait()
			if coroutineOverflowCheck(newindexFn) then flag("C Stack overflow") end
			task.wait()
			if coroutineOverflowCheck(namecallFn) then flag("C Stack overflow") end
		end
	end)

	-- address of each metamethod must not change
	task.defer(function()
		while true do
			task.wait(0.2)
			if indexAddr ~= addressOf(indexFn) then flag("Hash mismatch") end
			task.wait()
			if newindexAddr ~= addressOf(newindexFn) then flag("Hash mismatch") end
			task.wait()
			if namecallAddr ~= addressOf(namecallFn) then flag("Hash mismatch") end
		end
	end)

	-- decoy remotes the checks below call into
	local decoyEvent = Instance.new("RemoteEvent")
	local decoyFunction = Instance.new("RemoteFunction")
	local decoyUnreliable = Instance.new("UnreliableRemoteEvent")

	-- fire a throwaway remote every 10s with the probe as argument
	-- (bait for remote spies)
	task.spawn(function()
		while true do
			task.wait(10)
			pcall(function()
				local event = Instance.new("RemoteEvent")
				event:FireServer(probe)
				task.wait()
				event:Destroy()
			end)

			task.wait(10)
			pcall(function()
				local event = Instance.new("UnreliableRemoteEvent")
				decoyUnreliable:FireServer(probe)
				task.wait()
				event:Destroy()
			end)
		end
	end)
game:FindFirstChild("Workspace\000")
	-- overflow check on common functions. Any hook shows up here.
	task.defer(function()
		local LogService = game:GetService("LogService")
		local _gcinfo = gcinfo
		local _collectgarbage = collectgarbage

		while true do
			task.wait(0.2)

			local function scan()
				if coroutineOverflowCheck(_collectgarbage, "count") then
					flag("C Stack overflow")
					print("detected")
				end
				task.wait()

				if coroutineOverflowCheck(_gcinfo) then
					flag("C Stack overflow")
					print("detected")
				end
				task.wait()

				if coroutineOverflowCheck(LogService.GetLogHistory, { probe }, math.random()) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(ContentProvider.PreloadAsync, math.random()) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(ContentProvider.GetAssetFetchStatus, math.random()) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(decoyEvent.FireServer, math.random()) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(decoyFunction.InvokeServer, math.random(), probe) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(decoyUnreliable.FireServer, math.random(), probe) then
					flag("C Stack overflow")
				end
				task.wait()

				if coroutineOverflowCheck(debug.info, game, workspace) then
					flag("C Stack overflow")
				end
				task.wait()

				if not coroutineOverflowCheck(task.wait, game, workspace) then
					return
				end
				flag("C Stack overflow")
			end

			if not pcall(scan) then
				flag("What")
			end
		end
	end)

	-- chain of 20000 closures around nested coroutines.
	-- This MUST overflow. If it doesn't, the check was patched out.
	task.defer(function()
		local inner = coroutine.wrap(function(_)
			return 5
		end)
		local middle = coroutine.wrap(function(x)
			return x + 1 + inner()
		end)
		local chain = coroutine.wrap(function(x)
			return middle(x)
		end)

		for _ = 0, 20000 do
			local prev = chain
			chain = LPH_NO_VIRTUALIZE(function(...)
				return prev(...)
			end)
		end

		while true do
			task.wait(1)
			if not coroutineOverflowCheck(chain, true) then
				flag("Modify detected")
			end
		end
	end)
end

----------------------------------------------------------------------
-- Luarmor detection via log history
----------------------------------------------------------------------
if LUARMOR_DETECTION then
	task.spawn(function()
		local LogService = game:GetService("LogService")
		local ranOnce = false

		while true do
			local function scan()
				local history = LogService:GetLogHistory(probe)
				task.wait()

				if ranOnce and (typeof(history) ~= "table" or #history < 3) then
					flag("No")
				end

				for _, entry in next, history do
					task.wait()

					pcall(function()
						if entry.message then
							if tonumber(entry.message) then
								flag("Luarmor Detected")
							end

							if string.find(entry.message, "cannot resume dead coroutine", 1, true)
								or string.find(entry.message, "wac_loader", 1, true)
								or string.find(entry.message, "exhausted allowed execution time", 1, true) then
								flag("Something #2")
							end
						else
							flag("invalid log response")
						end
					end)
				end

				ranOnce = true
				task.wait(1)
			end

			if not pcall(scan) then
				flag("Modify detected #2")
			end
		end
	end)
end

----------------------------------------------------------------------
-- server handshake: server sends random keys, client answers.
-- Clean state -> real answer. Flagged state -> random junk.
----------------------------------------------------------------------
HandshakeFunction.OnClientInvoke = function(challenge)
	-- canary table: catches tampering with the state variables mid-call
	local canary = {
		[1] = reason,
		[2] = flagCount,
		[3] = stateValue,
		[5] = 1,
		[6] = 3,
		[7] = 2,
	}
	local canaryBroken = canary[7] ~= 2
		or canary[6] ~= 3
		or canary[5] ~= 1
		or canary[3] ~= stateValue
		or canary[2] ~= flagCount
		or canary[1] ~= reason

	if stateValue ~= stateSeed
		and not (flagCount >= 1)
		and not (#reason > 1)
		and flagMark ~= 1
		and not canaryBroken
		and debug.info(flagFn, "s") ~= "[C]" then
		-- clean answer
		return {
			["\001"] = tostring(challenge[utf8.char(52)] + 1273675),
			["\002"] = tostring(challenge[utf8.char(5)] + 52222),
			["\003"] = "\000" .. challenge[utf8.char(92)]:reverse() .. "\001\001\001\000",
			["\004"] = challenge[utf8.char(33)] - LocalPlayer.UserId,
			["\005"] = table.create(challenge[utf8.char(77)], preload.Randomization["Character\000"]()),
			["\006"] = table.create(challenge[utf8.char(66)], preload.Randomization["Character\000"]()),
			["\022"] = probe,
			["\015"] = HashLib["sha512_256\000"](challenge[utf8.char(63)] .. "PRITIOT2" .. tostring(challenge[utf8.char(33)])),
			[math.random(32, 124)] = math.random(100, 1000),
			[","] = errorSeen,
			message = "hitchnce 77 mindamage 88 fov 360 ahh",
		}
	end

	-- flagged answer: random values, plus the reason in key 7
	return {
		["\001"] = tostring(math.random(100, 10000)),
		["\002"] = tostring(math.random(100, 10000)),
		["\003"] = "\000" .. tostring(math.random(100, 10000)) .. "\001\001\001\000",
		["\004"] = math.random(100, 10000),
		["\005"] = table.create(math.random(1, 15), preload.Randomization["Character\000"]()),
		["\006"] = table.create(math.random(1, 15), preload.Randomization["Character\000"]()),
		["\007"] = { reason },
		[","] = errorSeen,
		[math.random(32, 124)] = math.random(100, 1000),
		message = "hitchnce 77 mindamage 88 fov 360 ahh",
		["\015"] = HashLib["sha512_256\000"](
			tostring(math.random(100, 1000)) .. tostring(math.random(100, 1000))
			.. tostring(math.random(100, 1000)) .. tostring(math.random(100, 1000))
			.. tostring(math.random(100, 1000))
		),
	}
end

----------------------------------------------------------------------
-- ScriptContext.Error watcher (re-connects itself after each error)
----------------------------------------------------------------------
local errorConnection
local watchErrors

watchErrors = function()
	if errorConnection then
		errorConnection:Disconnect()
		errorConnection = nil
	end

	errorConnection = game:GetService("ScriptContext").Error:Connect(wrap(function(message, _, script2)
		if errorConnection then
			errorConnection:Disconnect()
			errorConnection = nil
		end

		watchErrors()

		local lowered = string.lower(message)
		if string.find(lowered, "coregui", 1, true)
			or string.find(lowered, "wac_loader", 1, true)
			or string.find(lowered, "exhausted allowed execution time", 1, true)
			or not script2 then
			errorSeen = true
		end
	end))
end

watchErrors()
Bait.Name = "wac_loader" .. preload.Randomization["Byte\000"]()
log("Waiting for handshake ...")

----------------------------------------------------------------------
-- every frame, poke game with a frozen table of decoys (read, write, :_pso).
-- Exploit tools that hook game.__index/__newindex/__namecall react to this.
----------------------------------------------------------------------
task.defer(function()
	local function fill(count, value)
		local list = {}
		for i = 1, count do
			list[i] = value
			if i % 100 == 1 then
				task.wait()
			end
		end
		return list
	end
	fill = LPH_NO_VIRTUALIZE(fill)

	local filledOne = fill(15, probe) -- see note 2 below
	local filledTwo = fill(15, preload)

	local decoyKey = table.freeze(fill(15, {
		[preload.Randomization["Byte\000"]()] = {
			[preload.Randomization["Byte\000"]()] = filledOne,
		},
		[preload.Randomization["Byte\000"]()] = {
			[preload.Randomization["Byte\000"]()] = filledTwo,
		},
	}))

	local poke = LPH_NO_VIRTUALIZE(function()
		pcall(function() return game[decoyKey] end)
		pcall(function() game[decoyKey] = probe end)
		pcall(function() game:_pso(decoyKey) end)
	end)
	local pokeEvent = LPH_NO_VIRTUALIZE(function()
		return poke()
	end)

	local RunService = game:GetService("RunService")
	RunService.RenderStepped:Connect(pokeEvent)
	RunService.Stepped:Connect(pokeEvent)
	RunService.Heartbeat:Connect(pokeEvent)
	RunService.PostSimulation:Connect(pokeEvent)
	RunService.PreRender:Connect(pokeEvent)
	RunService.PreSimulation:Connect(pokeEvent)
	RunService.PreAnimation:Connect(pokeEvent)
	RunService:BindToRenderStep("Pritiot", 66, pokeEvent)
end)

----------------------------------------------------------------------
-- camera + gc heartbeat to server
----------------------------------------------------------------------
local wait = task.wait
local sendUserData = LPH_NO_VIRTUALIZE(function()
	local camera = workspace.CurrentCamera
	if camera then
		pcall(function()
			UserData:FireServer(camera.CFrame, gcinfo())
		end)
	end
end)

while true do
	wait(2)

	if errorSeen then
		wait(0.1)
	end

	pcall(sendUserData)
end

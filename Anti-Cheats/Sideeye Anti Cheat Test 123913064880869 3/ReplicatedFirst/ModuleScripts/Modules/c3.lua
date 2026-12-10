-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.c3
-- Metamethod/native hook checks, CoreGui/thread guards, honeypots, poison tree, and GUI injection checks

local ContentProvider = game:GetService("ContentProvider")
local ScriptContext = game:GetService("ScriptContext")
local LogService = game:GetService("LogService")
local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TextChatService = game:GetService("TextChatService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")

local Shared = require(script.Parent.Parent.Shared.u5)

local IntegrityScanner = {}

local hasCoreGui, CoreGui = pcall(game.GetService, game, "CoreGui")
if not hasCoreGui then
	CoreGui = nil
end

local rng = Random.new()

local function randomHex(len: number): string
	local chars = table.create(len)
	for i = 1, len do
		local idx = rng:NextInteger(1, 16)
		chars[i] = string.sub("0123456789ABCDEF", idx, idx)
	end
	return table.concat(chars)
end

local dummyRemoteEvent = Instance.new("RemoteEvent")
local dummyRemoteFunction = Instance.new("RemoteFunction")

local NATIVE_GETTERS = {
	["game.GetService"] = function() return game.GetService end,
	["game.FindService"] = function() return game.FindService end,
	["game.FindFirstChild"] = function() return game.FindFirstChild end,
	["game.IsA"] = function() return game.IsA end,
	["Instance.new"] = function() return Instance.new end,
	["RemoteEvent.FireServer"] = function() return dummyRemoteEvent.FireServer end,
	["RemoteFunction.InvokeServer"] = function() return dummyRemoteFunction.InvokeServer end,
	["task.spawn"] = function() return task.spawn end,
	["task.defer"] = function() return task.defer end,
	["task.wait"] = function() return task.wait end,
	["task.delay"] = function() return task.delay end,
	["coroutine.wrap"] = function() return coroutine.wrap end,
	["coroutine.create"] = function() return coroutine.create end,
	["game.Destroy"] = function() return game.Destroy end,
	["game.GetChildren"] = function() return game.GetChildren end,
	["game.GetDescendants"] = function() return game.GetDescendants end,
	["game.FindFirstChildOfClass"] = function() return game.FindFirstChildOfClass end,
	["game.WaitForChild"] = function() return game.WaitForChild end,
	["game.GetPropertyChangedSignal"] = function() return game.GetPropertyChangedSignal end,
	["debug.traceback"] = function() return debug.traceback end,
	["LogService.GetLogHistory"] = function() return LogService.GetLogHistory end,
	["Players.GetPlayers"] = function() return Players.GetPlayers end,
	["Stats.GetTotalMemoryUsageMb"] = function() return Stats.GetTotalMemoryUsageMb end,
	["StarterGui.GetCore"] = function() return StarterGui.GetCore end,
	["StarterGui.SetCore"] = function() return StarterGui.SetCore end,
}

local METAMETHOD_PROBES = {
	function() return game.SideeyeProbe end,
	function() return game:SideeyeProbe() end,
	function() game.SideeyeProbe = 1 end,
}

local SYNC_PROBES = {
	function() return game.Name end,
	function() return game:FindFirstChild("Workspace") end,
	function() dummyRemoteEvent.Name = dummyRemoteEvent.Name end,
}

local function captureMetamethod(probeFn: () -> any): any
	local captured = nil
	xpcall(probeFn, function()
		captured = debug.info(2, "f")
	end)
	return captured
end

local function executesSynchronously(fn: () -> any): boolean
	local co = coroutine.create(fn)
	local ok = coroutine.resume(co)
	return ok and coroutine.status(co) == "dead"
end

-- Detects coroutine.wrap C-stack trampoline hooks by measuring stack overflow depth
local function findMaxWrapDepth(fn: () -> any): number
	for depth = 45, 65 do
		local wrapped = fn
		for _ = 1, depth do
			wrapped = coroutine.wrap(wrapped)
		end
		local ok, err = pcall(wrapped)
		if not ok and type(err) == "string" and string.find(string.lower(err), "stack overflow", 1, true) then
			return depth - 1
		end
	end
	return -1
end

local function hasWrapOverflow(fn: any, maxDepth: number): boolean
	if type(fn) ~= "function" or maxDepth < 40 then
		return false
	end
	local wrapped = fn
	for _ = 1, maxDepth do
		wrapped = coroutine.wrap(wrapped)
	end
	local ok, err = pcall(wrapped)
	return (not ok) and type(err) == "string" and string.find(string.lower(err), "stack overflow", 1, true) ~= nil
end

local function triggersTostringHook(fn: any, invokeAsMethod: boolean): boolean
	if type(fn) ~= "function" then
		return false
	end

	local triggered = false
	local proxy = setmetatable({}, {
		__tostring = function()
			triggered = true
			return ""
		end,
	})

	if invokeAsMethod then
		pcall(function()
			game:GetFullName()
			fn(proxy, proxy, proxy)
		end)
	else
		pcall(fn, proxy, proxy, proxy)
	end

	return triggered
end

local FALLBACK_GLOBALS = {
	pcall = pcall, xpcall = xpcall, error = error, assert = assert,
	rawget = rawget, rawset = rawset, rawequal = rawequal,
	tostring = tostring, tonumber = tonumber, type = type, typeof = typeof, select = select,
	setmetatable = setmetatable, getmetatable = getmetatable,
	next = next, pairs = pairs, ipairs = ipairs,
	require = require, getfenv = getfenv, setfenv = setfenv, newproxy = newproxy,
	gcinfo = gcinfo, collectgarbage = collectgarbage,
	unpack = unpack, print = print, warn = warn,
}

local function isNativeCFunction(fn: any): boolean
	if type(fn) ~= "function" then
		return false
	end
	local ok, src, line = pcall(debug.info, fn, "sl")
	if not ok or type(src) ~= "string" then
		return false
	end
	return src == "[C]" and (line == nil or line <= 0)
end

local function resolveGlobal(name: string): any
	local ok, fenv = pcall(getfenv, 0)
	if ok and type(fenv) == "table" then
		local okVal, val = pcall(function()
			return fenv[name]
		end)
		if okVal and val ~= nil then
			return val
		end
	end
	return FALLBACK_GLOBALS[name]
end

-- Capture initial clean baseline snapshot
local baselineSnapshot = (function()
	local snap = {
		globals = {},
		natives = {},
		metaFns = {},
		strFns = {},
		strKeys = {},
		dbgKeys = {},
		dbgFns = {},
		dbgCount = 0,
	}

	for idx, name in ipairs(Shared.GLOBALS) do
		snap.globals[idx] = resolveGlobal(name)
	end

	for idx, name in ipairs(Shared.NATIVES) do
		local getter = NATIVE_GETTERS[name]
		local ok, fn = pcall(getter)
		if ok then
			snap.natives[idx] = fn
		end
	end

	for idx, probe in ipairs(METAMETHOD_PROBES) do
		snap.metaFns[idx] = captureMetamethod(probe)
	end

	local okMt, strMt = pcall(getmetatable, "")
	snap.strMt = (okMt and strMt) or "The metatable is locked"

	for k, v in pairs(string) do
		snap.strKeys[k] = true
		snap.strFns[k] = v
	end

	for k, v in pairs(debug) do
		snap.dbgKeys[k] = true
		snap.dbgFns[k] = v
		snap.dbgCount += 1
	end
	snap.dbgInfo = debug.info
	snap.pre = { ContentProvider.PreloadAsync, ContentProvider.GetAssetFetchStatus }

	return snap
end)()

local defaultPartSize: Vector3? = nil
do
	local ok, part = pcall(Instance.new, "Part")
	if ok and part then
		defaultPartSize = part.Size
		part:Destroy()
	end
end

local METATABLE_TARGETS = {
	function() return game end,
	function() return workspace end,
	function() return dummyRemoteEvent end,
	function() return Vector3.zero end,
	function() return CFrame.identity end,
	function() return Enum end,
	function() return UDim2.new() end,
	function() return "" end,
	function() return Players end,
	function() return script end,
}

local function getLockedMetatableString(getter: () -> any): any
	local ok, obj = pcall(getter)
	if not ok then
		return "<err>"
	end
	local okMt, mt = pcall(getmetatable, obj)
	return (okMt and mt) or "<err>"
end

local baselineMetatables = {}
for idx, getter in ipairs(METATABLE_TARGETS) do
	baselineMetatables[idx] = getLockedMetatableString(getter)
end

-- Weak-table integrity canary
local weakKeyMeta = { __mode = "k" }
local weakCanaryTable = setmetatable({}, weakKeyMeta)
local weakCanaryKey = {}
weakCanaryTable[weakCanaryKey] = true

-- Closure integrity canaries
local closureCanaries = {}
for i = 1, 4 do
	local secret = rng:NextInteger(1, 1073741823)
	local salt = rng:NextInteger(1, 1048575)
	local fn = function(x: number): number
		return bit32.bxor(x, secret) + salt
	end
	local ok, src = pcall(debug.info, fn, "s")
	closureCanaries[i] = {
		fn = fn,
		secret = secret,
		salt = salt,
		src = ok and src or "",
	}
end

-- GC / environment scan canary
local canaryTouched = false
local canaryArmed = false
local envCanaryProxy = setmetatable({}, {
	__index = function(_, key)
		if canaryArmed and type(key) == "string" then
			canaryTouched = true
		end
		return nil
	end,
	__newindex = function()
		if canaryArmed then
			canaryTouched = true
		end
	end,
})

local function checkMetatables(report: (number, number) -> ())
	for idx, getter in ipairs(METATABLE_TARGETS) do
		local mt = getLockedMetatableString(getter)
		if mt ~= baselineMetatables[idx] or type(mt) ~= "string" then
			report(Shared.CODES.META, idx)
		end
	end
end

local function checkInstances(report: (number, number) -> ())
	local CODES = Shared.CODES
	local function fail(subCode: number)
		report(CODES.INTEG, 200 + subCode)
	end

	if typeof(game) ~= "Instance" then
		fail(1)
	end
	if game.ClassName ~= "DataModel" or not game:IsA("DataModel") then
		fail(2)
	end
	if workspace.ClassName ~= "Workspace" or not rawequal(workspace.Parent, game) then
		fail(3)
	end
	if not rawequal(game:GetService("Workspace"), workspace) then
		fail(4)
	end

	local lp = Players.LocalPlayer
	if lp then
		if lp.ClassName ~= "Player" or not lp:IsA("Player") or not rawequal(lp.Parent, Players) then
			fail(5)
		end
	end

	local testPart = Instance.new("Part")
	if testPart.ClassName ~= "Part"
		or not testPart:IsA("BasePart")
		or testPart.Anchored ~= false
		or (defaultPartSize and testPart.Size ~= defaultPartSize)
	then
		fail(6)
	end
	testPart:Destroy()

	local randomName = ("n%08x"):format(rng:NextInteger(0, 2147483647))
	local testFolder = Instance.new("Folder")
	testFolder.Name = randomName
	if testFolder.Name ~= randomName or tostring(testFolder) ~= randomName or testFolder.ClassName ~= "Folder" then
		fail(7)
	end
	testFolder:Destroy()

	local char = lp and lp.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum and (hum.ClassName ~= "Humanoid" or not hum:IsA("Humanoid")) then
		fail(8)
	end
end

local gcMismatchStrikes = 0

local function checkGc(report: (number, number) -> ())
	local CODES = Shared.CODES
	if not isNativeCFunction(gcinfo) then
		report(CODES.INTEG, 301)
	end
	if not isNativeCFunction(collectgarbage) then
		report(CODES.INTEG, 302)
	end

	local okGc, kb1 = pcall(gcinfo)
	local okCg, kb2 = pcall(collectgarbage, "count")
	if okGc and okCg and type(kb1) == "number" and type(kb2) == "number" then
		local diff = math.abs(kb1 - kb2)
		if diff > math.max(4096, kb2 * 0.25) then
			gcMismatchStrikes += 1
			if gcMismatchStrikes >= 3 then
				report(CODES.INTEG, 303)
			end
		else
			gcMismatchStrikes = 0
		end
	else
		gcMismatchStrikes += 1
		if gcMismatchStrikes >= 3 then
			report(CODES.INTEG, 303)
		end
	end
end

local statsStrikes = 0

local function checkStats(report: (number, number) -> ())
	if typeof(Stats) ~= "Instance" or Stats.ClassName ~= "Stats" or not rawequal(Stats, game:GetService("Stats")) then
		report(Shared.CODES.INTEG, 403)
		return
	end

	local ok, instCount = pcall(function()
		return Stats.InstanceCount
	end)
	if not (ok and type(instCount) == "number" and instCount == instCount and instCount % 1 == 0) then
		report(Shared.CODES.INTEG, 403)
		return
	end

	if not executesSynchronously(function()
		return Stats.InstanceCount
	end) then
		report(Shared.CODES.INTEG, 402)
		return
	end

	local minExpected = #game:GetChildren() + #workspace:GetChildren() + #ReplicatedStorage:GetChildren()
	if instCount < minExpected or instCount < 10 then
		statsStrikes += 1
		if statsStrikes >= 3 then
			report(Shared.CODES.INTEG, 401)
		end
	else
		statsStrikes = 0
	end
end

local function checkConsole(report: (number, number) -> ())
	local CODES = Shared.CODES
	if not isNativeCFunction(LogService.GetLogHistory) then
		report(CODES.INTEG, 501)
	end
	if not (isNativeCFunction(StarterGui.GetCore) and isNativeCFunction(StarterGui.SetCore)) then
		report(CODES.INTEG, 502)
	end
	if typeof(LogService.MessageOut) ~= "RBXScriptSignal" then
		report(CODES.INTEG, 503)
	end

	local okLogs, logs = pcall(LogService.GetLogHistory, LogService)
	if not okLogs or type(logs) ~= "table" then
		report(CODES.INTEG, 504)
	end

	local okCore, visible = pcall(StarterGui.GetCore, StarterGui, "DevConsoleVisible")
	if okCore and type(visible) ~= "boolean" then
		report(CODES.INTEG, 505)
	end
end

local function checkTables(report: (number, number) -> ())
	local CODES = Shared.CODES
	local frozen = table.freeze({})
	if not table.isfrozen(frozen) or table.isfrozen({}) then
		report(CODES.INTEG, 601)
	end

	if getmetatable(weakCanaryTable) ~= weakKeyMeta
		or rawget(weakKeyMeta, "__mode") ~= "k"
		or weakCanaryTable[weakCanaryKey] ~= true
	then
		report(CODES.INTEG, 602)
	end

	local probeTbl = {}
	rawset(probeTbl, "a", 1)
	if rawget(probeTbl, "a") ~= 1 or not rawequal(probeTbl, probeTbl) then
		report(CODES.INTEG, 603)
	end

	if not (isNativeCFunction(table.freeze) and isNativeCFunction(table.isfrozen) and isNativeCFunction(table.create)) then
		report(CODES.INTEG, 605)
	end
end

local function checkCanaries(report: (number, number) -> ())
	canaryArmed = true
	if canaryTouched and rawequal(envCanaryProxy, envCanaryProxy) then
		canaryTouched = false
		report(Shared.CODES.GUARD, 710)
	end

	for idx, canary in ipairs(closureCanaries) do
		local input = rng:NextInteger(1, 1048575)
		local okCall, out = pcall(canary.fn, input)
		local okSrc, src = pcall(debug.info, canary.fn, "s")
		local expected = bit32.bxor(input, canary.secret) + canary.salt
		if not (okCall and out == expected and okSrc and src == canary.src) then
			report(Shared.CODES.GUARD, 700 + idx)
		end
	end
end

local hookStrikes = {}
local globalScanCursor = 1
local nativeScanCursor = 1

local function flagHookWithConfirmation(report: (number, number) -> (), code: number, subCode: number)
	local key = code * 10000 + subCode
	hookStrikes[key] = (hookStrikes[key] or 0) + 1
	if hookStrikes[key] >= 2 then
		report(code, subCode)
	end
end

local function checkHooks(report: (number, number) -> (), config: any, snapshot: any)
	local hookCfg = config.Detections.MetaMethodHook
	if not (hookCfg and hookCfg.Enabled) then
		return
	end

	local HOOK_CODE = Shared.CODES.HOOK
	local maxDepth = findMaxWrapDepth(function() end)

	if hookCfg.CheckGlobals then
		for idx, name in ipairs(Shared.GLOBALS) do
			local current = resolveGlobal(name)
			local original = snapshot.globals[idx]
			if current ~= nil and original ~= nil then
				if current ~= original then
					flagHookWithConfirmation(report, HOOK_CODE, 1200 + idx)
				elseif not isNativeCFunction(current) then
					flagHookWithConfirmation(report, HOOK_CODE, 1100 + idx)
				end
			end
		end

		if maxDepth >= 40 then
			for _ = 1, 4 do
				local idx = globalScanCursor
				globalScanCursor = (globalScanCursor % #Shared.GLOBALS) + 1
				local fn = resolveGlobal(Shared.GLOBALS[idx])
				if fn ~= nil and fn ~= print and fn ~= warn and hasWrapOverflow(fn, maxDepth) then
					flagHookWithConfirmation(report, HOOK_CODE, 1300 + idx)
				end
			end
		end
	end

	if hookCfg.CheckNatives then
		for idx, name in ipairs(Shared.NATIVES) do
			local getter = NATIVE_GETTERS[name]
			local original = snapshot.natives[idx]
			if getter and original ~= nil then
				local ok, current = pcall(getter)
				if ok and current ~= nil then
					if current ~= original then
						flagHookWithConfirmation(report, HOOK_CODE, 2200 + idx)
					elseif not isNativeCFunction(current) then
						flagHookWithConfirmation(report, HOOK_CODE, 2100 + idx)
					end
				end
			end
		end

		if maxDepth >= 40 then
			for _ = 1, 4 do
				local idx = nativeScanCursor
				nativeScanCursor = (nativeScanCursor % #Shared.NATIVES) + 1
				local getter = NATIVE_GETTERS[Shared.NATIVES[idx]]
				local ok, fn = pcall(getter)
				if ok and fn ~= nil then
					if hasWrapOverflow(fn, maxDepth) then
						flagHookWithConfirmation(report, HOOK_CODE, 2300 + idx)
					elseif triggersTostringHook(fn, false) then
						flagHookWithConfirmation(report, HOOK_CODE, 2400 + idx)
					end
				end
			end
		end
	end

	if hookCfg.CheckProbes then
		for idx, probe in ipairs(METAMETHOD_PROBES) do
			local ok, err = pcall(probe)
			if ok or type(err) ~= "string" then
				flagHookWithConfirmation(report, HOOK_CODE, 3100 + idx)
			else
				local metaFn = captureMetamethod(probe)
				local origMeta = snapshot.metaFns and snapshot.metaFns[idx]
				if origMeta ~= nil and (metaFn ~= origMeta or not isNativeCFunction(metaFn)) then
					flagHookWithConfirmation(report, HOOK_CODE, 3200 + idx)
				elseif metaFn ~= nil then
					if maxDepth >= 40 and hasWrapOverflow(metaFn, maxDepth) then
						flagHookWithConfirmation(report, HOOK_CODE, 3400 + idx)
					elseif triggersTostringHook(metaFn, idx == 2) then
						flagHookWithConfirmation(report, HOOK_CODE, 3500 + idx)
					end
				end
			end
		end

		for idx, syncProbe in ipairs(SYNC_PROBES) do
			if not executesSynchronously(syncProbe) then
				flagHookWithConfirmation(report, HOOK_CODE, 3300 + idx)
			end
		end
	end
end

local function checkStringLibrary(report: (number, number) -> (), config: any, snapshot: any)
	local strCfg = config.Detections.StringMetatable
	if not (strCfg and strCfg.Enabled) then
		return
	end

	local STR_CODE = Shared.CODES.STR
	local mt = getmetatable("")
	if type(mt) ~= "string" or mt ~= snapshot.strMt then
		report(STR_CODE, 1)
	end

	local okFmt, fmtFn = pcall(function()
		return ("").format
	end)
	if not okFmt or fmtFn ~= string.format then
		report(STR_CODE, 2)
	end

	for k, v in pairs(string) do
		if not snapshot.strKeys[k] then
			report(STR_CODE, 3)
		elseif v ~= snapshot.strFns[k] then
			report(STR_CODE, 4)
		elseif not isNativeCFunction(v) then
			report(STR_CODE, 5)
		end
	end
end

local function checkDebugLibrary(report: (number, number) -> (), config: any, snapshot: any)
	local dbgCfg = config.Detections.DebugLibrary
	if not (dbgCfg and dbgCfg.Enabled) then
		return
	end

	local DBG_CODE = Shared.CODES.DBG
	if type(debug) ~= "table" or typeof(debug) ~= "table" then
		report(DBG_CODE, 102)
		return
	end

	for idx, forbiddenKey in ipairs(dbgCfg.ForbiddenKeys) do
		if rawget(debug, forbiddenKey) ~= nil then
			report(DBG_CODE, idx)
		end
	end

	if debug.info ~= snapshot.dbgInfo or not isNativeCFunction(debug.info) then
		report(DBG_CODE, 100)
	end

	local keyCount = 0
	for k, v in pairs(debug) do
		keyCount += 1
		if not snapshot.dbgKeys[k] then
			report(DBG_CODE, 101)
		elseif snapshot.dbgFns and (v ~= snapshot.dbgFns[k] or not isNativeCFunction(v)) then
			report(DBG_CODE, 100)
		end
	end

	if snapshot.dbgCount and keyCount ~= snapshot.dbgCount then
		report(DBG_CODE, 103)
	end

	local maxDepth = findMaxWrapDepth(function() end)
	if maxDepth >= 40 and hasWrapOverflow(debug.info, maxDepth) then
		report(DBG_CODE, 104)
	end
end

local function checkPreload(report: (number, number) -> (), config: any, snapshot: any)
	local preCfg = config.Detections.PreloadTamper
	if not (preCfg and preCfg.Enabled) then
		return
	end

	local PRE_CODE = Shared.CODES.PRE
	local currentFns = { ContentProvider.PreloadAsync, ContentProvider.GetAssetFetchStatus }
	for idx, fn in ipairs(currentFns) do
		if fn ~= snapshot.pre[idx] then
			report(PRE_CODE, 10 + idx)
		elseif not isNativeCFunction(fn) then
			report(PRE_CODE, 20 + idx)
		end
	end
end

local function checkScriptContext(report: (number, number) -> (), config: any)
	local ctxCfg = config.Detections.ScriptContextHook
	if not (ctxCfg and ctxCfg.Enabled) then
		return
	end

	local CTX_CODE = Shared.CODES.CTX
	if typeof(ScriptContext.Error) ~= "RBXScriptSignal" or typeof(LogService.MessageOut) ~= "RBXScriptSignal" then
		report(CTX_CODE, 3)
	end
	if not isNativeCFunction(ScriptContext.Error.Connect) then
		report(CTX_CODE, 1)
	end
end

local function runRemoteSpyProbe(report: (number, number) -> (), networkMod: any)
	local touched = false
	local spyBait = setmetatable({}, {
		__index = function() touched = true; return nil end,
		__newindex = function() touched = true end,
		__tostring = function() touched = true; return "" end,
		__len = function() touched = true; return 0 end,
		__iter = function()
			touched = true
			return function() return nil end
		end,
	})

	if pcall(networkMod.probe, spyBait) and touched then
		report(Shared.CODES.SPY, 1)
	end
end

local function toLowerList(list: { string }): { string }
	local out = {}
	for i, s in ipairs(list) do
		out[i] = string.lower(s)
	end
	return out
end

local function toLowerIndexMap(list: { string }): { [string]: number }
	local out = {}
	for i, s in ipairs(list) do
		out[string.lower(s)] = i
	end
	return out
end

local function findLogPatternMatch(patterns: { string }, message: any): number?
	if type(message) ~= "string" or string.sub(message, 1, 9) == "[Sideeye]" then
		return nil
	end
	local lowerMsg = string.lower(message)
	for idx, pat in ipairs(patterns) do
		if string.find(lowerMsg, pat, 1, true) then
			return idx
		end
	end
	return nil
end

local function scanCoreGuiAccess(report: (number, number) -> ())
	if not CoreGui then
		return
	end
	local okChildren, children = pcall(function()
		return #CoreGui:GetChildren()
	end)
	if okChildren and children > 0 then
		report(Shared.CODES.THREAD, 1)
		return
	end

	local okRobloxGui, robloxGui = pcall(function()
		return CoreGui:FindFirstChild("RobloxGui")
	end)
	if okRobloxGui and robloxGui then
		report(Shared.CODES.THREAD, 2)
	end
end

local function scanCoreGuiNames(report: (number, number) -> (), guiNameMap: { [string]: number })
	local lp = Players.LocalPlayer
	local playerGui = lp and lp:FindFirstChildOfClass("PlayerGui")
	if playerGui then
		for _, child in ipairs(playerGui:GetChildren()) do
			local idx = guiNameMap[string.lower(child.Name)]
			if idx then
				report(Shared.CODES.CORE, idx)
			end
		end
	end

	if CoreGui then
		pcall(function()
			for _, child in ipairs(CoreGui:GetChildren()) do
				local idx = guiNameMap[string.lower(child.Name)]
				if idx then
					report(Shared.CODES.CORE, 100 + idx)
				end
			end
		end)
	end
end

local WATCHED_GUI_CLASSES = {
	ScreenGui = true,
	BillboardGui = true,
	SurfaceGui = true,
}

local function watchGuiReparenting(report: (number, number, string?, string?) -> (), cfg: any, networkMod: any)
	local lp = Players.LocalPlayer
	if not lp then
		return
	end

	task.spawn(function()
		local playerGui = lp:WaitForChild("PlayerGui", 30)
		if not playerGui then
			return
		end

		task.wait(cfg.StartupDelay or 4)
		local allowedNames = {}
		for _, name in ipairs(cfg.AllowedNames) do
			allowedNames[name] = true
		end

		playerGui.ChildAdded:Connect(function(child)
			if not WATCHED_GUI_CLASSES[child.ClassName] then
				return
			end

			local guiName = child.Name
			if allowedNames[guiName] or (networkMod and networkMod.isOwnGui and networkMod.isOwnGui(child)) then
				return
			end
			if cfg.AllowGuidNames and string.match(guiName, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") then
				return
			end

			task.delay(cfg.ReportDelay or 0.25, function()
				local okParent, parent = pcall(function()
					return child.Parent
				end)
				if okParent and (parent == nil or parent == playerGui) then
					return
				end

				local okCore, inCoreGui = pcall(function()
					return CoreGui ~= nil and child:IsDescendantOf(CoreGui)
				end)
				if okCore and inCoreGui then
					report(
						Shared.CODES.GUI,
						2,
						guiName,
						("GUI:%s:%d"):format(guiName, os.clock() // 10)
					)
				end
			end)
		end)
	end)
end

local function pickDecoyName(entry: { any }): string
	local names = entry[2]
	if type(names) == "table" and #names > 0 then
		return tostring(names[rng:NextInteger(1, #names)])
	end
	return tostring(names)
end

local function armClientHoneypots(report: (number, number, string?, string?) -> (), cfg: any)
	local decoyMap = {}
	for idx, entry in ipairs(cfg.Decoys) do
		local ok, inst = pcall(Instance.new, entry[1])
		if not (ok and inst) then
			continue
		end

		local decoyName = pickDecoyName(entry)
		inst.Name = decoyName
		inst.Parent = ReplicatedStorage
		decoyMap[inst] = idx

		local function onTamper(subCode: number)
			report(Shared.CODES.TRAP, idx * 10 + subCode, decoyName)
		end

		inst.AncestryChanged:Connect(function(_, newParent)
			if newParent ~= ReplicatedStorage then
				onTamper(1)
			end
		end)
		inst:GetPropertyChangedSignal("Name"):Connect(function()
			onTamper(2)
		end)
		inst.AttributeChanged:Connect(function()
			onTamper(3)
		end)
		inst.ChildAdded:Connect(function()
			onTamper(4)
		end)
	end

	local hasSel, Selection = pcall(game.GetService, game, "Selection")
	if hasSel and Selection then
		pcall(function()
			Selection.SelectionChanged:Connect(function()
				local ok, selected = pcall(Selection.Get, Selection)
				if ok and type(selected) == "table" then
					for _, obj in ipairs(selected) do
						local idx = decoyMap[obj]
						if idx then
							report(Shared.CODES.TRAP, idx * 10 + 5)
						end
					end
				end
			end)
		end)
	end
end

local function armTextBoxFocusMonitor(report: (number, number) -> (), cfg: any)
	local allowedNames = {}
	for _, name in ipairs(cfg.AllowedNames) do
		allowedNames[name] = true
	end

	local chatInputBar: any = nil
	local chatHooked = false
	local lastChatFocus = 0

	local function getChatInputBar()
		if not chatInputBar then
			local ok, bar = pcall(function()
				return TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")
			end)
			if ok and bar then
				chatInputBar = bar
			end
		end

		if chatInputBar and not chatHooked then
			chatHooked = true
			pcall(function()
				if chatInputBar.IsFocused then
					lastChatFocus = os.clock()
				end
				chatInputBar:GetPropertyChangedSignal("IsFocused"):Connect(function()
					if chatInputBar.IsFocused then
						lastChatFocus = os.clock()
					end
				end)
			end)
		end

		return chatInputBar
	end

	getChatInputBar()

	local function isRobloxSystemUiFocused(): boolean
		local bar = getChatInputBar()
		if bar then
			local ok, focused = pcall(function()
				return bar.IsFocused
			end)
			if (ok and focused) or (os.clock() - lastChatFocus < 1) then
				return true
			end
		end

		local okMenu, menuOpen = pcall(function()
			return GuiService.MenuIsOpen
		end)
		if okMenu and menuOpen then
			return true
		end

		local okConsole, consoleOpen = pcall(StarterGui.GetCore, StarterGui, "DevConsoleVisible")
		return (okConsole and consoleOpen) and true or false
	end

	local IGNORED_PATH_TOKENS = {
		"experiencechat", "appchat", "bubblechat", "chatinputbar", "chatbar", "chat",
		"robloxgui", "topbar", "unibar", "chrome", "devconsole", "settings",
		"ingamemenu", "backpack", "inventory", "playerlist", "emote",
		"capture", "report", "prompt", "voice", "party", "whisper",
	}

	local IGNORED_PARENT_NAMES = {
		TextBoxContainer = true,
		TextContainer = true,
		ChatBarContainer = true,
		ChatInputBar = true,
		InputBar = true,
		Search = true,
		SearchBar = true,
	}

	local strikeTimestamps = {}
	local reported = false
	local decaySeconds = cfg.DecaySeconds or 120

	UserInputService.TextBoxFocused:Connect(function(textBox)
		if not textBox then
			return
		end
		local okIsA, isTextBox = pcall(textBox.IsA, textBox, "TextBox")
		if not (okIsA and isTextBox) then
			return
		end

		local lp = Players.LocalPlayer
		local playerGui = lp and lp:FindFirstChildOfClass("PlayerGui")
		local okGameDesc, isInGameUi = pcall(function()
			return (playerGui ~= nil and textBox:IsDescendantOf(playerGui))
				or textBox:IsDescendantOf(workspace)
				or textBox:IsDescendantOf(StarterGui)
		end)
		if not okGameDesc or isInGameUi then
			return
		end

		local okName, boxName = pcall(function()
			return textBox.Name
		end)
		if not okName or type(boxName) ~= "string" then
			return
		end
		if allowedNames[boxName] or boxName == "ChatBar" or boxName == "ChatInputBar" then
			return
		end

		local okParent, parentName = pcall(function()
			return textBox.Parent and textBox.Parent.Name or nil
		end)
		if not okParent then
			return
		end
		if boxName == "TextBox" and (parentName == nil or IGNORED_PARENT_NAMES[parentName]) then
			return
		end

		local okFull, fullName = pcall(textBox.GetFullName, textBox)
		if not okFull or type(fullName) ~= "string" then
			return
		end

		local lowerPath = string.lower(fullName)
		for _, token in ipairs(IGNORED_PATH_TOKENS) do
			if string.find(lowerPath, token, 1, true) then
				return
			end
		end

		if isRobloxSystemUiFocused() then
			return
		end

		task.spawn(function()
			task.wait(0.15)
			if isRobloxSystemUiFocused() then
				return
			end
			task.wait(0.25)
			if isRobloxSystemUiFocused() then
				return
			end

			local now = os.clock()
			for i = #strikeTimestamps, 1, -1 do
				if (now - strikeTimestamps[i]) > decaySeconds then
					table.remove(strikeTimestamps, i)
				end
			end
			table.insert(strikeTimestamps, now)

			if not reported and #strikeTimestamps >= math.max(cfg.Strikes or 3, 3) then
				reported = true
				report(Shared.CODES.FOCUS, #strikeTimestamps)
			end
		end)
	end)
end

-- Decoy folder tree to detect Dex / explorer iteration
local function generatePoisonTree(cfg: any): (Folder, { Folder })
	local root = Instance.new("Folder")
	root.Name = randomHex(cfg.RootNameLength or 16)

	local maxNodes = cfg.MaxNodes or 1200
	local maxDepth = cfg.MaxDepth or 24
	local branchMin = cfg.BranchMin or 1
	local branchMax = cfg.BranchMax or 3
	local chunkSize = cfg.ChunkSize or 25

	local queue = { { root, 0 } }
	local createdCount = 0
	local chunkCounter = 0
	local allNodes = {}

	while #queue > 0 and createdCount < maxNodes do
		local pickIdx = (rng:NextNumber() < 0.7) and #queue or rng:NextInteger(1, #queue)
		local item = table.remove(queue, pickIdx)
		local parent, depth = item[1], item[2]

		if depth >= maxDepth then
			continue
		end

		for _ = 1, rng:NextInteger(branchMin, branchMax) do
			if createdCount >= maxNodes then
				break
			end

			local nextDepth = depth + 1
			local node = Instance.new("Folder")
			node.Name = "N_" .. nextDepth .. randomHex(nextDepth)
			node.Parent = parent

			createdCount += 1
			allNodes[createdCount] = node
			table.insert(queue, { node, nextDepth })

			chunkCounter += 1
			if chunkCounter >= chunkSize then
				task.wait(cfg.ChunkDelay or 0)
				chunkCounter = 0
			end
		end
	end

	return root, allNodes
end

local function startPoisonTree(report: (number, number) -> (), cfg: any)
	if not (cfg and cfg.Enabled) or (cfg.DisableInStudio and RunService:IsStudio()) then
		return
	end

	task.spawn(function()
		local root, nodes = generatePoisonTree(cfg)
		root.Parent = ReplicatedStorage

		local tripped = false
		local function trip(subCode: number)
			if not tripped then
				tripped = true
				report(Shared.CODES.POISON, subCode)
			end
		end

		root.DescendantAdded:Connect(function() trip(1) end)
		root.DescendantRemoving:Connect(function() trip(2) end)
		root.AncestryChanged:Connect(function(_, newParent)
			if newParent ~= ReplicatedStorage then
				trip(3)
			end
		end)
		root:GetPropertyChangedSignal("Name"):Connect(function() trip(4) end)

		for _, node in ipairs(nodes) do
			node:GetPropertyChangedSignal("Name"):Connect(function()
				trip(5)
			end)
		end
	end)
end

local baitRng = Random.new()

local function generateBaitName(cfg: any): string
	if type(cfg.Prefix) ~= "string" or cfg.Prefix == "" then
		return Shared.camoName(baitRng)
	end
	if cfg.NameFormat == "uuid" then
		local ok, guid = pcall(HttpService.GenerateGUID, HttpService, false)
		if ok then
			return cfg.Prefix .. guid
		end
	end
	return cfg.Prefix .. randomHex(8)
end

local function startSelectionTrap(report: (number, number) -> (), cfg: any)
	if not (cfg and cfg.Enabled) or (cfg.DisableInStudio and RunService:IsStudio()) then
		return
	end

	local baitFolder = Instance.new("Folder")
	local expectedName = generateBaitName(cfg)
	baitFolder.Name = expectedName
	baitFolder.Parent = ReplicatedStorage

	local tripped = false
	local lastRotate = 0

	local function trip(subCode: number)
		if not tripped then
			tripped = true
			report(Shared.CODES.SELTRAP, subCode)
		end
	end

	local function rotateName()
		local now = os.clock()
		if now - lastRotate >= (cfg.MinRenameInterval or 1.5) then
			lastRotate = now
			expectedName = generateBaitName(cfg)
			baitFolder.Name = expectedName
		end
	end

	baitFolder:GetPropertyChangedSignal("Name"):Connect(function()
		if baitFolder.Name ~= expectedName then
			trip(1)
		end
	end)
	baitFolder.AncestryChanged:Connect(function(_, newParent)
		if newParent ~= ReplicatedStorage then
			trip(2)
		end
	end)
	baitFolder.ChildAdded:Connect(function() trip(3) end)
	baitFolder.AttributeChanged:Connect(function() trip(4) end)
	baitFolder.Destroying:Connect(function() trip(5) end)

	UserInputService.InputBegan:Connect(rotateName)

	local hasSel, Selection = pcall(game.GetService, game, "Selection")
	if hasSel and Selection then
		pcall(function()
			Selection.SelectionChanged:Connect(function()
				rotateName()
				local ok, items = pcall(Selection.Get, Selection)
				if ok and type(items) == "table" then
					for _, item in ipairs(items) do
						if item == baitFolder then
							trip(6)
						end
					end
				end
			end)
		end)
	end
end

function IntegrityScanner.start(report: (number, number, string?, string?) -> (), config: any, networkMod: any)
	local detections = config.Detections
	local snapshot = baselineSnapshot
	local noop = function() end

	local beatHooks = Shared.claim(2) or noop
	local beatCore = Shared.claim(3) or noop
	local beatIntegrity = Shared.claim(6) or noop

	local scanInterval = math.max(config.ScanInterval or 6, 2)

	if detections.ClientHoneypot and detections.ClientHoneypot.Enabled then
		armClientHoneypots(report, detections.ClientHoneypot)
	end
	if detections.TextBoxFocus and detections.TextBoxFocus.Enabled then
		armTextBoxFocusMonitor(report, detections.TextBoxFocus)
	end
	startPoisonTree(report, detections.PoisonTree)
	startSelectionTrap(report, detections.SelectionTrap)

	-- Loop 1: Hook & library tamper checks
	task.spawn(function()
		task.wait(config.StartupDelay or 3)
		while true do
			beatHooks()
			pcall(checkHooks, report, config, snapshot)
			pcall(checkStringLibrary, report, config, snapshot)
			pcall(checkDebugLibrary, report, config, snapshot)
			pcall(checkPreload, report, config, snapshot)
			pcall(checkScriptContext, report, config)
			task.wait(scanInterval)
		end
	end)

	-- Loop 2: Remote spy metatable probe
	local spyCfg = detections.RemoteSpy
	if spyCfg and spyCfg.Enabled then
		task.spawn(function()
			task.wait(12)
			while true do
				pcall(runRemoteSpyProbe, report, networkMod)
				task.wait(math.max(spyCfg.ProbeInterval or 25, 5))
			end
		end)
	end

	-- Loop 3: CoreGui access & output log scanning
	local threadCfg = detections.ThreadCheck
	local coreCfg = detections.CoreAssetScan
	local logCfg = detections.LogScan

	local coreGuiNameMap = (coreCfg and coreCfg.Enabled) and toLowerIndexMap(coreCfg.GuiNames) or nil
	local logPatterns = (logCfg and logCfg.Enabled) and toLowerList(logCfg.Patterns) or nil

	if logPatterns then
		pcall(function()
			LogService.MessageOut:Connect(function(msg)
				local idx = findLogPatternMatch(logPatterns, msg)
				if idx then
					report(Shared.CODES.LOG, idx)
				end
			end)
		end)
	end

	task.spawn(function()
		task.wait(config.StartupDelay or 3)
		local lastLogTimestamp = -math.huge

		while true do
			beatCore()
			if threadCfg and threadCfg.Enabled then
				pcall(scanCoreGuiAccess, report)
			end
			if coreGuiNameMap then
				pcall(scanCoreGuiNames, report, coreGuiNameMap)
			end
			if logPatterns then
				pcall(function()
					local newest = lastLogTimestamp
					for _, entry in ipairs(LogService:GetLogHistory()) do
						if entry.timestamp > lastLogTimestamp then
							local idx = findLogPatternMatch(logPatterns, entry.message)
							if idx then
								report(Shared.CODES.LOG, idx)
							end
							if entry.timestamp > newest then
								newest = entry.timestamp
							end
						end
					end
					lastLogTimestamp = newest
				end)
			end
			task.wait(scanInterval)
		end
	end)

	if detections.GuiInjection and detections.GuiInjection.Enabled then
		watchGuiReparenting(report, detections.GuiInjection, networkMod)
	end

	-- Loop 4: Metatable, DataModel integrity, and canary checks
	local metaEnabled = detections.MetatableTamper and detections.MetatableTamper.Enabled
	local integCfg = detections.ClientIntegrity
	local integEnabled = integCfg and integCfg.Enabled
	local guardEnabled = detections.ThreadGuard and detections.ThreadGuard.Enabled

	if metaEnabled or integEnabled or guardEnabled then
		local integInterval = math.max((integCfg and integCfg.Interval) or 10, 3)
		task.spawn(function()
			task.wait(config.StartupDelay or 3)
			while true do
				beatIntegrity()
				if metaEnabled then
					pcall(checkMetatables, report, baselineMetatables)
				end
				if integEnabled then
					pcall(checkInstances, report)
					pcall(checkGc, report)
					pcall(checkStats, report)
					pcall(checkConsole, report)
					pcall(checkTables, report)
				end
				if guardEnabled then
					pcall(checkCanaries, report)
				end
				task.wait(integInterval)
			end
		end)
	else
		task.spawn(function()
			while true do
				beatIntegrity()
				task.wait(5)
			end
		end)
	end
end

return table.freeze(IntegrityScanner)

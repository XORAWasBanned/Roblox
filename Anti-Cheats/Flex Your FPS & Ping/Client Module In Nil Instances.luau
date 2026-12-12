-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-15 00:48:10
-- Luau version 6, Types version 3
-- Time taken: 0.023264 seconds

local game = game
local script_upvw = script
local getfenv_upvr = getfenv
local setfenv_upvr = setfenv
local getmetatable_upvr = getmetatable
local setmetatable_upvr = setmetatable
local coroutine_upvw = coroutine
local pcall_upvr = pcall
local ipairs_upvr = ipairs
local tostring_upvr = tostring
local require_upvw = require
local table_upvw = table
local type_upvr = type
local defer_upvr = task.defer
local task_upvw = task
local function var27_upvr(arg1, arg2) -- Line 92
	local var28 = arg1
	if not var28 then
		var28 = error(arg2 or "assertion failed!", 2)
	end
	return var28
end
local print_upvr = print
local function var31_upvw(...) -- Line 119
	--[[ Upvalues[1]:
		[1]: print_upvr (readonly)
	]]
	print_upvr(":: Adonis ::", ...)
end
local warn_upvr = warn
local function var32_upvw(...) -- Line 124
	--[[ Upvalues[1]:
		[1]: warn_upvr (readonly)
	]]
	warn_upvr(":: Adonis ::", ...)
end
local tbl_3_upvr = {}
local function var35_upvr() -- Line 130
	--[[ Upvalues[2]:
		[1]: var31_upvw (read and write)
		[2]: tbl_3_upvr (readonly)
	]]
	var31_upvw("Dumping client log...")
	for _, v in tbl_3_upvr do
		var31_upvw(v)
	end
end
local function var38_upvr(...) -- Line 137
	--[[ Upvalues[2]:
		[1]: table_upvw (read and write)
		[2]: tbl_3_upvr (readonly)
	]]
	table_upvw.insert(tbl_3_upvr, table_upvw.concat({...}, ' '))
end
local Parent_upvw = script_upvw.Parent
local any_IsStudio_result1_upvr = game:GetService("RunService"):IsStudio()
game:GetService("NetworkClient").ChildRemoved:Connect(function(arg1) -- Line 144
	--[[ Upvalues[4]:
		[1]: any_IsStudio_result1_upvr (readonly)
		[2]: Parent_upvw (read and write)
		[3]: var31_upvw (read and write)
		[4]: var35_upvr (readonly)
	]]
	if not any_IsStudio_result1_upvr or Parent_upvw:FindFirstChild("ADONIS_DEBUGMODE_ENABLED") then
		var31_upvw("~! PLAYER DISCONNECTED/KICKED! DUMPING ADONIS CLIENT LOG!")
		var35_upvr()
	end
end)
local tbl_4_upvr = {}
local getfenv_upvr_result1_upvr = getfenv_upvr()
setfenv_upvr(1, setmetatable_upvr({}, {
	__metatable = tbl_4_upvr;
}))
local var46_upvr = require_upvw
local tbl_2_upvw = {}
local tbl_6_upvw = {}
local tbl_5_upvw = {}
local tbl_11_upvr = {}
local rawequal_upvw = rawequal
local function isModule_upvr(arg1) -- Line 162, Named "isModule"
	--[[ Upvalues[2]:
		[1]: tbl_6_upvw (read and write)
		[2]: rawequal_upvw (read and write)
	]]
	for _, v_2 in tbl_6_upvw.Modules do
		if rawequal_upvw(arg1, v_2) then
			return true
		end
	end
	return false
end
local function logError_upvr(...) -- Line 171, Named "logError"
	--[[ Upvalues[4]:
		[1]: var32_upvw (read and write)
		[2]: table_upvw (read and write)
		[3]: tbl_3_upvr (readonly)
		[4]: tbl_6_upvw (read and write)
	]]
	var32_upvw("ERROR: ", ...)
	table_upvw.insert(tbl_3_upvr, table_upvw.concat({"ERROR:", ...}, ' '))
	if tbl_6_upvw and tbl_6_upvw.Remote then
		tbl_6_upvw.Remote.Send("LogError", table_upvw.concat({...}, ' '))
	end
end
local function var56_upvr(arg1, ...) -- Line 180
	--[[ Upvalues[3]:
		[1]: pcall_upvr (readonly)
		[2]: logError_upvr (readonly)
		[3]: tostring_upvr (readonly)
	]]
	local pcall_upvr_result1_5, pcall_upvr_result2_3 = pcall_upvr(arg1, ...)
	if not pcall_upvr_result1_5 and pcall_upvr_result2_3 then
		logError_upvr(tostring_upvr(pcall_upvr_result2_3))
	end
	return pcall_upvr_result1_5, pcall_upvr_result2_3
end
local function var59_upvr(arg1, ...) -- Line 191
	--[[ Upvalues[1]:
		[1]: coroutine_upvw (read and write)
	]]
	return coroutine_upvw.resume(coroutine_upvw.create(arg1), ...)
end
local var60_result1_upvw = (function(...) -- Line 195
	--[[ Upvalues[1]:
		[1]: coroutine_upvw (read and write)
	]]
	local any_wrap_result1 = coroutine_upvw.wrap(function(...) -- Line 196
		--[[ Upvalues[1]:
			[1]: coroutine_upvw (copied, read and write)
		]]
		while true do
			coroutine_upvw.yield(...)
		end
	end)
	any_wrap_result1(...)
	return any_wrap_result1
end)(function(arg1) -- Line 208
	--[[ Upvalues[8]:
		[1]: defer_upvr (readonly)
		[2]: pcall_upvr (readonly)
		[3]: task_upvw (read and write)
		[4]: tbl_5_upvw (read and write)
		[5]: any_IsStudio_result1_upvr (readonly)
		[6]: tbl_6_upvw (read and write)
		[7]: table_upvw (read and write)
		[8]: tbl_2_upvw (read and write)
	]]
	defer_upvr(pcall_upvr, function() -- Line 210
	end)
	defer_upvr(pcall_upvr, function() -- Line 218
		--[[ Upvalues[3]:
			[1]: task_upvw (copied, read and write)
			[2]: tbl_5_upvw (copied, read and write)
			[3]: arg1 (readonly)
		]]
		task_upvw.wait(1)
		tbl_5_upvw.Player:Kick(arg1)
	end)
	if not any_IsStudio_result1_upvr then
		defer_upvr(pcall_upvr, function() -- Line 224
			--[[ Upvalues[6]:
				[1]: task_upvw (copied, read and write)
				[2]: tbl_6_upvw (copied, read and write)
				[3]: defer_upvr (copied, readonly)
				[4]: pcall_upvr (copied, readonly)
				[5]: table_upvw (copied, read and write)
				[6]: tbl_2_upvw (copied, read and write)
			]]
			task_upvw.wait(5)
			if tbl_6_upvw.Core and tbl_6_upvw.Core.RemoteEvent then
				defer_upvr(pcall_upvr, table_upvw.clear, tbl_6_upvw.Core.RemoteEvent)
				defer_upvr(pcall_upvr, table_upvw.freeze, tbl_6_upvw.Core.RemoteEvent)
				tbl_6_upvw.Core.RemoteEvent = nil
			end
			defer_upvr(pcall_upvr, table_upvw.clear, tbl_2_upvw)
			defer_upvr(pcall_upvr, table_upvw.freeze, tbl_2_upvw)
			tbl_6_upvw = nil
			tbl_2_upvw = nil
			while true do
			end
		end)
	end
end)
local function var68_upvw(arg1, arg2) -- Line 244
	--[[ Upvalues[6]:
		[1]: tbl_2_upvw (read and write)
		[2]: getfenv_upvr_result1_upvr (readonly)
		[3]: Parent_upvw (read and write)
		[4]: tbl_4_upvr (readonly)
		[5]: setmetatable_upvr (readonly)
		[6]: type_upvr (readonly)
	]]
	local tbl_10 = {}
	local function __index(arg1_2, arg2_2) -- Line 246
		--[[ Upvalues[3]:
			[1]: tbl_2_upvw (copied, read and write)
			[2]: arg1 (readonly)
			[3]: getfenv_upvr_result1_upvr (copied, readonly)
		]]
		local var74 = tbl_2_upvw[arg2_2]
		if not var74 then
			local var75 = arg1
			if not var75 then
				var75 = getfenv_upvr_result1_upvr
			end
			var74 = var75[arg2_2]
		end
		return var74
	end
	tbl_10.__index = __index
	local var76
	if Parent_upvw:FindFirstChild("ADONIS_DEBUGMODE_ENABLED") then
		var76 = nil
	else
		var76 = tbl_4_upvr
	end
	tbl_10.__metatable = var76
	if arg2 and type_upvr(arg2) == "table" then
		var76 = nil
		for i_3, v_3 in arg2, nil, var76 do
			setmetatable_upvr({}, tbl_10)[i_3] = v_3
			local var77
		end
	end
	return var77
end
local function var78_upvr() -- Line 262
	--[[ Upvalues[2]:
		[1]: tbl_6_upvw (read and write)
		[2]: tbl_5_upvw (read and write)
	]]
	return {
		Client = tbl_6_upvw;
		Service = tbl_5_upvw;
	}
end
local function var80_upvr(arg1, arg2, arg3, arg4) -- Line 269
	--[[ Upvalues[11]:
		[1]: type_upvr (readonly)
		[2]: pcall_upvr (readonly)
		[3]: var27_upvr (readonly)
		[4]: tbl_6_upvw (read and write)
		[5]: var68_upvw (read and write)
		[6]: require_upvw (read and write)
		[7]: tbl_5_upvw (read and write)
		[8]: setfenv_upvr (readonly)
		[9]: getfenv_upvr (readonly)
		[10]: var32_upvw (read and write)
		[11]: var78_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local var81
	if type_upvr(arg1) ~= "string" then
		var81 = false
	else
		var81 = true
	end
	if not var81 then
		local children = arg1:IsA("StringValue")
	end
	local var83
	local var84
	if var81 then
		local pcall_upvr_result1_4, pcall_upvr_result2_2 = pcall_upvr(var27_upvr(var27_upvr(tbl_6_upvw.Core.Loadstring, "Cannot compile plugin due to Core.Loadstring missing")(arg1, var68_upvw({}, arg3)), "Failed to compile module"))
		var83 = pcall_upvr_result1_4
		var84 = pcall_upvr_result2_2
	elseif children then
		pcall_upvr_result2_2 = tbl_6_upvw.Core.LoadCode
		local var88 = pcall_upvr_result2_2
		if not var88 then
			function var88(...) -- Line 277
				--[[ Upvalues[2]:
					[1]: require_upvw (copied, read and write)
					[2]: tbl_6_upvw (copied, read and write)
				]]
				return require_upvw(tbl_6_upvw.Shared.FiOne, true)(...)
			end
		end
		local pcall_upvr_result1_2, pcall_upvr_result2 = pcall_upvr(var88, tbl_6_upvw.Functions.Base64Decode(arg1.Value), var68_upvw({}, arg3))
		var83 = pcall_upvr_result1_2
		var84 = pcall_upvr_result2
	else
		local pcall_upvr_result1, pcall_upvr_result2_4 = pcall_upvr(require_upvw, arg1)
		var83 = pcall_upvr_result1
		var84 = pcall_upvr_result2_4
	end
	if var83 then
		local var93
		if type_upvr(var84) == "function" then
			if arg2 then
				var93 = `Plugin: {arg1}`
				local function INLINED() -- Internal function, doesn't exist in bytecode
					var93 = var84
					return var93
				end
				if not arg4 and not var81 and not children or not INLINED() then
					var93 = setfenv_upvr(var84, var68_upvw(getfenv_upvr(var84), arg3))
				end
				local _, _ = tbl_5_upvw.TrackTask(var93, var93, function(arg1_3) -- Line 288
					--[[ Upvalues[2]:
						[1]: var32_upvw (copied, read and write)
						[2]: arg1 (readonly)
					]]
					var32_upvw(`Module encountered an error while loading: {arg1}\n{arg1_3}\n{debug.traceback()}`)
				end, var78_upvr(), var68_upvw)
			else
				var93 = `Thread: Plugin: {arg1}`
				local function INLINED_2() -- Internal function, doesn't exist in bytecode
					var93 = var84
					return var93
				end
				if not arg4 and not var81 and not children or not INLINED_2() then
					var93 = setfenv_upvr(var84, var68_upvw(getfenv_upvr(var84), arg3))
				end
				local _, _ = tbl_5_upvw.TrackTask(var93, var93, function(arg1_4) -- Line 298
					--[[ Upvalues[2]:
						[1]: var32_upvw (copied, read and write)
						[2]: arg1 (readonly)
					]]
					var32_upvw(`Module encountered an error while loading: {arg1}\n{arg1_4}\n{debug.traceback()}`)
				end, var78_upvr(), var68_upvw)
			end
		end
		tbl_6_upvw[arg1.Name] = var84
	else
		var32_upvw("Error while loading client module", arg1, var84)
	end
end
var38_upvr("Client setmetatable")
local tbl_8 = {}
local function __index(arg1, arg2) -- Line 336
	--[[ Upvalues[5]:
		[1]: pcall_upvr (readonly)
		[2]: var60_result1_upvw (read and write)
		[3]: type_upvr (readonly)
		[4]: tbl_5_upvw (read and write)
		[5]: var32_upvw (read and write)
	]]
	if arg2 == "Kill" then
		local pcall_upvr_result1_3, pcall_upvr_result2_5 = pcall_upvr(function() -- Line 338
			--[[ Upvalues[1]:
				[1]: var60_result1_upvw (copied, read and write)
			]]
			return var60_result1_upvw()
		end)
		if not pcall_upvr_result1_3 or type_upvr(pcall_upvr_result2_5) ~= "function" then
			tbl_5_upvw.Players.LocalPlayer:Kick("1x00353 Adonis (PlrClientIndexKlErr)")
			var32_upvw("Failed to retrieve Kill function")
			return function() -- Line 345
			end
		end
		return pcall_upvr_result2_5
	end
end
tbl_8.__index = __index
tbl_6_upvw = setmetatable_upvr({
	Handlers = {};
	Modules = {};
	Service = tbl_5_upvw;
	Module = script_upvw;
	Print = var31_upvw;
	Warn = var32_upvw;
	Deps = {};
	Pcall = var56_upvr;
	Routine = var59_upvr;
	OldPrint = print_upvr;
	LogError = logError_upvr;
	Disconnect = function(arg1) -- Line 328, Named "Disconnect"
		--[[ Upvalues[1]:
			[1]: tbl_5_upvw (read and write)
		]]
		tbl_5_upvw.Player:Kick(arg1 or "Disconnected from server")
	end;
}, tbl_8)
local var106_upvw = tbl_6_upvw
tbl_2_upvw = {
	Pcall = var56_upvr;
	GetEnv = var68_upvw;
	client = var106_upvw;
	Folder = Parent_upvw;
	Routine = var59_upvr;
	service = tbl_5_upvw;
	logError = logError_upvr;
	origEnv = getfenv_upvr_result1_upvr;
	log = var38_upvr;
	dumplog = var35_upvr;
}
local var108 = tbl_2_upvw
var38_upvr("Create service metatable")
tbl_5_upvw = require_upvw(Parent_upvw.Parent.Shared.Service)(function(arg1, arg2, arg3, ...) -- Line 368
	--[[ Upvalues[3]:
		[1]: logError_upvr (readonly)
		[2]: tostring_upvr (readonly)
		[3]: var60_result1_upvw (read and write)
	]]
	({})[1] = ...
	if arg1 == "MethodError" then
		logError_upvr("Client", `Method Error Occured: {arg2}`)
	else
		if arg1 == "ServerError" then
			logError_upvr("Client", tostring_upvr(arg2))
			return
		end
		if arg1 == "ReadError" then
			var60_result1_upvw()(tostring_upvr(arg2))
		end
	end
end, function(arg1, arg2, arg3) -- Line 389
	--[[ Upvalues[3]:
		[1]: isModule_upvr (readonly)
		[2]: script_upvw (read and write)
		[3]: Parent_upvw (read and write)
	]]
	if not isModule_upvr(arg1) and arg1 ~= script_upvw and arg1 ~= Parent_upvw and arg2 == nil then
		arg3.UnHook()
	end
end, tbl_11_upvr, var68_upvw(nil, {
	client = var106_upvw;
}))
local var112_upvw = tbl_5_upvw
var38_upvr("Localize")
local Localize = var112_upvw.Localize
local var113_result1_upvw = Localize(os)
table_upvw = Localize(table_upvw)
local var115_upvw = table_upvw
local var113_result1_upvw_2 = Localize(string)
coroutine_upvw = Localize(coroutine_upvw)
task_upvw = Localize(task_upvw)
local var117_upvw = task_upvw
var38_upvr("Wrap")
local Wrap_upvr = var112_upvw.Wrap
local UnWrap_upvr = var112_upvw.UnWrap
local __tostring
for i_4, v_4 in var112_upvw, nil, __tostring do
	if type_upvr(v_4) == "userdata" then
		var112_upvw[i_4] = Wrap_upvr(v_4, true)
	end
end
__tostring = true
Parent_upvw = Wrap_upvr(Parent_upvw, __tostring)
local var121_upvw = Parent_upvw
__tostring = true
rawequal_upvw = var112_upvw.RawEqual
__tostring = true
script_upvw = Wrap_upvr(script_upvw, __tostring)
local var122_upvw = script_upvw
__tostring = true
__tostring = true
local var118_result1_upvw = Wrap_upvr(workspace, __tostring)
local tbl = {}
local new_2_upvr = Instance.new
function tbl.new(arg1, arg2) -- Line 448
	--[[ Upvalues[3]:
		[1]: Wrap_upvr (readonly)
		[2]: new_2_upvr (readonly)
		[3]: UnWrap_upvr (readonly)
	]]
	return Wrap_upvr(new_2_upvr(arg1, UnWrap_upvr(arg2)), true)
end
function require_upvw(arg1, arg2) -- Line 452
	--[[ Upvalues[3]:
		[1]: var46_upvr (readonly)
		[2]: UnWrap_upvr (readonly)
		[3]: Wrap_upvr (readonly)
	]]
	if arg2 == true then
		return var46_upvr(UnWrap_upvr(arg1))
	end
	return Wrap_upvr(var46_upvr(UnWrap_upvr(arg1)), true)
end
var106_upvw.Service = var112_upvw
__tostring = true
var106_upvw.Module = Wrap_upvr(var106_upvw.Module, __tostring)
var38_upvr("Setting things up")
__tostring = nil
for i_5, v_5 in {
	_G = _G;
	game = Wrap_upvr(game, __tostring);
	spawn = defer_upvr;
	script = var122_upvw;
	getfenv = getfenv_upvr;
	setfenv = setfenv_upvr;
	workspace = var118_result1_upvw;
	getmetatable = getmetatable_upvr;
	setmetatable = setmetatable_upvr;
	loadstring = loadstring;
	coroutine = coroutine_upvw;
	rawequal = rawequal_upvw;
	typeof = typeof;
	print = var31_upvw;
	math = Localize(math);
	warn = var32_upvw;
	error = error;
	assert = var27_upvr;
	pcall = pcall_upvr;
	xpcall = xpcall;
	select = select;
	rawset = rawset;
	rawget = rawget;
	ipairs = ipairs_upvr;
	pairs = pairs;
	next = next;
	Rect = Localize(Rect);
	Axes = Localize(Axes);
	os = var113_result1_upvw;
	time = time;
	Faces = Localize(Faces);
	delay = task.delay;
	unpack = table.unpack;
	string = var113_result1_upvw_2;
	Color3 = Localize(Color3);
	newproxy = newproxy;
	tostring = tostring_upvr;
	tonumber = tonumber;
	Instance = tbl;
	TweenInfo = Localize(TweenInfo);
	BrickColor = Localize(BrickColor);
	NumberRange = Localize(NumberRange);
	ColorSequence = Localize(ColorSequence);
	NumberSequence = Localize(NumberSequence);
	ColorSequenceKeypoint = Localize(ColorSequenceKeypoint);
	NumberSequenceKeypoint = Localize(NumberSequenceKeypoint);
	PhysicalProperties = Localize(PhysicalProperties);
	Region3int16 = Localize(Region3int16);
	Vector3int16 = Localize(Vector3int16);
	require = require_upvw;
	table = var115_upvw;
	type = type_upvr;
	wait = task.wait;
	Enum = Wrap_upvr(Enum, __tostring);
	UDim = Localize(UDim);
	UDim2 = Localize(UDim2);
	Vector2 = Localize(Vector2);
	Vector3 = Localize(Vector3);
	Region3 = Region3;
	CFrame = Localize(CFrame);
	Ray = Localize(Ray);
	task = var117_upvw;
	tick = tick;
	service = var112_upvw;
}, nil, __tostring do
	var108[i_5] = v_5
end
var38_upvr("Return init function")
local module = {}
local any_freeze_result1_upvr = table_upvw.freeze({"Workspace", "Players", "Lighting", "ReplicatedStorage", "ReplicatedFirst", "ScriptContext", "JointsService", "LogService", "Teams", "SoundService", "StarterGui", "StarterPack", "StarterPlayer", "GroupService", "MarketplaceService", "HttpService", "TestService", "RunService", "NetworkClient"})
local table_freeze_result1_upvr = table.freeze({"Variables", "Functions", "Core", "Remote", "UI", "Process", "Anti"})
function __tostring(arg1, arg2) -- Line 535, Named "__call"
	--[[ Upvalues[25]:
		[1]: var38_upvr (readonly)
		[2]: var113_result1_upvw_2 (read and write)
		[3]: var121_upvw (read and write)
		[4]: var112_upvw (read and write)
		[5]: setfenv_upvr (readonly)
		[6]: tbl_4_upvr (readonly)
		[7]: setmetatable_upvr (readonly)
		[8]: var106_upvw (read and write)
		[9]: var46_upvr (readonly)
		[10]: UnWrap_upvr (readonly)
		[11]: var115_upvw (read and write)
		[12]: ipairs_upvr (readonly)
		[13]: var122_upvw (read and write)
		[14]: any_freeze_result1_upvr (readonly)
		[15]: tbl_11_upvr (readonly)
		[16]: var59_upvr (readonly)
		[17]: logError_upvr (readonly)
		[18]: var118_result1_upvw (read and write)
		[19]: table_freeze_result1_upvr (readonly)
		[20]: var80_upvr (readonly)
		[21]: var56_upvr (readonly)
		[22]: var113_result1_upvw (read and write)
		[23]: type_upvr (readonly)
		[24]: getmetatable_upvr (readonly)
		[25]: var117_upvw (read and write)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	var38_upvr("Begin init")
	local any_match_result1, any_match_result2 = var113_result1_upvw_2.match(arg2.Name, "(.*)\\(.*)")
	local Folder = arg2.Folder
	if not Folder then
		Folder = var121_upvw
	end
	var121_upvw = var112_upvw.Wrap(Folder)
	if var121_upvw:FindFirstChild("ADONIS_DEBUGMODE_ENABLED") then
		arg2.DebugMode = true
	else
		arg2.DebugMode = false
	end
	var38_upvr("Adding ACLI logs to the client logs")
	if arg2.acliLogs then
		for _, v_6 in arg2.acliLogs do
			var38_upvr(v_6)
		end
	end
	var38_upvr("Clearing environment")
	setfenv_upvr(1, setmetatable_upvr({}, {
		__metatable = tbl_4_upvr;
	}))
	var38_upvr("Loading necessary client values")
	var106_upvw.Folder = var121_upvw
	var106_upvw.UIFolder = var121_upvw:WaitForChild("UI", 9000000000)
	var106_upvw.Shared = var121_upvw.Parent:WaitForChild("Shared", 9000000000)
	var106_upvw.Loader = arg2.Loader
	var106_upvw.Module = arg2.Module
	var106_upvw.DepsName = any_match_result2
	var106_upvw.TrueStart = arg2.Start
	var106_upvw.LoadingTime = arg2.LoadingTime
	var106_upvw.RemoteName = any_match_result1
	var106_upvw.DebugMode = arg2.DebugMode
	var106_upvw.Typechecker = var46_upvr(UnWrap_upvr(var106_upvw.Shared.Typechecker))
	var106_upvw.Changelog = var46_upvr(UnWrap_upvr(var106_upvw.Shared.Changelog))
	var106_upvw.FormattedChangelog = var115_upvw.create(#var106_upvw.Changelog)
	var38_upvr("Fomratting chatlogs")
	for i_7, v_7 in ipairs_upvr(var106_upvw.Changelog) do
		var106_upvw.FormattedChangelog[i_7] = (function(arg1_5) -- Line 575, Named "applyColour"
			--[[ Upvalues[1]:
				[1]: var113_result1_upvw_2 (copied, read and write)
			]]
			local any_sub_result1 = arg1_5:sub(1, 2)
			if any_sub_result1 == "[v" or any_sub_result1 == "[1" or any_sub_result1 == "[0" or any_sub_result1 == "1." or arg1_5:sub(1, 1) == 'v' then
				return `<font color='#8FAEFF'>{arg1_5}</font>`
			end
			if arg1_5:sub(1, 6) == "[Patch" then
				return `<font color='#F0B654'>{arg1_5}</font>`
			end
			if arg1_5:sub(1, 9) == "Version: " then
				return `<b>{arg1_5}</b>`
			end
			if arg1_5:sub(1, 2) == "# " then
				return `<b>{var113_result1_upvw_2.sub(arg1_5, 3)}</b>`
			end
			return arg1_5
		end)(v_7)
		local _
	end
	var38_upvr("Setting up material icons")
	local tbl_7 = {}
	local var46_upvr_result1_upvr = var46_upvr(UnWrap_upvr(var106_upvw.Shared.MatIcons))
	function tbl_7.__index(arg1_6, arg2_3) -- Line 601
		--[[ Upvalues[1]:
			[1]: var46_upvr_result1_upvr (readonly)
		]]
		local var214 = var46_upvr_result1_upvr[arg2_3]
		if var214 then
			arg1_6[arg2_3] = `rbxassetid://{var214}`
			return arg1_6[arg2_3]
		end
	end
	if not arg2.DebugMode then
	else
	end
	tbl_7.__metatable = tbl_4_upvr
	var106_upvw.MatIcons = setmetatable_upvr({}, tbl_7)
	var46_upvr_result1_upvr = var38_upvr
	var46_upvr_result1_upvr("Get dependencies")
	var46_upvr_result1_upvr = var121_upvw:WaitForChild("Dependencies", 9000000000):GetChildren()
	local children_2, NONE_2, NONE = var121_upvw:WaitForChild("Dependencies", 9000000000):GetChildren()
	for _, v_8 in children_2, NONE_2, NONE do
		var106_upvw.Deps[v_8.Name] = v_8
	end
	children_2 = var38_upvr
	children_2("Destroy script object")
	children_2 = var122_upvw
	children_2.Parent = nil
	children_2 = var38_upvr
	children_2("Initial services caching")
	children_2 = any_freeze_result1_upvr
	for _, _ in children_2 do
	end
	children_2 = var38_upvr
	children_2("Add service specific")
	children_2 = tbl_11_upvr
	local LocalPlayer = var112_upvw.Players.LocalPlayer
	if not LocalPlayer then
		LocalPlayer = (function() -- Line 632
			--[[ Upvalues[1]:
				[1]: var112_upvw (copied, read and write)
			]]
			var112_upvw.Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
			return var112_upvw.Players.LocalPlayer
		end)()
	end
	children_2.Player = LocalPlayer
	children_2 = tbl_11_upvr
	children_2.PlayerGui = tbl_11_upvr.Player:FindFirstChildWhichIsA("PlayerGui")
	children_2 = tbl_11_upvr.PlayerGui
	if not children_2 then
		children_2 = var59_upvr
		children_2(function() -- Line 638
			--[[ Upvalues[2]:
				[1]: tbl_11_upvr (copied, readonly)
				[2]: logError_upvr (copied, readonly)
			]]
			local PlayerGui = tbl_11_upvr.Player:WaitForChild("PlayerGui", 120)
			if not PlayerGui then
				logError_upvr("PlayerGui unable to be fetched? [Waited 120 Seconds]")
			else
				tbl_11_upvr.PlayerGui = PlayerGui
			end
		end)
	end
	children_2 = tbl_11_upvr
	function children_2.Filter(arg1_7, arg2_4, arg3) -- Line 647
		--[[ Upvalues[2]:
			[1]: var106_upvw (copied, read and write)
			[2]: var112_upvw (copied, read and write)
		]]
		local var223
		local function INLINED_3() -- Internal function, doesn't exist in bytecode
			var223 = arg2_4
			return var223
		end
		if not arg3 or not INLINED_3() then
			var223 = var112_upvw.Player
		end
		return var106_upvw.Remote.Get("Filter", arg1_7, var223, arg3 or arg2_4)
	end
	children_2 = tbl_11_upvr
	function children_2.LaxFilter(arg1_8, arg2_5) -- Line 650
		--[[ Upvalues[1]:
			[1]: var112_upvw (copied, read and write)
		]]
		local var225 = arg2_5
		if not var225 then
			var225 = var112_upvw.Player
		end
		local var226 = arg2_5
		if not var226 then
			var226 = var112_upvw.Player
		end
		return var112_upvw.Filter(arg1_8, var225, var226)
	end
	children_2 = tbl_11_upvr
	function children_2.BroadcastFilter(arg1_9, arg2_6) -- Line 653
		--[[ Upvalues[2]:
			[1]: var106_upvw (copied, read and write)
			[2]: var112_upvw (copied, read and write)
		]]
		local var228 = arg2_6
		if not var228 then
			var228 = var112_upvw.Player
		end
		return var106_upvw.Remote.Get("BroadcastFilter", arg1_9, var228)
	end
	children_2 = tbl_11_upvr
	function children_2.IsMobile() -- Line 657
		--[[ Upvalues[1]:
			[1]: var112_upvw (copied, read and write)
		]]
		local TouchEnabled = var112_upvw.UserInputService.TouchEnabled
		if TouchEnabled then
			TouchEnabled = not var112_upvw.UserInputService.MouseEnabled
			if TouchEnabled then
				TouchEnabled = not var112_upvw.UserInputService.KeyboardEnabled
			end
		end
		return TouchEnabled
	end
	children_2 = tbl_11_upvr
	function children_2.LocalContainer() -- Line 663
		--[[ Upvalues[3]:
			[1]: var106_upvw (copied, read and write)
			[2]: var112_upvw (copied, read and write)
			[3]: var118_result1_upvw (copied, read and write)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		local Variables = var106_upvw.Variables
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [6] 5. Error Block 8 start (CF ANALYSIS FAILED)
		if not Variables.LocalContainer.Parent then
			-- KONSTANTERROR: [11] 8. Error Block 6 start (CF ANALYSIS FAILED)
			Variables.LocalContainer = var112_upvw.New("Folder", {
				Parent = var118_result1_upvw;
				Archivable = false;
				Name = `__ADONIS_LOCALCONTAINER_{var112_upvw.HttpService:GenerateGUID(false)}`;
			})
			-- KONSTANTERROR: [11] 8. Error Block 6 end (CF ANALYSIS FAILED)
		end
		do
			return Variables.LocalContainer
		end
		-- KONSTANTERROR: [6] 5. Error Block 8 end (CF ANALYSIS FAILED)
	end
	children_2 = tbl_11_upvr
	children_2.IncognitoPlayers = {}
	children_2 = var38_upvr
	children_2("Loading core modules")
	children_2 = table_freeze_result1_upvr
	for _, v_10 in children_2 do
		local SOME = var121_upvw.Core:FindFirstChild(v_10)
		if SOME then
			var38_upvr(`~! Loading Core Module: {v_10}`)
			var80_upvr(SOME, true, {
				script = var122_upvw;
			}, true)
		end
	end
	children_2 = {}
	local var237_upvr = children_2
	local tbl_9_upvr = {}
	function var106_upvw.Finish_Loading() -- Line 694
		--[[ Upvalues[8]:
			[1]: var38_upvr (copied, readonly)
			[2]: var106_upvw (copied, read and write)
			[3]: tbl_9_upvr (readonly)
			[4]: var56_upvr (copied, readonly)
			[5]: arg2 (readonly)
			[6]: var237_upvr (readonly)
			[7]: var112_upvw (copied, read and write)
			[8]: var113_result1_upvw (copied, read and write)
		]]
		var38_upvr("Client fired finished loading")
		if var106_upvw.Core.Key then
			var38_upvr("~! Doing run after loaded")
			for _, v_11 in tbl_9_upvr do
				var56_upvr(v_11, arg2)
			end
			var38_upvr("~! Doing run last")
			for _, v_12 in var237_upvr do
				var56_upvr(v_12, arg2)
			end
			var38_upvr("Finish loading")
			function var106_upvw.Finish_Loading() -- Line 711
			end
			var106_upvw.LoadingTime()
			var112_upvw.Events.FinishedLoading:Fire(var113_result1_upvw.time())
			var38_upvr("~! FINISHED LOADING!")
		else
			var38_upvr("Client missing remote key")
			var106_upvw.Kill()("Missing remote key")
		end
	end
	var38_upvr("~! Init cores")
	for _, v_13 in table_freeze_result1_upvr do
		local var245 = var106_upvw[v_13]
		var38_upvr(`~! INIT: {v_13}`)
		if var245 and (type_upvr(var245) == "table" or type_upvr(var245) == "userdata" and getmetatable_upvr(var245) == "ReadOnly_Table") then
			if var245.RunLast then
				var115_upvw.insert(var237_upvr, var245.RunLast)
				var245.RunLast = nil
			end
			if var245.RunAfterInit then
				var115_upvw.insert({}, var245.RunAfterInit)
				var245.RunAfterInit = nil
			end
			if var245.RunAfterPlugins then
				var115_upvw.insert({}, var245.RunAfterPlugins)
				var245.RunAfterPlugins = nil
			end
			if var245.RunAfterLoaded then
				var115_upvw.insert(tbl_9_upvr, var245.RunAfterLoaded)
				var245.RunAfterLoaded = nil
			end
			if var245.Init then
				var38_upvr(`Run init for {v_13}`)
				var56_upvr(var245.Init, arg2)
				var245.Init = nil
			end
		end
	end
	var38_upvr("~! Running after init")
	for _, v_14 in {} do
		var56_upvr(v_14, arg2)
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	end
	var38_upvr("~! Running plugins")
	for _, v_15 in var121_upvw.Plugins:GetChildren() do
		if v_15.Name ~= "README" then
			var117_upvw.defer(var80_upvr, v_15, false, {
				script = v_15;
				cPcall = var106_upvw.cPcall;
			})
		end
	end
	var38_upvr("~! Running after plugins")
	for _, v_16 in {} do
		var56_upvr(v_16, arg2)
		-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	end
	var38_upvr("Initial loading complete")
	var106_upvw.AllModulesLoaded = true
	var112_upvw.Events.AllModulesLoaded:Fire(var113_result1_upvw.time())
	var112_upvw.Events.ClientInitialized:Fire()
	var38_upvr("~! Return success")
	return "SUCCESS"
end
module.__call = __tostring
if not var121_upvw:FindFirstChild("ADONIS_DEBUGMODE_ENABLED") then
	__tostring = "Adonis"
else
	__tostring = tbl_4_upvr
end
module.__metatable = __tostring
function __tostring() -- Line 795
	return "Adonis"
end
module.__tostring = __tostring
return var112_upvw.NewProxy(module)

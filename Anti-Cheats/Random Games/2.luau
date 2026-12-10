-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-17 04:48:23
-- Luau version 6, Types version 3
-- Time taken: 0.018131 seconds

-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
local vran_client_logs = shared.vran_client_logs
if not vran_client_logs then
	vran_client_logs = {}
end
shared.vran_client_logs = vran_client_logs
local game_upvr = game
local script_upvr = script
local getmetatable_upvr = getmetatable
local setmetatable = setmetatable
local typeof_upvr = typeof
local pcall_upvr = pcall
local pairs_upvr = pairs
local string_upvr = string
local tostring_upvr = tostring
local table_upvr = table
local type_upvr = type
local Enum_upvr = Enum
local task_upvr = task
local function var15(arg1, arg2) -- Line 13
	local var16 = arg1
	if not var16 then
		var16 = error(arg2 or "Assertion Failed", 2)
	end
	return var16
end
setfenv(1, setmetatable({}, {
	__metatable = {};
}))
local warn_upvr = warn
local function var18_upvw(...) -- Line 24
	--[[ Upvalues[1]:
		[1]: warn_upvr (readonly)
	]]
	warn_upvr("CLIENT | VRAN ::", ...)
end
local print_upvr = print
local function _(...) -- Line 29
	--[[ Upvalues[1]:
		[1]: print_upvr (readonly)
	]]
	print_upvr("CLIENT | VRAN ::", ...)
end
local coroutine_upvr = coroutine
local function getService(arg1) -- Line 45
	--[[ Upvalues[1]:
		[1]: game_upvr (readonly)
	]]
	return game_upvr:GetService(arg1)
end
local function DeepCopy_upvr(arg1) -- Line 50, Named "DeepCopy"
	--[[ Upvalues[5]:
		[1]: typeof_upvr (readonly)
		[2]: type_upvr (readonly)
		[3]: tostring_upvr (readonly)
		[4]: pairs_upvr (readonly)
		[5]: DeepCopy_upvr (readonly)
	]]
	local function _(arg1_2) -- Line 51, Named "Serialize"
		--[[ Upvalues[3]:
			[1]: typeof_upvr (copied, readonly)
			[2]: type_upvr (copied, readonly)
			[3]: tostring_upvr (copied, readonly)
		]]
		if typeof_upvr(arg1_2) == "Instance" then
			return arg1_2:GetFullName()
		end
		if type_upvr(arg1_2) == "table" then
			return "{table}"
		end
		return tostring_upvr(arg1_2)
	end
	for i, v in pairs_upvr(arg1) do
		if type_upvr(v) == "table" then
			({})[i] = DeepCopy_upvr(v)
		else
			-- KONSTANTERROR: Expression was reused, decompilation is incorrect
			;({})[i] = v
		end
	end
	-- KONSTANTERROR: Expression was reused, decompilation is incorrect
	return {}
end
local insert_upvr = table_upvr.insert
local char_upvr = string_upvr.char
local bxor_upvr = bit32.bxor
local byte_upvr = string_upvr.byte
local sub_upvr = string_upvr.sub
local concat_upvr = table_upvr.concat
local function _(arg1, arg2) -- Line 73, Named "v7"
	--[[ Upvalues[6]:
		[1]: insert_upvr (readonly)
		[2]: char_upvr (readonly)
		[3]: bxor_upvr (readonly)
		[4]: byte_upvr (readonly)
		[5]: sub_upvr (readonly)
		[6]: concat_upvr (readonly)
	]]
	local module = {}
	for i_2 = 1, #arg1 do
		insert_upvr(module, char_upvr(bxor_upvr(byte_upvr(sub_upvr(arg1, i_2, i_2 + 1)), byte_upvr(sub_upvr(arg2, 1 + i_2 % #arg2, 1 + i_2 % #arg2 + 1))) % 256))
	end
	return concat_upvr(module)
end
repeat
	task_upvr.wait()
until game_upvr:IsLoaded()
local getService_result1_4_upvr = getService("Players")
local LocalPlayer_upvr = getService_result1_4_upvr.LocalPlayer
repeat
	task_upvr.wait()
until LocalPlayer_upvr
repeat
	task_upvr.wait()
until LocalPlayer_upvr.Character
if not LocalPlayer_upvr.Character then
	local _ = LocalPlayer_upvr.CharacterAdded:Wait()
end
local getService_result1 = getService("RunService")
local getService_result1_3_upvr = getService("LogService")
local getService_result1_5 = getService("UserInputService")
local Remote = script_upvr:FindFirstChild("Remote")
if not Remote then
	return LocalPlayer_upvr:Kick("Tampering has been detected: EDD-5731")
end
local SOME = getService("ReplicatedStorage"):WaitForChild(Remote.Value, 5)
if not SOME then
	return LocalPlayer_upvr:Kick("Tampering has been detected: EDD-5731")
end
local ASYNC_upvr = SOME:WaitForChild("ASYNC")
local VRAN = SOME:FindFirstChild("VRAN")
var15(ASYNC_upvr, "ASYNC not found in ReplicatedStorage")
var15(VRAN, "VRAN not found in ReplicatedStorage")
Remote:Destroy()
if not script_upvr:FindFirstChild("MEMORY_CHECK") then
	ASYNC_upvr:FireServer("Tampering has been detected: ECF-8517", script_upvr.Name, "BYPASSING", nil, true)
else
	if not script_upvr:FindFirstChild("MEMORY_THRESHOLD_MB") then
		ASYNC_upvr:FireServer("Tampering has been detected: DEB-7112", script_upvr.Name, "BYPASSING", nil, true)
		return
	end
	if not script_upvr:FindFirstChild("MASTER_KEY") then
		ASYNC_upvr:FireServer("Tampering has been detected: EFA-4025", script_upvr.Name, "BYPASSING", nil, true)
		return
	end
	if not script_upvr:FindFirstChild("MASTER_KEY") or not script_upvr.MASTER_KEY.Value then
	end
	if not script_upvr:FindFirstChild("MEMORY_CHECK") or not script_upvr.MEMORY_CHECK.Value then
	end
	if not script_upvr:FindFirstChild("MEMORY_THRESHOLD_MB") or not script_upvr.MEMORY_THRESHOLD_MB.Value then
	end
	script_upvr:FindFirstChild("MASTER_KEY"):Destroy()
	script_upvr:FindFirstChild("MEMORY_CHECK"):Destroy()
	script_upvr:FindFirstChild("MEMORY_THRESHOLD_MB"):Destroy()
	local tbl_upvr = {"rconsolewarn", "getcustomasset", "setrawmetatable", "getspecialinfo", "identifyexecutor", "setclipboard", "getconstants", "getregistry", "getcallingscript", "rconsolename", "queue_on_teleport", "returning json", "gui made by kujo", "getproto", "appendfile", "shattervast", "listfiles", "fireproximityprompt", "writefile", "getscripthash", "rconsoleerr", "cache_replace", "firetouchinterest", "hookfunction", "reviz admin", "checkcaller", "current identity is [0789]", "getsenv", "loadfile", "getnamecallmethod", "getstack", "hookmetamethod", "run_secure_function", "getrawmetatable", "setreadonly", "tetanus reloaded hooked", "gethiddenproperty", "rconsoleinput", "newcclosure", "getgenv", "write_clipboard", "protect_gui", "getloadedmodules", "cloneref", "rconsoleprint", "HookMT", "secure_call", "getprotos", "setproto", "getsynasset", "saveinstance", "Couldn't find the target's root part%. :[", "getconstant", "getscripthash", "hookfunction", "setnamecallmethod", "getupvalue", "get_thread_identity", "getupvalues", "infinite yield is already", "isreadonly", "setupvalue", "setconstant", "gettenv", "getconnections", "failed to parse json", "infinite yield is already loaded", "Couldn't find target with input:", "cache_invalidate", "getsenv", "setstack", "delfile", "hookmetamethod", "rconsoleclear", "iy_debug", "getscripthash", "Found target with input:", "kill by Avexus#1234 initialized", "hookmetamethod", "getscriptclosure", "create_secure_function", "gethui", "sethiddenproperty", "rconsoleinfo", "iy is already loaded", "makefolder", "getproto", "gui made by kujo", "^Chunk %w+, at Line %d+", "delfolder", "setscriptable", "getmenv", "isfile", "hookfunction", "getsenv", "HttpGet", "getnilinstances", "getcallingscript", "set_thread_identity", "animation not registered:", "unable to resolve asset id", "failed to decode mesh data"}
	local selected_upvr = select(2, pcall_upvr(getService_result1.IsStudio, getService_result1))
	local function var50_upvr(arg1) -- Line 242
		--[[ Upvalues[3]:
			[1]: getmetatable_upvr (readonly)
			[2]: type_upvr (readonly)
			[3]: typeof_upvr (readonly)
		]]
		if type_upvr(arg1) == "table" or typeof_upvr(arg1) == "userdata" then
			if arg1.IsProxy and arg1:IsProxy() then
				return true
			end
		end
		return false
	end
	local function var51_upvw(arg1) -- Line 253
		--[[ Upvalues[3]:
			[1]: typeof_upvr (readonly)
			[2]: var51_upvw (read and write)
			[3]: var50_upvr (readonly)
		]]
		local var6_result1 = typeof_upvr(arg1)
		if var6_result1 == "Instance" then
			return arg1
		end
		if var6_result1 == "table" then
			for i_3, v_2 in arg1 do
				({})[i_3] = var51_upvw(v_2)
				local var58
			end
			return var58
		end
		if var50_upvr(arg1) then
			return arg1:GetObject()
		end
		return arg1
	end
	local getService_result1_upvr = getService("NetworkClient")
	local var61_upvw
	local function var59_upvr(arg1, arg2, arg3) -- Line 270
		--[[ Upvalues[6]:
			[1]: getService_result1_upvr (readonly)
			[2]: var61_upvw (read and write)
			[3]: task_upvr (readonly)
			[4]: ASYNC_upvr (readonly)
			[5]: script_upvr (readonly)
			[6]: selected_upvr (readonly)
		]]
		if not getService_result1_upvr or arg1 == '_' or not var61_upvw then
			return true
		end
		local wait = task_upvr.wait
		wait(0.5)
		if arg1 == "kick" then
			wait = ASYNC_upvr:FireServer
			wait(arg2, script_upvr.Name, var61_upvw, nil, arg3)
		elseif arg1 == "crash" then
			if selected_upvr then
				wait = "kick"
			else
				wait = "crash"
			end
			ASYNC_upvr:FireServer(arg2, script_upvr.Name, var61_upvw, wait, arg3)
		end
		return true
	end
	local var64_upvr = true
	local math_upvr = math
	local getService_result1_2_upvr = getService("Stats")
	local const_number_upvr = 30
	task_upvr.spawn(function() -- Line 287
		--[[ Upvalues[8]:
			[1]: var64_upvr (readonly)
			[2]: selected_upvr (readonly)
			[3]: task_upvr (readonly)
			[4]: math_upvr (readonly)
			[5]: getService_result1_2_upvr (readonly)
			[6]: Enum_upvr (readonly)
			[7]: const_number_upvr (readonly)
			[8]: var59_upvr (readonly)
		]]
		if not var64_upvr then
		else
			local const_number = 0
			while not selected_upvr do
				task_upvr.wait(1)
				local any_floor_result1 = math_upvr.floor(getService_result1_2_upvr:GetMemoryUsageMbForTag(Enum_upvr.DeveloperMemoryTag.Gui))
				if const_number_upvr <= any_floor_result1 - const_number and 0 < const_number and 0 < any_floor_result1 then
					var59_upvr("kick", "Potential GUI related exploit: AAC-7549", true)
				end
			end
		end
	end)
	local newproxy_result1_upvr = newproxy(true)
	local var71_upvw = true
	local getmetatable_upvr_result1 = getmetatable_upvr(newproxy_result1_upvr)
	function getmetatable_upvr_result1.__index() -- Line 310
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __index")
	end
	function getmetatable_upvr_result1.__newindex() -- Line 311
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __newindex")
	end
	function getmetatable_upvr_result1.__tostring() -- Line 312
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __tostring")
	end
	function getmetatable_upvr_result1.__unm() -- Line 313
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __unm")
	end
	function getmetatable_upvr_result1.__add() -- Line 314
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __add")
	end
	function getmetatable_upvr_result1.__sub() -- Line 315
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __sub")
	end
	function getmetatable_upvr_result1.__mul() -- Line 316
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __mul")
	end
	function getmetatable_upvr_result1.__div() -- Line 317
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __div")
	end
	function getmetatable_upvr_result1.__mod() -- Line 318
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __mod")
	end
	function getmetatable_upvr_result1.__pow() -- Line 319
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __pow")
	end
	function getmetatable_upvr_result1.__len() -- Line 320
		--[[ Upvalues[1]:
			[1]: LocalPlayer_upvr (readonly)
		]]
		LocalPlayer_upvr:Kick("Proxy method __len")
	end
	getmetatable_upvr_result1.__metatable = "the metatable is locked!"
	getService_result1_5.WindowFocused:Connect(function() -- Line 324
		--[[ Upvalues[2]:
			[1]: task_upvr (readonly)
			[2]: var71_upvw (read and write)
		]]
		task_upvr.delay(1, function() -- Line 325
			--[[ Upvalues[1]:
				[1]: var71_upvw (copied, read and write)
			]]
			var71_upvw = true
		end)
	end)
	getService_result1_5.WindowFocusReleased:Connect(function() -- Line 330
		--[[ Upvalues[1]:
			[1]: var71_upvw (read and write)
		]]
		var71_upvw = false
	end)
	local function check_upvr(arg1) -- Line 334, Named "check"
		--[[ Upvalues[2]:
			[1]: tbl_upvr (readonly)
			[2]: string_upvr (readonly)
		]]
		for _, v_3 in tbl_upvr do
			if not string_upvr.find(string_upvr.lower(arg1), "unable to resolve asset id", 1, true) and not string_upvr.find(string_upvr.lower(arg1), "failed to decode mesh data", 1, true) and not string_upvr.find(string_upvr.lower(arg1), "animation not registered:", 1, true) and (string_upvr.match(string_upvr.lower(arg1), string_upvr.lower(v_3)) or string_upvr.match(arg1, v_3)) then
				return true
			end
		end
	end
	local rawequal_upvr = rawequal
	getService_result1_3_upvr.MessageOut:Connect(function(arg1) -- Line 372
		--[[ Upvalues[4]:
			[1]: type_upvr (readonly)
			[2]: pcall_upvr (readonly)
			[3]: var59_upvr (readonly)
			[4]: check_upvr (readonly)
		]]
		if type_upvr(arg1) ~= "string" then
			pcall_upvr(var59_upvr, "crash", "Tampering attempt detected: BED-7023", true)
		elseif check_upvr(arg1) then
			var59_upvr("crash", "Exploit attempt detected: AAF-4407", true)
		end
	end)
	local vran_client_logs_2_upvr = shared.vran_client_logs
	getService("ScriptContext").Error:Connect(function(arg1, arg2, arg3) -- Line 380
		--[[ Upvalues[8]:
			[1]: tostring_upvr (readonly)
			[2]: getService_result1_3_upvr (readonly)
			[3]: pairs_upvr (readonly)
			[4]: string_upvr (readonly)
			[5]: table_upvr (readonly)
			[6]: vran_client_logs_2_upvr (readonly)
			[7]: var59_upvr (readonly)
			[8]: check_upvr (readonly)
		]]
		-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
		local tostring_upvr_result1_2 = tostring_upvr(arg2)
		local tostring_upvr_result1 = tostring_upvr(arg3)
		local var103
		-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [16] 17. Error Block 2 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [16] 17. Error Block 2 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [17] 18. Error Block 3 start (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [17] 18. Error Block 3 end (CF ANALYSIS FAILED)
		-- KONSTANTERROR: [19] 19. Error Block 44 start (CF ANALYSIS FAILED)
		local any_GetLogHistory_result1 = getService_result1_3_upvr:GetLogHistory()
		var103 = false
		if tostring_upvr_result1 then
			for i_5, v_4 in pairs_upvr(any_GetLogHistory_result1) do
				if v_4.message == tostring_upvr(arg1) and any_GetLogHistory_result1[i_5 + 1] and any_GetLogHistory_result1[i_5 + 1].message == tostring_upvr_result1_2 then
					var103 = true
				end
			end
		else
			var103 = true
		end
		-- KONSTANTERROR: [19] 19. Error Block 44 end (CF ANALYSIS FAILED)
	end)
	local setmetatable_result1_upvr = setmetatable({}, {
		__mode = 'k';
	})
	var51_upvw(getService_result1_4_upvr).ChildRemoved:Connect(function(arg1) -- Line 417
		--[[ Upvalues[1]:
			[1]: setmetatable_result1_upvr (readonly)
		]]
		if arg1:IsA("Player") then
			setmetatable_result1_upvr[arg1] = true
		end
	end)
	local xpcall_upvr = xpcall
	local workspace_upvr = workspace
	local var51_upvw_result1_upvr_4 = var51_upvw(game_upvr)
	local var51_upvw_result1_upvr_8 = var51_upvw(getService_result1_3_upvr)
	local var51_upvw_result1_upvr = var51_upvw(VRAN)
	local var51_upvw_result1_upvr_6 = var51_upvw(Instance.new("RemoteFunction"))
	;(function(arg1, ...) -- Line 33
		--[[ Upvalues[1]:
			[1]: coroutine_upvr (readonly)
		]]
		return coroutine_upvr.resume(coroutine_upvr.create(arg1), ...)
	end)(function() -- Line 423
		--[[ Upvalues[16]:
			[1]: task_upvr (readonly)
			[2]: xpcall_upvr (readonly)
			[3]: var51_upvw (read and write)
			[4]: LocalPlayer_upvr (readonly)
			[5]: workspace_upvr (readonly)
			[6]: pcall_upvr (readonly)
			[7]: string_upvr (readonly)
			[8]: var59_upvr (readonly)
			[9]: var18_upvw (read and write)
			[10]: getService_result1_4_upvr (readonly)
			[11]: setmetatable_result1_upvr (readonly)
			[12]: var51_upvw_result1_upvr_4 (readonly)
			[13]: var51_upvw_result1_upvr_8 (readonly)
			[14]: var51_upvw_result1_upvr (readonly)
			[15]: newproxy_result1_upvr (readonly)
			[16]: var51_upvw_result1_upvr_6 (readonly)
		]]
		task_upvr.wait(1)
		while true do
			local var118_upvw = false
			task_upvr.spawn(xpcall_upvr, function() -- Line 427
				--[[ Upvalues[11]:
					[1]: var51_upvw (copied, read and write)
					[2]: LocalPlayer_upvr (copied, readonly)
					[3]: workspace_upvr (copied, readonly)
					[4]: pcall_upvr (copied, readonly)
					[5]: string_upvr (copied, readonly)
					[6]: var59_upvr (copied, readonly)
					[7]: var18_upvw (copied, read and write)
					[8]: getService_result1_4_upvr (copied, readonly)
					[9]: setmetatable_result1_upvr (copied, readonly)
					[10]: var51_upvw_result1_upvr_4 (copied, readonly)
					[11]: var118_upvw (read and write)
				]]
				local var51_upvw_result1_upvr_7 = var51_upvw(LocalPlayer_upvr)
				local var51_upvw_result1_upvr_2 = var51_upvw(workspace_upvr)
				local var7_result1_3, pcall_upvr_result2_2 = pcall_upvr(function() -- Line 431
					--[[ Upvalues[2]:
						[1]: var51_upvw_result1_upvr_7 (readonly)
						[2]: var51_upvw_result1_upvr_2 (readonly)
					]]
					var51_upvw_result1_upvr_7.Kick(var51_upvw_result1_upvr_2, "Unauthorized Kick Modification Test - VRAN")
				end)
				local pcall_upvr_result1_10, var7_result2_2 = pcall_upvr(function() -- Line 434
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_2 (readonly)
					]]
					var51_upvw_result1_upvr_2:Kick("Unauthorized Kick Modification Test - VRAN")
				end)
				if var7_result1_3 or pcall_upvr_result2_2 ~= "Expected ':' not '.' calling member function Kick" or pcall_upvr_result1_10 or (string_upvr.match(var7_result2_2, "^Kick is not a valid member of Workspace \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_2:GetFullName() then
					var59_upvr("kick", "Anti-kick mechanism detected: DAC-9650", true)
					var18_upvw(var7_result1_3, pcall_upvr_result2_2, '|', pcall_upvr_result1_10, var7_result2_2)
				end
				if 1 < #getService_result1_4_upvr:GetPlayers() then
					for _, v_5 in getService_result1_4_upvr:GetPlayers() do
						local var51_upvw_result1_upvr_5 = var51_upvw(v_5)
						local function INLINED_3() -- Internal function, doesn't exist in bytecode
							local pcall_upvr_result1, var7_result2 = pcall_upvr(function() -- Line 454
								--[[ Upvalues[1]:
									[1]: var51_upvw_result1_upvr_5 (readonly)
								]]
								var51_upvw_result1_upvr_5:Kick("Unauthorized Kick Modification Test - VRAN")
							end)
							local var7_result1_2, pcall_upvr_result2_10 = pcall_upvr(var51_upvw_result1_upvr_7.Kick, var51_upvw_result1_upvr_5, "Unauthorized Kick Modification Test - VRAN")
							return var7_result1_2
						end
						if var51_upvw_result1_upvr_5 and not setmetatable_result1_upvr[var51_upvw_result1_upvr_5] and var51_upvw_result1_upvr_5.Parent == getService_result1_4_upvr and var51_upvw_result1_upvr_5 ~= var51_upvw_result1_upvr_7 and (INLINED_3() or pcall_upvr_result2_10 ~= "Cannot kick a non-local Player from a LocalScript" or pcall_upvr_result1 or var7_result2 ~= "Cannot kick a non-local Player from a LocalScript") then
							var59_upvr("kick", "Anti-kick mechanism detected: CAA-7205", true)
							var18_upvw(var7_result1_2, pcall_upvr_result2_10, '|', pcall_upvr_result1, var7_result2)
						end
					end
				end
				local var7_result1, pcall_upvr_result2 = pcall_upvr(function() -- Line 471
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_7 (readonly)
					]]
					var51_upvw_result1_upvr_7:KicK("Unauthorized Kick Modification Test - VRAN")
				end)
				if var7_result1 or (string_upvr.match(pcall_upvr_result2, "^%a+ is not a valid member of Player \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_7:GetFullName() then
					var59_upvr("kick", "Anti-kick mechanism detected: BFB-1382", true)
				end
				local pcall_upvr_result1_12, var7_result2_5 = pcall_upvr(var51_upvw(var51_upvw_result1_upvr_2).GetRealPhysicsFPS, var51_upvw_result1_upvr_4)
				local function INLINED_4() -- Internal function, doesn't exist in bytecode
					var51_upvw_result1_upvr_5 = "Expected ':' not '.' calling member function GetRealPhysicsFPS"
					return string_upvr.match(var7_result2_5, var51_upvw_result1_upvr_5)
				end
				if pcall_upvr_result1_12 or not INLINED_4() then
					var51_upvw_result1_upvr_5 = "FPS manipulation detected: FED-8677"
					var59_upvr("kick", var51_upvw_result1_upvr_5, true)
				end
				var118_upvw = true
			end, function() -- Line 484
				--[[ Upvalues[1]:
					[1]: var59_upvr (copied, readonly)
				]]
				var59_upvr("crash", "Tampering attempt detected: FBB-5495", true)
			end)
			task_upvr.spawn(xpcall_upvr, function() -- Line 488
				--[[ Upvalues[3]:
					[1]: task_upvr (copied, readonly)
					[2]: var118_upvw (read and write)
					[3]: var59_upvr (copied, readonly)
				]]
				task_upvr.wait(4)
				if not var118_upvw then
					var59_upvr("kick", "Anti-kick mechanism detected: EEE-2792", true)
				end
			end, function() -- Line 493
				--[[ Upvalues[1]:
					[1]: var59_upvr (copied, readonly)
				]]
				var59_upvr("crash", "Tampering attempt detected: AED-3523", true)
			end)
			local var147_upvw = false
			task_upvr.spawn(xpcall_upvr, function() -- Line 498
				--[[ Upvalues[11]:
					[1]: var51_upvw (copied, read and write)
					[2]: workspace_upvr (copied, readonly)
					[3]: pcall_upvr (copied, readonly)
					[4]: var51_upvw_result1_upvr_8 (copied, readonly)
					[5]: string_upvr (copied, readonly)
					[6]: var59_upvr (copied, readonly)
					[7]: var51_upvw_result1_upvr (copied, readonly)
					[8]: LocalPlayer_upvr (copied, readonly)
					[9]: newproxy_result1_upvr (copied, readonly)
					[10]: var51_upvw_result1_upvr_6 (copied, readonly)
					[11]: var147_upvw (read and write)
				]]
				local var51_upvw_result1_upvr_3 = var51_upvw(workspace_upvr)
				local pcall_upvr_result1_9, pcall_upvr_result2_9 = pcall_upvr(function() -- Line 502
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_8 (copied, readonly)
					]]
					var51_upvw_result1_upvr_8:getlogHistory()
				end)
				local pcall_upvr_result1_8, var7_result2_3 = pcall_upvr(function() -- Line 505
					--[[ Upvalues[2]:
						[1]: var51_upvw_result1_upvr_8 (copied, readonly)
						[2]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr_8.GetLogHistory(var51_upvw_result1_upvr_3)
				end)
				local pcall_upvr_result1_11, pcall_upvr_result2_7 = pcall_upvr(function() -- Line 508
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr_3:GetLogHistory()
				end)
				if pcall_upvr_result1_9 or (string_upvr.match(pcall_upvr_result2_9, "^%a+ is not a valid member of LogService \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_8:GetFullName() or pcall_upvr_result1_8 or var7_result2_3 ~= "Expected ':' not '.' calling member function GetLogHistory" or pcall_upvr_result1_11 or (string_upvr.match(pcall_upvr_result2_7, "^GetLogHistory is not a valid member of Workspace \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_3:GetFullName() then
					var59_upvr("kick", "Hook detected in GetLogHistory function: AFA-0250", true)
				end
				local pcall_upvr_result1_7, var7_result2_4 = pcall_upvr(function() -- Line 522
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr (copied, readonly)
					]]
					var51_upvw_result1_upvr:fireserver()
				end)
				local pcall_upvr_result1_6, pcall_upvr_result2_6 = pcall_upvr(function() -- Line 525
					--[[ Upvalues[2]:
						[1]: var51_upvw_result1_upvr (copied, readonly)
						[2]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr.FireServer(var51_upvw_result1_upvr_3)
				end)
				local pcall_upvr_result1_5, pcall_upvr_result2_5 = pcall_upvr(function() -- Line 528
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr_3:FireServer()
				end)
				if pcall_upvr_result1_7 or (string_upvr.match(var7_result2_4, "^%a+ is not a valid member of RemoteEvent \"(.+)\"$") or "") ~= var51_upvw_result1_upvr:GetFullName() or pcall_upvr_result1_6 or pcall_upvr_result2_6 ~= "Expected ':' not '.' calling member function FireServer" or pcall_upvr_result1_5 or (string_upvr.match(pcall_upvr_result2_5, "^FireServer is not a valid member of Workspace \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_3:GetFullName() then
					LocalPlayer_upvr:Kick("Hook detected in FireServer function: AEC-6133")
				end
				pcall_upvr(var51_upvw_result1_upvr.FireServer, newproxy_result1_upvr, newproxy_result1_upvr)
				local pcall_upvr_result1_4, pcall_upvr_result2_4 = pcall_upvr(function() -- Line 543
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_6 (copied, readonly)
					]]
					var51_upvw_result1_upvr_6:invokeserver()
				end)
				local pcall_upvr_result1_3, pcall_upvr_result2_8 = pcall_upvr(function() -- Line 546
					--[[ Upvalues[2]:
						[1]: var51_upvw_result1_upvr_6 (copied, readonly)
						[2]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr_6.InvokeServer(var51_upvw_result1_upvr_3)
				end)
				local pcall_upvr_result1_2, pcall_upvr_result2_3 = pcall_upvr(function() -- Line 549
					--[[ Upvalues[1]:
						[1]: var51_upvw_result1_upvr_3 (readonly)
					]]
					var51_upvw_result1_upvr_3:InvokeServer()
				end)
				if pcall_upvr_result1_4 or (string_upvr.match(pcall_upvr_result2_4, "^%a+ is not a valid member of RemoteFunction \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_6:GetFullName() or pcall_upvr_result1_3 or pcall_upvr_result2_8 ~= "Expected ':' not '.' calling member function InvokeServer" or pcall_upvr_result1_2 or (string_upvr.match(pcall_upvr_result2_3, "^InvokeServer is not a valid member of Workspace \"(.+)\"$") or "") ~= var51_upvw_result1_upvr_3:GetFullName() then
					var59_upvr("kick", "Hook detected in InvokeServer function: AFC-1833", true)
				end
				pcall_upvr(var51_upvw_result1_upvr_6.InvokeServer, newproxy_result1_upvr, var51_upvw_result1_upvr)
				var147_upvw = true
			end, function() -- Line 564
				--[[ Upvalues[1]:
					[1]: var59_upvr (copied, readonly)
				]]
				var59_upvr("crash", "Tampering attempt detected: EDB-8401", true)
			end)
			task_upvr.spawn(xpcall_upvr, function() -- Line 568
				--[[ Upvalues[3]:
					[1]: task_upvr (copied, readonly)
					[2]: var147_upvw (read and write)
					[3]: var59_upvr (copied, readonly)
				]]
				task_upvr.wait(4)
				if not var147_upvw then
					var59_upvr("kick", "Remote and/or logservice spoofcheck failed: ABF-8748", true)
				end
			end, function() -- Line 573
				--[[ Upvalues[1]:
					[1]: var59_upvr (copied, readonly)
				]]
				var59_upvr("crash", "Tampering attempt detected: ECD-8185", true)
			end)
			task_upvr.wait(5)
		end
	end)
	var51_upvw_result1_upvr_6 = "Backpack"
	var51_upvw_result1_upvr_8 = 60
	var51_upvw_result1_upvr_4 = LocalPlayer_upvr:WaitForChild(var51_upvw_result1_upvr_6, var51_upvw_result1_upvr_8)
	if var51_upvw_result1_upvr_4 then
		var51_upvw_result1_upvr = LocalPlayer_upvr.Backpack
		var51_upvw_result1_upvr_4 = var51_upvw_result1_upvr.ChildAdded
		function var51_upvw_result1_upvr_6(arg1) -- Line 347
			--[[ Upvalues[5]:
				[1]: task_upvr (readonly)
				[2]: LocalPlayer_upvr (readonly)
				[3]: Enum_upvr (readonly)
				[4]: rawequal_upvr (readonly)
				[5]: var59_upvr (readonly)
			]]
			task_upvr.wait()
			local Backpack = LocalPlayer_upvr:FindFirstChild("Backpack")
			local var92
			local function INLINED() -- Internal function, doesn't exist in bytecode
				var92 = arg1:IsDescendantOf(Backpack)
				return var92
			end
			if not arg1 or not Backpack or not INLINED() then
			else
				var92 = arg1:IsA("Tool")
				if not var92 then
					if arg1.ClassName ~= "HopperBin" then
						var92 = false
					else
						var92 = true
					end
				end
				if not var92 then return end
				local function INLINED_2() -- Internal function, doesn't exist in bytecode
					local BinType = arg1.BinType
					return rawequal_upvr(BinType, Enum_upvr.BinType.Grab)
				end
				if arg1.ClassName == "HopperBin" and (INLINED_2() or rawequal_upvr(BinType, Enum_upvr.BinType.Clone) or rawequal_upvr(BinType, Enum_upvr.BinType.Hammer) or rawequal_upvr(BinType, Enum_upvr.BinType.GameTool)) then
					var59_upvr("kick", "Detected unauthorized building tools: DFB-9234")
				end
			end
		end
		var51_upvw_result1_upvr_4 = var51_upvw_result1_upvr_4:Connect
		var51_upvw_result1_upvr_4(var51_upvw_result1_upvr_6)
	end
end

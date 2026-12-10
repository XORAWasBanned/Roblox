-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-20 04:44:57
-- Luau version 6, Types version 3
-- Time taken: 0.020360 seconds

while true do
	game.Destroy(script)
	script.Parent = nil
	local wait_upvr_2 = wait
	local wait_upvr = task.wait
	local spawn_upvr = task.spawn
	local xpcall_upvw = xpcall
	local debug_upvr = debug
	local game_upvr = game
	local rawget_upvr = rawget
	local getfenv_upvw = getfenv
	local setfenv_upvw = setfenv
	local workspace_upvr = workspace
	local wrap_upvr = coroutine.wrap
	local var12_result1_upvr = getfenv_upvw()
	local warn_upvr = warn
	local type_upvr = type
	local newproxy_upvw = newproxy
	local setmetatable_upvw = setmetatable
	local getmetatable_upvw = getmetatable
	local coroutine_upvr = coroutine
	local Game = Game
	local Workspace_upvr = Workspace
	local BindableEvent_upvr = Instance.new("BindableEvent")
	local typeof_upvr = typeof
	local task_upvr = task
	local isfrozen_upvr = table.isfrozen
	local Instance_upvr = Instance
	BindableEvent_upvr.Destroy(BindableEvent_upvr)
	local function detected_upvr(...) -- Line 58, Named "detected"
		print("detected for", ...)
	end
	local var87
	if not wrap_upvr or not coroutine_upvr or not typeof_upvr or not type_upvr or not getfenv_upvw or not ipairs or not pairs or not isfrozen_upvr or not workspace_upvr or not game_upvr or not Workspace_upvr or not Game or not wait_upvr_2 or not task_upvr or not wait_upvr or not getmetatable_upvw or not newproxy_upvw or not setmetatable_upvw or not setfenv_upvw or not rawget_upvr or not rawequal or not math.random or not assert or not xpcall_upvw or not debug_upvr or not debug_upvr.info then
		return detected_upvr(debug_upvr.info(1, 'l'))
	end
	local wrap_upvr_result1 = wrap_upvr(function() -- Line 67
		return "hi"
	end)
	if not wrap_upvr_result1 or type_upvr(wrap_upvr_result1) ~= "function" then
		return detected_upvr(debug_upvr.info(1, 'l'))
	end
	if wrap_upvr_result1() == "hi" then
	end
	local any_create_result1_upvr = coroutine_upvr.create(function() -- Line 83
		--[[ Upvalues[8]:
			[1]: wait_upvr (readonly)
			[2]: getfenv_upvw (read and write)
			[3]: setmetatable_upvw (read and write)
			[4]: task_upvr (readonly)
			[5]: newproxy_upvw (read and write)
			[6]: setfenv_upvw (read and write)
			[7]: coroutine_upvr (readonly)
			[8]: debug_upvr (readonly)
		]]
		while true do
			wait_upvr()
			getfenv_upvw(0)
			setmetatable_upvw({}, {})
			task_upvr.wait(0)
			newproxy_upvw(true)
			getfenv_upvw(0)
			setfenv_upvw(0, {})
			coroutine_upvr.running()
			local tbl_7 = {}
			local function __index() -- Line 93
			end
			tbl_7.__index = __index
			tbl_7.__metatable = "such a bypasser :3"
			setmetatable_upvw({}, tbl_7)
			debug_upvr.info(2, 's')
			debug_upvr.info(2, 'f')
			setfenv_upvw(1, {})
		end
	end)
	wrap_upvr(function() -- Line 76, Named "test_fenv"
		--[[ Upvalues[4]:
			[1]: setfenv_upvw (read and write)
			[2]: getfenv_upvw (read and write)
			[3]: var12_result1_upvr (readonly)
			[4]: detected_upvr (readonly)
		]]
		setfenv_upvw(0, {})
		if getfenv_upvw(0) == var12_result1_upvr then
			detected_upvr(2)
		end
	end)()
	coroutine_upvr.resume(any_create_result1_upvr)
	if typeof_upvr(game_upvr) ~= "Instance" or game_upvr ~= Game or workspace_upvr ~= Workspace_upvr or typeof_upvr(workspace_upvr) ~= "Instance" or typeof_upvr(Workspace_upvr) ~= "Instance" or type_upvr(workspace_upvr) ~= "userdata" or type_upvr(Workspace_upvr) ~= "userdata" or type_upvr(game_upvr) ~= "userdata" or type_upvr(Game) ~= "userdata" then
		detected_upvr(1)
	else
		wrap_upvr(function() -- Line 105
			--[[ Upvalues[4]:
				[1]: wait_upvr (readonly)
				[2]: coroutine_upvr (readonly)
				[3]: any_create_result1_upvr (readonly)
				[4]: detected_upvr (readonly)
			]]
			while true do
				wait_upvr()
				if coroutine_upvr.status(any_create_result1_upvr) ~= "suspended" then
					detected_upvr(2)
					return
				end
			end
		end)()
		setfenv_upvw(1, {})
		local function var37(...) -- Line 117
			--[[ Upvalues[4]:
				[1]: debug_upvr (readonly)
				[2]: xpcall_upvw (read and write)
				[3]: warn_upvr (readonly)
				[4]: detected_upvr (readonly)
			]]
			local var38_upvr = ...
			local var39_upvw
			if debug_upvr.info(var38_upvr, 'n') == "newproxy" then
				xpcall_upvw(function() -- Line 121
					--[[ Upvalues[1]:
						[1]: var38_upvr (readonly)
					]]
					return var38_upvr(54)
				end, function() -- Line 123
					--[[ Upvalues[2]:
						[1]: var39_upvw (read and write)
						[2]: debug_upvr (copied, readonly)
					]]
					var39_upvw = debug_upvr.info(2, 'f')
				end)
				return var39_upvw
			end
			if debug_upvr.info(var38_upvr, 'n') == "getfenv" then
				xpcall_upvw(function() -- Line 129
					--[[ Upvalues[1]:
						[1]: var38_upvr (readonly)
					]]
					return var38_upvr(199)
				end, function() -- Line 131
					--[[ Upvalues[2]:
						[1]: var39_upvw (read and write)
						[2]: debug_upvr (copied, readonly)
					]]
					var39_upvw = debug_upvr.info(2, 'f')
				end)
			end
			xpcall_upvw(function() -- Line 135
				--[[ Upvalues[1]:
					[1]: var38_upvr (readonly)
				]]
				return var38_upvr()
			end, function() -- Line 137
				--[[ Upvalues[2]:
					[1]: var39_upvw (read and write)
					[2]: debug_upvr (copied, readonly)
				]]
				var39_upvw = debug_upvr.info(2, 'f')
			end)
			if not var39_upvw then
				warn_upvr("Failed to fetch safe function", debug_upvr.info(var38_upvr, 'n'))
				detected_upvr(4)
			end
			return var39_upvw
		end
		local var37_result1_upvw_3 = var37(getfenv_upvw)
		local var37_result1_upvw_5 = var37(setmetatable_upvw)
		local var37_result1_upvw_2 = var37(setfenv_upvw)
		local var37_result1_upvw = var37(newproxy_upvw)
		local var37_result1_upvw_6 = var37(pcall)
		xpcall_upvw = var37(xpcall_upvw)
		local var51_upvw = xpcall_upvw
		local var37_result1_upvr = var37(debug_upvr.info)
		local function var53_upvw(...) -- Line 156
			--[[ Upvalues[2]:
				[1]: getmetatable_upvw (read and write)
				[2]: type_upvr (readonly)
			]]
			local var54 = ...
			if getmetatable_upvw(var54) and type_upvr(getmetatable_upvw(var54)) == "table" then
				return false
			end
			return true
		end
		if not var53_upvw(game_upvr) or not var53_upvw(workspace_upvr) or not var53_upvw(Game) or not var53_upvw(Workspace_upvr) then
			detected_upvr("Unlocked MT")
		end
		local tbl_4 = {}
		local function __index() -- Line 168
			--[[ Upvalues[1]:
				[1]: detected_upvr (readonly)
			]]
			detected_upvr("IndexTrap")
		end
		tbl_4.__index = __index
		local function __newindex() -- Line 171
			--[[ Upvalues[1]:
				[1]: detected_upvr (readonly)
			]]
			detected_upvr("NewIndexTrap")
		end
		tbl_4.__newindex = __newindex
		local function __namecall() -- Line 174
			--[[ Upvalues[1]:
				[1]: detected_upvr (readonly)
			]]
			detected_upvr("Namecall Trap")
		end
		tbl_4.__namecall = __namecall
		tbl_4.__type = "Instance"
		local var21_result1_2_upvr = getmetatable_upvw(var37_result1_upvw(true))
		wrap_upvr(function() -- Line 181
			--[[ Upvalues[2]:
				[1]: detected_upvr (readonly)
				[2]: var21_result1_2_upvr (readonly)
			]]
			local tbl = {}
			local function __index() -- Line 183
				--[[ Upvalues[1]:
					[1]: detected_upvr (copied, readonly)
				]]
				detected_upvr("IndexTrap2")
			end
			tbl.__index = __index
			local function __newindex() -- Line 186
				--[[ Upvalues[1]:
					[1]: detected_upvr (copied, readonly)
				]]
				detected_upvr("NewIndexTrap2")
			end
			tbl.__newindex = __newindex
			local function __namecall() -- Line 190
				--[[ Upvalues[1]:
					[1]: detected_upvr (copied, readonly)
				]]
				detected_upvr("Namecall Trap2")
			end
			tbl.__namecall = __namecall
			tbl.__type = "Instance"
			for i, v in tbl do
				var21_result1_2_upvr[i] = v
			end
		end)()
		local var50_result1, _ = var37_result1_upvw_6(function() -- Line 198
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr.FindService(game_upvr, "GetService")
		end)
		if not var50_result1 then
			detected_upvr(7)
		end
		local var50_result1_2, _ = var37_result1_upvw_6(function() -- Line 204
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr.FindService(game_upvr, "Workspace")
		end)
		if not var50_result1_2 then
			detected_upvr(7)
		end
		local var37_result1_upvw_6_result1, _ = var37_result1_upvw_6(function() -- Line 210
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr.FindService("Workspace")
		end)
		if var37_result1_upvw_6_result1 then
			detected_upvr(7)
		end
		local tbl_2_upvr = {}
		function var87() -- Line 217
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr:__________________________________________()
		end
		var51_upvw(var87, function() -- Line 219
			--[[ Upvalues[2]:
				[1]: tbl_2_upvr (readonly)
				[2]: var37_result1_upvr (readonly)
			]]
			tbl_2_upvr.__namecall = var37_result1_upvr(2, 'f')
		end)
		function var87() -- Line 222
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr.hi
		end
		var51_upvw(var87, function() -- Line 224
			--[[ Upvalues[2]:
				[1]: tbl_2_upvr (readonly)
				[2]: var37_result1_upvr (readonly)
			]]
			tbl_2_upvr.__index = var37_result1_upvr(2, 'f')
		end)
		function var87() -- Line 227
			--[[ Upvalues[2]:
				[1]: game_upvr (readonly)
				[2]: var37_result1_upvw (read and write)
			]]
			game_upvr.Hi = var37_result1_upvw()
		end
		var51_upvw(var87, function() -- Line 229
			--[[ Upvalues[2]:
				[1]: tbl_2_upvr (readonly)
				[2]: var37_result1_upvr (readonly)
			]]
			tbl_2_upvr.__newindex = var37_result1_upvr(2, 'f')
		end)
		var87 = game_upvr
		tbl_2_upvr.__type = typeof_upvr(var87)
		function var87() -- Line 233
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			for _, _ in game_upvr do
			end
		end
		var51_upvw(var87, function(arg1) -- Line 237
			--[[ Upvalues[4]:
				[1]: warn_upvr (readonly)
				[2]: detected_upvr (readonly)
				[3]: tbl_2_upvr (readonly)
				[4]: var37_result1_upvr (readonly)
			]]
			if not arg1 or arg1.find(arg1, "userdata") then
				warn_upvr("guh")
				detected_upvr(3)
			end
			tbl_2_upvr.__iter = var37_result1_upvr(2, 'f')
		end)
		function var87() -- Line 244
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr + game_upvr
		end
		var51_upvw(var87, function(arg1) -- Line 246
			--[[ Upvalues[4]:
				[1]: warn_upvr (readonly)
				[2]: detected_upvr (readonly)
				[3]: tbl_2_upvr (readonly)
				[4]: var37_result1_upvr (readonly)
			]]
			if not arg1 or arg1.find(arg1, "userdata") then
				warn_upvr("guh")
				detected_upvr(3)
			end
			tbl_2_upvr.__add = var37_result1_upvr(2, 'f')
		end)
		function var87() -- Line 253
			--[[ Upvalues[1]:
				[1]: game_upvr (readonly)
			]]
			return game_upvr - game_upvr
		end
		var51_upvw(var87, function(arg1) -- Line 255
			--[[ Upvalues[4]:
				[1]: warn_upvr (readonly)
				[2]: detected_upvr (readonly)
				[3]: tbl_2_upvr (readonly)
				[4]: var37_result1_upvr (readonly)
			]]
			if not arg1 or arg1.find(arg1, "userdata") then
				warn_upvr("guh")
				detected_upvr(3)
			end
			tbl_2_upvr.__sub = var37_result1_upvr(2, 'f')
		end)
		function var87() -- Line 262
		end
		var51_upvw(var87, function() -- Line 264
		end)
		function var87() -- Line 267
		end
		var51_upvw(var87, function() -- Line 269
		end)
		local function var89_upvw(arg1, arg2) -- Line 274
			--[[ Upvalues[3]:
				[1]: var37_result1_upvw_6 (read and write)
				[2]: var37_result1_upvr (readonly)
				[3]: detected_upvr (readonly)
			]]
			local _, var50_result2_2 = var37_result1_upvw_6(function(...) -- Line 275
				--[[ Upvalues[2]:
					[1]: var37_result1_upvr (copied, readonly)
					[2]: arg1 (readonly)
				]]
				return var37_result1_upvr(arg1, "slnaf")
			end)
			if var50_result2_2 then
			else
				local tbl_6 = {var37_result1_upvr(arg1, "slnaf")}
				if not tbl_6[1] or not tbl_6[2] or not tbl_6[3] or not tbl_6[4] or not tbl_6[5] then
					detected_upvr("NoInfo")
				end
				if tbl_6[2] ~= -1 or tbl_6[1] ~= "[C]" or tbl_6[3] ~= arg2 then
				end
				detected_upvr("CClosure Check")
			end
		end
		var87 = tbl_2_upvr.__namecall
		local function INLINED() -- Internal function, doesn't exist in bytecode
			var87 = tbl_2_upvr.__index
			return var87
		end
		local function INLINED_2() -- Internal function, doesn't exist in bytecode
			var87 = tbl_2_upvr.__newindex
			return var87
		end
		if not var87 or not INLINED() or not INLINED_2() then
			var87 = detected_upvr
			var87("Method Checks")
			return
		end
		var87 = typeof_upvr(game_upvr.GetDescendants(game_upvr)[1])
		if var87 ~= "Instance" then
			var87 = warn_upvr
			var87("guh line 277")
			var87 = detected_upvr
			var87(3)
		end
		var87 = 0
		for _, _ in var12_result1_upvr do
			var87 += 1
		end
		if var87 ~= 3 then
			detected_upvr(2)
		end
		local var94_upvw
		var37_result1_upvw_6(function() -- Line 312
			--[[ Upvalues[3]:
				[1]: var94_upvw (read and write)
				[2]: tbl_2_upvr (readonly)
				[3]: Workspace_upvr (readonly)
			]]
			var94_upvw = tbl_2_upvr.__index(Workspace_upvr, "Parent")
		end)
		if not var94_upvw or var94_upvw ~= game_upvr then
			detected_upvr(1)
		end
		wrap_upvr(function() -- Line 329
			--[[ Upvalues[2]:
				[1]: var37_result1_upvw_6 (read and write)
				[2]: detected_upvr (readonly)
			]]
			if var37_result1_upvw_6(loadstring, "") then
				detected_upvr(5)
			end
		end)
		local __index_6_upvr = tbl_2_upvr.__index
		wrap_upvr(function() -- Line 334
			--[[ Upvalues[4]:
				[1]: __index_6_upvr (readonly)
				[2]: tbl_2_upvr (readonly)
				[3]: warn_upvr (readonly)
				[4]: detected_upvr (readonly)
			]]
			if __index_6_upvr ~= tbl_2_upvr.__index then
				warn_upvr("detected 214")
				detected_upvr(3)
				return
			end
		end)()
		while true do
			local var15_result1 = wrap_upvr(function() -- Line 346
				return ":3"
			end)
			if not var15_result1 or type_upvr(var15_result1) ~= "function" then
				return detected_upvr(debug_upvr.info(1, 'l'))
			end
			if var15_result1() ~= ":3" then
				return detected_upvr(debug_upvr.info(1, 'l'))
			end
			wrap_upvr(function() -- Line 356
				--[[ Upvalues[2]:
					[1]: debug_upvr (readonly)
					[2]: detected_upvr (readonly)
				]]
				if debug_upvr.info(2, 'f') then
					print("detected line 286")
					detected_upvr(4)
				end
			end)()
			wrap_upvr(function() -- Line 362
				--[[ Upvalues[4]:
					[1]: var51_upvw (read and write)
					[2]: var37_result1_upvr (readonly)
					[3]: var37_result1_upvw_3 (read and write)
					[4]: var37_result1_upvw_2 (read and write)
				]]
				local var103_upvw
				var51_upvw(function() -- Line 364
					--[[ Upvalues[1]:
						[1]: var103_upvw (read and write)
					]]
					return var103_upvw(999999999999)
				end, function() -- Line 366
					--[[ Upvalues[2]:
						[1]: var103_upvw (read and write)
						[2]: var37_result1_upvr (copied, readonly)
					]]
					var103_upvw = var37_result1_upvr(2, 'f')
				end)
				local var37_result1_upvw_3_result1_3 = var37_result1_upvw_3(var103_upvw)
				if not var37_result1_upvw_3_result1_3 or not var37_result1_upvw_3_result1_3.getfenv or var37_result1_upvw_3_result1_3.getfenv == var37_result1_upvw_3 then
				else
					print = var37_result1_upvw_3_result1_3.print -- Setting global
					var37_result1_upvw_2 = var37_result1_upvw_3_result1_3.setfenv
					print("hi", var37_result1_upvw_3_result1_3)
					var37_result1_upvw_2(1, var37_result1_upvw_3_result1_3)
				end
			end)()
			local freeze_upvr = table.freeze
			wrap_upvr(function() -- Line 378
				--[[ Upvalues[17]:
					[1]: var37_result1_upvw_5 (read and write)
					[2]: detected_upvr (readonly)
					[3]: getmetatable_upvw (read and write)
					[4]: debug_upvr (readonly)
					[5]: var53_upvw (read and write)
					[6]: wrap_upvr (readonly)
					[7]: freeze_upvr (readonly)
					[8]: isfrozen_upvr (readonly)
					[9]: var37_result1_upvw_6 (read and write)
					[10]: var37_result1_upvw (read and write)
					[11]: typeof_upvr (readonly)
					[12]: type_upvr (readonly)
					[13]: spawn_upvr (readonly)
					[14]: wait_upvr_2 (readonly)
					[15]: wait_upvr (readonly)
					[16]: tbl_2_upvr (readonly)
					[17]: var37_result1_upvw_3 (read and write)
				]]
				local tbl_5 = {}
				local function __index() -- Line 380
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__index")
				end
				tbl_5.__index = __index
				local function __newindex() -- Line 383
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__newindex")
				end
				tbl_5.__newindex = __newindex
				local function __mul() -- Line 386
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__mul")
				end
				tbl_5.__mul = __mul
				local function __eq() -- Line 389
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__eq")
				end
				tbl_5.__eq = __eq
				local function __idiv() -- Line 392
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__idiv")
				end
				tbl_5.__idiv = __idiv
				local function __call() -- Line 395
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__call")
				end
				tbl_5.__call = __call
				local function __unm() -- Line 398
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__unm")
				end
				tbl_5.__unm = __unm
				local function __add() -- Line 401
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__add")
				end
				tbl_5.__add = __add
				local function __sub() -- Line 404
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__sub")
				end
				tbl_5.__sub = __sub
				local function __tostring() -- Line 407
					return ""
				end
				tbl_5.__tostring = __tostring
				local function __lt() -- Line 410
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__lt")
				end
				tbl_5.__lt = __lt
				local function __le() -- Line 413
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__le")
				end
				tbl_5.__le = __le
				local function __len() -- Line 416
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__len")
				end
				tbl_5.__len = __len
				local function __iter() -- Line 419
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__iter")
				end
				tbl_5.__iter = __iter
				local var47_result1_upvr = var37_result1_upvw_5({}, tbl_5)
				local getmetatable_upvw_result1_2 = getmetatable_upvw(var47_result1_upvr)
				local var116 = 0
				for var127, _ in getmetatable_upvw_result1_2 do
					var116 += 1
				end
				if var116 ~= 14 and var116 ~= 15 then
					var127 = 'l'
					return detected_upvr(debug_upvr.info(1, var127))
				end
				getmetatable_upvw_result1_2.__metatable = "The metatable is locked"
				if not var53_upvw(var47_result1_upvr) then
					var127 = 'l'
					return detected_upvr(debug_upvr.info(1, var127))
				end
				if getmetatable_upvw(var47_result1_upvr) ~= "The metatable is locked" then
					var127 = 'l'
					return detected_upvr(debug_upvr.info(1, var127))
				end
				local tbl_3 = {}
				function var127() -- Line 475, Named "__index"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__index2")
				end
				tbl_3.__index = var127
				function var127() -- Line 478, Named "__newindex"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__newindex2")
				end
				tbl_3.__newindex = var127
				function var127() -- Line 481, Named "__mul"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__mul2")
				end
				tbl_3.__mul = var127
				function var127() -- Line 484, Named "__eq"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__eq2")
				end
				tbl_3.__eq = var127
				function var127() -- Line 487, Named "__idiv"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__idiv2")
				end
				tbl_3.__idiv = var127
				function var127() -- Line 490, Named "__call"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__call2")
				end
				tbl_3.__call = var127
				function var127() -- Line 493, Named "__unm"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__unm2")
				end
				tbl_3.__unm = var127
				function var127() -- Line 496, Named "__add"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__add2")
				end
				tbl_3.__add = var127
				function var127() -- Line 499, Named "__sub"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__sub2")
				end
				tbl_3.__sub = var127
				function var127() -- Line 502, Named "__tostring"
					return ""
				end
				tbl_3.__tostring = var127
				function var127() -- Line 505, Named "__lt"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__lt2")
				end
				tbl_3.__lt = var127
				function var127() -- Line 508, Named "__le"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__le2")
				end
				tbl_3.__le = var127
				function var127() -- Line 511, Named "__len"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__len2")
				end
				tbl_3.__len = var127
				function var127() -- Line 514, Named "__iter"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__iter2")
				end
				tbl_3.__iter = var127
				function var127() -- Line 517, Named "__namecall"
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("__namecall2")
				end
				tbl_3.__namecall = var127
				var127 = "Instance"
				tbl_3.__type = var127
				local setnewproxy_result1_upvr = (function(arg1) -- Line 438, Named "setnewproxy"
					--[[ Upvalues[11]:
						[1]: wrap_upvr (copied, readonly)
						[2]: freeze_upvr (copied, readonly)
						[3]: isfrozen_upvr (copied, readonly)
						[4]: detected_upvr (copied, readonly)
						[5]: debug_upvr (copied, readonly)
						[6]: var37_result1_upvw_6 (copied, read and write)
						[7]: var37_result1_upvw (copied, read and write)
						[8]: getmetatable_upvw (copied, read and write)
						[9]: typeof_upvr (copied, readonly)
						[10]: type_upvr (copied, readonly)
						[11]: spawn_upvr (copied, readonly)
					]]
					-- KONSTANTERROR: [0] 1. Error Block 1 start (CF ANALYSIS FAILED)
					wrap_upvr(function() -- Line 439
						--[[ Upvalues[2]:
							[1]: freeze_upvr (copied, readonly)
							[2]: arg1 (readonly)
						]]
						freeze_upvr(arg1)
					end)()
					wrap_upvr(function() -- Line 442
						--[[ Upvalues[5]:
							[1]: isfrozen_upvr (copied, readonly)
							[2]: arg1 (readonly)
							[3]: detected_upvr (copied, readonly)
							[4]: debug_upvr (copied, readonly)
							[5]: var37_result1_upvw_6 (copied, read and write)
						]]
						if not isfrozen_upvr(arg1) then
							return detected_upvr(debug_upvr.info(1, 'l'))
						end
						local var50_result1_5, var50_result2_3 = var37_result1_upvw_6(function() -- Line 446
							--[[ Upvalues[1]:
								[1]: arg1 (copied, readonly)
							]]
							arg1.hi = ""
							arg1.g = ""
							arg1.g = 'd'
						end)
						if var50_result1_5 then
							return detected_upvr(debug_upvr.info(1, 'l'))
						end
					end)()
					local getmetatable_upvw_result1, var21_result2, var21_result3 = getmetatable_upvw(var37_result1_upvw(true))
					-- KONSTANTERROR: [0] 1. Error Block 1 end (CF ANALYSIS FAILED)
					-- KONSTANTERROR: [38] 37. Error Block 6 start (CF ANALYSIS FAILED)
					-- KONSTANTERROR: [38] 37. Error Block 6 end (CF ANALYSIS FAILED)
					-- KONSTANTERROR: [22] 23. Error Block 2 start (CF ANALYSIS FAILED)
					-- KONSTANTWARNING: Failed to evaluate expression, replaced with nil [38.7]
					-- KONSTANTERROR: [22] 23. Error Block 2 end (CF ANALYSIS FAILED)
				end)(tbl_3)
				var127 = setnewproxy_result1_upvr
				local function INLINED_3() -- Internal function, doesn't exist in bytecode
					var127 = setnewproxy_result1_upvr
					return typeof_upvr(var127) ~= "Instance"
				end
				if type_upvr(var127) ~= "userdata" or INLINED_3() then
				end
				function var127() -- Line 525
					--[[ Upvalues[9]:
						[1]: var37_result1_upvw_6 (copied, read and write)
						[2]: wait_upvr_2 (copied, readonly)
						[3]: setnewproxy_result1_upvr (readonly)
						[4]: wait_upvr (copied, readonly)
						[5]: tbl_2_upvr (copied, readonly)
						[6]: var47_result1_upvr (readonly)
						[7]: var37_result1_upvw_3 (copied, read and write)
						[8]: getmetatable_upvw (copied, read and write)
						[9]: var37_result1_upvw_5 (copied, read and write)
					]]
					var37_result1_upvw_6(function() -- Line 526
						--[[ Upvalues[2]:
							[1]: wait_upvr_2 (copied, readonly)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return wait_upvr_2(setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 529
						--[[ Upvalues[2]:
							[1]: wait_upvr (copied, readonly)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return wait_upvr(setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 532
						--[[ Upvalues[2]:
							[1]: tbl_2_upvr (copied, readonly)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return tbl_2_upvr.__index(setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 535
						--[[ Upvalues[2]:
							[1]: tbl_2_upvr (copied, readonly)
							[2]: var47_result1_upvr (copied, readonly)
						]]
						return tbl_2_upvr.__namecall(var47_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 538
						--[[ Upvalues[2]:
							[1]: var37_result1_upvw_3 (copied, read and write)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_3(setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 541
						--[[ Upvalues[2]:
							[1]: var37_result1_upvw_3 (copied, read and write)
							[2]: var47_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_3(var47_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 544
						--[[ Upvalues[2]:
							[1]: getmetatable_upvw (copied, read and write)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return getmetatable_upvw(setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 547
						--[[ Upvalues[2]:
							[1]: getmetatable_upvw (copied, read and write)
							[2]: var47_result1_upvr (copied, readonly)
						]]
						return getmetatable_upvw(var47_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 550
						--[[ Upvalues[2]:
							[1]: var37_result1_upvw_5 (copied, read and write)
							[2]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_5(setnewproxy_result1_upvr, setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 553
						--[[ Upvalues[3]:
							[1]: var37_result1_upvw_5 (copied, read and write)
							[2]: setnewproxy_result1_upvr (copied, readonly)
							[3]: var47_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_5(setnewproxy_result1_upvr, var47_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 556
						--[[ Upvalues[3]:
							[1]: var37_result1_upvw_5 (copied, read and write)
							[2]: var47_result1_upvr (copied, readonly)
							[3]: setnewproxy_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_5(var47_result1_upvr, setnewproxy_result1_upvr)
					end)
					var37_result1_upvw_6(function() -- Line 559
						--[[ Upvalues[2]:
							[1]: var37_result1_upvw_5 (copied, read and write)
							[2]: var47_result1_upvr (copied, readonly)
						]]
						return var37_result1_upvw_5(var47_result1_upvr, var47_result1_upvr)
					end)
				end
				wrap_upvr(var127)()
			end)()
			wrap_upvr(function() -- Line 564
				--[[ Upvalues[5]:
					[1]: var37_result1_upvw_3 (read and write)
					[2]: var12_result1_upvr (readonly)
					[3]: detected_upvr (readonly)
					[4]: debug_upvr (readonly)
					[5]: var37_result1_upvw_2 (read and write)
				]]
				if var37_result1_upvw_3(0) ~= var12_result1_upvr then
					return detected_upvr(debug_upvr.info(1, 'l'))
				end
				var37_result1_upvw_2(0, {})
				if var37_result1_upvw_3(0) == var12_result1_upvr then
					return detected_upvr(debug_upvr.info(1, 'l'))
				end
				var37_result1_upvw_2(0, var12_result1_upvr)
			end)()
			wrap_upvr(function() -- Line 574
				--[[ Upvalues[4]:
					[1]: getmetatable_upvw (read and write)
					[2]: Instance_upvr (readonly)
					[3]: isfrozen_upvr (readonly)
					[4]: detected_upvr (readonly)
				]]
				if getmetatable_upvw(Instance_upvr) or not isfrozen_upvr(Instance_upvr) then
					return detected_upvr(7)
				end
			end)()
			wrap_upvr(function() -- Line 579
				--[[ Upvalues[11]:
					[1]: Instance_upvr (readonly)
					[2]: var51_upvw (read and write)
					[3]: var37_result1_upvr (readonly)
					[4]: var37_result1_upvw_3 (read and write)
					[5]: var37_result1_upvw_2 (read and write)
					[6]: detected_upvr (readonly)
					[7]: var94_upvw (read and write)
					[8]: game_upvr (readonly)
					[9]: warn_upvr (readonly)
					[10]: workspace_upvr (readonly)
					[11]: var12_result1_upvr (readonly)
				]]
				local any_new_result1_upvr = Instance_upvr.new("Part")
				var51_upvw(function() -- Line 581
					--[[ Upvalues[1]:
						[1]: any_new_result1_upvr (readonly)
					]]
					return any_new_result1_upvr.hi
				end, function() -- Line 583
					--[[ Upvalues[3]:
						[1]: var37_result1_upvr (copied, readonly)
						[2]: var37_result1_upvw_3 (copied, read and write)
						[3]: var37_result1_upvw_2 (copied, read and write)
					]]
					local var52_result1 = var37_result1_upvr(2, 'f')
					if var37_result1_upvr(var52_result1, 's') ~= "[C]" then
						local var37_result1_upvw_3_result1 = var37_result1_upvw_3(var52_result1)
						print("meow", var37_result1_upvw_3_result1)
						var37_result1_upvw_2(1, var37_result1_upvw_3_result1)
					end
				end)
				if detected_upvr then
					if var94_upvw ~= game_upvr then
						local var148_upvw
						var51_upvw(function() -- Line 594
							--[[ Upvalues[1]:
								[1]: game_upvr (copied, readonly)
							]]
							return game_upvr.hi
						end, function() -- Line 596
							--[[ Upvalues[2]:
								[1]: var148_upvw (read and write)
								[2]: var37_result1_upvr (copied, readonly)
							]]
							var148_upvw = var37_result1_upvr(2, 'f')
						end)
						if var148_upvw then
							local var37_result1_upvw_3_result1_2 = var37_result1_upvw_3(var148_upvw)
							warn_upvr("meow", var37_result1_upvw_3_result1_2)
							var37_result1_upvw_2(1, var37_result1_upvw_3_result1_2)
						end
					end
					local var37_result1_upvw_3_result1_4 = var37_result1_upvw_3(workspace_upvr.GetChildren)
					if var37_result1_upvw_3_result1_4 and var37_result1_upvw_3_result1_4.shared and var37_result1_upvw_3_result1_4.script and var37_result1_upvw_3_result1_4 ~= var12_result1_upvr then
						warn_upvr("meow", var37_result1_upvw_3_result1_4)
						var37_result1_upvw_2(1, var37_result1_upvw_3_result1_4)
					end
				end
			end)()
			wrap_upvr(function() -- Line 614
				--[[ Upvalues[5]:
					[1]: var51_upvw (read and write)
					[2]: game_upvr (readonly)
					[3]: var37_result1_upvr (readonly)
					[4]: tbl_2_upvr (readonly)
					[5]: detected_upvr (readonly)
				]]
				var51_upvw(function() -- Line 615
					--[[ Upvalues[1]:
						[1]: game_upvr (copied, readonly)
					]]
					return game_upvr:_____()
				end, function() -- Line 617
					--[[ Upvalues[3]:
						[1]: var37_result1_upvr (copied, readonly)
						[2]: tbl_2_upvr (copied, readonly)
						[3]: detected_upvr (copied, readonly)
					]]
					if var37_result1_upvr(2, 'f') ~= tbl_2_upvr.__namecall then
						return detected_upvr("OldNamecall Check")
					end
				end)
			end)()
			wrap_upvr(function() -- Line 623
				--[[ Upvalues[4]:
					[1]: var37_result1_upvw_3 (read and write)
					[2]: rawget_upvr (readonly)
					[3]: detected_upvr (readonly)
					[4]: debug_upvr (readonly)
				]]
				if rawget_upvr(var37_result1_upvw_3(), "script") then
					return detected_upvr(debug_upvr.info(1, 'l'))
				end
			end)()
			wrap_upvr(function() -- Line 628
				--[[ Upvalues[5]:
					[1]: var37_result1_upvw_6 (read and write)
					[2]: game_upvr (readonly)
					[3]: detected_upvr (readonly)
					[4]: type_upvr (readonly)
					[5]: typeof_upvr (readonly)
				]]
				local var50_result1_4, var37_result1_upvw_6_result2 = var37_result1_upvw_6(function() -- Line 629
					--[[ Upvalues[1]:
						[1]: game_upvr (copied, readonly)
					]]
					return game_upvr.GetService(game_upvr, "Workspace")
				end)
				if not var50_result1_4 then
					return detected_upvr("WorkspaceCheck")
				end
				if var50_result1_4 and type_upvr(var37_result1_upvw_6_result2) == "string" or typeof_upvr(var37_result1_upvw_6_result2) == "string" then
					return detected_upvr("TypeofCheck")
				end
			end)()
			wrap_upvr(function() -- Line 639
				--[[ Upvalues[3]:
					[1]: debug_upvr (readonly)
					[2]: warn_upvr (readonly)
					[3]: detected_upvr (readonly)
				]]
				if newcclosure or getrawmetatable or hookmetamethod or hookfunction or hookmt or hookfunc or debug_upvr.getinfo or debug_upvr.getmetatable then
					warn_upvr("detected 238")
					detected_upvr(6)
					return
				end
			end)()
			local require_upvr = require
			wrap_upvr(function() -- Line 646
				--[[ Upvalues[12]:
					[1]: tbl_2_upvr (readonly)
					[2]: var89_upvw (read and write)
					[3]: warn_upvr (readonly)
					[4]: wrap_upvr (readonly)
					[5]: var37_result1_upvw_3 (read and write)
					[6]: var37_result1_upvw_2 (read and write)
					[7]: isfrozen_upvr (readonly)
					[8]: var37_result1_upvw_5 (read and write)
					[9]: var37_result1_upvw (read and write)
					[10]: require_upvr (readonly)
					[11]: spawn_upvr (readonly)
					[12]: coroutine_upvr (readonly)
				]]
				for i_5, v_5 in tbl_2_upvr do
					if i_5 ~= "__type" then
						var89_upvw(v_5)
					end
				end
				var89_upvw(warn_upvr)
				var89_upvw(error)
				var89_upvw(wrap_upvr)
				var89_upvw(tbl_2_upvr.__index)
				var89_upvw(var37_result1_upvw_3)
				var89_upvw(var37_result1_upvw_2)
				var89_upvw(isfrozen_upvr)
				var89_upvw(var37_result1_upvw_5)
				var89_upvw(var37_result1_upvw)
				var89_upvw(require_upvr)
				var89_upvw(spawn_upvr)
				var89_upvw(coroutine_upvr.status)
			end)()
			wrap_upvr(function() -- Line 666
				--[[ Upvalues[5]:
					[1]: tbl_2_upvr (readonly)
					[2]: warn_upvr (readonly)
					[3]: detected_upvr (readonly)
					[4]: var37_result1_upvw_6 (read and write)
					[5]: var21_result1_2_upvr (readonly)
				]]
				if not tbl_2_upvr.__namecall or not tbl_2_upvr.__index or not tbl_2_upvr.__newindex then
					warn_upvr("detected 245")
					detected_upvr(3)
				end
				var37_result1_upvw_6(function() -- Line 671
					--[[ Upvalues[4]:
						[1]: tbl_2_upvr (copied, readonly)
						[2]: var21_result1_2_upvr (copied, readonly)
						[3]: warn_upvr (copied, readonly)
						[4]: detected_upvr (copied, readonly)
					]]
					tbl_2_upvr.__namecall(var21_result1_2_upvr, var21_result1_2_upvr)
					warn_upvr("detected 250")
					detected_upvr(3)
				end)
				var37_result1_upvw_6(function() -- Line 676
					--[[ Upvalues[4]:
						[1]: tbl_2_upvr (copied, readonly)
						[2]: var21_result1_2_upvr (copied, readonly)
						[3]: warn_upvr (copied, readonly)
						[4]: detected_upvr (copied, readonly)
					]]
					tbl_2_upvr.__newindex(var21_result1_2_upvr, var21_result1_2_upvr)
					warn_upvr("detected 255")
					detected_upvr(3)
				end)
				var37_result1_upvw_6(function() -- Line 681
					--[[ Upvalues[4]:
						[1]: tbl_2_upvr (copied, readonly)
						[2]: var21_result1_2_upvr (copied, readonly)
						[3]: warn_upvr (copied, readonly)
						[4]: detected_upvr (copied, readonly)
					]]
					tbl_2_upvr.__index(var21_result1_2_upvr, var21_result1_2_upvr)
					warn_upvr("detected 260")
					detected_upvr(3)
				end)
				var37_result1_upvw_6(function() -- Line 686
					--[[ Upvalues[4]:
						[1]: tbl_2_upvr (copied, readonly)
						[2]: var21_result1_2_upvr (copied, readonly)
						[3]: warn_upvr (copied, readonly)
						[4]: detected_upvr (copied, readonly)
					]]
					tbl_2_upvr.__iter(var21_result1_2_upvr, var21_result1_2_upvr)
					warn_upvr("detected 265")
					detected_upvr(3)
				end)
			end)()
			local var37_result1_upvw_4 = var37(tostring)
			wrap_upvr(function() -- Line 692
				--[[ Upvalues[10]:
					[1]: var51_upvw (read and write)
					[2]: game_upvr (readonly)
					[3]: var37_result1_upvw (read and write)
					[4]: debug_upvr (readonly)
					[5]: detected_upvr (readonly)
					[6]: tbl_2_upvr (readonly)
					[7]: warn_upvr (readonly)
					[8]: var37_result1_upvw_6 (read and write)
					[9]: BindableEvent_upvr (readonly)
					[10]: var37_result1_upvw_4 (read and write)
				]]
				local var173_upvw
				var51_upvw(function() -- Line 694
					--[[ Upvalues[2]:
						[1]: game_upvr (copied, readonly)
						[2]: var37_result1_upvw (copied, read and write)
					]]
					game_upvr.Name = var37_result1_upvw()
				end, function() -- Line 696
					--[[ Upvalues[2]:
						[1]: var173_upvw (read and write)
						[2]: debug_upvr (copied, readonly)
					]]
					var173_upvw = debug_upvr.info(2, 'f')
				end)
				if not var173_upvw then
					detected_upvr("new_index3")
				else
					if var173_upvw ~= tbl_2_upvr.__newindex then
						warn_upvr("detected 437")
						detected_upvr(3)
						return
					end
					local _, var50_result2 = var37_result1_upvw_6(function() -- Line 708
						--[[ Upvalues[5]:
							[1]: var173_upvw (read and write)
							[2]: BindableEvent_upvr (copied, readonly)
							[3]: var37_result1_upvw_4 (copied, read and write)
							[4]: warn_upvr (copied, readonly)
							[5]: detected_upvr (copied, readonly)
						]]
						var173_upvw(BindableEvent_upvr, "Name", "")
						if var37_result1_upvw_4(BindableEvent_upvr) ~= "" and BindableEvent_upvr.Name ~= "" then
							warn_upvr("detected 4443")
							detected_upvr(3)
						end
						var173_upvw(BindableEvent_upvr, "Name", 'a')
					end)
					if var50_result2 and var50_result2:find("(number expected, got string)") then
						warn_upvr("detected 450")
						detected_upvr(3)
					end
				end
			end)()
			wrap_upvr(function() -- Line 721
				--[[ Upvalues[7]:
					[1]: var51_upvw (read and write)
					[2]: game_upvr (readonly)
					[3]: debug_upvr (readonly)
					[4]: detected_upvr (readonly)
					[5]: tbl_2_upvr (readonly)
					[6]: warn_upvr (readonly)
					[7]: var37_result1_upvw_6 (read and write)
				]]
				local var180_upvw
				var51_upvw(function() -- Line 723
					--[[ Upvalues[1]:
						[1]: game_upvr (copied, readonly)
					]]
					return game_upvr.hi
				end, function() -- Line 725
					--[[ Upvalues[2]:
						[1]: var180_upvw (read and write)
						[2]: debug_upvr (copied, readonly)
					]]
					var180_upvw = debug_upvr.info(2, 'f')
				end)
				if not var180_upvw then
					detected_upvr("index3")
				else
					if var180_upvw ~= tbl_2_upvr.__index then
						warn_upvr("detected 466")
						detected_upvr(3)
						return
					end
					local var50_result1_3, _ = var37_result1_upvw_6(function(...) -- Line 737
						--[[ Upvalues[2]:
							[1]: var180_upvw (read and write)
							[2]: game_upvr (copied, readonly)
						]]
						var180_upvw(game_upvr, "CreatorId")
					end)
					if not var50_result1_3 then
						detected_upvr("IndexTamper")
						return
					end
				end
			end)()
			wrap_upvr(function() -- Line 745
				--[[ Upvalues[4]:
					[1]: var37_result1_upvw_6 (read and write)
					[2]: getmetatable_upvw (read and write)
					[3]: game_upvr (readonly)
					[4]: detected_upvr (readonly)
				]]
				if not var37_result1_upvw_6(getmetatable_upvw, game_upvr) then
					detected_upvr("gamemetatable")
					return
				end
			end)()
			wrap_upvr(function() -- Line 752
				--[[ Upvalues[5]:
					[1]: var37_result1_upvw (read and write)
					[2]: getmetatable_upvw (read and write)
					[3]: detected_upvr (readonly)
					[4]: typeof_upvr (readonly)
					[5]: warn_upvr (readonly)
				]]
				local var21_result1 = getmetatable_upvw(var37_result1_upvw(true))
				function var21_result1.__index() -- Line 755
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("typeindex")
				end
				function var21_result1.__namecall() -- Line 758
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("typenamecall")
				end
				function var21_result1.__newindex() -- Line 761
					--[[ Upvalues[1]:
						[1]: detected_upvr (copied, readonly)
					]]
					return detected_upvr("typenewindex")
				end
				var21_result1.__metatable = "The metatable is locked"
				var21_result1.__type = "Instance"
				if typeof_upvr(var21_result1) == "Instance" then
					warn_upvr("detected 275")
					detected_upvr(4)
					return
				end
			end)()
			wrap_upvr(function() -- Line 773
				--[[ Upvalues[3]:
					[1]: var37_result1_upvw_3 (read and write)
					[2]: var12_result1_upvr (readonly)
					[3]: detected_upvr (readonly)
				]]
				if var37_result1_upvw_3() == var12_result1_upvr or #var37_result1_upvw_3() ~= 0 or var37_result1_upvw_3().script or var37_result1_upvw_3()._G or var37_result1_upvw_3().shared then
					detected_upvr(2)
					return
				end
			end)()
			wait_upvr()
		end
	end
end

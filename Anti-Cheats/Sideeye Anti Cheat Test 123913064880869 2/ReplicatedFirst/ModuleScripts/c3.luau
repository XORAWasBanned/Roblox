-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.c3
local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("ScriptContext")
local v_u_3 = game:GetService("LogService")
local v_u_4 = game:GetService("Players")
local v_u_5 = game:GetService("Stats")
local v_u_6 = game:GetService("StarterGui")
local v_u_7 = game:GetService("ReplicatedStorage")
local v_u_8 = game:GetService("UserInputService")
local v_u_9 = game:GetService("GuiService")
local v_u_10 = game:GetService("TextChatService")
local v_u_11 = game:GetService("HttpService")
local v_u_12 = game:GetService("RunService")
local v_u_13 = require(script.Parent.Parent.Shared.u5)
local v14 = {}
local v15 = game.GetService
local v16 = game
local v17, v_u_18 = pcall(v15, v16, "CoreGui")
if not v17 then
	v_u_18 = nil
end
local v_u_19 = Random.new()
local function v_u_24(p20) -- name: hex
	-- upvalues: (copy) v_u_19
	local v21 = table.create(p20)
	for v22 = 1, p20 do
		local v23 = v_u_19:NextInteger(1, 16)
		v21[v22] = string.sub("0123456789ABCDEF", v23, v23)
	end
	return table.concat(v21)
end
local v_u_25 = Instance.new("RemoteEvent")
local v_u_26 = Instance.new("RemoteFunction")
local v_u_27 = {
	["game.GetService"] = function()
		return game.GetService
	end,
	["game.FindService"] = function()
		return game.FindService
	end,
	["game.FindFirstChild"] = function()
		return game.FindFirstChild
	end,
	["game.IsA"] = function()
		return game.IsA
	end,
	["Instance.new"] = function()
		return Instance.new
	end,
	["RemoteEvent.FireServer"] = function()
		-- upvalues: (copy) v_u_25
		return v_u_25.FireServer
	end,
	["RemoteFunction.InvokeServer"] = function()
		-- upvalues: (copy) v_u_26
		return v_u_26.InvokeServer
	end,
	["task.spawn"] = function()
		return task.spawn
	end,
	["task.defer"] = function()
		return task.defer
	end,
	["task.wait"] = function()
		return task.wait
	end,
	["task.delay"] = function()
		return task.delay
	end,
	["coroutine.wrap"] = function()
		return coroutine.wrap
	end,
	["coroutine.create"] = function()
		return coroutine.create
	end,
	["game.Destroy"] = function()
		return game.Destroy
	end,
	["game.GetChildren"] = function()
		return game.GetChildren
	end,
	["game.GetDescendants"] = function()
		return game.GetDescendants
	end,
	["game.FindFirstChildOfClass"] = function()
		return game.FindFirstChildOfClass
	end,
	["game.WaitForChild"] = function()
		return game.WaitForChild
	end,
	["game.GetPropertyChangedSignal"] = function()
		return game.GetPropertyChangedSignal
	end,
	["debug.traceback"] = function()
		return debug.traceback
	end,
	["LogService.GetLogHistory"] = function()
		-- upvalues: (copy) v_u_3
		return v_u_3.GetLogHistory
	end,
	["Players.GetPlayers"] = function()
		-- upvalues: (copy) v_u_4
		return v_u_4.GetPlayers
	end,
	["Stats.GetTotalMemoryUsageMb"] = function()
		-- upvalues: (copy) v_u_5
		return v_u_5.GetTotalMemoryUsageMb
	end,
	["StarterGui.GetCore"] = function()
		-- upvalues: (copy) v_u_6
		return v_u_6.GetCore
	end,
	["StarterGui.SetCore"] = function()
		-- upvalues: (copy) v_u_6
		return v_u_6.SetCore
	end
}
local v_u_28 = { function()
		return game.SideeyeProbe
	end, function()
		return game:SideeyeProbe()
	end, function()
		game.SideeyeProbe = 1
	end }
local v_u_29 = { function()
		return game.Name
	end, function()
		return game:FindFirstChild("Workspace")
	end, function()
		-- upvalues: (copy) v_u_25
		v_u_25.Name = v_u_25.Name
	end }
local function v_u_33(p30) -- name: getMetamethod
	local v_u_31 = nil
	local function v32()
		-- upvalues: (ref) v_u_31
		v_u_31 = debug.info(2, "f")
	end
	xpcall(p30, v32)
	return v_u_31
end
local function v_u_37(p34) -- name: isSyncCall
	local v35 = coroutine.create(p34)
	local v36 = coroutine.resume(v35)
	if v36 then
		v36 = coroutine.status(v35) == "dead"
	end
	return v36
end
local function v_u_43(p38) -- name: findMaxWrapDepth
	for v39 = 45, 65 do
		local v40 = p38
		for _ = 1, v39 do
			p38 = coroutine.wrap(p38)
		end
		local v41, v42 = pcall(p38)
		if not v41 and (type(v42) == "string" and string.find(string.lower(v42), "stack overflow", 1, true)) then
			return v39 - 1
		end
		p38 = v40
	end
	return -1
end
local function v_u_49(p44, p45) -- name: isWrapOverflow
	if type(p44) ~= "function" or p45 < 40 then
		return false
	end
	for _ = 1, p45 do
		p44 = coroutine.wrap(p44)
	end
	local v46, v47 = pcall(p44)
	local v48 = not v46
	if v48 then
		if type(v47) == "string" then
			v48 = string.find(string.lower(v47), "stack overflow", 1, true) ~= nil
		else
			v48 = false
		end
	end
	return v48
end
local function v_u_55(p_u_50, p51) -- name: isTostringHooked
	if type(p_u_50) ~= "function" then
		return false
	end
	local v_u_52 = false
	local v53 = {
		["__tostring"] = function() -- name: __tostring
			-- upvalues: (ref) v_u_52
			v_u_52 = true
			return ""
		end
	}
	local v_u_54 = setmetatable({}, v53)
	if p51 then
		pcall(function()
			-- upvalues: (copy) p_u_50, (copy) v_u_54
			game:GetFullName()
			p_u_50(v_u_54, v_u_54, v_u_54)
		end)
	else
		pcall(p_u_50, v_u_54, v_u_54, v_u_54)
	end
	return v_u_52
end
local v_u_56 = {
	["pcall"] = pcall,
	["xpcall"] = xpcall,
	["error"] = error,
	["assert"] = assert,
	["rawget"] = rawget,
	["rawset"] = rawset,
	["rawequal"] = rawequal,
	["tostring"] = tostring,
	["tonumber"] = tonumber,
	["type"] = type,
	["typeof"] = typeof,
	["select"] = select,
	["setmetatable"] = setmetatable,
	["getmetatable"] = getmetatable,
	["next"] = next,
	["pairs"] = pairs,
	["ipairs"] = ipairs,
	["require"] = require,
	["getfenv"] = getfenv,
	["setfenv"] = setfenv,
	["newproxy"] = newproxy,
	["gcinfo"] = gcinfo,
	["collectgarbage"] = collectgarbage,
	["unpack"] = unpack,
	["print"] = print,
	["warn"] = warn
}
local function v_u_63(p57) -- name: isNative
	if type(p57) ~= "function" then
		return false
	end
	local v58 = debug.info
	local v59, v60, v61 = pcall(v58, p57, "sl")
	if not v59 or type(v60) ~= "string" then
		return false
	end
	local v62
	if v60 == "[C]" then
		v62 = v61 == nil and true or v61 <= 0
	else
		v62 = false
	end
	return v62
end
local function v_u_70(p_u_64) -- name: currentGlobal
	-- upvalues: (copy) v_u_56
	local v65 = getfenv
	local v66, v_u_67 = pcall(v65, 0)
	if v66 and type(v_u_67) == "table" then
		local v68, v69 = pcall(function()
			-- upvalues: (copy) v_u_67, (copy) p_u_64
			return v_u_67[p_u_64]
		end)
		if v68 and v69 ~= nil then
			return v69
		end
	end
	return v_u_56[p_u_64]
end
local v_u_88 = (function() -- name: snapshot
	-- upvalues: (copy) v_u_13, (copy) v_u_70, (copy) v_u_27, (copy) v_u_28, (copy) v_u_33, (copy) v_u_1
	local v71 = {
		["globals"] = {},
		["natives"] = {},
		["metaFns"] = {},
		["strFns"] = {},
		["strKeys"] = {},
		["dbgKeys"] = {}
	}
	for v72, v73 in ipairs(v_u_13.GLOBALS) do
		v71.globals[v72] = v_u_70(v73)
	end
	for v74, v75 in ipairs(v_u_13.NATIVES) do
		local v76 = v_u_27[v75]
		local v77, v78 = pcall(v76)
		if not v77 then
			continue
		end
		v71.natives[v74] = v78
	end
	for v79, v80 in ipairs(v_u_28) do
		v71.metaFns[v79] = v_u_33(v80)
	end
	local v81 = getmetatable
	local v82, v83 = pcall(v81, "")
	v71.strMt = v82 and v83 and v83 or "The metatable is locked"
	for v84, v85 in pairs(string) do
		v71.strKeys[v84] = true
		v71.strFns[v84] = v85
	end
	v71.dbgCount = 0
	v71.dbgFns = {}
	for v86, v87 in pairs(debug) do
		v71.dbgKeys[v86] = true
		v71.dbgFns[v86] = v87
		v71.dbgCount = v71.dbgCount + 1
	end
	v71.dbgInfo = debug.info
	v71.pre = { v_u_1.PreloadAsync, v_u_1.GetAssetFetchStatus }
	return v71
end)()
local v89 = Instance.new
local v90, v91 = pcall(v89, "Part")
local v_u_92
if v90 and v91 then
	v_u_92 = v91.Size
	v91:Destroy()
else
	v_u_92 = nil
end
local v_u_93 = {
	function()
		return game
	end,
	function()
		return workspace
	end,
	function()
		-- upvalues: (copy) v_u_25
		return v_u_25
	end,
	function()
		return Vector3.zero
	end,
	function()
		return CFrame.identity
	end,
	function()
		return Enum
	end,
	function()
		return UDim2.new()
	end,
	function()
		return ""
	end,
	function()
		-- upvalues: (copy) v_u_4
		return v_u_4
	end,
	function()
		return script
	end
}
local function v_u_100(p94) -- name: metaOf
	local v95, v96 = pcall(p94)
	if not v95 then
		return "<err>"
	end
	local v97 = getmetatable
	local v98, v99 = pcall(v97, v96)
	return v98 and v99 and v99 or "<err>"
end
local v_u_101 = {}
for v102, v103 in ipairs(v_u_93) do
	v_u_101[v102] = v_u_100(v103)
end
local v_u_104 = {
	["__mode"] = "k"
}
local v_u_105 = setmetatable({}, v_u_104)
local v_u_106 = {}
v_u_105[v_u_106] = true
local v_u_107 = {}
for v108 = 1, 4 do
	local v_u_109 = v_u_19:NextInteger(1, 1073741823)
	local v_u_110 = v_u_19:NextInteger(1, 1048575)
	local function v113(p111)
		-- upvalues: (copy) v_u_109, (copy) v_u_110
		local v112 = v_u_109
		return bit32.bxor(p111, v112) + v_u_110
	end
	local v114 = debug.info
	local v115, v116 = pcall(v114, v113, "s")
	v_u_107[v108] = {
		["fn"] = v113,
		["secret"] = v_u_109,
		["salt"] = v_u_110,
		["src"] = v115 and v116 or ""
	}
end
local v_u_117 = false
local v_u_118 = false
local v120 = {
	["__index"] = function(_, p119) -- name: __index
		-- upvalues: (ref) v_u_118, (ref) v_u_117
		if v_u_118 and type(p119) == "string" then
			v_u_117 = true
		end
		return nil
	end,
	["__newindex"] = function() -- name: __newindex
		-- upvalues: (ref) v_u_118, (ref) v_u_117
		if v_u_118 then
			v_u_117 = true
		end
	end
}
local v_u_121 = setmetatable({}, v120)
local function v_u_127(p122, p123) -- name: checkMeta
	-- upvalues: (copy) v_u_93, (copy) v_u_100, (copy) v_u_13
	for v124, v125 in ipairs(v_u_93) do
		local v126 = v_u_100(v125)
		if v126 == p123[v124] and type(v126) == "string" then
			continue
		end
		p122(v_u_13.CODES.META, v124)
	end
end
local function v_u_143(p_u_128) -- name: checkInstances
	-- upvalues: (copy) v_u_13, (copy) v_u_4, (ref) v_u_92, (copy) v_u_19
	local v_u_129 = v_u_13.CODES
	local function v131(p130) -- name: bad
		-- upvalues: (copy) p_u_128, (copy) v_u_129
		p_u_128(v_u_129.INTEG, 200 + p130)
	end
	local v132 = game
	if typeof(v132) ~= "Instance" then
		v131(1)
	end
	if game.ClassName ~= "DataModel" or not game:IsA("DataModel") then
		v131(2)
	end
	local v133, v134, v135
	if workspace.ClassName == "Workspace" then
		local v136 = workspace.Parent
		local v137 = game
		if rawequal(v136, v137) then
			v133 = game:GetService("Workspace")
			v134 = workspace
			if not rawequal(v133, v134) then
				v131(4)
			end
			v135 = v_u_4.LocalPlayer
			if not v135 then
				v140 = Instance.new("Part")
				if v140.ClassName ~= "Part" or (not v140:IsA("BasePart") or (v140.Anchored ~= false or v_u_92 and v140.Size ~= v_u_92)) then
					v131(6)
				end
				v140:Destroy()
				v141 = ("n%08x"):format(v_u_19:NextInteger(0, 2147483647))
				v142 = Instance.new("Folder")
				v142.Name = v141
				if v142.Name ~= v141 or (tostring(v142) ~= v141 or v142.ClassName ~= "Folder") then
					v131(7)
				end
				v142:Destroy()
				if v135 then
					v135 = v135.Character
				end
				if v135 then
					v135 = v135:FindFirstChildOfClass("Humanoid")
				end
				if v135 and (v135.ClassName ~= "Humanoid" or not v135:IsA("Humanoid")) then
					v131(8)
				end
				return
			end
		else
			v131(3)
			v133 = game:GetService("Workspace")
			v134 = workspace
			if not rawequal(v133, v134) then
				v131(4)
			end
			v135 = v_u_4.LocalPlayer
			if not v135 then
				v140 = Instance.new("Part")
				if v140.ClassName ~= "Part" or (not v140:IsA("BasePart") or (v140.Anchored ~= false or v_u_92 and v140.Size ~= v_u_92)) then
					v131(6)
				end
				v140:Destroy()
				v141 = ("n%08x"):format(v_u_19:NextInteger(0, 2147483647))
				v142 = Instance.new("Folder")
				v142.Name = v141
				if v142.Name ~= v141 or (tostring(v142) ~= v141 or v142.ClassName ~= "Folder") then
					v131(7)
				end
				v142:Destroy()
				if v135 then
					v135 = v135.Character
				end
				if v135 then
					v135 = v135:FindFirstChildOfClass("Humanoid")
				end
				if v135 and (v135.ClassName ~= "Humanoid" or not v135:IsA("Humanoid")) then
					v131(8)
				end
				return
			end
		end
	else
		v131(3)
		v133 = game:GetService("Workspace")
		v134 = workspace
		if not rawequal(v133, v134) then
			v131(4)
		end
		v135 = v_u_4.LocalPlayer
		if not v135 then
			v140 = Instance.new("Part")
			if v140.ClassName ~= "Part" or (not v140:IsA("BasePart") or (v140.Anchored ~= false or v_u_92 and v140.Size ~= v_u_92)) then
				v131(6)
			end
			v140:Destroy()
			v141 = ("n%08x"):format(v_u_19:NextInteger(0, 2147483647))
			v142 = Instance.new("Folder")
			v142.Name = v141
			if v142.Name ~= v141 or (tostring(v142) ~= v141 or v142.ClassName ~= "Folder") then
				v131(7)
			end
			v142:Destroy()
			if v135 then
				v135 = v135.Character
			end
			if v135 then
				v135 = v135:FindFirstChildOfClass("Humanoid")
			end
			if v135 and (v135.ClassName ~= "Humanoid" or not v135:IsA("Humanoid")) then
				v131(8)
			end
			return
		end
	end
	if v135.ClassName == "Player" and v135:IsA("Player") then
		local v138 = v135.Parent
		local v139 = v_u_4
		if rawequal(v138, v139) then
			v140 = Instance.new("Part")
			if v140.ClassName ~= "Part" or (not v140:IsA("BasePart") or (v140.Anchored ~= false or v_u_92 and v140.Size ~= v_u_92)) then
				v131(6)
			end
			v140:Destroy()
			v141 = ("n%08x"):format(v_u_19:NextInteger(0, 2147483647))
			v142 = Instance.new("Folder")
			v142.Name = v141
			if v142.Name ~= v141 or (tostring(v142) ~= v141 or v142.ClassName ~= "Folder") then
				v131(7)
			end
			v142:Destroy()
			if v135 then
				v135 = v135.Character
			end
			if v135 then
				v135 = v135:FindFirstChildOfClass("Humanoid")
			end
			if v135 and (v135.ClassName ~= "Humanoid" or not v135:IsA("Humanoid")) then
				v131(8)
			end
			return
		end
		v131(5)
	else
		v131(5)
	end
	local v140 = Instance.new("Part")
	if v140.ClassName ~= "Part" or (not v140:IsA("BasePart") or (v140.Anchored ~= false or v_u_92 and v140.Size ~= v_u_92)) then
		v131(6)
	end
	v140:Destroy()
	local v141 = ("n%08x"):format(v_u_19:NextInteger(0, 2147483647))
	local v142 = Instance.new("Folder")
	v142.Name = v141
	if v142.Name ~= v141 or (tostring(v142) ~= v141 or v142.ClassName ~= "Folder") then
		v131(7)
	end
	v142:Destroy()
	if v135 then
		v135 = v135.Character
	end
	if v135 then
		v135 = v135:FindFirstChildOfClass("Humanoid")
	end
	if v135 and (v135.ClassName ~= "Humanoid" or not v135:IsA("Humanoid")) then
		v131(8)
	end
end
local v_u_144 = 0
local function v_u_156(p145) -- name: checkGc
	-- upvalues: (copy) v_u_13, (copy) v_u_63, (ref) v_u_144
	local v146 = v_u_13.CODES
	if not v_u_63(gcinfo) then
		p145(v146.INTEG, 301)
	end
	if not v_u_63(collectgarbage) then
		p145(v146.INTEG, 302)
	end
	local v147 = gcinfo
	local v148, v149 = pcall(v147)
	local v150 = collectgarbage
	local v151, v152 = pcall(v150, "count")
	if v148 and (v151 and (type(v149) == "number" and type(v152) == "number")) then
		local v153 = v149 - v152
		local v154 = math.abs(v153)
		local v155 = v152 * 0.25
		if math.max(4096, v155) < v154 then
			v_u_144 = v_u_144 + 1
			if v_u_144 >= 3 then
				p145(v146.INTEG, 303)
				return
			end
		else
			v_u_144 = 0
		end
	else
		v_u_144 = v_u_144 + 1
		if v_u_144 >= 3 then
			p145(v146.INTEG, 303)
			return
		end
		return
	end
end
local v_u_157 = 0
local function v_u_165(p158) -- name: checkStats
	-- upvalues: (copy) v_u_5, (copy) v_u_13, (copy) v_u_37, (copy) v_u_7, (ref) v_u_157
	local v159 = v_u_5
	if typeof(v159) == "Instance" and v_u_5.ClassName == "Stats" then
		local v160 = v_u_5
		local v161 = game
		if rawequal(v160, v161:GetService("Stats")) then
			local function v162()
				-- upvalues: (ref) v_u_5
				return v_u_5.InstanceCount
			end
			local v163, v164 = pcall(v162)
			if v163 and (type(v164) == "number" and (v164 == v164 and v164 % 1 == 0)) then
				if v_u_37(function()
					-- upvalues: (ref) v_u_5
					return v_u_5.InstanceCount
				end) then
					if v164 < #game:GetChildren() + #workspace:GetChildren() + #v_u_7:GetChildren() or v164 < 10 then
						v_u_157 = v_u_157 + 1
						if v_u_157 >= 3 then
							p158(v_u_13.CODES.INTEG, 401)
							return
						end
					else
						v_u_157 = 0
					end
				else
					p158(v_u_13.CODES.INTEG, 402)
				end
			else
				p158(v_u_13.CODES.INTEG, 403)
				return
			end
		end
	end
	p158(v_u_13.CODES.INTEG, 403)
end
local function v_u_177(p166) -- name: checkConsole
	-- upvalues: (copy) v_u_13, (copy) v_u_63, (copy) v_u_3, (copy) v_u_6
	local v167 = v_u_13.CODES
	if not v_u_63(v_u_3.GetLogHistory) then
		p166(v167.INTEG, 501)
	end
	if not (v_u_63(v_u_6.GetCore) and v_u_63(v_u_6.SetCore)) then
		p166(v167.INTEG, 502)
	end
	local v168 = v_u_3.MessageOut
	if typeof(v168) ~= "RBXScriptSignal" then
		p166(v167.INTEG, 503)
	end
	local v169 = v_u_3.GetLogHistory
	local v170 = v_u_3
	local v171, v172 = pcall(v169, v170)
	if not v171 or type(v172) ~= "table" then
		p166(v167.INTEG, 504)
	end
	local v173 = v_u_6.GetCore
	local v174 = v_u_6
	local v175, v176 = pcall(v173, v174, "DevConsoleVisible")
	if v175 and type(v176) ~= "boolean" then
		p166(v167.INTEG, 505)
	end
end
local function v_u_184(p178) -- name: checkTables
	-- upvalues: (copy) v_u_13, (copy) v_u_105, (copy) v_u_104, (copy) v_u_106, (copy) v_u_63
	local v179 = v_u_13.CODES
	local v180 = table.freeze({})
	if not table.isfrozen(v180) or table.isfrozen({}) then
		p178(v179.INTEG, 601)
	end
	local v181 = v_u_105
	local v182
	if getmetatable(v181) == v_u_104 then
		local v183 = v_u_104
		if rawget(v183, "__mode") == "k" and v_u_105[v_u_106] == true then
			v182 = {}
			rawset(v182, "a", 1)
			if rawget(v182, "a") ~= 1 or not rawequal(v182, v182) then
				p178(v179.INTEG, 603)
			end
			if not (v_u_63(table.freeze) and (v_u_63(table.isfrozen) and v_u_63(table.create))) then
				p178(v179.INTEG, 605)
			end
		else
			p178(v179.INTEG, 602)
			v182 = {}
			rawset(v182, "a", 1)
			if rawget(v182, "a") ~= 1 or not rawequal(v182, v182) then
				p178(v179.INTEG, 603)
			end
			if not (v_u_63(table.freeze) and (v_u_63(table.isfrozen) and v_u_63(table.create))) then
				p178(v179.INTEG, 605)
			end
		end
	else
		p178(v179.INTEG, 602)
		v182 = {}
		rawset(v182, "a", 1)
		if rawget(v182, "a") ~= 1 or not rawequal(v182, v182) then
			p178(v179.INTEG, 603)
		end
		if not (v_u_63(table.freeze) and (v_u_63(table.isfrozen) and v_u_63(table.create))) then
			p178(v179.INTEG, 605)
		end
		return
	end
end
local function v_u_199(p185) -- name: checkCanaries
	-- upvalues: (ref) v_u_118, (ref) v_u_117, (copy) v_u_121, (copy) v_u_13, (copy) v_u_107, (copy) v_u_19
	v_u_118 = true
	if v_u_117 then
		local v186 = v_u_121
		local v187 = v_u_121
		if rawequal(v186, v187) then
			v_u_117 = false
			p185(v_u_13.CODES.GUARD, 710)
		end
	end
	for v188, v189 in ipairs(v_u_107) do
		local v190 = v_u_19:NextInteger(1, 1048575)
		local v191 = v189.fn
		local v192, v193 = pcall(v191, v190)
		local v194 = debug.info
		local v195 = v189.fn
		local v196, v197 = pcall(v194, v195, "s")
		if v192 then
			local v198 = v189.secret
			if v193 == bit32.bxor(v190, v198) + v189.salt and (v196 and v197 == v189.src) then
				continue
			end
		end
		p185(v_u_13.CODES.GUARD, 700 + v188)
	end
end
local v_u_200 = {}
local v_u_201 = 1
local v_u_202 = 1
local function v_u_207(p203, p204, p205) -- name: flagHook
	-- upvalues: (copy) v_u_200
	local v206 = p204 * 10000 + p205
	v_u_200[v206] = (v_u_200[v206] or 0) + 1
	if v_u_200[v206] >= 2 then
		p203(p204, p205)
	end
end
local function v_u_238(p208, p209, p210) -- name: checkHooks
	-- upvalues: (copy) v_u_13, (copy) v_u_43, (copy) v_u_70, (copy) v_u_207, (copy) v_u_63, (ref) v_u_201, (copy) v_u_49, (copy) v_u_27, (ref) v_u_202, (copy) v_u_55, (copy) v_u_28, (copy) v_u_33, (copy) v_u_29, (copy) v_u_37
	local v211 = p209.Detections.MetaMethodHook
	if v211 and v211.Enabled then
		local v212 = v_u_13.CODES.HOOK
		local v213 = v_u_43(function() end)
		if v211.CheckGlobals then
			for v214, v215 in ipairs(v_u_13.GLOBALS) do
				local v216 = v_u_70(v215)
				local v217 = p210.globals[v214]
				if v216 == nil or v217 == nil then
					continue
				end
				if v216 == v217 then
					if v_u_63(v216) then
						continue
					end
					v_u_207(p208, v212, 1100 + v214)
				else
					v_u_207(p208, v212, 1200 + v214)
				end
			end
			if v213 >= 40 then
				for _ = 1, 4 do
					local v218 = v_u_201
					v_u_201 = v_u_201 % #v_u_13.GLOBALS + 1
					local v219 = v_u_70(v_u_13.GLOBALS[v218])
					if v219 == nil or (v219 == print or (v219 == warn or not v_u_49(v219, v213))) then
						continue
					end
					v_u_207(p208, v212, v218 + 1300)
				end
			end
		end
		if v211.CheckNatives then
			for v220, v221 in ipairs(v_u_13.NATIVES) do
				local v222 = v_u_27[v221]
				local v223 = p210.natives[v220]
				if not v222 or v223 == nil then
					continue
				end
				local v224, v225 = pcall(v222)
				if not v224 or v225 == nil then
					continue
				end
				if v225 == v223 then
					if v_u_63(v225) then
						continue
					end
					v_u_207(p208, v212, 2100 + v220)
				else
					v_u_207(p208, v212, 2200 + v220)
				end
			end
			if v213 >= 40 then
				for _ = 1, 4 do
					local v226 = v_u_202
					v_u_202 = v_u_202 % #v_u_13.NATIVES + 1
					local v227 = v_u_27[v_u_13.NATIVES[v226]]
					local v228, v229 = pcall(v227)
					if not v228 or v229 == nil then
						continue
					end
					if v_u_49(v229, v213) then
						v_u_207(p208, v212, v226 + 2300)
					else
						if not v_u_55(v229, false) then
							continue
						end
						v_u_207(p208, v212, v226 + 2400)
					end
				end
			end
		end
		if v211.CheckProbes then
			for v230, v231 in ipairs(v_u_28) do
				local v232, v233 = pcall(v231)
				if v232 or type(v233) ~= "string" then
					v_u_207(p208, v212, 3100 + v230)
				else
					local v234 = v_u_33(v231)
					local v235 = p210.metaFns
					if v235 then
						v235 = p210.metaFns[v230]
					end
					if v235 == nil or v234 == v235 and v_u_63(v234) then
						if v234 == nil then
							continue
						end
						if v213 >= 40 and v_u_49(v234, v213) then
							v_u_207(p208, v212, 3400 + v230)
						else
							if not v_u_55(v234, v230 == 2) then
								continue
							end
							v_u_207(p208, v212, 3500 + v230)
						end
					else
						v_u_207(p208, v212, 3200 + v230)
					end
				end
			end
			for v236, v237 in ipairs(v_u_29) do
				if v_u_37(v237) then
					continue
				end
				v_u_207(p208, v212, 3300 + v236)
			end
		end
	end
end
local function v_u_249(p239, p240, p241) -- name: checkString
	-- upvalues: (copy) v_u_13, (copy) v_u_63
	local v242 = p240.Detections.StringMetatable
	if v242 and v242.Enabled then
		local v243 = v_u_13.CODES.STR
		local v244 = getmetatable("")
		if type(v244) ~= "string" or v244 ~= p241.strMt then
			p239(v243, 1)
		end
		local v245, v246 = pcall(function()
			return ("").format
		end)
		if not v245 or v246 ~= string.format then
			p239(v243, 2)
		end
		for v247, v248 in pairs(string) do
			if p241.strKeys[v247] then
				if v248 == p241.strFns[v247] then
					if v_u_63(v248) then
						continue
					end
					p239(v243, 5)
				else
					p239(v243, 4)
				end
			else
				p239(v243, 3)
			end
		end
	end
end
local function v_u_264(p250, p251, p252) -- name: checkDebug
	-- upvalues: (copy) v_u_13, (copy) v_u_63, (copy) v_u_43, (copy) v_u_49
	local v253 = p251.Detections.DebugLibrary
	if v253 and v253.Enabled then
		local v254 = v_u_13.CODES.DBG
		local v255 = debug
		if type(v255) == "table" then
			local v256 = debug
			if typeof(v256) == "table" then
				for v257, v258 in ipairs(v253.ForbiddenKeys) do
					local v259 = debug
					if rawget(v259, v258) == nil then
						continue
					end
					p250(v254, v257)
				end
				if debug.info ~= p252.dbgInfo or not v_u_63(debug.info) then
					p250(v254, 100)
				end
				local v260 = 0
				for v261, v262 in pairs(debug) do
					v260 = v260 + 1
					if p252.dbgKeys[v261] then
						if not p252.dbgFns or v262 == p252.dbgFns[v261] and v_u_63(v262) then
							continue
						end
						p250(v254, 100)
					else
						p250(v254, 101)
					end
				end
				if p252.dbgCount and v260 ~= p252.dbgCount then
					p250(v254, 103)
				end
				local v263 = v_u_43(function() end)
				if v263 >= 40 and v_u_49(debug.info, v263) then
					p250(v254, 104)
				end
				return
			end
		end
		p250(v254, 102)
	end
end
local function v_u_273(p265, p266, p267) -- name: checkPreload
	-- upvalues: (copy) v_u_13, (copy) v_u_1, (copy) v_u_63
	local v268 = p266.Detections.PreloadTamper
	if v268 and v268.Enabled then
		local v269 = v_u_13.CODES.PRE
		local v270 = { v_u_1.PreloadAsync, v_u_1.GetAssetFetchStatus }
		for v271, v272 in ipairs(v270) do
			if v272 == p267.pre[v271] then
				if v_u_63(v272) then
					continue
				end
				p265(v269, 20 + v271)
			else
				p265(v269, 10 + v271)
			end
		end
	end
end
local function v_u_280(p274, p275) -- name: checkContext
	-- upvalues: (copy) v_u_13, (copy) v_u_2, (copy) v_u_3, (copy) v_u_63
	local v276 = p275.Detections.ScriptContextHook
	if not (v276 and v276.Enabled) then
		return
	end
	local v277 = v_u_13.CODES.CTX
	local v278 = v_u_2.Error
	if typeof(v278) == "RBXScriptSignal" then
		local v279 = v_u_3.MessageOut
		if typeof(v279) == "RBXScriptSignal" then
			if not v_u_63(v_u_2.Error.Connect) then
				p274(v277, 1)
			end
		else
			p274(v277, 3)
			if not v_u_63(v_u_2.Error.Connect) then
				p274(v277, 1)
			end
		end
	else
		p274(v277, 3)
		if not v_u_63(v_u_2.Error.Connect) then
			p274(v277, 1)
		end
		return
	end
end
local function v_u_287(p281, p282) -- name: spyProbe
	-- upvalues: (copy) v_u_13
	local v_u_283 = false
	local v284 = {
		["__index"] = function() -- name: __index
			-- upvalues: (ref) v_u_283
			v_u_283 = true
			return nil
		end,
		["__newindex"] = function() -- name: __newindex
			-- upvalues: (ref) v_u_283
			v_u_283 = true
		end,
		["__tostring"] = function() -- name: __tostring
			-- upvalues: (ref) v_u_283
			v_u_283 = true
			return ""
		end,
		["__len"] = function() -- name: __len
			-- upvalues: (ref) v_u_283
			v_u_283 = true
			return 0
		end,
		["__iter"] = function() -- name: __iter
			-- upvalues: (ref) v_u_283
			v_u_283 = true
			return function()
				return nil
			end
		end
	}
	local v285 = setmetatable({}, v284)
	local v286 = p282.probe
	if pcall(v286, v285) and v_u_283 then
		p281(v_u_13.CODES.SPY, 1)
	end
end
local function v_u_292(p288) -- name: lowerList
	local v289 = {}
	for v290, v291 in ipairs(p288) do
		v289[v290] = string.lower(v291)
	end
	return v289
end
local function v_u_297(p293) -- name: lowerIndexSet
	local v294 = {}
	for v295, v296 in ipairs(p293) do
		v294[string.lower(v296)] = v295
	end
	return v294
end
local function v_u_303(p298, p299) -- name: matchPattern
	if type(p299) ~= "string" or string.sub(p299, 1, 9) == "[Sideeye]" then
		return nil
	end
	local v300 = string.lower(p299)
	for v301, v302 in ipairs(p298) do
		if not string.find(v300, v302, 1, true) then
			continue
		end
		return v301
	end
	return nil
end
local function v_u_311(p304) -- name: scanThread
	-- upvalues: (ref) v_u_18, (copy) v_u_13
	if v_u_18 then
		local function v305()
			-- upvalues: (ref) v_u_18
			return #v_u_18:GetChildren()
		end
		local v306, v307 = pcall(v305)
		if v306 and v307 > 0 then
			p304(v_u_13.CODES.THREAD, 1)
		else
			local function v308()
				-- upvalues: (ref) v_u_18
				return v_u_18:FindFirstChild("RobloxGui")
			end
			local v309, v310 = pcall(v308)
			if v309 and v310 then
				p304(v_u_13.CODES.THREAD, 2)
			end
		end
	else
		return
	end
end
local function v_u_320(p_u_312, p_u_313) -- name: scanCore
	-- upvalues: (copy) v_u_4, (copy) v_u_13, (ref) v_u_18
	local v314 = v_u_4.LocalPlayer
	if v314 then
		v314 = v314:FindFirstChildOfClass("PlayerGui")
	end
	if v314 then
		for _, v315 in ipairs(v314:GetChildren()) do
			local v316 = p_u_313[string.lower(v315.Name)]
			if not v316 then
				continue
			end
			p_u_312(v_u_13.CODES.CORE, v316)
		end
	end
	if v_u_18 then
		local function v319()
			-- upvalues: (ref) v_u_18, (copy) p_u_313, (copy) p_u_312, (ref) v_u_13
			for _, v317 in ipairs(v_u_18:GetChildren()) do
				local v318 = p_u_313[string.lower(v317.Name)]
				if not v318 then
					continue
				end
				p_u_312(v_u_13.CODES.CORE, 100 + v318)
			end
		end
		pcall(v319)
	end
end
local v_u_321 = {
	["ScreenGui"] = true,
	["BillboardGui"] = true,
	["SurfaceGui"] = true
}
local function v_u_338(p_u_322, p_u_323, p_u_324) -- name: watchGuiInjection
	-- upvalues: (copy) v_u_4, (copy) v_u_321, (ref) v_u_18, (copy) v_u_13
	local v_u_325 = v_u_4.LocalPlayer
	if v_u_325 then
		task.spawn(function()
			-- upvalues: (copy) v_u_325, (copy) p_u_323, (ref) v_u_321, (copy) p_u_324, (ref) v_u_18, (copy) p_u_322, (ref) v_u_13
			local v_u_326 = v_u_325:WaitForChild("PlayerGui", 30)
			if v_u_326 then
				task.wait(p_u_323.StartupDelay or 4)
				local v_u_327 = {}
				for _, v328 in ipairs(p_u_323.AllowedNames) do
					v_u_327[v328] = true
				end
				v_u_326.ChildAdded:Connect(function(p_u_329)
					-- upvalues: (ref) v_u_321, (copy) v_u_327, (ref) p_u_324, (ref) p_u_323, (copy) v_u_326, (ref) v_u_18, (ref) p_u_322, (ref) v_u_13
					if v_u_321[p_u_329.ClassName] then
						local v_u_330 = p_u_329.Name
						if v_u_327[v_u_330] or p_u_324 and (p_u_324.isOwnGui and p_u_324.isOwnGui(p_u_329)) then
							return
						elseif not (p_u_323.AllowGuidNames and string.match(v_u_330, "^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$")) then
							task.delay(p_u_323.ReportDelay or 0.25, function()
								-- upvalues: (copy) p_u_329, (ref) v_u_326, (ref) v_u_18, (ref) p_u_322, (ref) v_u_13, (copy) v_u_330
								local function v331()
									-- upvalues: (ref) p_u_329
									return p_u_329.Parent
								end
								local v332, v333 = pcall(v331)
								if v332 and (v333 == nil or v333 == v_u_326) then
									return
								else
									local function v335()
										-- upvalues: (ref) v_u_18, (ref) p_u_329
										local v334
										if v_u_18 == nil then
											v334 = false
										else
											v334 = p_u_329:IsDescendantOf(v_u_18)
										end
										return v334
									end
									local v336, v337 = pcall(v335)
									if v336 and v337 then
										p_u_322(v_u_13.CODES.GUI, 2, v_u_330, ("GUI:%s:%d"):format(v_u_330, os.clock() // 10))
									end
								end
							end)
						end
					else
						return
					end
				end)
			end
		end)
	end
end
local function v_u_342(p339) -- name: decoyName
	-- upvalues: (copy) v_u_19
	local v340 = p339[2]
	if type(v340) ~= "table" or #v340 <= 0 then
		return tostring(v340)
	end
	local v341 = v340[v_u_19:NextInteger(1, #v340)]
	return tostring(v341)
end
local function v_u_367(p_u_343, p344) -- name: armDecoys
	-- upvalues: (copy) v_u_342, (copy) v_u_7, (copy) v_u_13
	local v_u_345 = {}
	for v_u_346, v347 in ipairs(p344.Decoys) do
		local v348 = Instance.new
		local v349 = v347[1]
		local v350, v351 = pcall(v348, v349)
		if not (v350 and v351) then
			continue
		end
		local v_u_352 = v_u_342(v347)
		v351.Name = v_u_352
		v351.Parent = v_u_7
		v_u_345[v351] = v_u_346
		local function v_u_354(p353) -- name: hit
			-- upvalues: (copy) p_u_343, (ref) v_u_13, (copy) v_u_346, (copy) v_u_352
			p_u_343(v_u_13.CODES.TRAP, v_u_346 * 10 + p353, v_u_352)
		end
		v351.AncestryChanged:Connect(function(_, p355)
			-- upvalues: (ref) v_u_7, (copy) v_u_354
			if p355 ~= v_u_7 then
				v_u_354(1)
			end
		end)
		v351:GetPropertyChangedSignal("Name"):Connect(function()
			-- upvalues: (copy) v_u_354
			v_u_354(2)
		end)
		v351.AttributeChanged:Connect(function()
			-- upvalues: (copy) v_u_354
			v_u_354(3)
		end)
		v351.ChildAdded:Connect(function()
			-- upvalues: (copy) v_u_354
			v_u_354(4)
		end)
	end
	local v356 = game.GetService
	local v357 = game
	local v358, v_u_359 = pcall(v356, v357, "Selection")
	if v358 and v_u_359 then
		local function v366()
			-- upvalues: (copy) v_u_359, (copy) v_u_345, (copy) p_u_343, (ref) v_u_13
			v_u_359.SelectionChanged:Connect(function()
				-- upvalues: (ref) v_u_359, (ref) v_u_345, (ref) p_u_343, (ref) v_u_13
				local v360 = v_u_359.Get
				local v361 = v_u_359
				local v362, v363 = pcall(v360, v361)
				if v362 and type(v363) == "table" then
					for _, v364 in ipairs(v363) do
						local v365 = v_u_345[v364]
						if not v365 then
							continue
						end
						p_u_343(v_u_13.CODES.TRAP, v365 * 10 + 5)
					end
				end
			end)
		end
		pcall(v366)
	end
end
local function v_u_395(p_u_368, p_u_369) -- name: armFocus
	-- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_8, (copy) v_u_4, (copy) v_u_6, (copy) v_u_13
	local v_u_370 = {}
	for _, v371 in ipairs(p_u_369.AllowedNames) do
		v_u_370[v371] = true
	end
	local function v372()
		-- upvalues: (ref) v_u_10
		return v_u_10:FindFirstChildOfClass("ChatInputBarConfiguration")
	end
	local v_u_373, v_u_374 = pcall(v372)
	local function v_u_381() -- name: isRobloxUi
		-- upvalues: (ref) v_u_374, (ref) v_u_373, (ref) v_u_10, (ref) v_u_9
		if not v_u_374 then
			local function v375()
				-- upvalues: (ref) v_u_10
				return v_u_10:FindFirstChildOfClass("ChatInputBarConfiguration")
			end
			local v376, v377 = pcall(v375)
			v_u_373 = v376
			v_u_374 = v377
		end
		if v_u_373 and (v_u_374 and v_u_374.IsFocused) then
			return true
		end
		local function v378()
			-- upvalues: (ref) v_u_9
			return v_u_9.MenuIsOpen
		end
		local v379, v380 = pcall(v378)
		return v379 and v380
	end
	local v_u_382 = {}
	local v_u_383 = false
	local v_u_384 = p_u_369.DecaySeconds or 120
	v_u_8.TextBoxFocused:Connect(function(p385)
		-- upvalues: (ref) v_u_4, (ref) v_u_6, (copy) v_u_370, (copy) v_u_381, (copy) v_u_382, (copy) v_u_384, (ref) v_u_383, (copy) p_u_369, (copy) p_u_368, (ref) v_u_13
		if p385 and p385:IsA("TextBox") then
			local v386 = v_u_4.LocalPlayer
			if v386 then
				v386 = v386:FindFirstChildOfClass("PlayerGui")
			end
			if v386 and p385:IsDescendantOf(v386) or (p385:IsDescendantOf(workspace) or p385:IsDescendantOf(v_u_6)) then
				return
			elseif not v_u_370[p385.Name] then
				local v387 = p385.GetFullName
				local v388, v389 = pcall(v387, p385)
				if v388 and type(v389) == "string" then
					local v390 = string.lower(v389)
					if string.find(v390, "experiencechat", 1, true) or (string.find(v390, "robloxgui", 1, true) or (string.find(v390, "topbar", 1, true) or (string.find(v390, "devconsole", 1, true) or string.find(v390, "settings", 1, true)))) then
						return
					end
				end
				task.defer(function()
					-- upvalues: (ref) v_u_381, (ref) v_u_382, (ref) v_u_384, (ref) v_u_383, (ref) p_u_369, (ref) p_u_368, (ref) v_u_13
					if not v_u_381() then
						local v391 = os.clock()
						for v392 = #v_u_382, 1, -1 do
							if v_u_384 >= v391 - v_u_382[v392] then
								continue
							end
							table.remove(v_u_382, v392)
						end
						v_u_382[#v_u_382 + 1] = v391
						if not v_u_383 then
							local v393 = #v_u_382
							local v394 = p_u_369.Strikes or 3
							if math.max(v394, 3) <= v393 then
								v_u_383 = true
								p_u_368(v_u_13.CODES.FOCUS, #v_u_382)
							end
						end
					end
				end)
			end
		else
			return
		end
	end)
end
local function v_u_413(p396) -- name: generatePoisonTree
	-- upvalues: (copy) v_u_24, (copy) v_u_19
	local v397 = Instance.new("Folder")
	v397.Name = v_u_24(p396.RootNameLength or 16)
	local v398 = p396.MaxNodes or 1200
	local v399 = p396.MaxDepth or 24
	local v400 = p396.BranchMin or 1
	local v401 = p396.BranchMax or 3
	local v402 = p396.ChunkSize or 25
	local v403 = {
		{ v397, 0 }
	}
	local v404 = 0
	local v405 = 0
	local v406 = {}
	while #v403 > 0 and v404 < v398 do
		local v407 = v_u_19:NextNumber() < 0.7 and #v403 or v_u_19:NextInteger(1, #v403)
		local v408 = table.remove(v403, v407)
		local v409 = v408[1]
		local v410 = v408[2]
		if v410 >= v399 then
			continue
		end
		for _ = 1, v_u_19:NextInteger(v400, v401) do
			if v398 <= v404 then
				break
			end
			local v411 = v410 + 1
			local v412 = Instance.new("Folder")
			v412.Name = "N_" .. v411 .. v_u_24(v411)
			v412.Parent = v409
			v404 = v404 + 1
			v406[v404] = v412
			v403[#v403 + 1] = { v412, v411 }
			v405 = v405 + 1
			if v402 > v405 then
				continue
			end
			task.wait(p396.ChunkDelay or 0)
			v405 = 0
		end
	end
	return v397, v406
end
local function v_u_424(p_u_414, p_u_415) -- name: startPoisonTree
	-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_413, (copy) v_u_7
	if p_u_415 and p_u_415.Enabled then
		if not (p_u_415.DisableInStudio and v_u_12:IsStudio()) then
			local v_u_416 = v_u_13.CODES.POISON
			task.spawn(function()
				-- upvalues: (ref) v_u_413, (copy) p_u_415, (ref) v_u_7, (copy) p_u_414, (copy) v_u_416
				local v417, v418 = v_u_413(p_u_415)
				v417.Parent = v_u_7
				local v_u_419 = false
				local function v_u_421(p420) -- name: trip
					-- upvalues: (ref) v_u_419, (ref) p_u_414, (ref) v_u_416
					if not v_u_419 then
						v_u_419 = true
						p_u_414(v_u_416, p420)
					end
				end
				v417.DescendantAdded:Connect(function()
					-- upvalues: (copy) v_u_421
					v_u_421(1)
				end)
				v417.DescendantRemoving:Connect(function()
					-- upvalues: (copy) v_u_421
					v_u_421(2)
				end)
				v417.AncestryChanged:Connect(function(_, p422)
					-- upvalues: (ref) v_u_7, (copy) v_u_421
					if p422 ~= v_u_7 then
						v_u_421(3)
					end
				end)
				v417:GetPropertyChangedSignal("Name"):Connect(function()
					-- upvalues: (copy) v_u_421
					v_u_421(4)
				end)
				for _, v423 in ipairs(v418) do
					v423:GetPropertyChangedSignal("Name"):Connect(function()
						-- upvalues: (copy) v_u_421
						v_u_421(5)
					end)
				end
			end)
		end
	else
		return
	end
end
local v_u_425 = Random.new()
local function v_u_432(p426) -- name: makeBaitName
	-- upvalues: (copy) v_u_11, (copy) v_u_24, (copy) v_u_13, (copy) v_u_425
	local v427 = p426.Prefix
	if type(v427) ~= "string" or p426.Prefix == "" then
		return v_u_13.camoName(v_u_425)
	end
	if p426.NameFormat == "uuid" then
		local v428 = v_u_11.GenerateGUID
		local v429 = v_u_11
		local v430, v431 = pcall(v428, v429, false)
		if v430 then
			return p426.Prefix .. v431
		end
	end
	return p426.Prefix .. v_u_24(8)
end
local function v_u_454(p_u_433, p_u_434) -- name: startSelectionTrap
	-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_432, (copy) v_u_7, (copy) v_u_8
	if p_u_434 and p_u_434.Enabled then
		if not (p_u_434.DisableInStudio and v_u_12:IsStudio()) then
			local v_u_435 = v_u_13.CODES.SELTRAP
			local v_u_436 = Instance.new("Folder")
			local v_u_437 = v_u_432(p_u_434)
			v_u_436.Name = v_u_437
			v_u_436.Parent = v_u_7
			local v_u_438 = false
			local v_u_439 = 0
			local function v_u_441(p440) -- name: trip
				-- upvalues: (ref) v_u_438, (copy) p_u_433, (copy) v_u_435
				if not v_u_438 then
					v_u_438 = true
					p_u_433(v_u_435, p440)
				end
			end
			local function v_u_443() -- name: rotate
				-- upvalues: (ref) v_u_439, (copy) p_u_434, (ref) v_u_437, (ref) v_u_432, (copy) v_u_436
				local v442 = os.clock()
				if v442 - v_u_439 >= (p_u_434.MinRenameInterval or 1.5) then
					v_u_439 = v442
					v_u_437 = v_u_432(p_u_434)
					v_u_436.Name = v_u_437
				end
			end
			v_u_436:GetPropertyChangedSignal("Name"):Connect(function()
				-- upvalues: (copy) v_u_436, (ref) v_u_437, (copy) v_u_441
				if v_u_436.Name ~= v_u_437 then
					v_u_441(1)
				end
			end)
			v_u_436.AncestryChanged:Connect(function(_, p444)
				-- upvalues: (ref) v_u_7, (copy) v_u_441
				if p444 ~= v_u_7 then
					v_u_441(2)
				end
			end)
			v_u_436.ChildAdded:Connect(function()
				-- upvalues: (copy) v_u_441
				v_u_441(3)
			end)
			v_u_436.AttributeChanged:Connect(function()
				-- upvalues: (copy) v_u_441
				v_u_441(4)
			end)
			v_u_436.Destroying:Connect(function()
				-- upvalues: (copy) v_u_441
				v_u_441(5)
			end)
			v_u_8.InputBegan:Connect(function()
				-- upvalues: (copy) v_u_443
				v_u_443()
			end)
			local v445 = game.GetService
			local v446 = game
			local v447, v_u_448 = pcall(v445, v446, "Selection")
			if v447 and v_u_448 then
				pcall(function()
					-- upvalues: (copy) v_u_448, (copy) v_u_443, (copy) v_u_436, (copy) v_u_441
					v_u_448.SelectionChanged:Connect(function()
						-- upvalues: (ref) v_u_443, (ref) v_u_448, (ref) v_u_436, (ref) v_u_441
						v_u_443()
						local v449 = v_u_448.Get
						local v450 = v_u_448
						local v451, v452 = pcall(v449, v450)
						if v451 and type(v452) == "table" then
							for _, v453 in ipairs(v452) do
								if v453 ~= v_u_436 then
									continue
								end
								v_u_441(6)
							end
						end
					end)
				end)
			end
		end
	else
		return
	end
end
function v14.start(p_u_455, p_u_456, p_u_457) -- name: start
	-- upvalues: (copy) v_u_88, (copy) v_u_367, (copy) v_u_395, (copy) v_u_424, (copy) v_u_454, (copy) v_u_13, (copy) v_u_238, (copy) v_u_249, (copy) v_u_264, (copy) v_u_273, (copy) v_u_280, (copy) v_u_287, (copy) v_u_297, (copy) v_u_292, (copy) v_u_3, (copy) v_u_303, (copy) v_u_311, (copy) v_u_320, (copy) v_u_338, (copy) v_u_101, (copy) v_u_127, (copy) v_u_143, (copy) v_u_156, (copy) v_u_165, (copy) v_u_177, (copy) v_u_184, (copy) v_u_199
	local v458 = p_u_456.Detections
	local v_u_459 = v_u_88
	local v460 = p_u_456.ScanInterval or 6
	local v_u_461 = math.max(v460, 2)
	if v458.ClientHoneypot and v458.ClientHoneypot.Enabled then
		v_u_367(p_u_455, v458.ClientHoneypot)
	end
	if v458.TextBoxFocus and v458.TextBoxFocus.Enabled then
		v_u_395(p_u_455, v458.TextBoxFocus)
	end
	v_u_424(p_u_455, v458.PoisonTree)
	v_u_454(p_u_455, v458.SelectionTrap)
	task.spawn(function()
		-- upvalues: (copy) p_u_456, (ref) v_u_13, (ref) v_u_238, (copy) p_u_455, (copy) v_u_459, (ref) v_u_249, (ref) v_u_264, (ref) v_u_273, (ref) v_u_280, (copy) v_u_461
		task.wait(p_u_456.StartupDelay or 3)
		while true do
			v_u_13.beat(2)
			local v462 = v_u_238
			local v463 = p_u_455
			local v464 = p_u_456
			local v465 = v_u_459
			pcall(v462, v463, v464, v465)
			local v466 = v_u_249
			local v467 = p_u_455
			local v468 = p_u_456
			local v469 = v_u_459
			pcall(v466, v467, v468, v469)
			local v470 = v_u_264
			local v471 = p_u_455
			local v472 = p_u_456
			local v473 = v_u_459
			pcall(v470, v471, v472, v473)
			local v474 = v_u_273
			local v475 = p_u_455
			local v476 = p_u_456
			local v477 = v_u_459
			pcall(v474, v475, v476, v477)
			local v478 = v_u_280
			local v479 = p_u_455
			local v480 = p_u_456
			pcall(v478, v479, v480)
			task.wait(v_u_461)
		end
	end)
	local v_u_481 = v458.RemoteSpy
	if v_u_481 and v_u_481.Enabled then
		task.spawn(function()
			-- upvalues: (ref) v_u_287, (copy) p_u_455, (copy) p_u_457, (copy) v_u_481
			task.wait(12)
			while true do
				local v482 = v_u_287
				local v483 = p_u_455
				local v484 = p_u_457
				pcall(v482, v483, v484)
				local v485 = task.wait
				local v486 = v_u_481.ProbeInterval or 25
				v485((math.max(v486, 5)))
			end
		end)
	end
	local v_u_487 = v458.ThreadCheck
	local v488 = v458.CoreAssetScan
	local v489 = v458.LogScan
	local v_u_490 = v488 and (v488.Enabled and v_u_297(v488.GuiNames)) or nil
	local v_u_491 = v489 and (v489.Enabled and v_u_292(v489.Patterns)) or nil
	if v_u_491 then
		local function v494()
			-- upvalues: (ref) v_u_3, (ref) v_u_303, (copy) v_u_491, (copy) p_u_455, (ref) v_u_13
			v_u_3.MessageOut:Connect(function(p492)
				-- upvalues: (ref) v_u_303, (ref) v_u_491, (ref) p_u_455, (ref) v_u_13
				local v493 = v_u_303(v_u_491, p492)
				if v493 then
					p_u_455(v_u_13.CODES.LOG, v493)
				end
			end)
		end
		pcall(v494)
	end
	task.spawn(function()
		-- upvalues: (copy) p_u_456, (ref) v_u_13, (copy) v_u_487, (ref) v_u_311, (copy) p_u_455, (copy) v_u_490, (ref) v_u_320, (copy) v_u_491, (ref) v_u_3, (ref) v_u_303, (copy) v_u_461
		task.wait(p_u_456.StartupDelay or 3)
		local v_u_495 = -math.huge
		while true do
			v_u_13.beat(3)
			if v_u_487 and v_u_487.Enabled then
				local v496 = v_u_311
				local v497 = p_u_455
				pcall(v496, v497)
			end
			if v_u_490 then
				local v498 = v_u_320
				local v499 = p_u_455
				local v500 = v_u_490
				pcall(v498, v499, v500)
			end
			if v_u_491 then
				local function v504()
					-- upvalues: (ref) v_u_495, (ref) v_u_3, (ref) v_u_303, (ref) v_u_491, (ref) p_u_455, (ref) v_u_13
					local v501 = v_u_495
					for _, v502 in ipairs(v_u_3:GetLogHistory()) do
						if v_u_495 >= v502.timestamp then
							continue
						end
						local v503 = v_u_303(v_u_491, v502.message)
						if v503 then
							p_u_455(v_u_13.CODES.LOG, v503)
						end
						if v501 >= v502.timestamp then
							continue
						end
						v501 = v502.timestamp
					end
					v_u_495 = v501
				end
				pcall(v504)
			end
			task.wait(v_u_461)
		end
	end)
	if v458.GuiInjection and v458.GuiInjection.Enabled then
		v_u_338(p_u_455, v458.GuiInjection, p_u_457)
	end
	local v_u_505 = v458.MetatableTamper
	local v506 = v458.ClientIntegrity
	local v_u_507 = v458.ThreadGuard
	if v_u_505 then
		v_u_505 = v_u_505.Enabled
	end
	local v_u_508
	if v506 then
		v_u_508 = v506.Enabled
	else
		v_u_508 = v506
	end
	if v_u_507 then
		v_u_507 = v_u_507.Enabled
	end
	if v_u_505 or (v_u_508 or v_u_507) then
		local v_u_509 = v_u_101
		local v510 = v506 and v506.Interval or 10
		local v_u_511 = math.max(v510, 3)
		task.spawn(function()
			-- upvalues: (copy) p_u_456, (ref) v_u_13, (copy) v_u_505, (ref) v_u_127, (copy) p_u_455, (copy) v_u_509, (copy) v_u_508, (ref) v_u_143, (ref) v_u_156, (ref) v_u_165, (ref) v_u_177, (ref) v_u_184, (copy) v_u_507, (ref) v_u_199, (copy) v_u_511
			task.wait(p_u_456.StartupDelay or 3)
			while true do
				v_u_13.beat(6)
				if v_u_505 then
					local v512 = v_u_127
					local v513 = p_u_455
					local v514 = v_u_509
					pcall(v512, v513, v514)
				end
				if v_u_508 then
					local v515 = v_u_143
					local v516 = p_u_455
					pcall(v515, v516)
					local v517 = v_u_156
					local v518 = p_u_455
					pcall(v517, v518)
					local v519 = v_u_165
					local v520 = p_u_455
					pcall(v519, v520)
					local v521 = v_u_177
					local v522 = p_u_455
					pcall(v521, v522)
					local v523 = v_u_184
					local v524 = p_u_455
					pcall(v523, v524)
				end
				if v_u_507 then
					local v525 = v_u_199
					local v526 = p_u_455
					pcall(v525, v526)
				end
				task.wait(v_u_511)
			end
		end)
	else
		task.spawn(function()
			-- upvalues: (ref) v_u_13
			while true do
				v_u_13.beat(6)
				task.wait(5)
			end
		end)
	end
end
return table.freeze(v14)
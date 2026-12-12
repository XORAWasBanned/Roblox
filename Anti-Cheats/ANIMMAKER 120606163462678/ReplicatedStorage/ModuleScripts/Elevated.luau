-- Path: ReplicatedStorage.Game.Client.Runtime.Elevated
local v_u_1 = game:GetService("RunService")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = game:GetService("LogService")
local v_u_4 = {}
local v5 = game:GetService("HttpService"):GenerateGUID(false)
local v_u_6 = "lf" .. string.sub(v5, 1, 8)
local v_u_7 = false
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = {}
local v_u_11 = {}
local v_u_12 = 0
local v_u_13 = false
local v_u_14 = 0
local v_u_15 = v_u_1:IsStudio()
local function v_u_17(p16) -- name: clean
	return string.gsub(p16, "[^ -~]", "?")
end
local function v_u_23() -- name: frames
	local v18 = {}
	for v19 = 3, 14 do
		local v20, v21 = debug.info(v19, "sl")
		if v20 == nil then
			break
		end
		local v22 = ("%*:%*"):format(v20, v21 or -1)
		table.insert(v18, v22)
	end
	return table.concat(v18, " < ")
end
local function v_u_27(p24, p_u_25) -- name: send
	-- upvalues: (copy) v_u_2
	local v_u_26 = v_u_2:FindFirstChild(p24)
	if v_u_26 then
		pcall(function()
			-- upvalues: (copy) v_u_26, (copy) p_u_25
			v_u_26:FireServer(p_u_25)
		end)
	end
end
local function v_u_32(p28) -- name: hash
	table.sort(p28)
	local v29 = 5381
	for _, v30 in p28 do
		for v31 = 1, #v30 do
			v29 = (v29 * 33 + string.byte(v30, v31)) % 4294967296
		end
	end
	return string.format("%08x", v29)
end
local v_u_33 = nil
local function v_u_37(p34) -- name: own
	-- upvalues: (ref) v_u_33
	if p34 == nil or p34 == "[C]" then
		return true
	end
	if v_u_33 == nil then
		local v35 = {}
		for _, v36 in game:GetDescendants() do
			if not v36:IsA("LuaSourceContainer") then
				continue
			end
			v35[v36:GetFullName()] = true
		end
		v_u_33 = v35
	end
	return v_u_33[p34] == true and true or string.find(p34, "^CorePackages") ~= nil
end
local function v_u_75(p_u_38) -- name: fingerprint
	-- upvalues: (copy) v_u_32, (copy) v_u_17, (copy) v_u_2
	if type(p_u_38) ~= "table" then
		return "env " .. type(p_u_38)
	end
	local v39 = next(p_u_38)
	local v40 = {}
	local v41 = {}
	while v39 ~= nil and #v40 < 400 do
		if type(v39) == "string" then
			table.insert(v40, v39)
		end
		v39 = next(p_u_38, v39)
	end
	local v42 = ("globals %* #%*"):format(#v40, (v_u_32(v40)))
	table.insert(v41, v42)
	local v_u_43 = rawget(p_u_38, "script")
	if typeof(v_u_43) == "Instance" then
		local v44, v45 = pcall(function()
			-- upvalues: (copy) v_u_43
			return v_u_43:GetFullName()
		end)
		local v46 = v_u_43.ClassName
		local v47 = v_u_43.Parent and "set" or "nil"
		local v48 = string.gsub
		local v49 = v_u_43.Name
		local v51 = ("script %* parent=%* name=%* full=%*"):format(v46, v47, v48(string.sub(v49, 1, 24), ".", function(p50)
			return string.format("%02x", string.byte(p50))
		end), (v_u_17((string.sub(not v44 and "?" or v45, 1, 60)))))
		table.insert(v41, v51)
	elseif v_u_43 ~= nil then
		local v52 = "script " .. typeof(v_u_43)
		table.insert(v41, v52)
	end
	local v56, v57 = pcall(function()
		-- upvalues: (copy) p_u_38
		local v53 = p_u_38
		local v54 = rawget(v53, "_G")
		local v55 = _G
		return rawequal(v54, v55)
	end)
	if v56 and rawget(p_u_38, "_G") ~= nil then
		table.insert(v41, v57 and "_G ours" or "_G own")
	end
	local v58 = getmetatable(p_u_38)
	if type(v58) == "string" then
		table.insert(v41, "mt locked")
	elseif type(v58) == "table" then
		local v59 = rawget(v58, "__index")
		if type(v59) == "function" then
			table.insert(v41, "mt fn-index")
		elseif type(v59) == "table" then
			local v60 = next(v59)
			local v61 = {}
			local v62 = {}
			while v60 ~= nil and #v62 < 800 do
				if type(v60) == "string" then
					local v63 = rawget(v59, v60)
					if type(v63) == "function" then
						table.insert(v62, v60)
					end
				end
				v60 = next(v59, v60)
			end
			local function v64()
				-- upvalues: (ref) v_u_2
				return require(v_u_2.Game.Config.TamperConfig)
			end
			local v65, v66 = pcall(v64)
			for _, v67 in v65 and (v66.Inject and v66.Inject.ExecGlobals) or {} do
				if rawget(v59, v67) == nil then
					continue
				end
				local v68 = string.reverse
				table.insert(v61, v68(v67))
			end
			local v69 = #v62
			local v70 = v_u_32(v62)
			local v71 = #v61
			local v72 = table.concat
			local v73 = #v61
			local v74 = ("inherits %* fns #%* exec %*: %*"):format(v69, v70, v71, (v72(v61, ",", 1, (math.min(v73, 12)))))
			table.insert(v41, v74)
		end
	end
	return table.concat(v41, " | ")
end
local function v_u_86(p76, p77) -- name: grab
	-- upvalues: (ref) v_u_13, (copy) v_u_37, (copy) v_u_27, (copy) v_u_17, (copy) v_u_75
	if not v_u_13 and p76 ~= nil then
		for _, v78 in p76 do
			local v79, v80, v81, v82 = debug.info(v78, "slna")
			if v_u_37(v79) then
				continue
			end
			v_u_13 = true
			local v83 = getfenv
			local v84, v85 = pcall(v83, v78)
			v_u_27("ExecGuardTrace", v_u_17((("capture env (%*) %*:%*:%*:%* | %*"):format(p77, v79, v80, v81 or "?", v82 or "?", not v84 and "getfenv refused" or v_u_75(v85)))))
			return
		end
	end
end
local function v_u_95(p87, p88, p89) -- name: report
	-- upvalues: (ref) v_u_7, (copy) v_u_1, (copy) v_u_27
	if not (v_u_7 or v_u_1:IsStudio() and v_u_1:IsEdit()) then
		v_u_7 = true
		local v90 = ("v2 Elevated: a cheat thread ran %* (%*)"):format(p87, p88)
		v_u_27("ExecGuardTrace", v90)
		if p89 then
			local v91 = #p89
			for v92 = 1, math.min(v91, 1600), 380 do
				local v93 = v_u_27
				local v94 = v92 + 379
				v93("ExecGuardTrace", "caller " .. string.sub(p89, v92, v94))
			end
		end
		v_u_27("ExecGuardReport", v90 .. (not p89 and "" or " caller " .. string.sub(p89, 1, 200)))
	end
end
v3.MessageOut:Connect(function(p96)
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_9, (copy) v_u_10, (copy) v_u_86, (copy) v_u_11, (ref) v_u_12, (copy) v_u_95
	local v97 = #v_u_6
	if string.sub(p96, 1, v97) == v_u_6 then
		local v98, v99, v100 = string.match(p96, "^" .. v_u_6 .. " (%S+)#(%d+) (%d+)$")
		if v98 and (v99 and v100) then
			local v101 = tonumber(v99)
			local v102 = v_u_8[v101]
			local v103 = v_u_9[v101]
			local v104 = v_u_10[v101]
			local v105 = v_u_9
			local v106 = v_u_10
			v_u_8[v101] = nil
			v105[v101] = nil
			v106[v101] = nil
			if tonumber(v100) ~= 2 then
				local v107 = v_u_86
				local v108 = "identity " .. v100
				pcall(v107, v103, v108)
				if v104 and (not v_u_11[v104] and v_u_12 < 8) then
					v_u_11[v104] = true
					v_u_12 = v_u_12 + 1
				end
				v_u_95(v98, "identity " .. v100, v102)
			end
		end
	else
		return
	end
end)
function v_u_4.Is() -- name: Is
	local v_u_109 = game:FindService("CoreGui")
	if v_u_109 == nil then
		return false
	else
		return pcall(function()
			-- upvalues: (copy) v_u_109
			return v_u_109:GetChildren()
		end)
	end
end
function v_u_4.Guard(p110, p111) -- name: Guard
	-- upvalues: (ref) v_u_14, (copy) v_u_8, (copy) v_u_17, (copy) v_u_23, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_27, (copy) v_u_75, (copy) v_u_15, (copy) v_u_86, (copy) v_u_95, (copy) v_u_6, (copy) v_u_4
	v_u_14 = v_u_14 + 1
	local v112 = {}
	for v113 = 3, 14 do
		local v114 = debug.info(v113, "f")
		if v114 == nil then
			break
		end
		table.insert(v112, v114)
	end
	local v115 = coroutine.running()
	v_u_8[v_u_14] = v_u_17(v_u_23() .. " || " .. debug.traceback("", 2))
	local v116 = v_u_10
	local v117 = v_u_14
	v_u_9[v_u_14] = v112
	v116[v117] = v115
	local v118 = v_u_8
	local v119 = v_u_14 - 20
	local v120 = v_u_9
	local v121 = v_u_14 - 20
	local v122 = v_u_10
	local v123 = v_u_14 - 20
	v118[v119] = nil
	v120[v121] = nil
	v122[v123] = nil
	if v_u_11[v115] then
		v_u_11[v115] = nil
		local v124 = getfenv
		local v125, v126 = pcall(v124, 0)
		v_u_27("ExecGuardTrace", v_u_17((("capture thread (%*) | %*"):format(p110, not v125 and "getfenv refused" or v_u_75(v126)))))
	end
	if p111 then
		local v127 = debug.info(3, "s")
		local v128 = false
		if type(v127) == "string" and v127 ~= "[C]" then
			for _, v129 in p111 do
				local v130 = -#v129 - 1
				if string.sub(v127, v130) ~= "." .. v129 then
					continue
				end
				v128 = true
			end
		end
		if v128 or not v_u_15 then
			if not v128 then
				local v131 = v_u_86
				pcall(v131, v112, "foreign caller")
				v_u_95(p110, ("ForeignCaller %*"):format((v_u_17((tostring(v127))))), v_u_8[v_u_14])
			end
		else
			print((("[ForeignCaller studio] %* called from %*"):format(p110, (tostring(v127)))))
		end
	end
	local v132 = printidentity
	local v133 = ("%* %*#%*"):format(v_u_6, p110, v_u_14)
	pcall(v132, v133)
	if v_u_4.Is() then
		local v134 = v_u_86
		pcall(v134, v112, "own copy")
		v_u_95(p110, "own copy", v_u_8[v_u_14])
	end
end
return table.freeze(v_u_4)
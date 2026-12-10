-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.a6
local v_u_1 = game:GetService("LogService")
local v_u_2 = game:GetService("ScriptContext")
local v_u_3 = require(script.Parent.Parent.Shared.u5)
local v16 = {
	["scan"] = function(p4, p5) -- name: scan
		-- upvalues: (copy) v_u_3
		local v6 = p5.Detections.EnvironmentScan
		if v6 and v6.Enabled then
			local v7 = getfenv
			local v8, v_u_9 = pcall(v7, 0)
			for v10, v_u_11 in ipairs(v6.Keys) do
				local v12 = _G
				local v13
				if rawget(v12, v_u_11) == nil then
					local v14 = shared
					v13 = rawget(v14, v_u_11) ~= nil
				else
					v13 = true
				end
				if not v13 and (v8 and type(v_u_9) == "table") then
					local v15
					v13, v15 = pcall(function()
						-- upvalues: (copy) v_u_9, (copy) v_u_11
						return v_u_9[v_u_11]
					end)
					if v13 then
						v13 = v15 ~= nil
					end
				end
				if not v13 then
					continue
				end
				p4[#p4 + 1] = { v_u_3.CODES.ENV, v10 }
			end
		end
	end
}
local function v_u_19(p17) -- name: consoleSig
	if type(p17) == "string" then
		local v18 = string.match(p17, "^(CoreGui%.%d+)%.") or string.match(p17, "[%s\'%[%]](CoreGui%.%d+)%.")
		if v18 then
			if string.find(p17, v18 .. ".Loadstring", 1, true) or string.find(p17, v18 .. ".loadstring", 1, true) then
				return 2, v18
			else
				return 1, v18
			end
		else
			return nil
		end
	else
		return nil
	end
end
local function v_u_25(p20) -- name: excerpt
	local v21 = 1
	for v22 = #p20, 1, -1 do
		if p20[v22].kind ~= Enum.MessageType.MessageError then
			continue
		end
		v21 = v22
	end
	local v23 = {}
	for v24 = v21, #p20 do
		v23[#v23 + 1] = p20[v24].msg
		if p20[v24].msg ~= "Stack End" then
			continue
		end
	end
	return table.concat(v23, "\n")
end
local function v_u_51(p_u_26) -- name: watchConsole
	-- upvalues: (copy) v_u_3, (copy) v_u_19, (copy) v_u_25, (copy) v_u_1, (copy) v_u_2
	local v_u_27 = {}
	local v_u_28 = {}
	local function v_u_35(p29, p30, p31) -- name: fire
		-- upvalues: (copy) p_u_26, (ref) v_u_3
		local v32 = p_u_26
		local v33 = v_u_3.CODES.CON
		local v34 = v_u_3.EXTRA_MAX
		v32(v33, p29, string.sub(p31, 1, v34), "CON:" .. p30)
	end
	local function v_u_41(p_u_36, p37) -- name: onLine
		-- upvalues: (copy) v_u_27, (ref) v_u_19, (copy) v_u_28, (ref) v_u_25, (copy) v_u_35
		if type(p_u_36) == "string" then
			v_u_27[#v_u_27 + 1] = {
				["msg"] = p_u_36,
				["kind"] = p37
			}
			if #v_u_27 > 24 then
				table.remove(v_u_27, 1)
			end
			local v_u_38, v_u_39 = v_u_19(p_u_36)
			if v_u_38 and not v_u_28[v_u_39] then
				v_u_28[v_u_39] = true
				task.delay(0.35, function()
					-- upvalues: (ref) v_u_25, (ref) v_u_27, (copy) v_u_39, (copy) p_u_36, (ref) v_u_35, (copy) v_u_38
					local v40 = v_u_25(v_u_27)
					if not string.find(v40, v_u_39, 1, true) then
						v40 = p_u_36
					end
					v_u_35(v_u_38, v_u_39, v40)
				end)
			end
		else
			return
		end
	end
	local function v43()
		-- upvalues: (ref) v_u_1, (copy) v_u_41
		for _, v42 in ipairs(v_u_1:GetLogHistory()) do
			v_u_41(v42.message, v42.messageType)
		end
	end
	pcall(v43)
	local function v44()
		-- upvalues: (ref) v_u_1, (copy) v_u_41
		v_u_1.MessageOut:Connect(v_u_41)
	end
	pcall(v44)
	local function v50()
		-- upvalues: (ref) v_u_2, (ref) v_u_19, (copy) v_u_28, (copy) v_u_35
		v_u_2.Error:Connect(function(p45, p46)
			-- upvalues: (ref) v_u_19, (ref) v_u_28, (ref) v_u_35
			local v47 = tostring(p45) .. "\n" .. tostring(p46 or "")
			local v48, v49 = v_u_19(v47)
			if v48 and not v_u_28[v49] then
				v_u_28[v49] = true
				v_u_35(v48, v49, v47)
			end
		end)
	end
	pcall(v50)
end
local function v_u_55(p_u_52) -- name: className
	local v53, v54 = pcall(function()
		-- upvalues: (copy) p_u_52
		return p_u_52.ClassName
	end)
	return v53 and v54 and v54 or nil
end
function v16.watch(p_u_56, p57) -- name: watch
	-- upvalues: (copy) v_u_3, (copy) v_u_55, (copy) v_u_51
	local v58 = p57.Detections
	local v_u_59 = {}
	for v60, v61 in ipairs(p57.Services) do
		v_u_59[v61.Name] = v60
	end
	local v_u_62 = v58.SaveInstance
	if v_u_62 then
		v_u_62 = v58.SaveInstance.Enabled
	end
	local v_u_63 = v58.ExecutorService
	if v_u_63 then
		v_u_63 = v58.ExecutorService.Enabled
	end
	local v_u_64 = 0
	local v_u_65 = os.clock()
	local function v_u_72() -- name: checkSaveInstanceGlobals
		-- upvalues: (copy) v_u_62, (copy) p_u_56, (ref) v_u_3
		if v_u_62 then
			for _, v66 in ipairs({
				"saveinstance",
				"save_instance",
				"saveplace",
				"SaveInstance",
				"saveInstance",
				"syn.saveinstance"
			}) do
				local v67 = _G
				if rawget(v67, v66) == nil then
					local v68 = shared
					if rawget(v68, v66) == nil then
						local v69 = getfenv
						local v70, v71 = pcall(v69, 0)
						if not v70 or (type(v71) ~= "table" or rawget(v71, v66) == nil) then
							continue
						end
						p_u_56(v_u_3.CODES.SVC, 1, v66)
						return true
					end
				end
				p_u_56(v_u_3.CODES.SVC, 1, v66)
				return true
			end
			return false
		end
	end
	if v_u_62 then
		task.spawn(function()
			-- upvalues: (copy) v_u_72
			while true do
				v_u_72()
				task.wait(2.5)
			end
		end)
	end
	local function v_u_76(p73) -- name: churn
		-- upvalues: (ref) v_u_55, (copy) v_u_62, (copy) p_u_56, (ref) v_u_3, (copy) v_u_63, (copy) v_u_59, (ref) v_u_65, (ref) v_u_64
		local v74 = v_u_55(p73)
		if v74 then
			if v_u_62 and (v74 == "ReflectionService" or v74 == "UGCValidationService") then
				p_u_56(v_u_3.CODES.SVC, 100, v74)
				return
			elseif v_u_63 and v_u_59[v74] then
				if os.clock() - v_u_65 > 10 then
					local v75 = os.clock()
					v_u_64 = 0
					v_u_65 = v75
				end
				v_u_64 = v_u_64 + 1
				if v_u_64 == 3 then
					p_u_56(v_u_3.CODES.EXEC, 200)
				end
			end
		else
			return
		end
	end
	game.ChildAdded:Connect(function(p77)
		-- upvalues: (copy) v_u_76
		v_u_76(p77)
	end)
	game.ChildRemoved:Connect(v_u_76)
	local v78 = v58.ConsoleSignature
	if v78 and v78.Enabled then
		v_u_51(p_u_56)
	end
end
return table.freeze(v16)
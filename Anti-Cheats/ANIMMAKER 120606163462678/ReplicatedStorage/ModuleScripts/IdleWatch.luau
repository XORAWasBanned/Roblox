-- Path: ReplicatedStorage.Game.Client.Runtime.IdleWatch
local v1 = {}
local v_u_2 = {
	["MouseButton1"] = true,
	["MouseButton2"] = true
}
function v1.new(p_u_3) -- name: new
	-- upvalues: (copy) v_u_2
	local v_u_4 = p_u_3.shared.IdleWatch
	local v_u_5 = p_u_3.clock
	local v_u_6 = 0
	local v_u_7 = nil
	local v_u_8 = v_u_5()
	local v_u_9 = (-1 / 0)
	local v_u_10 = v_u_5()
	local v_u_11 = true
	local v_u_12 = nil
	local v_u_13 = nil
	local v_u_14 = {}
	local v15 = p_u_3.idled
	local function v16()
		-- upvalues: (ref) v_u_9, (copy) v_u_5, (ref) v_u_7
		v_u_9 = v_u_5()
		v_u_7 = v_u_5()
	end
	table.insert(v_u_14, v15:Connect(v16))
	local v17 = p_u_3.began
	local function v24(p_u_18)
		-- upvalues: (ref) v_u_2, (ref) v_u_7, (copy) v_u_5, (copy) v_u_4, (ref) v_u_6, (ref) v_u_12, (ref) v_u_8
		local v19 = v_u_2
		local v20, v21 = pcall(function()
			-- upvalues: (copy) p_u_18
			return p_u_18.UserInputType.Name
		end)
		if v19[(not v20 or type(v21) ~= "string") and "" or v21] then
			local v22 = v_u_7
			if v22 and v_u_5() - v22 <= v_u_4.Window then
				v_u_7 = nil
				v_u_6 = v_u_6 + 1
				if v_u_6 >= v_u_4.Need then
					local v23 = (v_u_5() - v22) * 1000
					v_u_12 = ("a click %* ms after Idled, %* times"):format(math.floor(v23), v_u_6)
				end
			end
		end
		v_u_8 = v_u_5()
	end
	table.insert(v_u_14, v17:Connect(v24))
	local v25 = p_u_3.changed
	local function v31(p_u_26)
		-- upvalues: (ref) v_u_7, (copy) v_u_5, (copy) v_u_4, (ref) v_u_6, (ref) v_u_12, (ref) v_u_8
		local v27, v28 = pcall(function()
			-- upvalues: (copy) p_u_26
			return p_u_26.UserInputType.Name
		end)
		if ((not v27 or type(v28) ~= "string") and "" or v28) == "MouseWheel" then
			local v29 = v_u_7
			if v29 and v_u_5() - v29 <= v_u_4.Window then
				v_u_7 = nil
				v_u_6 = v_u_6 + 1
				if v_u_6 >= v_u_4.Need then
					local v30 = (v_u_5() - v29) * 1000
					v_u_12 = ("a scroll %* ms after Idled, %* times"):format(math.floor(v30), v_u_6)
				end
			end
		end
		v_u_8 = v_u_5()
	end
	table.insert(v_u_14, v25:Connect(v31))
	local v32 = p_u_3.focused
	local function v34()
		-- upvalues: (ref) v_u_11, (ref) v_u_10, (copy) v_u_5
		local v33 = v_u_5()
		v_u_11 = true
		v_u_10 = v33
	end
	table.insert(v_u_14, v32:Connect(v34))
	local v35 = p_u_3.unfocused
	local function v37()
		-- upvalues: (ref) v_u_11, (ref) v_u_10, (copy) v_u_5
		local v36 = v_u_5()
		v_u_11 = false
		v_u_10 = v36
	end
	table.insert(v_u_14, v35:Connect(v37))
	local v42 = {
		["Check"] = function() -- name: Check
			-- upvalues: (copy) p_u_3, (ref) v_u_8, (copy) v_u_5, (ref) v_u_10, (ref) v_u_13, (ref) v_u_11, (copy) v_u_4, (ref) v_u_9, (ref) v_u_12
			if p_u_3.menu() then
				v_u_8 = v_u_5()
			end
			local v38 = v_u_8
			local v39 = v_u_10
			local v40 = v_u_5() - math.max(v38, v39)
			if v_u_13 == nil and (v_u_11 and (v_u_4.Silent < v40 and v_u_9 < v_u_8)) then
				v_u_13 = ("no input %* s and Idled never fired"):format((math.floor(v40)))
			end
			if v_u_12 then
				return "IdleReflex", v_u_12
			elseif v_u_13 then
				return "IdleSilent", v_u_13
			else
				return nil, nil
			end
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (copy) v_u_14
			for _, v_u_41 in v_u_14 do
				pcall(function()
					-- upvalues: (copy) v_u_41
					v_u_41:Disconnect()
				end)
			end
		end
	}
	return table.freeze(v42)
end
return table.freeze(v1)
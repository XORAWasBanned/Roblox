-- Path: ReplicatedStorage.Game.Client.Runtime.CharacterMarks
local v_u_1 = require("./SignalPulse")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_46 = {
	["Body"] = function(p2) -- name: Body
		local v3 = p2.Adornee
		if typeof(v3) ~= "Instance" then
			v3 = p2.Parent
		end
		while v3 do
			if v3:IsA("Model") and v3:FindFirstChildWhichIsA("Humanoid") then
				return v3
			end
			v3 = v3.Parent
		end
		return nil
	end,
	["new"] = function(p_u_4) -- name: new
		-- upvalues: (copy) v_u_46, (copy) v_u_1
		local v_u_5 = p_u_4.shared.CharacterMarks
		local v_u_6 = {}
		local v_u_7 = {}
		local v_u_8 = not p_u_4.clock and 0 or p_u_4.clock()
		local v_u_9 = nil
		local v_u_10 = false
		local function v_u_13(p11) -- name: isMark
			-- upvalues: (copy) v_u_5
			if table.find(v_u_5.Own, p11.Name) then
				return false
			end
			for _, v12 in v_u_5.Classes do
				if not p11:IsA(v12) then
					continue
				end
				return true
			end
			return false
		end
		local v_u_14 = nil
		local function v_u_25(p15) -- name: see
			-- upvalues: (ref) v_u_14, (copy) v_u_13, (copy) v_u_7, (ref) v_u_6, (ref) v_u_46, (copy) p_u_4
			local v16 = v_u_14
			if not (v16 and v16.Saw(p15)) then
				local v17 = v_u_13
				local v18, v19 = pcall(v17, p15)
				if v18 and (v19 and not v_u_7[p15]) then
					v_u_7[p15] = true
					local v20 = v_u_6
					table.insert(v20, p15)
					local v21 = v_u_46.Body
					local v22, v23 = pcall(v21, p15)
					if v22 and (v23 and p_u_4.urgent) then
						local v24 = p_u_4.urgent
						pcall(v24)
					end
				end
			end
		end
		local v_u_26 = p_u_4.added:Connect(v_u_25)
		local v_u_27
		if p_u_4.make and (p_u_4.put and (p_u_4.remove and p_u_4.clock)) then
			v_u_14 = v_u_1.new({
				["make"] = nil,
				["put"] = nil,
				["remove"] = nil,
				["clock"] = nil,
				["shared"] = nil,
				["what"] = "world watch",
				["connected"] = nil,
				["make"] = p_u_4.make,
				["put"] = p_u_4.put,
				["remove"] = p_u_4.remove,
				["clock"] = p_u_4.clock,
				["shared"] = p_u_4.shared,
				["connected"] = function() -- name: connected
					-- upvalues: (copy) v_u_26
					return v_u_26.Connected
				end
			})
			v_u_27 = v_u_14
		else
			v_u_27 = v_u_14
		end
		for _, v28 in p_u_4.existing() do
			v_u_25(v28)
		end
		local function v_u_38() -- name: judge
			-- upvalues: (ref) v_u_6, (ref) v_u_46, (copy) p_u_4, (ref) v_u_10, (copy) v_u_7
			local v29 = {}
			for _, v_u_30 in v_u_6 do
				local function v31()
					-- upvalues: (copy) v_u_30, (ref) v_u_46
					if v_u_30.Parent == nil then
						return false, nil
					else
						return true, v_u_46.Body(v_u_30)
					end
				end
				local v32, v33, v34 = pcall(v31)
				if v32 and v34 then
					local v35, v36
					if p_u_4.isPlayer then
						local v37 = p_u_4.isPlayer
						v35, v36 = pcall(v37, v34)
					else
						v35 = true
						v36 = true
					end
					if v35 then
						v35 = v36 == false
					end
					v_u_10 = v35
					return ("%* on %*"):format(v_u_30.ClassName, v34.Name)
				end
				if v32 and v33 then
					table.insert(v29, v_u_30)
				else
					v_u_7[v_u_30] = nil
				end
			end
			v_u_6 = v29
			return nil
		end
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_9, (copy) v_u_38, (ref) v_u_10, (copy) p_u_4, (ref) v_u_8, (copy) v_u_25, (ref) v_u_27
				v_u_9 = v_u_9 or v_u_38()
				if v_u_9 then
					return v_u_10 and "MarkCheck" or "CharacterMark", v_u_9
				else
					local v39 = p_u_4.clock
					local v40 = p_u_4.rescan
					if v39 and (v40 and v39() - v_u_8 >= p_u_4.shared.Pulse.Every) then
						v_u_8 = v39()
						local v41, v42 = pcall(v40)
						if v41 and type(v42) == "table" then
							for _, v43 in v42 do
								v_u_25(v43)
							end
						end
						v_u_9 = v_u_38()
						if v_u_9 then
							return v_u_10 and "MarkCheck" or "CharacterMark", v_u_9
						end
					end
					local v44 = v_u_27
					if v44 then
						v44 = v44.Check()
					end
					if v44 then
						return "WatchCut", v44
					else
						return nil, nil
					end
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_27, (copy) v_u_26
				local v45 = v_u_27
				if v45 then
					v45.Destroy()
				end
				v_u_26:Disconnect()
			end
		})
	end
}
return table.freeze(v_u_46)
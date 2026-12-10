-- Path: ReplicatedStorage.Game.Client.Runtime.DepthProbe
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_19 = {
	["Depth"] = function(p_u_1, p_u_2) -- name: Depth
		local v_u_3 = 0
		local function v_u_4() -- name: step
			-- upvalues: (ref) v_u_3, (copy) p_u_2, (copy) p_u_1, (copy) v_u_4
			v_u_3 = v_u_3 + 1
			if p_u_2 > v_u_3 then
				p_u_1(v_u_4)
			end
		end
		pcall(v_u_4)
		return v_u_3
	end,
	["new"] = function(p_u_5) -- name: new
		-- upvalues: (copy) v_u_19
		local v_u_6 = p_u_5.shared.Depth
		local v_u_7 = p_u_5.clock() + v_u_6.Delay
		local v_u_8 = nil
		local v_u_9 = "not run yet"
		local function v_u_17() -- name: probe
			-- upvalues: (copy) p_u_5, (ref) v_u_19, (copy) v_u_6, (ref) v_u_9, (ref) v_u_8
			local v10 = {}
			local v11 = {}
			for v12, v13 in p_u_5.calls do
				local v14 = v_u_19.Depth(v13, v_u_6.Cap)
				local v15 = ("%* %*/%*"):format(v12, v14, v_u_6.Cap)
				table.insert(v10, v15)
				if v14 >= v_u_6.Cap then
					continue
				end
				local v16 = ("%* %*/%*"):format(v12, v14, v_u_6.Cap)
				table.insert(v11, v16)
			end
			table.sort(v11)
			table.sort(v10)
			v_u_9 = table.concat(v10, ", ")
			if #v11 > 0 then
				v_u_8 = table.concat(v11, ", ")
			end
		end
		local v18 = {
			["Check"] = function() -- name: Check
				-- upvalues: (copy) v_u_6, (copy) p_u_5, (ref) v_u_8, (ref) v_u_7, (copy) v_u_17
				if v_u_6.Enabled and not p_u_5.studio() then
					if v_u_8 == nil and v_u_7 <= p_u_5.clock() then
						v_u_7 = p_u_5.clock() + v_u_6.Every
						v_u_17()
					end
					if v_u_8 then
						return "DepthHook", v_u_8
					else
						return nil, nil
					end
				else
					return nil, nil
				end
			end,
			["Last"] = function() -- name: Last
				-- upvalues: (copy) v_u_6, (copy) p_u_5, (ref) v_u_9
				return not v_u_6.Enabled and "off (Enabled = false)" or (p_u_5.studio() and "off in Studio" or v_u_9)
			end,
			["Destroy"] = function() -- name: Destroy end
		}
		return table.freeze(v18)
	end
}
return table.freeze(v_u_19)
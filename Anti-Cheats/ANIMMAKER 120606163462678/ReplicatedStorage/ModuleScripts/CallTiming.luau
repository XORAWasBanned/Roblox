-- Path: ReplicatedStorage.Game.Client.Runtime.CallTiming
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_32 = {
	["Ratio"] = function(p1, p2, p3, p4, p5) -- name: Ratio
		local v6 = (1 / 0)
		for _ = 1, p4 do
			local v7 = p5()
			for _ = 1, p3 do
				p1()
			end
			local v8 = p5()
			for _ = 1, p3 do
				p2()
			end
			local v9 = p5()
			if v9 - v8 <= 0 then
				break
			end
			local v10 = (v8 - v7) / (v9 - v8)
			v6 = math.min(v6, v10)
		end
		return v6 == (1 / 0) and 0 or v6
	end,
	["new"] = function(p_u_11) -- name: new
		-- upvalues: (copy) v_u_32
		local v_u_12 = p_u_11.shared.Timing
		local v_u_13 = (-1 / 0)
		local v_u_14 = 0
		local v_u_15 = 0
		local v_u_16 = 0
		local v_u_17 = 0
		local v_u_18 = nil
		local function v_u_26() -- name: sample
			-- upvalues: (copy) p_u_11, (ref) v_u_32, (copy) v_u_12, (ref) v_u_14, (ref) v_u_15, (ref) v_u_16, (ref) v_u_17, (ref) v_u_18
			local v19 = p_u_11.calls
			local v20 = v_u_32.Ratio(v19.namecall, v19.ref, v_u_12.Calls, v_u_12.Runs, p_u_11.clock)
			local v21 = v_u_32.Ratio(v19.index, v19.ref, v_u_12.Calls, v_u_12.Runs, p_u_11.clock)
			local v22 = v_u_14
			local v23 = math.max(v22, v20)
			local v24 = v_u_15
			local v25 = math.max(v24, v21)
			v_u_14 = v23
			v_u_15 = v25
			v_u_16 = v20
			v_u_17 = v21
			if v_u_12.Limit > 0 and math.max(v20, v21) >= v_u_12.Limit then
				v_u_18 = string.format("slow game calls x%.1f, reads x%.1f", v20, v21)
			end
		end
		local v31 = {
			["Check"] = function() -- name: Check
				-- upvalues: (copy) p_u_11, (ref) v_u_13, (copy) v_u_12, (copy) v_u_26, (ref) v_u_18
				local v27 = p_u_11.clock()
				if v27 - v_u_13 >= v_u_12.Every then
					v_u_13 = v27
					v_u_26()
				end
				local v28 = v_u_18
				v_u_18 = nil
				if v28 then
					return "Hooked", v28
				else
					return nil, nil
				end
			end,
			["Take"] = function() -- name: Take
				-- upvalues: (ref) v_u_14, (ref) v_u_15
				local v29 = v_u_14
				local v30 = v_u_15
				v_u_14 = 0
				v_u_15 = 0
				return v29, v30
			end,
			["Last"] = function() -- name: Last
				-- upvalues: (ref) v_u_16, (ref) v_u_17
				return v_u_16, v_u_17
			end,
			["Destroy"] = function() -- name: Destroy end
		}
		return table.freeze(v31)
	end
}
return table.freeze(v_u_32)
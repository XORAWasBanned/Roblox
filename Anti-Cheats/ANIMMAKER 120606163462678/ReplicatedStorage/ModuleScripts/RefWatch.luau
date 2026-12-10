-- Path: ReplicatedStorage.Game.Client.Runtime.RefWatch
local v_u_26 = {
	["Swapped"] = function(p1, p2) -- name: Swapped
		for v3, v4 in p2 do
			local v5, v6 = pcall(v4)
			if not v5 or v6 == nil then
				continue
			end
			local v7 = p1[v3]
			if v7 ~= nil then
				if rawequal(v7, v6) then
					continue
				end
				return v3
			end
			p1[v3] = v6
		end
		return nil
	end,
	["Disagree"] = function(p8) -- name: Disagree
		for v9, v10 in p8 do
			local v11 = v10[1]
			local v12, v13 = pcall(v11)
			local v14 = v10[2]
			local v15, v16 = pcall(v14)
			if not v12 or (not v15 or (v13 == nil or (v16 == nil or rawequal(v13, v16)))) then
				continue
			end
			return v9
		end
		return nil
	end,
	["new"] = function(p_u_17) -- name: new
		-- upvalues: (copy) v_u_26
		local v_u_18 = p_u_17.shared.RefWatch
		local v_u_19 = true
		local v_u_20 = nil
		local v_u_21 = {}
		v_u_26.Swapped(v_u_21, p_u_17.fetch)
		p_u_17.spawn(function()
			-- upvalues: (ref) v_u_19, (ref) v_u_20, (copy) p_u_17, (copy) v_u_18, (ref) v_u_26, (copy) v_u_21
			while v_u_19 and v_u_20 == nil do
				p_u_17.wait(v_u_18.Every)
				local v22 = v_u_26.Swapped(v_u_21, p_u_17.fetch)
				if v22 then
					v_u_20 = ("%* came back as a new object (its cache entry was deleted)"):format(v22)
				end
				local v23 = p_u_17.agree
				local v24
				if v_u_20 == nil and v23 then
					v24 = v_u_26.Disagree(v23)
				else
					v24 = nil
				end
				if not v24 then
					continue
				end
				v_u_20 = ("%* read two ways gave two objects (a redirected service call)"):format(v24)
			end
		end)
		local v25 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_20
				if v_u_20 then
					return "RefSwap", v_u_20
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_19
				v_u_19 = false
			end
		}
		return table.freeze(v25)
	end
}
return table.freeze(v_u_26)
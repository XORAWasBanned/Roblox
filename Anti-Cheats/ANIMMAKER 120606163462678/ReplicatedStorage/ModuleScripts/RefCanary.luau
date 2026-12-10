-- Path: ReplicatedStorage.Game.Client.Runtime.RefCanary
local v_u_21 = {
	["Round"] = function(p1, p_u_2, p3) -- name: Round
		local v_u_4 = setmetatable({}, {
			["__mode"] = "v"
		})
		for _, v_u_5 in p1 do
			pcall(function()
				-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) p_u_2
				v_u_4[v_u_5] = p_u_2(v_u_5)
			end)
		end
		v_u_4["\0sentinel"] = {}
		if not p3(v_u_4) then
			return nil
		end
		local v6 = {}
		for _, v7 in p1 do
			if v_u_4[v7] == nil then
				continue
			end
			table.insert(v6, v7)
		end
		table.sort(v6)
		return v6
	end,
	["Sentinel"] = "\0sentinel",
	["new"] = function(p_u_8) -- name: new
		-- upvalues: (copy) v_u_21
		local v_u_9 = p_u_8.shared.RefCanary
		local v_u_10 = true
		local v_u_11 = nil
		local v_u_12 = {}
		p_u_8.spawn(function()
			-- upvalues: (copy) p_u_8, (copy) v_u_9, (ref) v_u_10, (ref) v_u_11, (ref) v_u_21, (copy) v_u_12
			p_u_8.wait(v_u_9.Start)
			while v_u_10 do
				local v13
				if v_u_11 == nil then
					v13 = v_u_21.Round(v_u_9.Baits, p_u_8.get, p_u_8.settle)
				else
					v13 = nil
				end
				if v13 then
					local v14 = {}
					for _, v15 in v13 do
						v14[v15] = true
						v_u_12[v15] = (v_u_12[v15] or 0) + 1
					end
					for v16 in v_u_12 do
						if v14[v16] then
							continue
						end
						v_u_12[v16] = nil
					end
					local v17 = {}
					for v18, v19 in v_u_12 do
						if v_u_9.Need > v19 then
							continue
						end
						table.insert(v17, v18)
					end
					table.sort(v17)
					if #v17 > 0 then
						v_u_11 = ("held outside our code: %*"):format((table.concat(v17, ", ")))
					end
				end
				p_u_8.wait(v_u_9.Every)
			end
		end)
		local v20 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_11
				if v_u_11 then
					return "RefHeld", v_u_11
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_10
				v_u_10 = false
			end
		}
		return table.freeze(v20)
	end
}
return table.freeze(v_u_21)
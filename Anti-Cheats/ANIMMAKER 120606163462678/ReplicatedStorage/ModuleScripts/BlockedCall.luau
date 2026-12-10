-- Path: ReplicatedStorage.Game.Client.Runtime.BlockedCall
local v_u_20 = {
	["Round"] = function(p1) -- name: Round
		local v2 = {}
		local v3 = {}
		for v4, v5 in p1 do
			local v6, v7 = pcall(v5)
			if v6 then
				table.insert(v2, v4)
			else
				local v8 = tostring(v7)
				if string.find(v8, ("cannot call \'%*\'"):format(v4), 1, true) and string.find(v8, "lacking capability", 1, true) then
					continue
				end
				table.insert(v3, v4)
			end
		end
		table.sort(v2)
		table.sort(v3)
		return v2, v3
	end,
	["new"] = function(p_u_9) -- name: new
		-- upvalues: (copy) v_u_20
		local v_u_10 = p_u_9.shared.BlockedCall
		local v_u_11 = nil
		local v_u_12 = nil
		local v_u_13 = (-1 / 0)
		local v19 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_11, (copy) p_u_9, (ref) v_u_13, (copy) v_u_10, (ref) v_u_20, (ref) v_u_12
				if v_u_11 == nil and p_u_9.clock() - v_u_13 >= v_u_10.Every then
					v_u_13 = p_u_9.clock()
					local v14 = v_u_20.Round
					local v15 = p_u_9.calls
					local v16, v17, v18 = pcall(v14, v15)
					if v16 then
						if #v17 > 0 then
							v_u_11 = ("answered: %*"):format((table.concat(v17, ", ")))
						end
						if #v18 > 0 then
							v_u_12 = v_u_12 or ("reworded: %*"):format((table.concat(v18, ", ")))
						end
					end
				end
				if v_u_11 then
					return "BlockedCall", v_u_11
				elseif v_u_12 then
					return "BlockedText", v_u_12
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy end
		}
		return table.freeze(v19)
	end
}
return table.freeze(v_u_20)
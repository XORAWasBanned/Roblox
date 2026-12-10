-- Path: ReplicatedStorage.Game.Client.Runtime.CallerFrame
local v_u_37 = {
	["Round"] = function(p1, p_u_2) -- name: Round
		local v3 = {}
		local v_u_4 = false
		local v_u_5 = nil
		local v_u_6 = nil
		p1.pcall(function()
			-- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (copy) p_u_2
			local v7 = p_u_2(2, "f")
			local v8 = p_u_2(2, "s")
			v_u_4 = true
			v_u_5 = v7
			v_u_6 = v8
		end)
		local v9 = v_u_4
		local v10 = v_u_5
		local v11 = v_u_6
		local v12 = p1.pcall
		if not v9 or (not rawequal(v10, v12) or v11 ~= "[C]") then
			table.insert(v3, "pcall")
		end
		v_u_4 = false
		p1.sort({ 2, 1 }, function(p13, p14)
			-- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (copy) p_u_2
			if not v_u_4 then
				local v15 = p_u_2(2, "f")
				local v16 = p_u_2(2, "s")
				v_u_4 = true
				v_u_5 = v15
				v_u_6 = v16
			end
			return p13 < p14
		end)
		local v17 = v_u_4
		local v18 = v_u_5
		local v19 = v_u_6
		local v20 = p1.sort
		if not v17 or (not rawequal(v18, v20) or v19 ~= "[C]") then
			table.insert(v3, "table.sort")
		end
		v_u_4 = false
		p1.gsub("a", "a", function()
			-- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (copy) p_u_2
			local v21 = p_u_2(2, "f")
			local v22 = p_u_2(2, "s")
			v_u_4 = true
			v_u_5 = v21
			v_u_6 = v22
			return "b"
		end)
		local v23 = v_u_4
		local v24 = v_u_5
		local v25 = v_u_6
		local v26 = p1.gsub
		if not v23 or (not rawequal(v24, v26) or v25 ~= "[C]") then
			table.insert(v3, "string.gsub")
		end
		return v3
	end,
	["new"] = function(p_u_27) -- name: new
		-- upvalues: (copy) v_u_37
		local v_u_28 = p_u_27.shared.CallerFrame
		local v_u_29 = nil
		local v_u_30 = (-1 / 0)
		local v36 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_29, (copy) p_u_27, (ref) v_u_30, (copy) v_u_28, (ref) v_u_37
				if v_u_29 == nil and p_u_27.clock() - v_u_30 >= v_u_28.Every then
					v_u_30 = p_u_27.clock()
					local v31 = v_u_37.Round
					local v32 = p_u_27.refs
					local v33 = p_u_27.info
					local v34, v35 = pcall(v31, v32, v33)
					if v34 then
						if #v35 > 0 then
							v_u_29 = ("odd frames in %*"):format((table.concat(v35, ", ")))
						end
					else
						v_u_29 = "a probe errored (a hook in its path)"
					end
				end
				if v_u_29 then
					return "CallerFrame", v_u_29
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy end
		}
		return table.freeze(v36)
	end
}
return table.freeze(v_u_37)
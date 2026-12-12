-- Path: ReplicatedStorage.Game.Client.Runtime.LogStamp
local v_u_19 = {
	["Odd"] = function(p1, p2, p3) -- name: Odd
		local v4
		if type(p1) == "table" then
			v4 = p1.timestamp
		else
			v4 = false
		end
		if type(v4) == "number" then
			local v5 = v4 - p2
			if p3 < math.abs(v5) then
				return string.format("a line stamped %+.0f h from now", (v4 - p2) / 3600)
			else
				return nil
			end
		else
			return ("a line stamped %*"):format((typeof(v4)))
		end
	end,
	["new"] = function(p_u_6) -- name: new
		-- upvalues: (copy) v_u_19
		local v_u_7 = p_u_6.shared.LogStamp
		local v_u_8 = true
		local v_u_9 = nil
		p_u_6.spawn(function()
			-- upvalues: (ref) v_u_8, (ref) v_u_9, (copy) p_u_6, (ref) v_u_19, (copy) v_u_7
			local v10 = 0
			while v_u_8 and v_u_9 == nil do
				local v11 = p_u_6.history
				local v12, v13 = pcall(v11)
				if v12 and type(v13) == "table" then
					local v14 = #v13 < v10 and 0 or v10
					local v15 = p_u_6.now()
					for v16 = v14 + 1, #v13 do
						local v17 = v_u_19.Odd(v13[v16], v15, v_u_7.Margin)
						if not v17 then
							continue
						end
						v_u_9 = v17
					end
					v10 = #v13
				end
				p_u_6.wait(v_u_7.Every)
			end
		end)
		local v18 = {
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_9
				if v_u_9 then
					return "LogStamp", v_u_9
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_8
				v_u_8 = false
			end
		}
		return table.freeze(v18)
	end
}
return table.freeze(v_u_19)
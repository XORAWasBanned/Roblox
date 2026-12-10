-- Path: ReplicatedStorage.Game.Client.Runtime.SignalPulse
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = p_u_1.shared.Pulse
		local v_u_3 = nil
		local v_u_4 = (-1 / 0)
		local v_u_5 = false
		local v_u_6 = 0
		local v_u_7 = nil
		local v25 = {
			["Saw"] = function(p8) -- name: Saw
				-- upvalues: (ref) v_u_3, (ref) v_u_5
				if v_u_3 == nil or p8 ~= v_u_3 then
					return false
				end
				v_u_5 = true
				return true
			end,
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_7, (copy) p_u_1, (ref) v_u_3, (ref) v_u_4, (copy) v_u_2, (ref) v_u_6, (ref) v_u_5
				if v_u_7 then
					return v_u_7
				end
				local v9 = p_u_1.connected
				local v10, v11 = pcall(v9)
				if not v10 or v11 ~= false then
					local v12 = p_u_1.clock()
					if v_u_3 ~= nil and v12 - v_u_4 >= v_u_2.Grace then
						v_u_6 = v_u_5 and 0 or v_u_6 + 1
						local v13 = v_u_3
						v_u_3 = nil
						if v13 then
							local v14 = p_u_1.remove
							pcall(v14, v13)
						end
						if v_u_6 >= v_u_2.Need then
							v_u_7 = ("%* missed %* probes"):format(p_u_1.what, v_u_6)
							return v_u_7
						end
					end
					if v_u_3 == nil and v12 - v_u_4 >= v_u_2.Every then
						local v15 = p_u_1.make
						local v16, v17 = pcall(v15)
						if v16 and typeof(v17) == "Instance" then
							v_u_3 = v17
							v_u_4 = v12
							v_u_5 = false
							local v18 = p_u_1.put
							if not pcall(v18, v17) then
								local v19 = v_u_3
								v_u_3 = nil
								if v19 then
									local v20 = p_u_1.remove
									pcall(v20, v19)
								end
							end
						end
					end
					return nil
				end
				v_u_7 = ("%* disconnected"):format(p_u_1.what)
				local v21 = v_u_3
				v_u_3 = nil
				if v21 then
					local v22 = p_u_1.remove
					pcall(v22, v21)
				end
				return v_u_7
			end,
			["Destroy"] = function() -- name: drop
				-- upvalues: (ref) v_u_3, (copy) p_u_1
				local v23 = v_u_3
				v_u_3 = nil
				if v23 then
					local v24 = p_u_1.remove
					pcall(v24, v23)
				end
			end
		}
		return table.freeze(v25)
	end
})
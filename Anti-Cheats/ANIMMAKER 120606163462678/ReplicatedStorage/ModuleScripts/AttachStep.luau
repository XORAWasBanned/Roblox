-- Path: ReplicatedStorage.Game.Client.Runtime.AttachStep
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = p_u_2.shared.AttachStep
		local v_u_4 = v_u_1.new()
		local v_u_5 = true
		local v_u_6 = nil
		local v_u_7 = p_u_2.seen()
		local v_u_8 = 0
		v_u_4.Add(p_u_2.added:Connect(function()
			-- upvalues: (ref) v_u_7, (ref) v_u_8
			v_u_7 = v_u_7 + 1
			v_u_8 = v_u_8 + 1
		end))
		v_u_4.Add(p_u_2.removing:Connect(function()
			-- upvalues: (ref) v_u_7, (ref) v_u_8
			v_u_7 = v_u_7 - 1
			v_u_8 = v_u_8 + 1
		end))
		local v_u_9 = p_u_2.clock()
		local function v10() -- name: poke
			-- upvalues: (ref) v_u_9, (copy) p_u_2
			v_u_9 = p_u_2.clock()
		end
		local v_u_11 = v_u_9
		local v_u_12 = v_u_8
		local v_u_13 = v_u_7
		local v_u_14 = (-1 / 0)
		for _, v15 in p_u_2.noise do
			v_u_4.Add(v15:Connect(v10))
		end
		p_u_2.spawn(function() -- name: watch
			-- upvalues: (copy) p_u_2, (copy) v_u_3, (ref) v_u_5, (ref) v_u_6, (ref) v_u_13, (ref) v_u_12, (ref) v_u_14, (ref) v_u_11
			local v16 = p_u_2.clock()
			p_u_2.wait(v_u_3.Start)
			local v17 = nil
			local v18 = nil
			local v19 = nil
			local v20 = nil
			while true do
				local v21, v22, v23, v24
				while true do
					if not v_u_5 or v_u_6 ~= nil then
						return
					end
					p_u_2.wait(1)
					local v25 = p_u_2.clock()
					local v26 = p_u_2.total() - v_u_13
					local v27 = not v17 and 0 or v26 - v17
					local v28 = v_u_12 > v_u_3.Busy
					v_u_12 = 0
					local v29 = p_u_2.paused
					local v30, v31 = pcall(v29)
					v20 = v_u_3.Up[1] <= v27 and (v27 <= v_u_3.Up[2] and (v30 and not v31)) and {
						["at"] = v25,
						["size"] = v27
					} or v20
					if v20 and v25 - v20.at > v_u_3.FlickNear + 1 then
						v20 = nil
					end
					if not v20 then
						break
					end
					local v32 = v20.at - v_u_14
					if math.abs(v32) <= v_u_3.FlickNear then
						local v33 = string.format
						local v34 = v20.size
						local v35 = v20.at - v_u_14
						v_u_6 = v33("+%d with a window snap %.1f s apart (%.0f s in)", v34, math.abs(v35), v25 - v16)
						v17 = v26
					else
						if v30 and not (v31 or v28) then
							if v18 then
								v21 = v26 - v18.base
								if v25 - v_u_11 <= v25 - v18.at + v_u_3.Quiet or v21 < v18.size / 2 then
									v18 = nil
								elseif v25 - v18.at >= v_u_3.Hold and v18.size * 0.8 <= v21 then
									v_u_6 = string.format("+%d then +%d after %.0f s, held %.0f s (%.0f s in)", v18.up, v18.size, v18.after, v25 - v18.at, v25 - v16)
								end
							elseif v19 then
								v22 = v25 - v19.at
								if v27 <= -v_u_3.Down[1] then
									v23 = -v_u_3.Down[2] <= v27
								else
									v23 = false
								end
								v24 = v25 - v_u_11 > v22 + v_u_3.Quiet
								if v_u_3.Big <= v27 and (v22 <= v_u_3.After[2] + 1 and v24) then
									v18 = {
										["at"] = v25,
										["size"] = v27,
										["base"] = v26 - v27,
										["up"] = v19.size,
										["after"] = v22
									}
									v19 = nil
								elseif v23 and (v_u_3.After[1] <= v22 and (v22 <= v_u_3.After[2] + 1 and v24)) then
									v_u_6 = string.format("+%d then %d after %.0f s (%.0f s in)", v19.size, v27, v22, v25 - v16)
								elseif v27 ~= 0 or v_u_3.After[2] + 1 < v22 then
									v19 = nil
								end
							elseif v_u_3.Up[1] <= v27 and (v27 <= v_u_3.Up[2] and v25 - v_u_11 > v_u_3.Quiet) then
								v19 = {
									["at"] = v25,
									["size"] = v27
								}
							end
						else
							v19 = nil
							v18 = nil
							v_u_11 = v25
						end
						v17 = v26
					end
				end
				if v30 and not (v31 or v28) then
					if v18 then
						v21 = v26 - v18.base
						if v25 - v_u_11 <= v25 - v18.at + v_u_3.Quiet or v21 < v18.size / 2 then
							v18 = nil
						elseif v25 - v18.at >= v_u_3.Hold and v18.size * 0.8 <= v21 then
							v_u_6 = string.format("+%d then +%d after %.0f s, held %.0f s (%.0f s in)", v18.up, v18.size, v18.after, v25 - v18.at, v25 - v16)
						end
					elseif v19 then
						v22 = v25 - v19.at
						if v27 <= -v_u_3.Down[1] then
							v23 = -v_u_3.Down[2] <= v27
						else
							v23 = false
						end
						v24 = v25 - v_u_11 > v22 + v_u_3.Quiet
						if v_u_3.Big <= v27 and (v22 <= v_u_3.After[2] + 1 and v24) then
							v18 = {
								["at"] = v25,
								["size"] = v27,
								["base"] = v26 - v27,
								["up"] = v19.size,
								["after"] = v22
							}
							v19 = nil
						elseif v23 and (v_u_3.After[1] <= v22 and (v22 <= v_u_3.After[2] + 1 and v24)) then
							v_u_6 = string.format("+%d then %d after %.0f s (%.0f s in)", v19.size, v27, v22, v25 - v16)
						elseif v27 ~= 0 or v_u_3.After[2] + 1 < v22 then
							v19 = nil
						end
					elseif v_u_3.Up[1] <= v27 and (v27 <= v_u_3.Up[2] and v25 - v_u_11 > v_u_3.Quiet) then
						v19 = {
							["at"] = v25,
							["size"] = v27
						}
					end
				else
					v19 = nil
					v18 = nil
					v_u_11 = v25
				end
				v17 = v26
			end
		end)
		return table.freeze({
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_6
				if v_u_6 then
					return "AttachStep", v_u_6
				else
					return nil, nil
				end
			end,
			["Poke"] = v10,
			["Flick"] = function() -- name: Flick
				-- upvalues: (ref) v_u_14, (copy) p_u_2
				v_u_14 = p_u_2.clock()
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_5, (copy) v_u_4
				v_u_5 = false
				v_u_4.Destroy()
			end
		})
	end
})
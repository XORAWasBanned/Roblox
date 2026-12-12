-- Path: ReplicatedStorage.Game.Client.Routine.RoutineCue
require("./RoutineBuild")
local v_u_1 = require("@game/ReplicatedStorage/Game/Config/RoutineConfig")
local v2 = require("@game/ReplicatedStorage/Game/Codec/RoutineFormat")
local v3 = {}
local v_u_4 = v2.Slots.echo
local v_u_5 = v2.Fault
local v_u_6 = { v2.Slots.look1, v2.Slots.look2, v2.Slots.look3 }
function v3.new(p_u_7) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v_u_8 = false
	local v_u_9 = -1
	local v33 = {
		["Message"] = function(p10) -- name: Message
			-- upvalues: (ref) v_u_8, (ref) v_u_1, (copy) p_u_7, (ref) v_u_4, (ref) v_u_9, (ref) v_u_5, (ref) v_u_6
			if v_u_8 or (type(p10) ~= "table" or p10[1] ~= v_u_1.Down.Cue) then
				return
			end
			local v11 = p10[2]
			local v12 = p10[3]
			local v13 = p10[4]
			local v14 = p10[5]
			local v15 = p_u_7.current()
			if v15 == nil or (v11 ~= p_u_7.epoch() or not v15.Has(v_u_4)) then
				return
			else
				local v16
				if type(v12) == "number" and (v12 == math.floor(v12) and v12 >= 0) then
					v16 = v12 <= 2147483648
				else
					v16 = false
				end
				if v16 and v12 ~= v_u_9 then
					local v17
					if type(v13) == "number" and (v13 == math.floor(v13) and v13 >= 0) then
						v17 = v13 <= 4294967295
					else
						v17 = false
					end
					if v17 then
						local v18
						if type(v14) == "number" and (v14 == math.floor(v14) and v14 >= 0) then
							v18 = v14 <= 4294967295
						else
							v18 = false
						end
						if v18 then
							v_u_9 = v12
							local v19, v20 = v15.Run(v_u_4, {
								v13,
								v14,
								v12,
								v11
							})
							local v21
							if type(v19) == "number" and (v19 == math.floor(v19) and v19 >= 0) then
								v21 = v19 <= 4294967295
							else
								v21 = false
							end
							local v22, v23, v24, v25
							if v21 then
								local v26
								if type(v20) == "number" and (v20 == math.floor(v20) and v20 >= 0) then
									v26 = v20 <= 4294967295
								else
									v26 = false
								end
								if v26 then
									v22 = {
										v_u_1.Up.Echo,
										v11,
										v12,
										v19,
										v20
									}
									for v31, v32 in v_u_6 do
										v23 = not v15.Has(v32) and 0 or v15.Run(v32)
										v24 = v_u_5
										if type(v23) == "number" and (v23 == math.floor(v23) and v24 <= v23) then
											v25 = v23 <= 2147483648
										else
											v25 = false
										end
										if not v25 then
											v23 = v_u_5
										end
										table.insert(v22, v23)
									end
									p_u_7.send(v22)
								else
									v19 = v_u_5
									v20 = 0
									v22 = {
										v_u_1.Up.Echo,
										v11,
										v12,
										v19,
										v20
									}
									for v31, v32 in v_u_6 do
										v23 = not v15.Has(v32) and 0 or v15.Run(v32)
										v24 = v_u_5
										if type(v23) == "number" and (v23 == math.floor(v23) and v24 <= v23) then
											v25 = v23 <= 2147483648
										else
											v25 = false
										end
										if not v25 then
											v23 = v_u_5
										end
										table.insert(v22, v23)
									end
									p_u_7.send(v22)
								end
							else
								v19 = v_u_5
								v20 = 0
								v22 = {
									v_u_1.Up.Echo,
									v11,
									v12,
									v19,
									v20
								}
								for v31, v32 in v_u_6 do
									v23 = not v15.Has(v32) and 0 or v15.Run(v32)
									v24 = v_u_5
									if type(v23) == "number" and (v23 == math.floor(v23) and v24 <= v23) then
										v25 = v23 <= 2147483648
									else
										v25 = false
									end
									if not v25 then
										v23 = v_u_5
									end
									table.insert(v22, v23)
								end
								p_u_7.send(v22)
								return
							end
						else
							return
						end
					else
						return
					end
				else
					return
				end
			end
		end,
		["Destroy"] = function() -- name: Destroy
			-- upvalues: (ref) v_u_8
			v_u_8 = true
		end
	}
	return table.freeze(v33)
end
return table.freeze(v3)
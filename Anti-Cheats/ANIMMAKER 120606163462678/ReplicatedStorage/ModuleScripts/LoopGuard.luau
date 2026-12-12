-- Path: ReplicatedStorage.Game.Client.Runtime.LoopGuard
return table.freeze({
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = p_u_1.shared.LoopGuard
		local v_u_3 = {}
		local v_u_4 = setmetatable({}, {
			["__mode"] = "k"
		})
		local v_u_5 = {}
		local v_u_6 = false
		local v_u_7 = nil
		local v_u_8 = nil
		local v_u_9 = nil
		local v_u_10 = nil
		local function v_u_24() -- name: look
			-- upvalues: (copy) p_u_1, (ref) v_u_3, (ref) v_u_10, (ref) v_u_8, (ref) v_u_7, (ref) v_u_9, (copy) v_u_5
			local v11 = p_u_1.clock()
			local v12 = {}
			for _, v13 in v_u_3 do
				local v14 = v13.thread
				if v13.done then
					if v13.err then
						local v15 = v_u_10
						if not v15 then
							local v16 = v13.label
							local v17 = v13.err
							v15 = ("%*: %*"):format(v16, (string.sub(v17, 1, 120)))
						end
						v_u_10 = v15
					else
						v_u_8 = v_u_8 or ("%* loop returned while the game ran"):format(v13.label)
					end
				elseif v14 and p_u_1.status(v14) == "dead" then
					v_u_7 = v_u_7 or ("%* thread killed"):format(v13.label)
				else
					if v13.due < v11 then
						local v18 = v_u_9
						if not v18 then
							local v19 = v13.label
							local v20 = v11 - v13.due
							v18 = ("%* overdue %* s"):format(v19, (math.floor(v20)))
						end
						v_u_9 = v18
					end
					table.insert(v12, v13)
				end
			end
			v_u_3 = v12
			for _, v_u_21 in v_u_5 do
				local v22, v23 = pcall(function()
					-- upvalues: (copy) v_u_21
					return v_u_21.conn.Connected
				end)
				if v22 and v23 == true then
					continue
				end
				v_u_7 = v_u_7 or ("%* disconnected"):format(v_u_21.label)
			end
		end
		local v45 = {
			["Spawn"] = function(p_u_25) -- name: spawnFor
				-- upvalues: (copy) p_u_1, (copy) v_u_2, (ref) v_u_3, (copy) v_u_4
				return function(p_u_26, ...)
					-- upvalues: (copy) p_u_25, (ref) p_u_1, (ref) v_u_2, (ref) v_u_3, (ref) v_u_4
					local v_u_27 = {
						["label"] = nil,
						["thread"] = nil,
						["done"] = false,
						["err"] = nil,
						["due"] = nil,
						["label"] = p_u_25,
						["due"] = p_u_1.clock() + v_u_2.Slack
					}
					local v28 = v_u_3
					table.insert(v28, v_u_27)
					local v32 = p_u_1.spawn(function(...)
						-- upvalues: (ref) v_u_4, (ref) p_u_1, (copy) v_u_27, (copy) p_u_26
						v_u_4[p_u_1.running()] = v_u_27
						local v29 = p_u_26
						local v30, v31 = pcall(v29, ...)
						v_u_27.done = true
						if not v30 then
							v_u_27.err = tostring(v31)
						end
					end, ...)
					v_u_27.thread = v32
					return v32
				end
			end,
			["Wait"] = function(p33) -- name: wait
				-- upvalues: (copy) v_u_4, (copy) p_u_1, (copy) v_u_2
				local v34 = v_u_4[p_u_1.running()]
				if v34 then
					v34.due = p_u_1.clock() + (p33 or 0) + v_u_2.Slack
				end
				p_u_1.wait(p33)
			end,
			["Signal"] = function(p_u_35, p_u_36) -- name: Signal
				-- upvalues: (ref) v_u_6, (copy) v_u_5
				local v41 = {
					["Connect"] = function(_, p37) -- name: Connect
						-- upvalues: (copy) p_u_35, (ref) v_u_6, (copy) p_u_36, (ref) v_u_5
						local v38 = p_u_35:Connect(p37)
						if not v_u_6 then
							local v39 = v_u_5
							local v40 = {
								["conn"] = v38,
								["label"] = p_u_36
							}
							table.insert(v39, v40)
						end
						return v38
					end
				}
				return table.freeze(v41)
			end,
			["Track"] = function(p42, p43) -- name: track
				-- upvalues: (copy) v_u_5
				local v44 = v_u_5
				table.insert(v44, {
					["conn"] = p42,
					["label"] = p43
				})
			end,
			["Check"] = function() -- name: Check
				-- upvalues: (ref) v_u_6, (ref) v_u_7, (copy) v_u_24, (ref) v_u_8, (ref) v_u_9, (ref) v_u_10
				if v_u_6 then
					v_u_7 = v_u_7 or "guard destroyed while beats ran"
				else
					v_u_24()
				end
				if v_u_7 then
					return "LoopKill", v_u_7
				elseif v_u_8 then
					return "LoopEnd", v_u_8
				elseif v_u_9 then
					return "LoopStall", v_u_9
				elseif v_u_10 then
					return "LoopError", v_u_10
				else
					return nil, nil
				end
			end,
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_6
				v_u_6 = true
			end
		}
		return table.freeze(v45)
	end
})
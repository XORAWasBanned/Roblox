-- Path: ReplicatedStorage.Game.Client.Runtime.InjectMemory
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/InjectRules")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
return table.freeze({
	["new"] = function(p_u_3) -- name: new
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v4 = v_u_1.new()
		local v_u_5 = p_u_3.shared.Inject.Memory
		local v_u_6 = v_u_5.Baseline + v_u_5.Recent
		local v_u_7 = {
			{},
			{},
			{},
			{}
		}
		local v_u_8 = 0
		local v_u_9 = 0
		local v_u_10 = p_u_3.clock()
		local v_u_11 = (-1 / 0)
		local v_u_12 = (-1 / 0)
		local v_u_13 = p_u_3.clock()
		local v_u_14 = nil
		local v_u_15 = {
			0,
			0,
			0,
			0,
			0
		}
		local v_u_16 = v_u_5.Recent * v_u_5.Every
		local function v17() -- name: busy
			-- upvalues: (ref) v_u_11, (copy) p_u_3
			v_u_11 = p_u_3.clock()
		end
		v4.Add(p_u_3.gui.DescendantAdded:Connect(v17))
		v4.Add(p_u_3.gui.DescendantRemoving:Connect(v17))
		v4.Add(p_u_3.world.DescendantAdded:Connect(function()
			-- upvalues: (ref) v_u_9
			v_u_9 = v_u_9 + 1
		end))
		local v_u_18 = v_u_5.SpawnQuiet
		v4.Add(p_u_3.player.CharacterAdded:Connect(function()
			-- upvalues: (ref) v_u_10, (ref) v_u_18, (copy) p_u_3, (copy) v_u_5
			local v19 = p_u_3.clock()
			local v20 = v_u_5.RespawnQuiet
			v_u_10 = v19
			v_u_18 = v20
		end))
		v4.Add(p_u_3.heartbeat:Connect(function(p21)
			-- upvalues: (ref) v_u_8, (copy) v_u_5, (copy) p_u_3, (ref) v_u_9, (ref) v_u_12, (ref) v_u_10, (ref) v_u_18, (ref) v_u_11, (copy) v_u_7, (copy) v_u_6, (ref) v_u_2, (ref) v_u_15, (ref) v_u_14, (copy) v_u_16
			v_u_8 = v_u_8 + p21
			if v_u_8 < v_u_5.Every then
				return
			else
				v_u_8 = 0
				local v22 = p_u_3.clock()
				if v_u_9 > v_u_5.StreamAdds then
					v_u_12 = v22
				end
				v_u_9 = 0
				if v22 - v_u_10 < v_u_18 or (v22 - v_u_11 < v_u_5.GuiQuiet or (v22 - v_u_12 < v_u_5.StreamQuiet or p_u_3.busy ~= nil and p_u_3.busy())) then
					for _, v23 in v_u_7 do
						table.clear(v23)
					end
					return
				else
					local v24 = p_u_3.heap()
					local v25 = v_u_7[4]
					table.insert(v25, v24)
					if v_u_6 < #v25 then
						table.remove(v25, 1)
					end
					if p_u_3.tracking() then
						local v26, v27, v28 = p_u_3.read()
						local v29 = v_u_7[1]
						table.insert(v29, v26)
						if v_u_6 < #v29 then
							table.remove(v29, 1)
						end
						local v30 = v_u_7[2]
						table.insert(v30, v27)
						if v_u_6 < #v30 then
							table.remove(v30, 1)
						end
						local v31 = v_u_7[3]
						table.insert(v31, v28)
						if v_u_6 < #v31 then
							table.remove(v31, 1)
						end
					else
						local v32 = v_u_7[1]
						table.clear(v32)
						local v33 = v_u_7[2]
						table.clear(v33)
						local v34 = v_u_7[3]
						table.clear(v34)
					end
					local v35 = v_u_2.Jump(v_u_7[4], p_u_3.shared)
					if v35 == nil then
						return
					else
						local v36 = v_u_15
						local v37 = v_u_15
						local v38 = v_u_15[4]
						local v39 = math.max(v38, v35)
						local v40 = v_u_15[5] + 1
						v36[4] = v39
						v37[5] = v40
						if v_u_2.HeapSpike(v35, p_u_3.shared) then
							v_u_14 = string.format("script heap +%.1f MB inside %.0f s", v35, v_u_16)
						end
						local v41 = v_u_2.Jump(v_u_7[1], p_u_3.shared)
						local v42 = v_u_2.Jump(v_u_7[2], p_u_3.shared)
						local v43 = v_u_2.Jump(v_u_7[3], p_u_3.shared)
						if v41 ~= nil and (v42 ~= nil and v43 ~= nil) then
							local v44 = v_u_15
							local v45 = v_u_15
							local v46 = v_u_15
							local v47 = v_u_15[1]
							local v48 = math.max(v47, v41)
							local v49 = v_u_15[2]
							local v50 = math.max(v49, v42)
							local v51 = v_u_15[3]
							local v52 = math.max(v51, v43)
							v44[1] = v48
							v45[2] = v50
							v46[3] = v52
							local v53 = math.max(v42, v43)
							if v_u_2.Spike(v41, v53, p_u_3.shared) then
								v_u_14 = string.format("Gui +%.1f MB with Lua +%.1f MB inside %.0f s", v41, v53, v_u_16)
							end
						end
					end
				end
			end
		end))
		return table.freeze({
			["Take"] = function() -- name: Take
				-- upvalues: (ref) v_u_14
				local v54 = v_u_14
				v_u_14 = nil
				return v54
			end,
			["Record"] = function() -- name: Record
				-- upvalues: (ref) v_u_15, (copy) p_u_3, (ref) v_u_13, (copy) v_u_5
				if v_u_15[5] == 0 or p_u_3.clock() - v_u_13 < v_u_5.RecordEvery then
					return nil
				end
				local v55 = table.clone(v_u_15)
				local v56 = p_u_3.clock()
				v_u_15 = {
					0,
					0,
					0,
					0,
					0
				}
				v_u_13 = v56
				return v55
			end,
			["Destroy"] = v4.Destroy
		})
	end
})
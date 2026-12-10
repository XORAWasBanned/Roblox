-- Path: ReplicatedStorage.Game.Client.Runtime.TamperSensor
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
require("@game/ReplicatedStorage/Game/Config/TamperConfig")
local v_u_2 = require("@game/ReplicatedStorage/Game/Codec/TamperRules")
return table.freeze({
	["new"] = function(p_u_3) -- name: new
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v4 = v_u_1.new()
		local v_u_5 = p_u_3.shared
		local v_u_6 = {}
		local v_u_7 = nil
		local v_u_8 = nil
		local v_u_9 = 0
		local v_u_10 = false
		local v_u_11 = false
		local v_u_12 = nil
		local v_u_13 = false
		local function v_u_20() -- name: evaluate
			-- upvalues: (ref) v_u_8, (copy) p_u_3, (copy) v_u_5, (ref) v_u_10, (ref) v_u_11, (ref) v_u_9, (ref) v_u_2, (copy) v_u_6
			local v14 = v_u_8
			local v15 = p_u_3.world:GetAttribute(v_u_5.GravityAttribute)
			if v14 and (v14.JumpPower == 0 and v14.JumpHeight == 0) then
				v_u_10 = true
			end
			if v14 and v14.WalkSpeed <= v_u_5.Limits.WalkSpeed then
				v_u_11 = true
			end
			local v16 = {}
			local v17 = v_u_8
			local v18 = v17 ~= nil and (v17.Parent ~= nil and v17.Health > 0) and not v17.Sit
			if v18 then
				v18 = not p_u_3.dead()
			end
			v16.alive = v18
			v16.walkSpeed = not v14 and 0 or v14.WalkSpeed
			v16.walkSettled = v_u_11
			v16.jumpPower = not v14 and 0 or v14.JumpPower
			v16.jumpHeight = not v14 and 0 or v14.JumpHeight
			v16.jumpZeroed = v_u_10
			v16.hip = not v14 and 0 or v14.HipHeight
			v16.spawnHip = v_u_9
			v16.gravity = p_u_3.world.Gravity
			if type(v15) ~= "number" then
				v15 = nil
			end
			v16.worldGravity = v15
			for _, v19 in v_u_2.Breaks(v16, v_u_5) do
				v_u_6[v19] = true
			end
		end
		local function v_u_26(p21) -- name: mover
			-- upvalues: (ref) v_u_8, (copy) p_u_3, (copy) v_u_5, (copy) v_u_6
			local v22 = v_u_8
			local v23 = v22 ~= nil and (v22.Parent ~= nil and v22.Health > 0) and not v22.Sit
			if v23 then
				v23 = not p_u_3.dead()
			end
			if v23 then
				for _, v24 in v_u_5.Movers do
					if not p21:IsA(v24) then
						continue
					end
					v_u_6.Mover = true
					if p_u_3.urgent then
						local v25 = p_u_3.urgent
						pcall(v25)
					end
					return
				end
			end
		end
		local function v_u_30() -- name: panelOff
			-- upvalues: (copy) p_u_3, (copy) v_u_5
			local v27 = p_u_3.panelRef
			if v27 == nil then
				return false
			end
			for _, v28 in v_u_5.PanelState.Values do
				local v29 = v27:FindFirstChild(v28.Name)
				if v29 ~= nil and (v29:IsA("ValueBase") and v29.Value == v28.Value) then
					continue
				end
				return true
			end
			return false
		end
		local function v_u_36() -- name: moverNow
			-- upvalues: (ref) v_u_12, (ref) v_u_8, (copy) p_u_3, (copy) v_u_5
			local v31 = v_u_12
			if v31 ~= nil then
				local v32 = v_u_8
				local v33 = v32 ~= nil and (v32.Parent ~= nil and v32.Health > 0) and not v32.Sit
				if v33 then
					v33 = not p_u_3.dead()
				end
				if v33 then
					for _, v34 in v31:GetDescendants() do
						for _, v35 in v_u_5.Movers do
							if not v34:IsA(v35) then
								continue
							end
							return true
						end
					end
					return false
				end
			end
			return false
		end
		local function v44(p_u_37) -- name: bind
			-- upvalues: (ref) v_u_7, (ref) v_u_1, (ref) v_u_8, (ref) v_u_10, (ref) v_u_11, (ref) v_u_12, (ref) v_u_9, (copy) v_u_20, (copy) v_u_26, (copy) p_u_3
			if v_u_7 then
				v_u_7.Destroy()
			end
			local v_u_38 = v_u_1.new()
			v_u_7 = v_u_38
			v_u_8 = nil
			v_u_10 = false
			v_u_11 = false
			v_u_12 = p_u_37
			v_u_38.Spawn(function()
				-- upvalues: (copy) p_u_37, (ref) v_u_7, (copy) v_u_38, (ref) v_u_8, (ref) v_u_9, (ref) v_u_20, (ref) v_u_26, (ref) p_u_3
				local v_u_39 = p_u_37:WaitForChild("Humanoid", 10)
				if v_u_39 ~= nil and (v_u_39:IsA("Humanoid") and v_u_7 == v_u_38) then
					local v40 = v_u_39.HipHeight
					v_u_8 = v_u_39
					v_u_9 = v40
					for _, v41 in {
						"WalkSpeed",
						"JumpPower",
						"JumpHeight",
						"HipHeight"
					} do
						v_u_38.Add(v_u_39:GetPropertyChangedSignal(v41):Connect(v_u_20))
					end
					v_u_38.Add(p_u_37.DescendantAdded:Connect(v_u_26))
					v_u_38.Add(p_u_3.player.CharacterAppearanceLoaded:Connect(function()
						-- upvalues: (ref) v_u_9, (copy) v_u_39
						local v42 = v_u_9
						local v43 = v_u_39.HipHeight
						v_u_9 = math.max(v42, v43)
					end))
					v_u_20()
				end
			end)
		end
		local function v47(p45) -- name: gui
			-- upvalues: (ref) v_u_2, (copy) v_u_5, (copy) v_u_6, (copy) p_u_3
			if p45:IsA("LayerCollector") and v_u_2.GuiName(p45.Name, v_u_5) then
				v_u_6.ExecutorGui = true
				if p_u_3.urgent then
					local v46 = p_u_3.urgent
					pcall(v46)
				end
			end
		end
		v4.Add(p_u_3.player.CharacterAdded:Connect(v44))
		if p_u_3.player.Character then
			v44(p_u_3.player.Character)
		end
		v4.Add(p_u_3.world:GetPropertyChangedSignal("Gravity"):Connect(v_u_20))
		v4.Add(p_u_3.gui.ChildAdded:Connect(v47))
		for _, v48 in p_u_3.gui:GetChildren() do
			if not (v48:IsA("LayerCollector") and v_u_2.GuiName(v48.Name, v_u_5)) then
				continue
			end
			v_u_6.ExecutorGui = true
			if not p_u_3.urgent then
				continue
			end
			local v49 = p_u_3.urgent
			pcall(v49)
		end
		if p_u_3.panelRef then
			for _, v50 in p_u_3.panelRef:GetDescendants() do
				if not v50:IsA("ValueBase") then
					continue
				end
				v4.Add(v50.Changed:Connect(function()
					-- upvalues: (ref) v_u_13, (copy) v_u_6, (copy) p_u_3
					v_u_13 = true
					v_u_6.PanelState = true
					if p_u_3.urgent then
						local v51 = p_u_3.urgent
						pcall(v51)
					end
				end))
			end
			v4.Add(p_u_3.panelRef.DescendantRemoving:Connect(function()
				-- upvalues: (ref) v_u_13, (copy) v_u_6, (copy) p_u_3
				v_u_13 = true
				v_u_6.PanelState = true
				if p_u_3.urgent then
					local v52 = p_u_3.urgent
					pcall(v52)
				end
			end))
		end
		v4.Add(function()
			-- upvalues: (ref) v_u_7, (copy) v_u_6
			if v_u_7 then
				v_u_7.Destroy()
			end
			local v53 = v_u_6
			table.clear(v53)
		end)
		return table.freeze({
			["Collect"] = function() -- name: Collect
				-- upvalues: (copy) v_u_20, (ref) v_u_13, (copy) v_u_30, (copy) v_u_6, (copy) v_u_36, (copy) p_u_3, (ref) v_u_2, (copy) v_u_5
				v_u_20()
				if v_u_13 or v_u_30() then
					v_u_13 = true
					v_u_6.PanelState = true
				end
				if v_u_36() then
					v_u_6.Mover = true
				end
				for _, v54 in p_u_3.gui:GetChildren() do
					if not (v54:IsA("LayerCollector") and v_u_2.GuiName(v54.Name, v_u_5)) then
						continue
					end
					v_u_6.ExecutorGui = true
				end
				local v55 = {}
				for _, v56 in v_u_5.Kinds do
					if not v_u_6[v56] then
						continue
					end
					table.insert(v55, v56)
				end
				local v57 = v_u_6
				table.clear(v57)
				return v55
			end,
			["Destroy"] = v4.Destroy
		})
	end
})
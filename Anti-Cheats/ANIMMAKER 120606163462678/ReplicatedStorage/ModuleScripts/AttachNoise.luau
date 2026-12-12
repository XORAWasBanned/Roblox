-- Path: ReplicatedStorage.Game.Client.Runtime.AttachNoise
local v_u_1 = require("@game/ReplicatedStorage/Modules/Janitor")
return table.freeze({
	["new"] = function(p_u_2) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_3 = v_u_1.new()
		local v_u_4 = p_u_2.poke
		pcall(function()
			-- upvalues: (copy) p_u_2
			p_u_2.gui:SetInspectMenuEnabled(false)
		end)
		for _, v_u_5 in {
			"PromptProductPurchaseFinished",
			"PromptGamePassPurchaseFinished",
			"PromptPurchaseFinished",
			"PromptBundlePurchaseFinished",
			"PromptSubscriptionPurchaseFinished"
		} do
			pcall(function()
				-- upvalues: (copy) v_u_3, (copy) p_u_2, (copy) v_u_5, (copy) v_u_4
				v_u_3.Add(p_u_2.market[v_u_5]:Connect(v_u_4))
			end)
		end
		local v6 = p_u_2.input:GetLastInputType()
		local v_u_7 = v6 == Enum.UserInputType.Touch and "touch" or (string.find(v6.Name, "Gamepad") and "pad" or "kbm")
		v_u_3.Add(p_u_2.input.LastInputTypeChanged:Connect(function(p8)
			-- upvalues: (ref) v_u_7, (copy) v_u_4
			local v9 = p8 == Enum.UserInputType.Touch and "touch" or (string.find(p8.Name, "Gamepad") and "pad" or "kbm")
			if v9 ~= v_u_7 then
				v_u_7 = v9
				v_u_4()
			end
		end))
		v_u_3.Add(p_u_2.input.WindowFocused:Connect(v_u_4))
		v_u_3.Add(p_u_2.input.WindowFocusReleased:Connect(v_u_4))
		local v_u_10 = (-1 / 0)
		local v_u_11 = (-1 / 0)
		local function v12() -- name: onFocus
			-- upvalues: (ref) v_u_10, (copy) p_u_2, (ref) v_u_11
			v_u_10 = p_u_2.clock()
			if v_u_10 - v_u_11 <= p_u_2.snap * 2 then
				v_u_11 = (-1 / 0)
				p_u_2.flick()
			end
		end
		v_u_3.Add(p_u_2.input.WindowFocusReleased:Connect(v12))
		v_u_3.Add(p_u_2.input.WindowFocused:Connect(v12))
		local v_u_13 = nil
		local v_u_14 = nil
		local function v_u_18(p15) -- name: onView
			-- upvalues: (copy) p_u_2, (ref) v_u_13, (ref) v_u_14, (ref) v_u_10, (ref) v_u_11, (copy) v_u_4
			local v16 = p_u_2.clock()
			local v17 = p15.ViewportSize
			if v_u_13 and (v17 == v_u_13.from and v16 - v_u_13.at <= p_u_2.snap) then
				v_u_13 = nil
				v_u_14 = v17
				if v16 - v_u_10 <= p_u_2.snap * 2 then
					p_u_2.flick()
				else
					v_u_11 = v16
				end
			else
				if v_u_14 and (v_u_13 == nil or v16 - v_u_13.at > p_u_2.snap) then
					v_u_13 = {
						["from"] = v_u_14,
						["at"] = v16
					}
				end
				v_u_14 = v17
				v_u_4()
				return
			end
		end
		local v_u_19 = nil
		local function v_u_23() -- name: watchCamera
			-- upvalues: (ref) v_u_19, (copy) p_u_2, (ref) v_u_14, (ref) v_u_13, (copy) v_u_18
			if v_u_19 then
				v_u_19:Disconnect()
			end
			local v_u_20 = p_u_2.world.CurrentCamera
			local v21
			if v_u_20 then
				v21 = v_u_20.ViewportSize
			else
				v21 = nil
			end
			v_u_14 = v21
			v_u_13 = nil
			local v22
			if v_u_20 then
				v22 = v_u_20:GetPropertyChangedSignal("ViewportSize"):Connect(function()
					-- upvalues: (ref) v_u_18, (copy) v_u_20
					v_u_18(v_u_20)
				end)
			else
				v22 = nil
			end
			v_u_19 = v22
		end
		v_u_23()
		v_u_3.Add(p_u_2.world:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
			-- upvalues: (copy) v_u_4, (copy) v_u_23
			v_u_4()
			v_u_23()
		end))
		local v_u_24 = v_u_19
		local function v26(p25) -- name: watchPlayer
			-- upvalues: (copy) v_u_3, (copy) v_u_4
			v_u_3.Add(p25.CharacterAdded:Connect(v_u_4))
			v_u_3.Add(p25.CharacterAppearanceLoaded:Connect(v_u_4))
		end
		for _, v27 in p_u_2.players:GetPlayers() do
			v_u_3.Add(v27.CharacterAdded:Connect(v_u_4))
			v_u_3.Add(v27.CharacterAppearanceLoaded:Connect(v_u_4))
		end
		v_u_3.Add(p_u_2.players.PlayerAdded:Connect(v26))
		return table.freeze({
			["Destroy"] = function() -- name: Destroy
				-- upvalues: (ref) v_u_24, (copy) v_u_3
				if v_u_24 then
					v_u_24:Disconnect()
				end
				v_u_3.Destroy()
			end
		})
	end
})
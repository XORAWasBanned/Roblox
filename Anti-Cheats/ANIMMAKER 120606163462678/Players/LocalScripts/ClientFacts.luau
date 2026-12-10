-- Path: Players.TheRealX_ORA.PlayerScripts.ClientFacts
local v1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = game:GetService("GuiService")
local v_u_6 = game:GetService("LocalizationService")
local v_u_7 = game:GetService("Stats")
local v_u_8 = v2:WaitForChild("ExecGuardInfo", 30)
if v_u_8 then
	local function v_u_11() -- name: platform
		-- upvalues: (copy) v_u_5, (copy) v_u_4
		if v_u_5:IsTenFootInterface() then
			return "Console / TV"
		end
		if v_u_4.VREnabled then
			return "VR"
		end
		if not v_u_4.TouchEnabled or v_u_4.KeyboardEnabled then
			return v_u_4.TouchEnabled and "PC with touchscreen" or (v_u_4.GamepadEnabled and "PC (gamepad connected)" or "PC (keyboard + mouse)")
		end
		local v9 = workspace.CurrentCamera.ViewportSize.X
		local v10 = workspace.CurrentCamera.ViewportSize.Y
		return math.min(v9, v10) > 700 and "Tablet" or "Phone"
	end
	local function v_u_20() -- name: keyboard
		-- upvalues: (copy) v_u_4
		local function v12()
			-- upvalues: (ref) v_u_4
			return v_u_4:GetStringForKeyCode(Enum.KeyCode.Q)
		end
		local v13, v14 = pcall(v12)
		if not v13 then
			v14 = nil
		end
		local function v15()
			-- upvalues: (ref) v_u_4
			return v_u_4:GetStringForKeyCode(Enum.KeyCode.Y)
		end
		local v16, v17 = pcall(v15)
		if not v16 then
			v17 = nil
		end
		if type(v14) ~= "string" or v14 == "" then
			return nil
		end
		local v18 = string.upper(v14)
		local v19 = string.upper((tostring(v17)))
		return v18 == "A" and "AZERTY (French / Belgian)" or (v19 == "Z" and "QWERTZ (German / Central Europe)" or (v18 == "Q" and "QWERTY" or "other (Q types " .. v18 .. ")"))
	end
	local function v_u_25() -- name: timezone
		local v21 = os.time()
		local v22 = os.date("*t", v21)
		local v23 = os.date("!*t", v21)
		local v24 = (os.time(v22) - os.time(v23)) / 3600
		return string.format("UTC%s%g", v24 >= 0 and "+" or "", v24)
	end
	local v_u_26 = 0
	local v_u_27 = os.clock()
	v3.RenderStepped:Connect(function()
		-- upvalues: (ref) v_u_26
		v_u_26 = v_u_26 + 1
	end)
	local function v58() -- name: send
		-- upvalues: (ref) v_u_26, (ref) v_u_27, (copy) v_u_8, (copy) v_u_11, (copy) v_u_6, (copy) v_u_25, (copy) v_u_20, (copy) v_u_7, (copy) v_u_4
		local v28 = v_u_26
		local v29 = os.clock() - v_u_27
		local v_u_30 = v28 / math.max(v29, 0.001)
		local v31 = os.clock()
		v_u_26 = 0
		v_u_27 = v31
		local v_u_32 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.zero
		local v33, v_u_34 = pcall(function()
			return UserSettings():GetService("UserGameSettings")
		end)
		if not v33 then
			v_u_34 = nil
		end
		local function v57()
			-- upvalues: (ref) v_u_8, (ref) v_u_11, (copy) v_u_32, (ref) v_u_6, (ref) v_u_25, (ref) v_u_20, (copy) v_u_30, (ref) v_u_7, (copy) v_u_34, (ref) v_u_4
			local v35 = v_u_8
			local v36 = {
				["platform"] = v_u_11(),
				["screen"] = string.format("%dx%d", v_u_32.X, v_u_32.Y)
			}
			local function v37()
				-- upvalues: (ref) v_u_6
				return v_u_6.SystemLocaleId
			end
			local v38, v39 = pcall(v37)
			if not v38 then
				v39 = nil
			end
			v36.osLang = v39
			local function v40()
				-- upvalues: (ref) v_u_6
				return v_u_6.RobloxLocaleId
			end
			local v41, v42 = pcall(v40)
			if not v41 then
				v42 = nil
			end
			v36.robloxLang = v42
			v36.timezone = v_u_25()
			v36.keyboard = v_u_20()
			local v43, v44 = pcall(function()
				return version()
			end)
			if not v43 then
				v44 = nil
			end
			v36.client = v44
			local v45 = v_u_30 + 0.5
			v36.fps = math.floor(v45)
			local function v47()
				-- upvalues: (ref) v_u_7
				local v46 = v_u_7:GetTotalMemoryUsageMb()
				return math.floor(v46)
			end
			local v48, v49 = pcall(v47)
			if not v48 then
				v49 = nil
			end
			v36.memoryMb = v49
			local function v51()
				-- upvalues: (ref) v_u_34
				local v50 = v_u_34
				if v50 then
					v50 = v_u_34.SavedQualityLevel.Value
				end
				return v50
			end
			local v52, v53 = pcall(v51)
			if not v52 then
				v53 = nil
			end
			v36.gfx = v53
			local function v54()
				-- upvalues: (ref) v_u_4
				return v_u_4:GetLastInputType().Name
			end
			local v55, v56 = pcall(v54)
			if not v55 then
				v56 = nil
			end
			v36.input = v56
			v35:FireServer(v36)
		end
		pcall(v57)
	end
	task.wait(4)
	v58()
	while v1.LocalPlayer.Parent do
		task.wait(60)
		v58()
	end
end
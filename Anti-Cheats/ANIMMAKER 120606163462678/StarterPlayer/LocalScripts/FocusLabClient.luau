-- Path: StarterPlayer.StarterPlayerScripts.FocusLabClient
game:GetService("Players")
local v_u_1 = game:GetService("UserInputService")
local v2 = game:GetService("ReplicatedStorage")
local v3 = Enum.KeyCode
local v_u_4 = Enum.UserInputType
local v_u_5 = {}
for _, v6 in {
	v3.F1,
	v3.F2,
	v3.F3,
	v3.F4,
	v3.F5,
	v3.F6,
	v3.F7,
	v3.F8,
	v3.F10,
	v3.F12,
	v3.Insert,
	v3.Delete,
	v3.Home,
	v3.End,
	v3.PageUp,
	v3.PageDown,
	v3.RightShift,
	v3.RightControl
} do
	v_u_5[v6] = true
end
local v_u_7 = {
	v3.LeftAlt,
	v3.RightAlt,
	v3.LeftControl,
	v3.LeftSuper,
	v3.RightSuper
}
local v_u_8 = table.clone(v_u_5)
for _, v9 in {
	v3.LeftAlt,
	v3.RightAlt,
	v3.LeftControl,
	v3.LeftSuper,
	v3.RightSuper,
	v3.Tab,
	v3.Escape,
	v3.LeftShift,
	v3.F9,
	v3.F11
} do
	v_u_8[v9] = true
end
local v_u_10 = {
	["lost"] = Color3.fromRGB(255, 170, 60),
	["back"] = Color3.fromRGB(90, 230, 120),
	["key"] = Color3.fromRGB(190, 190, 200),
	["orphan"] = Color3.fromRGB(255, 120, 220),
	["hit"] = Color3.fromRGB(255, 70, 70)
}
local v_u_11 = v2:WaitForChild("ExecGuardTrace", 30)
local v_u_12 = v2:WaitForChild("ExecGuardReport", 30)
local v_u_13 = os.clock()
local v_u_14 = Instance.new("ScreenGui")
v_u_14.Name = "FocusLab"
v_u_14.ResetOnSpawn = false
v_u_14.DisplayOrder = 1000
v_u_14.IgnoreGuiInset = true
local function v24(p15, p16, p17, p18) -- name: label
	local v19 = Instance.new("TextLabel")
	local v20 = UDim2.fromOffset(8, p16)
	local v21 = UDim2.new(1, -16, 0, p17)
	v19.BackgroundTransparency = 1
	v19.Position = v20
	v19.Size = v21
	local v22 = Enum.Font.Code
	local v23 = Color3.new(1, 1, 1)
	v19.Font = v22
	v19.TextSize = p18
	v19.TextColor3 = v23
	v19.TextXAlignment = Enum.TextXAlignment.Left
	v19.TextWrapped = true
	v19.Parent = p15
	return v19
end
local v_u_25 = Instance.new("Frame")
local v26 = UDim2.fromOffset(12, 60)
local v27 = UDim2.fromOffset(780, 346)
v_u_25.Position = v26
v_u_25.Size = v27
v_u_25.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
v_u_25.BackgroundTransparency = 0.15
v_u_25.Parent = v_u_14
local v_u_28 = v24(v_u_25, 4, 20, 16)
local v_u_29 = v24(v_u_25, 26, 18, 14)
local v_u_30 = v24(v_u_25, 46, 44, 15)
v_u_30.BackgroundColor3 = Color3.fromRGB(170, 20, 20)
v_u_30.BackgroundTransparency = 0
v_u_30.Visible = false
v_u_30.Text = ""
local v_u_31 = {}
for v32 = 1, 14 do
	v_u_31[v32] = v24(v_u_25, (v32 - 1) * 17 + 94, 17, 13)
	local v33 = v_u_31[v32]
	local v34 = v_u_31[v32]
	local v35 = Enum.TextTruncate.AtEnd
	v33.TextWrapped = false
	v34.TextTruncate = v35
end
local v_u_36 = Instance.new("TextButton")
local v37 = UDim2.fromOffset(798, 60)
local v38 = UDim2.fromOffset(90, 22)
local v39 = Enum.Font.Code
v_u_36.Position = v37
v_u_36.Size = v38
v_u_36.Text = "Hide"
v_u_36.Font = v39
v_u_36.TextSize = 14
local v40 = Color3.fromRGB(40, 40, 50)
local v41 = Color3.new(1, 1, 1)
v_u_36.BackgroundColor3 = v40
v_u_36.TextColor3 = v41
v_u_36.Parent = v_u_14
v_u_36.Activated:Connect(function()
	-- upvalues: (copy) v_u_25, (copy) v_u_36
	v_u_25.Visible = not v_u_25.Visible
	v_u_36.Text = v_u_25.Visible and "Hide" or "Focus Lab"
end)
local v_u_42 = {}
local function v_u_52(p43, p44) -- name: add
	-- upvalues: (copy) v_u_42, (copy) v_u_13, (copy) v_u_10, (copy) v_u_31
	local v45 = v_u_42
	local v46 = {
		["text"] = string.format("%7.2f  %s", os.clock() - v_u_13, p44),
		["colour"] = v_u_10[p43] or v_u_10.key
	}
	table.insert(v45, v46)
	if #v_u_42 > 14 then
		table.remove(v_u_42, 1)
	end
	for v47, v48 in v_u_31 do
		local v49 = v_u_42[v47]
		local v50 = not v49 and "" or v49.text
		local v51
		if v49 then
			v51 = v49.colour
		else
			v51 = v_u_10.key
		end
		v48.Text = v50
		v48.TextColor3 = v51
	end
end
local v_u_53 = {}
local v_u_54 = {
	["name"] = "none",
	["menu"] = false,
	["t"] = 0
}
local v_u_55 = true
local v_u_56 = (-1 / 0)
local v_u_57 = 0
local v_u_58 = 0
local v_u_59 = 0
local v_u_60 = 0
local v_u_61 = {
	[v_u_4.Keyboard] = true,
	[v_u_4.MouseButton1] = true,
	[v_u_4.MouseButton2] = true,
	[v_u_4.MouseButton3] = true,
	[v_u_4.Touch] = true,
	[v_u_4.Gamepad1] = true
}
local function v_u_65() -- name: heldMods
	-- upvalues: (copy) v_u_7, (copy) v_u_1
	local v62 = {}
	for _, v63 in v_u_7 do
		if not v_u_1:IsKeyDown(v63) then
			continue
		end
		local v64 = v63.Name
		table.insert(v62, v64)
	end
	return table.concat(v62, "+")
end
local v_u_66 = false
local function v_u_72(p67, p68) -- name: real
	-- upvalues: (copy) v_u_61, (copy) v_u_4, (ref) v_u_54, (copy) v_u_5
	if v_u_61[p67.UserInputType] then
		local v69 = p67.UserInputType == v_u_4.Keyboard
		local v70 = {}
		local v71
		if v69 then
			v71 = p67.KeyCode.Name
		else
			v71 = p67.UserInputType.Name
		end
		v70.name = v71 .. " " .. p68
		if v69 then
			v69 = v_u_5[p67.KeyCode] == true
		end
		v70.menu = v69
		v70.t = os.clock()
		v_u_54 = v70
	end
end
v_u_1.InputBegan:Connect(function(p73)
	-- upvalues: (copy) v_u_72, (copy) v_u_4, (copy) v_u_53, (copy) v_u_8, (copy) v_u_52
	v_u_72(p73, "down")
	if p73.UserInputType == v_u_4.Keyboard then
		v_u_53[p73.KeyCode] = os.clock()
		if v_u_8[p73.KeyCode] then
			v_u_52("key", (("%* down"):format(p73.KeyCode.Name)))
		end
	end
end)
v_u_1.InputEnded:Connect(function(p74)
	-- upvalues: (copy) v_u_72, (copy) v_u_4, (copy) v_u_53, (copy) v_u_8, (ref) v_u_55, (copy) v_u_52, (ref) v_u_56, (copy) v_u_5, (copy) v_u_65, (ref) v_u_58, (copy) v_u_30, (ref) v_u_59, (copy) v_u_11, (copy) v_u_13, (ref) v_u_66, (copy) v_u_12
	v_u_72(p74, "up")
	if p74.UserInputType == v_u_4.Keyboard then
		local v75 = os.clock()
		local v76 = v_u_53[p74.KeyCode]
		v_u_53[p74.KeyCode] = nil
		if v76 then
			if v_u_8[p74.KeyCode] then
				local v77 = v_u_55 and "" or " (focus already gone: Roblox\'s own release)"
				local v78 = v_u_52
				local v79 = string.format
				local v80 = p74.KeyCode.Name
				local v81 = (v75 - v76) * 1000
				v78("key", v79("%s up after %d ms%s", v80, math.floor(v81), v77))
			end
		else
			local v82 = v75 - v_u_56
			local v83 = v_u_52
			local v84 = string.format
			local v85 = p74.KeyCode.Name
			local v86 = v82 * 1000
			v83("orphan", v84("%s RELEASED, never pressed (%d ms after focus came back)", v85, (math.floor(v86))))
			if v_u_5[p74.KeyCode] and (v82 <= 0.3 and v_u_65() == "") then
				local v87 = string.format
				local v88 = p74.KeyCode.Name
				local v89 = v82 * 1000
				local v_u_90 = v87("%s released %d ms after focus came back, never pressed", v88, (math.floor(v89)))
				local v91 = "MENU CLOSE mark: " .. v_u_90
				v_u_58 = v_u_58 + 1
				local v92 = v_u_30
				local v93 = v_u_30
				local v94 = ("DETECTED #%*: %*"):format(v_u_58, v91)
				local v95 = os.clock() + 6
				v92.Text = v94
				v93.Visible = true
				v_u_59 = v95
				v_u_52("hit", "!! " .. v91)
				local v_u_96 = "HIT " .. v91
				if v_u_11 then
					local function v99()
						-- upvalues: (ref) v_u_11, (ref) v_u_13, (copy) v_u_96
						local v97 = v_u_11
						local v98 = string.format("P42 %.2f %s", os.clock() - v_u_13, v_u_96)
						v97:FireServer((string.sub(v98, 1, 390)))
					end
					pcall(v99)
				end
				if not v_u_66 then
					v_u_66 = true
					local v_u_100 = "MenuClose"
					task.spawn(function()
						-- upvalues: (ref) v_u_12, (copy) v_u_100, (copy) v_u_90
						for v_u_101 = 1, 10 do
							local function v102()
								-- upvalues: (ref) v_u_12, (ref) v_u_100, (ref) v_u_90, (copy) v_u_101
								if v_u_12 then
									v_u_12:FireServer((("v2 %*: %* (send %*)"):format(v_u_100, v_u_90, v_u_101)))
								end
							end
							pcall(v102)
							task.wait(2)
						end
					end)
				end
			end
		end
	else
		return
	end
end)
v_u_1.WindowFocusReleased:Connect(function()
	-- upvalues: (ref) v_u_55, (ref) v_u_57, (ref) v_u_54, (copy) v_u_65, (copy) v_u_52, (copy) v_u_11, (copy) v_u_13, (ref) v_u_60, (ref) v_u_58, (copy) v_u_30, (ref) v_u_59, (ref) v_u_66, (copy) v_u_12
	local v103 = os.clock()
	v_u_55 = false
	v_u_57 = v103
	local v104 = v103 - v_u_54.t
	local v105 = v_u_65()
	local v106 = v_u_52
	local v107 = string.format
	local v108 = v_u_54.name
	local v109 = v104 * 1000
	v106("lost", v107("FOCUS LOST | last input: %s %d ms before | held: %s", v108, math.floor(v109), (v105 == "" or not v105) and "nothing" or v105))
	local v_u_110 = string.format("lost last=%s ago=%.3f mods=%s", v_u_54.name, v104, v105)
	if v_u_11 then
		local function v113()
			-- upvalues: (ref) v_u_11, (ref) v_u_13, (copy) v_u_110
			local v111 = v_u_11
			local v112 = string.format("P42 %.2f %s", os.clock() - v_u_13, v_u_110)
			v111:FireServer((string.sub(v112, 1, 390)))
		end
		pcall(v113)
	end
	if v_u_54.menu and (v104 <= 1.5 and v105 == "") then
		v_u_60 = v_u_60 + 1
		local v114 = string.format
		local v115 = v104 * 1000
		local v_u_116 = v114("focus left %d ms after %s, nothing else in between (open %d)", math.floor(v115), v_u_54.name, v_u_60)
		local v117 = "MENU OPEN mark: " .. v_u_116
		v_u_58 = v_u_58 + 1
		local v118 = v_u_30
		local v119 = v_u_30
		local v120 = ("DETECTED #%*: %*"):format(v_u_58, v117)
		local v121 = os.clock() + 6
		v118.Text = v120
		v119.Visible = true
		v_u_59 = v121
		v_u_52("hit", "!! " .. v117)
		local v_u_122 = "HIT " .. v117
		if v_u_11 then
			local function v125()
				-- upvalues: (ref) v_u_11, (ref) v_u_13, (copy) v_u_122
				local v123 = v_u_11
				local v124 = string.format("P42 %.2f %s", os.clock() - v_u_13, v_u_122)
				v123:FireServer((string.sub(v124, 1, 390)))
			end
			pcall(v125)
		end
		if v_u_60 >= (1 / 0) and not v_u_66 then
			v_u_66 = true
			local v_u_126 = "MenuOpen"
			task.spawn(function()
				-- upvalues: (ref) v_u_12, (copy) v_u_126, (copy) v_u_116
				for v_u_127 = 1, 10 do
					local function v128()
						-- upvalues: (ref) v_u_12, (ref) v_u_126, (ref) v_u_116, (copy) v_u_127
						if v_u_12 then
							v_u_12:FireServer((("v2 %*: %* (send %*)"):format(v_u_126, v_u_116, v_u_127)))
						end
					end
					pcall(v128)
					task.wait(2)
				end
			end)
		end
	end
end)
v_u_1.WindowFocused:Connect(function()
	-- upvalues: (ref) v_u_55, (ref) v_u_56, (copy) v_u_52, (ref) v_u_57, (copy) v_u_65, (copy) v_u_11, (copy) v_u_13
	local v129 = os.clock()
	v_u_55 = true
	v_u_56 = v129
	v_u_52("back", string.format("FOCUS BACK after %.2f s | held: %s", v129 - v_u_57, v_u_65() == "" and "nothing" or (v_u_65() or "nothing")))
	local v_u_130 = string.format("back gap=%.2f mods=%s", v129 - v_u_57, v_u_65())
	if v_u_11 then
		local function v133()
			-- upvalues: (ref) v_u_11, (ref) v_u_13, (copy) v_u_130
			local v131 = v_u_11
			local v132 = string.format("P42 %.2f %s", os.clock() - v_u_13, v_u_130)
			v131:FireServer((string.sub(v132, 1, 390)))
		end
		pcall(v133)
	end
end)
task.spawn(function()
	-- upvalues: (copy) v_u_14, (copy) v_u_53, (copy) v_u_28, (ref) v_u_58, (copy) v_u_29, (ref) v_u_55, (ref) v_u_54, (copy) v_u_30, (ref) v_u_59
	while v_u_14.Parent do
		local v134 = {}
		for v135 in v_u_53 do
			local v136 = v135.Name
			table.insert(v134, v136)
		end
		v_u_28.Text = ("FOCUS LAB: what Roblox sees    detections: %*"):format(v_u_58)
		v_u_29.Text = string.format("Focus: %s | last input: %s %.1fs ago | keys down: %s", v_u_55 and "IN" or "OUT", v_u_54.name, os.clock() - v_u_54.t, #v134 > 0 and table.concat(v134, ",") or "none")
		if v_u_30.Visible and v_u_59 < os.clock() then
			v_u_30.Visible = false
		end
		task.wait(0.1)
	end
end)
v_u_52("key", "Focus Lab ready. Orange = focus lost, green = back, pink = release never pressed, red = detection")
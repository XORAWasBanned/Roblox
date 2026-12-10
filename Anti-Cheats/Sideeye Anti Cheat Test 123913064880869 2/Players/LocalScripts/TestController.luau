-- Path: Players.lIllIllIIllIllIlIII.PlayerGui.SideeyeTestPanel.TestController
local v1 = game:GetService("Players")
local v2 = game:GetService("RunService")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = game:GetService("Workspace")
local v_u_5 = game:GetService("ReplicatedStorage")
local v_u_6 = game:GetService("ReplicatedFirst")
local v_u_7 = v1.LocalPlayer
local v_u_8 = v_u_4.CurrentCamera
local v_u_9 = nil
local v_u_10 = nil
local v_u_11 = nil
local function v13(p12) -- name: updateChar
	-- upvalues: (ref) v_u_9, (ref) v_u_10, (ref) v_u_11
	v_u_9 = p12
	v_u_10 = v_u_9:WaitForChild("Humanoid", 10)
	v_u_11 = v_u_9:WaitForChild("HumanoidRootPart", 10)
end
if v_u_7.Character then
	v_u_9 = v_u_7.Character
	v_u_10 = v_u_9:WaitForChild("Humanoid", 10)
	v_u_11 = v_u_9:WaitForChild("HumanoidRootPart", 10)
end
v_u_7.CharacterAdded:Connect(v13)
local v_u_14 = {
	["Fly"] = false,
	["SwimFly"] = false,
	["NoClip"] = false,
	["InfJump"] = false,
	["Speed"] = 16,
	["HitboxExpanded"] = false,
	["SpinFling"] = false,
	["VehicleFly"] = false,
	["VehicleNoClip"] = false
}
local v_u_15 = nil
local v_u_16 = nil
local v_u_17 = nil
local v18 = script.Parent
local v_u_19 = Instance.new("TextButton")
v_u_19.Name = "TogglePill"
v_u_19.Size = UDim2.new(0, 150, 0, 36)
v_u_19.Position = UDim2.new(0, 20, 0, 65)
v_u_19.BackgroundColor3 = Color3.fromRGB(15, 17, 24)
v_u_19.Text = "AC Tester [ON]"
v_u_19.TextColor3 = Color3.fromRGB(56, 189, 248)
v_u_19.Font = Enum.Font.GothamBold
v_u_19.TextSize = 13
v_u_19.BorderSizePixel = 0
v_u_19.Parent = v18
local v20 = Instance.new("UICorner")
v20.CornerRadius = UDim.new(0, 8)
v20.Parent = v_u_19
local v21 = Instance.new("UIStroke")
v21.Color = Color3.fromRGB(56, 189, 248)
v21.Thickness = 1.5
v21.Parent = v_u_19
local v_u_22 = Instance.new("Frame")
v_u_22.Name = "MainFrame"
v_u_22.Size = UDim2.new(0, 330, 0, 520)
v_u_22.Position = UDim2.new(0, 20, 0, 110)
v_u_22.BackgroundColor3 = Color3.fromRGB(13, 14, 19)
v_u_22.BorderSizePixel = 0
v_u_22.ClipsDescendants = true
v_u_22.Parent = v18
local v23 = Instance.new("UICorner")
v23.CornerRadius = UDim.new(0, 10)
v23.Parent = v_u_22
local v24 = Instance.new("UIStroke")
v24.Color = Color3.fromRGB(38, 43, 58)
v24.Thickness = 1.5
v24.Parent = v_u_22
local v25 = Instance.new("Frame")
v25.Name = "TitleBar"
v25.Size = UDim2.new(1, 0, 0, 40)
v25.BackgroundColor3 = Color3.fromRGB(20, 23, 32)
v25.BorderSizePixel = 0
v25.Parent = v_u_22
local v26 = Instance.new("UICorner")
v26.CornerRadius = UDim.new(0, 10)
v26.Parent = v25
local v27 = Instance.new("TextLabel")
v27.Name = "TitleLabel"
v27.Size = UDim2.new(1, -20, 1, 0)
v27.Position = UDim2.new(0, 14, 0, 0)
v27.BackgroundTransparency = 1
v27.Text = "SIDEEYE AC TEST SUITE"
v27.TextColor3 = Color3.fromRGB(245, 247, 250)
v27.Font = Enum.Font.GothamBold
v27.TextSize = 13
v27.TextXAlignment = Enum.TextXAlignment.Left
v27.Parent = v25
local v_u_28 = Instance.new("TextLabel")
v_u_28.Name = "StatusLabel"
v_u_28.Size = UDim2.new(1, -20, 0, 24)
v_u_28.Position = UDim2.new(0, 10, 1, -30)
v_u_28.BackgroundColor3 = Color3.fromRGB(9, 10, 14)
v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
v_u_28.Font = Enum.Font.Code
v_u_28.TextSize = 11
v_u_28.Text = "Haz\196\177r - Test se\195\167in"
v_u_28.Parent = v_u_22
local v29 = Instance.new("UICorner")
v29.CornerRadius = UDim.new(0, 4)
v29.Parent = v_u_28
local v_u_30 = Instance.new("ScrollingFrame")
v_u_30.Name = "Scroll"
v_u_30.Size = UDim2.new(1, -16, 1, -80)
v_u_30.Position = UDim2.new(0, 8, 0, 46)
v_u_30.BackgroundTransparency = 1
v_u_30.BorderSizePixel = 0
v_u_30.ScrollBarThickness = 4
v_u_30.ScrollBarImageColor3 = Color3.fromRGB(70, 80, 110)
v_u_30.AutomaticCanvasSize = Enum.AutomaticSize.Y
v_u_30.CanvasSize = UDim2.new(0, 0, 0, 0)
v_u_30.Parent = v_u_22
local v31 = Instance.new("UIListLayout")
v31.Padding = UDim.new(0, 6)
v31.SortOrder = Enum.SortOrder.LayoutOrder
v31.Parent = v_u_30
local function v35(p32, p33) -- name: createHeader
	-- upvalues: (copy) v_u_30
	local v34 = Instance.new("TextLabel")
	v34.Size = UDim2.new(1, 0, 0, 24)
	v34.BackgroundTransparency = 1
	v34.Text = "  " .. p32
	v34.TextColor3 = Color3.fromRGB(56, 189, 248)
	v34.Font = Enum.Font.GothamBold
	v34.TextSize = 11
	v34.TextXAlignment = Enum.TextXAlignment.Left
	v34.LayoutOrder = p33
	v34.Parent = v_u_30
	return v34
end
local function v42(p36, p37, p_u_38) -- name: createButton
	-- upvalues: (copy) v_u_30
	local v_u_39 = Instance.new("TextButton")
	v_u_39.Size = UDim2.new(1, 0, 0, 32)
	v_u_39.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_39.Text = p36
	v_u_39.TextColor3 = Color3.fromRGB(220, 225, 235)
	v_u_39.Font = Enum.Font.GothamMedium
	v_u_39.TextSize = 12
	v_u_39.BorderSizePixel = 0
	v_u_39.LayoutOrder = p37
	v_u_39.Parent = v_u_30
	local v40 = Instance.new("UICorner")
	v40.CornerRadius = UDim.new(0, 6)
	v40.Parent = v_u_39
	local v41 = Instance.new("UIStroke")
	v41.Color = Color3.fromRGB(42, 48, 64)
	v41.Thickness = 1
	v41.Parent = v_u_39
	v_u_39.MouseButton1Click:Connect(function()
		-- upvalues: (copy) p_u_38, (copy) v_u_39
		p_u_38(v_u_39)
	end)
	return v_u_39
end
local v_u_43 = nil
local v_u_44 = nil
local v_u_45 = nil
v25.InputBegan:Connect(function(p_u_46)
	-- upvalues: (ref) v_u_43, (ref) v_u_44, (ref) v_u_45, (copy) v_u_22
	if p_u_46.UserInputType == Enum.UserInputType.MouseButton1 or p_u_46.UserInputType == Enum.UserInputType.Touch then
		v_u_43 = true
		v_u_44 = p_u_46.Position
		v_u_45 = v_u_22.Position
		p_u_46.Changed:Connect(function()
			-- upvalues: (copy) p_u_46, (ref) v_u_43
			if p_u_46.UserInputState == Enum.UserInputState.End then
				v_u_43 = false
			end
		end)
	end
end)
v_u_3.InputChanged:Connect(function(p47)
	-- upvalues: (ref) v_u_43, (ref) v_u_44, (copy) v_u_22, (ref) v_u_45
	if v_u_43 and (p47.UserInputType == Enum.UserInputType.MouseMovement or p47.UserInputType == Enum.UserInputType.Touch) then
		local v48 = p47.Position - v_u_44
		v_u_22.Position = UDim2.new(v_u_45.X.Scale, v_u_45.X.Offset + v48.X, v_u_45.Y.Scale, v_u_45.Y.Offset + v48.Y)
	end
end)
v_u_19.MouseButton1Click:Connect(function()
	-- upvalues: (copy) v_u_22, (copy) v_u_19
	v_u_22.Visible = not v_u_22.Visible
	v_u_19.Text = v_u_22.Visible and "AC Tester [ON]" or "AC Tester [OFF]"
	v_u_19.TextColor3 = v_u_22.Visible and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(140, 145, 155)
end)
v35("HAREKET VE HIZ (SPEED TESTS)", 1)
v42("H\196\177z: Normal (16 WalkSpeed)", 2, function()
	-- upvalues: (copy) v_u_14, (ref) v_u_10, (copy) v_u_28
	v_u_14.Speed = 16
	if v_u_10 then
		v_u_10.WalkSpeed = 16
	end
	v_u_28.Text = "WalkSpeed: 16 (Varsay\196\177lan)"
	v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
end)
v42("H\196\177z: H\196\177zl\196\177 (45 WalkSpeed - E\197\159ik)", 3, function()
	-- upvalues: (copy) v_u_14, (ref) v_u_10, (copy) v_u_28
	v_u_14.Speed = 45
	if v_u_10 then
		v_u_10.WalkSpeed = 45
	end
	v_u_28.Text = "WalkSpeed: 45 (Bypass E\197\159i\196\159i)"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
v42("H\196\177z: A\197\159\196\177r\196\177 H\196\177zl\196\177 (100 WalkSpeed)", 4, function()
	-- upvalues: (copy) v_u_14, (ref) v_u_10, (copy) v_u_28
	v_u_14.Speed = 100
	if v_u_10 then
		v_u_10.WalkSpeed = 100
	end
	v_u_28.Text = "WalkSpeed: 100 (AC Yakalamal\196\177!)"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
v42("Velocity F\196\177rlatma: 200 Stud/s \196\176vme", 5, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.AssemblyLinearVelocity = v_u_11.CFrame.LookVector * 200
		v_u_28.Text = "Karakter 200 stud/s h\196\177zla f\196\177rlat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v35("U\195\135MA VE S\195\156Z\195\156LME (FLY TESTS)", 10)
local v_u_50 = v42("U\195\167ma (Standart BodyVelocity): KAPALI", 11, function(p49)
	-- upvalues: (copy) v_u_14, (ref) v_u_11, (ref) v_u_15, (ref) v_u_16, (ref) v_u_10, (copy) v_u_28
	v_u_14.Fly = not v_u_14.Fly
	if v_u_14.Fly then
		if v_u_11 then
			v_u_14.Fly = false
			if v_u_15 then
				v_u_15:Destroy()
				v_u_15 = nil
			end
			if v_u_16 then
				v_u_16:Destroy()
				v_u_16 = nil
			end
			if v_u_10 then
				v_u_10.PlatformStand = false
			end
			v_u_14.Fly = true
			v_u_15 = Instance.new("BodyVelocity")
			v_u_15.Name = "SideeyeTestFlyBV"
			v_u_15.Velocity = Vector3.new(0, 0, 0)
			v_u_15.MaxForce = Vector3.new(100000, 100000, 100000)
			v_u_15.Parent = v_u_11
			v_u_16 = Instance.new("BodyGyro")
			v_u_16.Name = "SideeyeTestFlyBG"
			v_u_16.MaxTorque = Vector3.new(100000, 100000, 100000)
			v_u_16.CFrame = v_u_11.CFrame
			v_u_16.Parent = v_u_11
			if v_u_10 then
				v_u_10.PlatformStand = true
			end
			p49.Text = "U\195\167ma (Standart Fly): [A\195\135IK]"
			p49.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
			v_u_28.Text = "Fly Aktif (WASD + Space/Shift)"
			v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
		end
	else
		v_u_14.Fly = false
		if v_u_15 then
			v_u_15:Destroy()
			v_u_15 = nil
		end
		if v_u_16 then
			v_u_16:Destroy()
			v_u_16 = nil
		end
		if v_u_10 then
			v_u_10.PlatformStand = false
		end
		p49.Text = "U\195\167ma (Standart Fly): KAPALI"
		p49.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		v_u_28.Text = "U\195\167ma Kapat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
		return
	end
end)
local v_u_52 = v42("Swim Fly (Havada Y\195\188zme): KAPALI", 12, function(p51)
	-- upvalues: (copy) v_u_14, (copy) v_u_28, (ref) v_u_10
	v_u_14.SwimFly = not v_u_14.SwimFly
	if v_u_14.SwimFly then
		p51.Text = "Swim Fly: [A\195\135IK]"
		p51.BackgroundColor3 = Color3.fromRGB(180, 90, 20)
		v_u_28.Text = "Swim Fly Devrede (Air-Swim)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		p51.Text = "Swim Fly (Havada Y\195\188zme): KAPALI"
		p51.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		if v_u_10 then
			v_u_10:ChangeState(Enum.HumanoidStateType.GettingUp)
		end
		v_u_28.Text = "Swim Fly Kapat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
	end
end)
v42("Havada Sabit Kal (Float / Hover)", 13, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.AssemblyLinearVelocity = Vector3.new(0, 1.5, 0)
		v_u_28.Text = "D\195\188\197\159ey h\196\177z 1.5 stud/s ile ask\196\177ya al\196\177nd\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v35("NOCLIP VE TELEPORT TESTS", 20)
local v_u_54 = v42("NoClip (Duvarlardan Ge\195\167me): KAPALI", 21, function(p53)
	-- upvalues: (copy) v_u_14, (copy) v_u_28
	v_u_14.NoClip = not v_u_14.NoClip
	if v_u_14.NoClip then
		p53.Text = "NoClip: [A\195\135IK]"
		p53.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		v_u_28.Text = "NoClip A\195\167\196\177k - Duvarlardan ge\195\167in"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		p53.Text = "NoClip (Duvarlardan Ge\195\167me): KAPALI"
		p53.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		v_u_28.Text = "NoClip Kapat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
	end
end)
v42("Mikro Teleport: +25 Stud \196\176leri", 22, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.CFrame = v_u_11.CFrame * CFrame.new(0, 0, -25)
		v_u_28.Text = "25 stud ileri \196\177\197\159\196\177nland\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Makro Teleport: +120 Stud \196\176leri", 23, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.CFrame = v_u_11.CFrame * CFrame.new(0, 0, -120)
		v_u_28.Text = "120 stud ileri \196\177\197\159\196\177nland\196\177 (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Yukar\196\177 S\196\177\195\167ra: +60 Stud Dikey", 24, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.CFrame = v_u_11.CFrame * CFrame.new(0, 60, 0)
		v_u_28.Text = "60 stud yukar\196\177 s\196\177\195\167rat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Velocity Spoof Teleport: 500 Vel + TP", 25, function()
	-- upvalues: (ref) v_u_11, (copy) v_u_28
	if v_u_11 then
		v_u_11.AssemblyLinearVelocity = Vector3.new(500, 0, 500)
		task.wait(0.05)
		v_u_11.CFrame = v_u_11.CFrame * CFrame.new(0, 0, -45)
		v_u_28.Text = "Velocity spoof ile teleport denendi"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v35("SAVA\197\158 VE F\196\176Z\196\176K MAN\196\176P\195\156LASYONU", 30)
local v_u_58 = v42("Infinite Jump (Sonsuz Z\196\177plama): KAPALI", 31, function(p55)
	-- upvalues: (copy) v_u_14, (copy) v_u_28
	v_u_14.InfJump = not v_u_14.InfJump
	p55.Text = v_u_14.InfJump and "Infinite Jump: [A\195\135IK]" or "Infinite Jump (Sonsuz Z\196\177plama): KAPALI"
	p55.BackgroundColor3 = v_u_14.InfJump and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(22, 26, 36)
	local v56 = v_u_14.InfJump and "Infinite Jump devrede (Space)" or "Infinite Jump kapat\196\177ld\196\177"
	local v57 = v_u_14.InfJump
	v_u_28.Text = v56
	v_u_28.TextColor3 = v57 and Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
local v_u_60 = v42("Hitbox Geni\197\159let (12x12x12): KAPALI", 32, function(p59)
	-- upvalues: (copy) v_u_14, (ref) v_u_11, (copy) v_u_28
	v_u_14.HitboxExpanded = not v_u_14.HitboxExpanded
	if v_u_14.HitboxExpanded then
		if v_u_11 then
			v_u_11.Size = Vector3.new(12, 12, 12)
			v_u_11.Transparency = 0.5
		end
		p59.Text = "Hitbox: [GEN\196\176\197\158LET\196\176LD\196\176 (12x12)]"
		p59.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		v_u_28.Text = "Hitbox 12 stud yap\196\177ld\196\177 (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		if v_u_11 then
			v_u_11.Size = Vector3.new(2, 2, 1)
			v_u_11.Transparency = 1
		end
		p59.Text = "Hitbox Geni\197\159let (12x12x12): KAPALI"
		p59.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		v_u_28.Text = "Hitbox normale d\195\182nd\195\188 (2x2x1)"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
	end
end)
local v_u_62 = v42("Spin-Fling (500 rad/s D\195\182nd\195\188rme): KAPALI", 33, function(p61)
	-- upvalues: (copy) v_u_14, (copy) v_u_28, (ref) v_u_11
	v_u_14.SpinFling = not v_u_14.SpinFling
	if v_u_14.SpinFling then
		p61.Text = "Spin-Fling: [A\195\135IK]"
		p61.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
		v_u_28.Text = "Spin-Fling aktif (A\195\167\196\177sal h\196\177z tavan)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		p61.Text = "Spin-Fling (500 rad/s D\195\182nd\195\188rme): KAPALI"
		p61.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		if v_u_11 then
			v_u_11.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end
		v_u_28.Text = "Spin-Fling kapat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
	end
end)
v42("Par\195\167a Sil (Godmode / Reanimate Sim\195\188lasyonu)", 34, function()
	-- upvalues: (ref) v_u_9, (copy) v_u_28
	if v_u_9 then
		local v63 = v_u_9:FindFirstChild("Head")
		if v63 then
			v63:Destroy()
			v_u_28.Text = "Head par\195\167as\196\177 canl\196\177yken silindi (AC Yakalamal\196\177!)"
			v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
			return
		end
		v_u_28.Text = "Karakterde Head bulunamad\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Multi-Tool Ku\197\159anma (Birden Fazla E\197\159ya)", 35, function()
	-- upvalues: (ref) v_u_9, (copy) v_u_7, (copy) v_u_28
	if v_u_9 and v_u_7.Backpack then
		local v64 = v_u_7.Backpack:GetChildren()
		local v65 = 0
		for _, v66 in ipairs(v64) do
			if not v66:IsA("Tool") then
				continue
			end
			v66.Parent = v_u_9
			v65 = v65 + 1
		end
		if v65 > 1 then
			v_u_28.Text = ("%d adet e\197\159ya ayn\196\177 anda ku\197\159and\196\177 (AC Yakalamal\196\177!)"):format(v65)
			v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
			return
		end
		local v67 = Instance.new("Tool")
		v67.Name = "TestTool1"
		v67.Parent = v_u_9
		local v68 = Instance.new("Tool")
		v68.Name = "TestTool2"
		v68.Parent = v_u_9
		v_u_28.Text = "2 adet sahte Tool olu\197\159turulup ku\197\159and\196\177 (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v35("ARA\195\135 (A-CHASSIS / VEHICLE) TESTS", 40)
v42("Ara\195\167 H\196\177z Hilesi: 250 Stud/s F\196\177rlat", 41, function()
	-- upvalues: (ref) v_u_10, (copy) v_u_28
	local v69 = v_u_10
	if v69 then
		v69 = v_u_10.SeatPart
	end
	if v69 and v69.AssemblyRootPart then
		v69.AssemblyRootPart.AssemblyLinearVelocity = v69.AssemblyRootPart.CFrame.LookVector * 250
		v_u_28.Text = "Ara\195\167 250 stud/s h\196\177zla f\196\177rlat\196\177ld\196\177 (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		v_u_28.Text = "Bir ara\195\167 koltu\196\159una (Seat) oturmal\196\177s\196\177n\196\177z!"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Ara\195\167 Fling / Spin: 400 rad/s D\195\182nd\195\188r", 42, function()
	-- upvalues: (ref) v_u_10, (copy) v_u_28
	local v70 = v_u_10
	if v70 then
		v70 = v_u_10.SeatPart
	end
	if v70 and v70.AssemblyRootPart then
		v70.AssemblyRootPart.AssemblyAngularVelocity = Vector3.new(0, 400, 0)
		v_u_28.Text = "Ara\195\167 400 rad/s a\195\167\196\177sal h\196\177zla d\195\182nd\195\188r\195\188ld\195\188 (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		v_u_28.Text = "Bir ara\195\167 koltu\196\159una (Seat) oturmal\196\177s\196\177n\196\177z!"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
local v_u_73 = v42("Ara\195\167 U\195\167urma (Vehicle Fly): KAPALI", 43, function(p71)
	-- upvalues: (copy) v_u_14, (ref) v_u_10, (copy) v_u_28, (ref) v_u_17
	v_u_14.VehicleFly = not v_u_14.VehicleFly
	local v72 = v_u_10
	if v72 then
		v72 = v_u_10.SeatPart
	end
	if v72 then
		v72 = v72.AssemblyRootPart
	end
	if v_u_14.VehicleFly then
		if v72 then
			if v_u_17 then
				v_u_17:Destroy()
			end
			v_u_17 = Instance.new("BodyVelocity")
			v_u_17.Name = "SideeyeVehicleFlyBV"
			v_u_17.Velocity = Vector3.new(0, 45, 0)
			v_u_17.MaxForce = Vector3.new(10000000, 10000000, 10000000)
			v_u_17.Parent = v72
			p71.Text = "Ara\195\167 U\195\167urma: [A\195\135IK (45 stud/s)]"
			p71.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
			v_u_28.Text = "Ara\195\167 yukar\196\177 do\196\159ru u\195\167uruluyor (AC Yakalamal\196\177!)"
			v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
		else
			v_u_14.VehicleFly = false
			v_u_28.Text = "\195\150nce bir araca oturmal\196\177s\196\177n\196\177z!"
			v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
		end
	else
		if v_u_17 then
			v_u_17:Destroy()
			v_u_17 = nil
		end
		p71.Text = "Ara\195\167 U\195\167urma (Vehicle Fly): KAPALI"
		p71.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
		v_u_28.Text = "Ara\195\167 u\195\167u\197\159u kapat\196\177ld\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
		return
	end
end)
v35("A\196\158 VE EXPLOIT S\196\176M\195\156LASYONU", 50)
v42("Remote Flood (Saniyede 150 \195\135a\196\159r\196\177)", 51, function()
	-- upvalues: (copy) v_u_5, (copy) v_u_28
	local v_u_74 = v_u_5:FindFirstChildWhichIsA("RemoteEvent", true)
	if v_u_74 then
		for _ = 1, 150 do
			task.spawn(function()
				-- upvalues: (copy) v_u_74
				v_u_74:FireServer("_sdyFloodTest", os.clock())
			end)
		end
		v_u_28.Text = "150 adet RemoteEvent \195\167a\196\159r\196\177s\196\177 spamland\196\177 (RateLimit)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		v_u_28.Text = "Haritada RemoteEvent bulunamad\196\177"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Honeypot A\196\159 Tuza\196\159\196\177n\196\177 Tetikle", 52, function()
	-- upvalues: (copy) v_u_5, (copy) v_u_28
	local v75 = v_u_5:FindFirstChild("AC6_FE_Sounds")
	if v75 and v75:IsA("RemoteEvent") then
		v75:FireServer("HoneypotTriggerTest")
		v_u_28.Text = "Honeypot RemoteEvent tetiklendi (AC Crash/Kick atmal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	else
		local v76 = Instance.new("RemoteEvent")
		v76.Name = "AC6_FE_Sounds"
		v76.Parent = v_u_5
		v76:FireServer("HoneypotTriggerTest")
		v_u_28.Text = "Honeypot sahte olarak tetiklendi (AC Yakalamal\196\177!)"
		v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	end
end)
v42("Dex Explorer Aray\195\188z\195\188 Sim\195\188lasyonu", 53, function()
	-- upvalues: (copy) v_u_7, (copy) v_u_28
	local v77 = Instance.new("ScreenGui")
	v77.Name = "Dex"
	v77.ResetOnSpawn = false
	v77.Parent = v_u_7:WaitForChild("PlayerGui")
	local v78 = Instance.new("TextLabel")
	v78.Name = "Title"
	v78.Text = "Dex Explorer V4"
	v78.Parent = v77
	v_u_28.Text = "Dex Explorer aray\195\188z\195\188 sim\195\188le edildi (AC Yakalamal\196\177!)"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
v42("Infinite Yield Aray\195\188z\195\188 Sim\195\188lasyonu", 54, function()
	-- upvalues: (copy) v_u_7, (copy) v_u_28
	local v79 = Instance.new("ScreenGui")
	v79.Name = "Holder"
	v79.ResetOnSpawn = false
	v79.Parent = v_u_7:WaitForChild("PlayerGui")
	local v80 = Instance.new("TextLabel")
	v80.Name = "Title"
	v80.Text = "Infinite Yield FE"
	v80.Parent = v79
	local v81 = Instance.new("TextBox")
	v81.Name = "Cmdbar"
	v81.PlaceholderText = "Command Bar (;)"
	v81.Parent = v79
	v_u_28.Text = "Infinite Yield aray\195\188z\195\188 sim\195\188le edildi (AC Yakalamal\196\177!)"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
v42("SaveInstance / Harita Kopyalama Sim\195\188lasyonu", 55, function()
	-- upvalues: (copy) v_u_4, (copy) v_u_28
	function _G.saveinstance() end
	local v_u_82 = Instance.new("Folder")
	v_u_82.Name = "SaveInstanceDumpTest"
	v_u_82.Parent = v_u_4
	for v83 = 1, 2500 do
		local v84 = Instance.new("Part")
		v84.Name = "DumpPart_" .. tostring(v83)
		v84.Size = Vector3.new(0.2, 0.2, 0.2)
		v84.Parent = v_u_82
	end
	v_u_28.Text = "SaveInstance sim\195\188le edildi (AC Crash atmal\196\177!)"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	task.delay(3, function()
		-- upvalues: (copy) v_u_82
		v_u_82:Destroy()
	end)
end)
v42("Crash Mod\195\188l\195\188n\195\188 Canl\196\177 Tetikle (Client Freeze/OOM)", 56, function()
	-- upvalues: (copy) v_u_28, (copy) v_u_6
	v_u_28.Text = "Crash mod\195\188l\195\188 tetiklendi! \196\176stemci donduruluyor..."
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
	local v85 = require
	local v86 = v_u_6.Sideeye_ReplicatedFirst.Modules.f4
	local v87, v88 = pcall(v85, v86)
	if v87 and v88 then
		local v89 = v88.execute
		if type(v89) == "function" then
			task.spawn(v88.execute, "Manual Test")
		end
	end
end)
v35("S\196\176STEM VE CEZA \195\150N\196\176ZLEME", 60)
v42("Tespit Ekran\196\177n\196\177 G\195\182ster (Canl\196\177 \195\150nizleme)", 61, function()
	-- upvalues: (copy) v_u_6, (copy) v_u_28
	local v90 = require
	local v91 = v_u_6.Sideeye_ReplicatedFirst.Modules.m8
	local v92, v93 = pcall(v90, v91)
	if v92 and v93 then
		local v94 = v93.show
		if type(v94) == "function" then
			v93.show({
				["Text"] = "Sideeye see you...",
				["Duration"] = 2,
				["Force"] = true
			})
			v_u_28.Text = "Tespit ekran\196\177 canl\196\177 g\195\182steriliyor..."
			v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
			return
		end
	end
	v_u_28.Text = "Tespit ekran\196\177 mod\195\188l\195\188 y\195\188klenemedi"
	v_u_28.TextColor3 = Color3.fromRGB(255, 90, 90) or Color3.fromRGB(56, 189, 248)
end)
v42("T\195\188m Ayarlar\196\177 Normale D\195\182nd\195\188r (Reset All)", 62, function()
	-- upvalues: (copy) v_u_14, (ref) v_u_15, (ref) v_u_16, (ref) v_u_10, (ref) v_u_17, (ref) v_u_11, (ref) v_u_50, (ref) v_u_52, (ref) v_u_54, (ref) v_u_58, (ref) v_u_60, (ref) v_u_62, (ref) v_u_73, (copy) v_u_28
	v_u_14.Fly = false
	if v_u_15 then
		v_u_15:Destroy()
		v_u_15 = nil
	end
	if v_u_16 then
		v_u_16:Destroy()
		v_u_16 = nil
	end
	if v_u_10 then
		v_u_10.PlatformStand = false
	end
	v_u_14.Fly = false
	v_u_14.SwimFly = false
	v_u_14.NoClip = false
	v_u_14.InfJump = false
	v_u_14.Speed = 16
	v_u_14.HitboxExpanded = false
	v_u_14.SpinFling = false
	v_u_14.VehicleFly = false
	if v_u_17 then
		v_u_17:Destroy()
		v_u_17 = nil
	end
	if v_u_10 then
		v_u_10.WalkSpeed = 16
		v_u_10.JumpPower = 50
		v_u_10.PlatformStand = false
	end
	if v_u_11 then
		v_u_11.Size = Vector3.new(2, 2, 1)
		v_u_11.Transparency = 1
		v_u_11.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		v_u_11.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	end
	v_u_50.Text = "U\195\167ma (Standart BodyVelocity): KAPALI"
	v_u_50.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_52.Text = "Swim Fly (Havada Y\195\188zme): KAPALI"
	v_u_52.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_54.Text = "NoClip (Duvarlardan Ge\195\167me): KAPALI"
	v_u_54.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_58.Text = "Infinite Jump (Sonsuz Z\196\177plama): KAPALI"
	v_u_58.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_60.Text = "Hitbox Geni\197\159let (12x12x12): KAPALI"
	v_u_60.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_62.Text = "Spin-Fling (500 rad/s D\195\182nd\195\188rme): KAPALI"
	v_u_62.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_73.Text = "Ara\195\167 U\195\167urma (Vehicle Fly): KAPALI"
	v_u_73.BackgroundColor3 = Color3.fromRGB(22, 26, 36)
	v_u_28.Text = "T\195\188m de\196\159erler varsay\196\177lana s\196\177f\196\177rland\196\177."
	v_u_28.TextColor3 = Color3.fromRGB(56, 189, 248)
end)
v2.Stepped:Connect(function()
	-- upvalues: (copy) v_u_14, (ref) v_u_9
	if v_u_14.NoClip and v_u_9 then
		for _, v95 in ipairs(v_u_9:GetDescendants()) do
			if not (v95:IsA("BasePart") and v95.CanCollide) then
				continue
			end
			v95.CanCollide = false
		end
	end
end)
v2.Heartbeat:Connect(function()
	-- upvalues: (copy) v_u_14, (ref) v_u_10, (ref) v_u_11
	if v_u_14.SwimFly and v_u_10 then
		v_u_10:ChangeState(Enum.HumanoidStateType.Swimming)
	end
	if v_u_14.SpinFling and v_u_11 then
		v_u_11.AssemblyAngularVelocity = Vector3.new(0, 500, 0)
	end
end)
v2.RenderStepped:Connect(function()
	-- upvalues: (copy) v_u_14, (ref) v_u_11, (ref) v_u_15, (ref) v_u_16, (copy) v_u_3, (copy) v_u_8
	if v_u_14.Fly and (v_u_11 and (v_u_15 and v_u_16)) then
		local v96 = Vector3.new(0, 0, 0)
		if v_u_3:IsKeyDown(Enum.KeyCode.W) then
			v96 = v96 + v_u_8.CFrame.LookVector
		end
		if v_u_3:IsKeyDown(Enum.KeyCode.S) then
			v96 = v96 - v_u_8.CFrame.LookVector
		end
		if v_u_3:IsKeyDown(Enum.KeyCode.A) then
			v96 = v96 - v_u_8.CFrame.RightVector
		end
		if v_u_3:IsKeyDown(Enum.KeyCode.D) then
			v96 = v96 + v_u_8.CFrame.RightVector
		end
		if v_u_3:IsKeyDown(Enum.KeyCode.Space) then
			v96 = v96 + Vector3.new(0, 1, 0)
		end
		if v_u_3:IsKeyDown(Enum.KeyCode.LeftShift) then
			v96 = v96 - Vector3.new(0, 1, 0)
		end
		if v96.Magnitude > 0 then
			v_u_15.Velocity = v96.Unit * 55
		else
			v_u_15.Velocity = Vector3.new(0, 0, 0)
		end
		v_u_16.CFrame = v_u_8.CFrame
	end
end)
v_u_3.JumpRequest:Connect(function()
	-- upvalues: (copy) v_u_14, (ref) v_u_10
	if v_u_14.InfJump and v_u_10 then
		v_u_10:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)
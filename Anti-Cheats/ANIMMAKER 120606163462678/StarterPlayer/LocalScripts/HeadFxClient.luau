-- Path: StarterPlayer.StarterPlayerScripts.HeadFxClient
local v1 = game:GetService("Players")
local v2 = game:GetService("RunService")
local v_u_3 = game:GetService("CollectionService")
local v_u_4 = v1.LocalPlayer
local v_u_5 = {}
local function v_u_13(p6, p7) -- name: decoyFor
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	local v8 = p6:FindFirstChild(p7)
	if v8 and (v8:IsA("BasePart") and not p6:FindFirstChild(p7 .. "Fx")) then
		local v9 = Instance.new("Part")
		local v10 = v8.Size
		v9.Name = p7
		v9.Size = v10
		v9.Transparency = 1
		v9.Anchored = true
		v9.CanCollide = false
		v9.CanTouch = false
		v9.CanQuery = false
		v9.CastShadow = false
		v9.CFrame = v8.CFrame - Vector3.new(0, 20, 0)
		v9:SetAttribute("Accent", true)
		v9.Parent = p6
		v_u_3:AddTag(v9, "Accent")
		local v11 = Instance.new("BoolValue")
		v11.Name = p7 .. "Fx"
		v11.Parent = p6
		v8.Parent = nil
		v8.Parent = p6
		local v12 = v_u_5
		table.insert(v12, {
			["real"] = v8,
			["fake"] = v9
		})
	end
end
local function v_u_15(p14) -- name: onCharacter
	-- upvalues: (copy) v_u_13
	p14:WaitForChild("Head", 10)
	p14:WaitForChild("HumanoidRootPart", 10)
	task.wait(1)
	v_u_13(p14, "Head")
	v_u_13(p14, "HumanoidRootPart")
end
v1.PlayerAdded:Connect(function(p16) -- name: onPlayer
	-- upvalues: (copy) v_u_4, (copy) v_u_15
	if p16 ~= v_u_4 then
		p16.CharacterAdded:Connect(v_u_15)
		if p16.Character then
			task.spawn(v_u_15, p16.Character)
		end
	end
end)
for _, v17 in v1:GetPlayers() do
	if v17 == v_u_4 then
		continue
	end
	v17.CharacterAdded:Connect(v_u_15)
	if not v17.Character then
		continue
	end
	task.spawn(v_u_15, v17.Character)
end
v2.RenderStepped:Connect(function()
	-- upvalues: (copy) v_u_5
	for v18 = #v_u_5, 1, -1 do
		local v19 = v_u_5[v18]
		if v19.real.Parent and v19.fake.Parent then
			v19.fake.CFrame = v19.real.CFrame - Vector3.new(0, 20, 0)
		else
			table.remove(v_u_5, v18)
		end
	end
end)
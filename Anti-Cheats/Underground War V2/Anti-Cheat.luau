-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-12 03:57:59
-- Luau version 6, Types version 3
-- Time taken: 0.006368 seconds

local SelfReport_upvr = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild("Remote"):WaitForChild("SelfReport")
local LocalPlayer_upvr = game:GetService("Players").LocalPlayer
local Character_upvr = LocalPlayer_upvr.Character
if not Character_upvr then
	Character_upvr = LocalPlayer_upvr.CharacterAdded:Wait()
end
local Humanoid_upvr = Character_upvr:WaitForChild("Humanoid")
local L_AntiCheat = Character_upvr:WaitForChild("L_AntiCheat")
local clone_upvr = L_AntiCheat:Clone()
L_AntiCheat:Destroy()
local function _(arg1, arg2) -- Line 27, Named "randomWait"
	task.wait(math.random(arg1 * 100, arg2 * 100) / 100)
end
local var7_upvw = false
local function explodeYourself_upvr(arg1) -- Line 32, Named "explodeYourself"
	--[[ Upvalues[4]:
		[1]: var7_upvw (read and write)
		[2]: LocalPlayer_upvr (readonly)
		[3]: Character_upvr (readonly)
		[4]: Humanoid_upvr (readonly)
	]]
	if var7_upvw then
	else
		var7_upvw = true
		if not arg1 then
			task.wait(math.random(100, 300) / 100)
		end
		require(game.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("M_Notifier")):SendNotification(LocalPlayer_upvr, "The server has detected suspicious activity from your client.", Color3.new(1, 0.835294, 0), 8)
		local Sound = Instance.new("Sound")
		Sound.SoundId = "rbxasset://sounds/collide.wav"
		Sound.Parent = Character_upvr
		Sound:Play()
		Character_upvr:BreakJoints()
		Humanoid_upvr:TakeDamage(100)
		Humanoid_upvr.Health = 0
		local Explosion = Instance.new("Explosion")
		Explosion.BlastPressure = 100
		Explosion.BlastRadius = 100
		Explosion.ExplosionType = Enum.ExplosionType.NoCraters
		Explosion.Position = Character_upvr.HumanoidRootPart.Position
		Explosion.Parent = workspace
		game.Debris:AddItem(Explosion, 5)
	end
end
local function _(arg1) -- Line 59, Named "setupDecoyDisabledEvent"
	--[[ Upvalues[1]:
		[1]: SelfReport_upvr (readonly)
	]]
	if not arg1.Disabled then
	else
		SelfReport_upvr:FireServer("DecoyDisabled")
		task.wait(math.random(30, 100) / 100)
		arg1.Disabled = false
	end
end
local function setupDecoy_upvr(arg1) -- Line 69, Named "setupDecoy"
	--[[ Upvalues[4]:
		[1]: Character_upvr (readonly)
		[2]: SelfReport_upvr (readonly)
		[3]: clone_upvr (readonly)
		[4]: setupDecoy_upvr (readonly)
	]]
	arg1.Parent = Character_upvr
	arg1.AncestryChanged:Connect(function() -- Line 72
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: Character_upvr (copied, readonly)
		]]
		task.wait(math.random(30, 100) / 100)
		arg1.Parent = Character_upvr
	end)
	arg1:GetPropertyChangedSignal("Disabled"):Connect(function() -- Line 76
		--[[ Upvalues[2]:
			[1]: arg1 (readonly)
			[2]: SelfReport_upvr (copied, readonly)
		]]
		local var12 = arg1
		if not var12.Disabled then
		else
			SelfReport_upvr:FireServer("DecoyDisabled")
			task.wait(math.random(30, 100) / 100)
			var12.Disabled = false
		end
	end)
	arg1.Destroying:Connect(function() -- Line 79
		--[[ Upvalues[2]:
			[1]: clone_upvr (copied, readonly)
			[2]: setupDecoy_upvr (copied, readonly)
		]]
		task.wait(math.random(30, 100) / 100)
		setupDecoy_upvr(clone_upvr:Clone())
	end)
end
setupDecoy_upvr(clone_upvr:Clone())
if 16.1 < Humanoid_upvr.WalkSpeed then
	explodeYourself_upvr()
end
Humanoid_upvr:GetPropertyChangedSignal("WalkSpeed"):Connect(function() -- Line 89
	--[[ Upvalues[3]:
		[1]: Humanoid_upvr (readonly)
		[2]: explodeYourself_upvr (readonly)
		[3]: SelfReport_upvr (readonly)
	]]
	if 16.1 < Humanoid_upvr.WalkSpeed then
		explodeYourself_upvr()
		SelfReport_upvr:FireServer("WalkSpeed")
	end
end)
local function setupCheckLoop_upvr(arg1) -- Line 97, Named "setupCheckLoop"
	--[[ Upvalues[4]:
		[1]: Character_upvr (readonly)
		[2]: explodeYourself_upvr (readonly)
		[3]: SelfReport_upvr (readonly)
		[4]: Humanoid_upvr (readonly)
	]]
	local Handle_upvr = arg1:WaitForChild("Handle")
	local OverlapParams_new_result1_upvr = OverlapParams.new()
	OverlapParams_new_result1_upvr.FilterType = Enum.RaycastFilterType.Exclude
	local tbl = {}
	tbl[1] = arg1
	OverlapParams_new_result1_upvr.FilterDescendantsInstances = tbl
	task.spawn(function() -- Line 103
		--[[ Upvalues[6]:
			[1]: arg1 (readonly)
			[2]: Character_upvr (copied, readonly)
			[3]: Handle_upvr (readonly)
			[4]: OverlapParams_new_result1_upvr (readonly)
			[5]: explodeYourself_upvr (copied, readonly)
			[6]: SelfReport_upvr (copied, readonly)
		]]
		while task.wait(1) do
			if arg1.Parent == Character_upvr then
				for _, v in pairs(workspace:GetPartsInPart(Handle_upvr, OverlapParams_new_result1_upvr)) do
					if v.Name == "HumanoidRootPart" and v:IsA("Part") and 3.7 < (Handle_upvr.Position - v.Position).Magnitude then
						explodeYourself_upvr(true)
						SelfReport_upvr:FireServer("SwordReach")
					end
				end
			end
		end
	end)
	local var28
	local _
	local var30_upvw = false
	Humanoid_upvr.Died:Connect(function() -- Line 125
		--[[ Upvalues[1]:
			[1]: var30_upvw (read and write)
		]]
		var30_upvw = true
	end)
	while task.wait(0.1) do
		if var30_upvw then return end
		if arg1.Parent == Character_upvr then
			for _, v_2 in pairs(workspace:GetPartsInPart(Handle_upvr, OverlapParams_new_result1_upvr)) do
				if v_2.Name == "HumanoidRootPart" and v_2:IsA("Part") then
					if not var28 then
					elseif v_2 ~= v_2 then
						-- KONSTANTERROR: Expression was reused, decompilation is incorrect
						local var35 = os.clock() - os.clock()
						local var36 = var35 * 16.1
						if 0.5 < var35 then
							var36 = 5
						else
							var36 = 10
						end
						if var36 + 7.4 + var36 < (Vector2.new(v_2.Position.X, v_2.Position.Z) - Vector2.new(v_2.Position.X, v_2.Position.Z)).Magnitude then
							explodeYourself_upvr()
							SelfReport_upvr:FireServer("FastKilling")
						end
					end
				end
			end
		end
	end
end
local var38_upvw = false
Character_upvr.ChildAdded:Connect(function(arg1) -- Line 182
	--[[ Upvalues[2]:
		[1]: var38_upvw (read and write)
		[2]: setupCheckLoop_upvr (readonly)
	]]
	if not var38_upvw and arg1:IsA("Tool") and arg1.Name == "Sword" then
		var38_upvw = true
		setupCheckLoop_upvr(arg1)
	end
end)

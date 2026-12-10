-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-16 06:42:00
-- Luau version 6, Types version 3
-- Time taken: 0.008625 seconds

local SelfReport_upvr = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild("Remote"):WaitForChild("SelfReport")
local LocalPlayer_upvr = game:GetService("Players").LocalPlayer
local var3_upvw = false
local var4_upvw = 0
local var5_upvw = 0
local tbl_upvr = {
	WalkSpeed = nil;
	Died = nil;
}
local function explodeYourself_upvr(arg1) -- Line 28, Named "explodeYourself"
	--[[ Upvalues[2]:
		[1]: var3_upvw (read and write)
		[2]: LocalPlayer_upvr (readonly)
	]]
	if not var3_upvw then
	else
		require(game.ReplicatedStorage:WaitForChild("Modules"):WaitForChild("M_Notifier")):SendNotification(LocalPlayer_upvr, "The server has detected suspicious activity from your client.", Color3.new(1, 0.835294, 0), 8)
		local Sound = Instance.new("Sound")
		Sound.SoundId = "rbxasset://sounds/collide.wav"
		game:GetService("SoundService"):PlayLocalSound(Sound)
		local Humanoid_2 = arg1:WaitForChild("Humanoid")
		arg1:BreakJoints()
		Humanoid_2:TakeDamage(100)
		Humanoid_2.Health = 0
		local Explosion = Instance.new("Explosion")
		Explosion.BlastPressure = 100
		Explosion.BlastRadius = 100
		Explosion.DestroyJointRadiusPercent = 0
		Explosion.ExplosionType = Enum.ExplosionType.NoCraters
		Explosion.Position = arg1.HumanoidRootPart.Position
		Explosion.Parent = workspace
		game.Debris:AddItem(Explosion, 5)
	end
end
local function _(arg1) -- Line 55, Named "selfReport"
	--[[ Upvalues[2]:
		[1]: var5_upvw (read and write)
		[2]: SelfReport_upvr (readonly)
	]]
	var5_upvw += 1
	if 2 <= var5_upvw then
		SelfReport_upvr:FireServer("KickMe")
	else
		SelfReport_upvr:FireServer(arg1)
	end
end
local function createDecoyAntiCheat_upvr() -- Line 66, Named "createDecoyAntiCheat"
	--[[ Upvalues[1]:
		[1]: createDecoyAntiCheat_upvr (readonly)
	]]
	local LocalScript_upvr = Instance.new("LocalScript")
	LocalScript_upvr.Name = "AntiCheatV2"
	LocalScript_upvr.Parent = workspace:WaitForChild("AntiCheat")
	LocalScript_upvr:GetPropertyChangedSignal("Disabled"):Connect(function() -- Line 70
		--[[ Upvalues[1]:
			[1]: LocalScript_upvr (readonly)
		]]
		LocalScript_upvr.Disabled = false
	end)
	LocalScript_upvr.Destroying:Connect(function() -- Line 73
		--[[ Upvalues[1]:
			[1]: createDecoyAntiCheat_upvr (copied, readonly)
		]]
		createDecoyAntiCheat_upvr()
	end)
end
createDecoyAntiCheat_upvr()
;(function() -- Line 81, Named "setRandomRemoteEventName"
	--[[ Upvalues[1]:
		[1]: SelfReport_upvr (readonly)
	]]
	local children = game.ReplicatedStorage:WaitForChild("Events"):WaitForChild("Remote"):GetChildren()
	SelfReport_upvr.Name = children[math.random(1, #children)].Name.."Request"
	local RemoteEvent = Instance.new("RemoteEvent")
	RemoteEvent.Name = "SelfReport"
	RemoteEvent.Parent = game.ReplicatedStorage.Events.Remote
end)()
local function setupWaklSpeedCheck_upvr(arg1, arg2) -- Line 93, Named "setupWaklSpeedCheck"
	--[[ Upvalues[3]:
		[1]: tbl_upvr (readonly)
		[2]: var5_upvw (read and write)
		[3]: SelfReport_upvr (readonly)
	]]
	tbl_upvr.WalkSpeed = arg2:GetPropertyChangedSignal("WalkSpeed"):Connect(function() -- Line 94
		--[[ Upvalues[3]:
			[1]: arg2 (readonly)
			[2]: var5_upvw (copied, read and write)
			[3]: SelfReport_upvr (copied, readonly)
		]]
		if 16.1 < arg2.WalkSpeed then
			arg2.WalkSpeed = 16
			var5_upvw += 1
			if 2 <= var5_upvw then
				SelfReport_upvr:FireServer("KickMe")
				return
			end
			SelfReport_upvr:FireServer("WalkSpeed")
		end
	end)
	if 16.1 < arg2.WalkSpeed then
		arg2.WalkSpeed = 16
		var5_upvw += 1
		if 2 <= var5_upvw then
			SelfReport_upvr:FireServer("KickMe")
			return
		end
		SelfReport_upvr:FireServer("WalkSpeed")
	end
end
local function setupSwordCheck_upvr(arg1, arg2) -- Line 108, Named "setupSwordCheck"
	--[[ Upvalues[6]:
		[1]: LocalPlayer_upvr (readonly)
		[2]: var4_upvw (read and write)
		[3]: var3_upvw (read and write)
		[4]: var5_upvw (read and write)
		[5]: SelfReport_upvr (readonly)
		[6]: explodeYourself_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	if not arg1:FindFirstChild("Sword") then
	end
	if not LocalPlayer_upvr.Backpack:FindFirstChild("Sword") then
		repeat
			task.wait(0.1)
			local Sword = arg1:FindFirstChild("Sword")
			if arg2 ~= var4_upvw then return end
		until Sword
	end
	local Handle = Sword:WaitForChild("Handle")
	local OverlapParams_new_result1 = OverlapParams.new()
	OverlapParams_new_result1.FilterType = Enum.RaycastFilterType.Exclude
	local tbl = {}
	tbl[1] = arg1
	OverlapParams_new_result1.FilterDescendantsInstances = tbl
	local var28
	local _
	while task.wait(0.1) and arg2 == var4_upvw do
		if var3_upvw and Sword.Parent == arg1 then
			for _, v in pairs(workspace:GetPartsInPart(Handle, OverlapParams_new_result1)) do
				if v.Name == "HumanoidRootPart" then
					if (0 + 1) % 10 == 0 and 3.7 < (Handle.Position - v.Position).Magnitude then
						var5_upvw += 1
						if 2 <= var5_upvw then
							SelfReport_upvr:FireServer("KickMe")
						else
							SelfReport_upvr:FireServer("SwordReach")
						end
						explodeYourself_upvr(arg1)
					elseif not var28 then
					elseif v ~= v then
						-- KONSTANTERROR: Expression was reused, decompilation is incorrect
						local var33 = os.clock() - os.clock()
						local var34 = var33 * 16.1
						if 0.5 < var33 then
							var34 = 5
						else
							var34 = 10
						end
						if var34 + 7.4 + var34 < (Vector2.new(v.Position.X, v.Position.Z) - Vector2.new(v.Position.X, v.Position.Z)).Magnitude then
							var5_upvw += 1
							if 2 <= var5_upvw then
								SelfReport_upvr:FireServer("KickMe")
							else
								SelfReport_upvr:FireServer("FastKilling")
							end
							explodeYourself_upvr(arg1)
						end
					end
				end
			end
		end
	end
end
LocalPlayer_upvr.CharacterAdded:Connect(function(arg1) -- Line 194, Named "onCharacterAdded"
	--[[ Upvalues[5]:
		[1]: var3_upvw (read and write)
		[2]: tbl_upvr (readonly)
		[3]: setupWaklSpeedCheck_upvr (readonly)
		[4]: var4_upvw (read and write)
		[5]: setupSwordCheck_upvr (readonly)
	]]
	var3_upvw = true
	for _, v_2 in pairs(tbl_upvr) do
		if v_2 and v_2.Connected then
			v_2:Disconnect()
		end
	end
	local Humanoid = arg1:WaitForChild("Humanoid")
	tbl_upvr.Died = Humanoid.Died:Connect(function() -- Line 202
		--[[ Upvalues[1]:
			[1]: var3_upvw (copied, read and write)
		]]
		var3_upvw = false
	end)
	setupWaklSpeedCheck_upvr(arg1, Humanoid)
	var4_upvw += 1
	setupSwordCheck_upvr(arg1, var4_upvw)
end)
return {}

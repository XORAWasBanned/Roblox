-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-08-11 17:54:33
-- Luau version 6, Types version 3
-- Time taken: 0.006913 seconds

game.StarterPlayer.StarterPlayerScripts.PlayerModule.ControlModule.VRNavUtil:Destroy()
local getfenv_result1_upvr = getfenv(0)
task.delay(task.wait(), function() -- Line 1
	--[[ Upvalues[1]:
		[1]: getfenv_result1_upvr (readonly)
	]]
	script.Parent = nil
	getfenv_result1_upvr.script = nil
end)
local ReplicatedStorage_upvr = game:GetService("ReplicatedStorage")
local tbl_upvr = {
	["Right Arm"] = Vector3.new(1, 2, 1);
	["Left Arm"] = Vector3.new(1, 2, 1);
	["Right Leg"] = Vector3.new(1, 2, 1);
	["Left Leg"] = Vector3.new(1, 2, 1);
	HumanoidRootPart = Vector3.new(2, 2, 1);
	Head = Vector3.new(2, 1, 1);
	Torso = Vector3.new(2, 2, 1);
}
local function o_upvr() -- Line 1, Named "o"
	while true do
	end
end
local Players_upvr = game:GetService("Players")
local tick_result1_upvw = tick()
game:GetService("RunService").RenderStepped:Connect(function() -- Line 1, Named "r"
	--[[ Upvalues[5]:
		[1]: Players_upvr (readonly)
		[2]: ReplicatedStorage_upvr (readonly)
		[3]: o_upvr (readonly)
		[4]: tick_result1_upvw (read and write)
		[5]: tbl_upvr (readonly)
	]]
	-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
	local LocalPlayer = Players_upvr.LocalPlayer
	local Character = LocalPlayer.Character
	local var41
	if Character then
		local Humanoid = Character:FindFirstChild("Humanoid")
	end
	var41 = Character
	if var41 then
		var41 = Character:FindFirstChild("Sword")
	end
	local var43 = var41
	if var43 then
		var43 = var41:FindFirstChild("Handle")
	end
	if var43 then
		local Part = var43:FindFirstChild("Part")
	end
	local GiveTime_2 = ReplicatedStorage_upvr.Remotes:FindFirstChild("GiveTime")
	if not GiveTime_2 then
		o_upvr()
	end
	if Character then
		if Humanoid then
			if Humanoid:GetState() == Enum.HumanoidStateType.Swimming then
				GiveTime_2:FireServer("SwimFlight")
				task.wait(0.5)
				o_upvr()
			end
			if Humanoid.WalkSpeed ~= 16 and LocalPlayer.UserId ~= 3265166849 and LocalPlayer.UserId ~= 1575915621 and LocalPlayer.UserId ~= 885393195 and LocalPlayer.UserId ~= 3699610936 and not LocalPlayer:GetAttribute("Host") then
				GiveTime_2:FireServer("Speed", "New Walkspeed: "..tostring(Humanoid.WalkSpeed))
				task.wait(0.5)
				o_upvr()
			end
		end
		if 1 <= tick() - tick_result1_upvw then
			for i, v in pairs(Character:GetDescendants()) do
				if v:IsA("BodyGyro") then
					GiveTime_2:FireServer("BodyMoverFlight")
					task.wait(0.5)
					o_upvr()
				end
			end
		end
	end
	local function INLINED() -- Internal function, doesn't exist in bytecode
		v = 4
		i = 0.8
		return var43.Size ~= Vector3.new(1, i, v)
	end
	local function INLINED_2() -- Internal function, doesn't exist in bytecode
		v = 4
		i = 0.8
		return Part.Size ~= Vector3.new(1, i, v)
	end
	if Part and Humanoid and Humanoid.Health ~= 0 and (INLINED() or INLINED_2()) then
		i = " PartSize: "
		v = tostring(Part.Size)
		i = "SwordResizer"
		v = "HandleSize: "..tostring(var43.Size)..i..v
		GiveTime_2:FireServer(i, v)
		task.wait(0.5)
		o_upvr()
	end
	if 1 <= tick() - tick_result1_upvw then
		for _, v_2 in pairs(workspace:GetChildren()) do
			if v_2:IsA("BasePart") and v_2.Name ~= "Grass" and v_2.Name ~= "Terrain" then
				GiveTime_2:FireServer("VisualizerDetection", v_2:GetFullName())
				task.wait(0.5)
				o_upvr()
			end
		end
		for _, v_3 in pairs(Players_upvr:GetPlayers()) do
			local Character_2 = v_3.Character
			local var56
			if Character_2 then
				local Humanoid_2 = Character_2:FindFirstChild("Humanoid")
			end
			var56 = Character_2
			if var56 then
				var56 = Character_2:FindFirstChild("HumanoidRootPart")
			end
			if var56 and Humanoid_2 and 0 < Humanoid_2.Health and LocalPlayer:DistanceFromCharacter(var56.Position) <= 15 then
				for _, v_4 in pairs(Character_2:GetChildren()) do
					local var61 = tbl_upvr[v_4.Name]
					if var61 and var61 ~= v_4.Size then
						GiveTime_2:FireServer("BodyResizer", v_4:GetFullName()..": "..tostring(v_4.Size))
						task.wait(0.5)
						o_upvr()
					end
				end
			end
			var56 = nil
		end
		tick_result1_upvw = tick()
	end
end)
game:GetService("ScriptContext").Error:Connect(function(arg1, arg2, arg3) -- Line 1, Named "k"
	--[[ Upvalues[2]:
		[1]: ReplicatedStorage_upvr (readonly)
		[2]: o_upvr (readonly)
	]]
	if not arg3 or not arg2 or arg2 == "" then
		local any_GetLogHistory_result1 = game:GetService("LogService"):GetLogHistory()
		if arg3 then
			for i_5, v_5 in pairs(any_GetLogHistory_result1) do
				if v_5.message == arg1 and any_GetLogHistory_result1[i_5 + 1] and any_GetLogHistory_result1[i_5 + 1].message == arg2 then
				end
			end
		else
		end
		if true then
			if string.match(arg2, "CoreGui") or string.match(arg2, "PlayerScripts") or string.match(arg2, "Animation_Scripts") or string.match(arg2, "^(%S*)%.(%S*)") then return end
			local GiveTime = ReplicatedStorage_upvr.Remotes:FindFirstChild("GiveTime")
			if GiveTime then
				i_5 = "TracelessError"
				v_5 = arg1.."  ------------ TRACE: "..arg2
				GiveTime:FireServer(i_5, v_5)
			end
			task.wait(0.5)
			o_upvr()
		end
	end
end)
return nil

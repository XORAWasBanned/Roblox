-- Decompiler will be improved VERY SOON!
-- Decompiled with Konstant V2.1, a fast Luau decompiler made in Luau by plusgiant5 (https://discord.gg/brNTY8nX8t)
-- Decompiled on 2025-07-11 13:25:05
-- Luau version 6, Types version 3
-- Time taken: 0.006761 seconds

-- KONSTANTWARNING: Variable analysis failed. Output will have some incorrect variable assignments
local Players_upvr = game:GetService("Players")
local Workspace = game:GetService("Workspace")
game:GetService("Chat"):RegisterChatCallback(Enum.ChatCallbackType.OnCreatingChatWindow, function() -- Line 5
	return {
		BubbleChatEnabled = true;
		ClassicChatEnabled = false;
	}
end)
_G.ClientStomps = true
if _G.Reduce_Lag == nil then
	if not Players_upvr.LocalPlayer.Character then
		Players_upvr.LocalPlayer.CharacterAdded:Wait()
	end
	_G.Reduce_Lag = false
	_G.Reduce_LagParts = {}
	local function ReduceLag_upvr(arg1) -- Line 22, Named "ReduceLag"
		--[[ Upvalues[1]:
			[1]: ReduceLag_upvr (readonly)
		]]
		if arg1:IsA("BasePart") then
			local tbl = {}
			tbl[1] = arg1
			tbl[2] = arg1.Material
			table.insert(_G.Reduce_LagParts, tbl)
		end
		for _, v in ipairs(arg1:GetChildren()) do
			ReduceLag_upvr(v)
		end
	end
	while not Workspace:FindFirstChild("MAP") do
		wait(1)
	end
	ReduceLag_upvr(Workspace.MAP)
end
ReduceLag_upvr = game:GetService("ReplicatedStorage")
local var27_upvr = ReduceLag_upvr
local a_upvr = var27_upvr:WaitForChild('a')
local LocalPlayer_upvr = Players_upvr.LocalPlayer
script.Parent = nil
local var35_upvw = false
local function _(arg1, arg2) -- Line 67, Named "Detected"
	--[[ Upvalues[4]:
		[1]: var35_upvw (read and write)
		[2]: a_upvr (readonly)
		[3]: Players_upvr (readonly)
		[4]: LocalPlayer_upvr (readonly)
	]]
	if var35_upvw then
	else
		a_upvr:FireServer(arg1)
		var35_upvw = true
		task.wait(5)
		if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
			LocalPlayer_upvr.Parent = nil
		end
	end
end
game:GetService("LogService").MessageOut:Connect(function(arg1) -- Line 81
	--[[ Upvalues[5]:
		[1]: var35_upvw (read and write)
		[2]: a_upvr (readonly)
		[3]: Players_upvr (readonly)
		[4]: LocalPlayer_upvr (readonly)
		[5]: var27_upvr (readonly)
	]]
	task.spawn(function() -- Line 82
		--[[ Upvalues[6]:
			[1]: arg1 (readonly)
			[2]: var35_upvw (copied, read and write)
			[3]: a_upvr (copied, readonly)
			[4]: Players_upvr (copied, readonly)
			[5]: LocalPlayer_upvr (copied, readonly)
			[6]: var27_upvr (copied, readonly)
		]]
		if string.find(arg1, "is not a valid member of DataModel") then
			if var35_upvw then
			else
				a_upvr:FireServer(`Service Referencing : {arg1}`)
				var35_upvw = true
				task.wait(5)
				if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
					LocalPlayer_upvr.Parent = nil
				end
			end
		end
		for i_2, v_2 in pairs(require(var27_upvr.ModuleScript).Strings) do
			if arg1:find(v_2) then
				if var35_upvw then
				else
					a_upvr:FireServer(`Execution[1]: {arg1}`)
					var35_upvw = true
					task.wait(5)
					if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
						LocalPlayer_upvr.Parent = nil
					end
				end
			end
		end
		if not arg1:find("JestGlobals") and not arg1:find("AvatarEditorPrompts") or arg1:find("string \"=\"") or arg1:find(":1:") or arg1:find("%f[%w]Line 789%f[%W]") or arg1:find("%f[%w]Line 1%f[%W]") and not arg1:find("Script has run for over") then
			i_2 = arg1
			if var35_upvw then return end
			i_2 = `Execution[2]: {i_2}`
			a_upvr:FireServer(i_2)
			var35_upvw = true
			task.wait(5)
			v_2 = LocalPlayer_upvr
			i_2 = v_2.Name
			if Players_upvr:FindFirstChild(i_2) then
				LocalPlayer_upvr.Parent = nil
			end
		end
	end)
end)
local ContentProvider_upvr = game:GetService("ContentProvider")
for i_3, v_3 in pairs({
	["Infinite Yield"] = {"5054663650", "1352543873"};
	Wuss = {"4918373417", "6885856475", "5553946656"};
	["Azure Modded"] = {"4918373417"};
	["Mobile Executors"] = {"11558444554", "13462268450"};
}) do
	for _, v_4 in ipairs(v_3) do
		task.wait(1)
		;(function(arg1, arg2) -- Line 99, Named "WaitForAsset"
			--[[ Upvalues[5]:
				[1]: ContentProvider_upvr (readonly)
				[2]: var35_upvw (read and write)
				[3]: a_upvr (readonly)
				[4]: Players_upvr (readonly)
				[5]: LocalPlayer_upvr (readonly)
			]]
			if ContentProvider_upvr:GetAssetFetchStatus(arg1) == Enum.AssetFetchStatus.Success then
				if var35_upvw then
				else
					a_upvr:FireServer(arg2)
					var35_upvw = true
					task.wait(5)
					if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
						LocalPlayer_upvr.Parent = nil
					end
				end
			end
			ContentProvider_upvr:GetAssetFetchStatusChangedSignal(arg1):Connect(function() -- Line 107
				--[[ Upvalues[7]:
					[1]: ContentProvider_upvr (copied, readonly)
					[2]: arg1 (readonly)
					[3]: arg2 (readonly)
					[4]: var35_upvw (copied, read and write)
					[5]: a_upvr (copied, readonly)
					[6]: Players_upvr (copied, readonly)
					[7]: LocalPlayer_upvr (copied, readonly)
				]]
				if ContentProvider_upvr:GetAssetFetchStatus(arg1) == Enum.AssetFetchStatus.Success then
					if var35_upvw then return end
					a_upvr:FireServer(arg2)
					var35_upvw = true
					task.wait(5)
					if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
						LocalPlayer_upvr.Parent = nil
					end
				end
			end)
			task.spawn(function() -- Line 113
				--[[ Upvalues[7]:
					[1]: ContentProvider_upvr (copied, readonly)
					[2]: arg1 (readonly)
					[3]: arg2 (readonly)
					[4]: var35_upvw (copied, read and write)
					[5]: a_upvr (copied, readonly)
					[6]: Players_upvr (copied, readonly)
					[7]: LocalPlayer_upvr (copied, readonly)
				]]
				while nil ~= Enum.AssetFetchStatus.Success do
					task.wait(120)
				end
				if var35_upvw then
				else
					a_upvr:FireServer(arg2)
					var35_upvw = true
					task.wait(5)
					if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
						LocalPlayer_upvr.Parent = nil
					end
				end
			end)
		end)(v_4, i_3)
		local _
	end
end
if not LocalPlayer_upvr.Character then
end
workspace:WaitForChild("FullyLoaded")
task.spawn(function() -- Line 136
	--[[ Upvalues[4]:
		[1]: var35_upvw (read and write)
		[2]: a_upvr (readonly)
		[3]: Players_upvr (readonly)
		[4]: LocalPlayer_upvr (readonly)
	]]
	local function _(arg1) -- Line 137
		return select(2, xpcall(arg1, function() -- Line 138
			return debug.info(2, 'f')
		end))
	end
	local selected = select(2, xpcall(function() -- Line 141
		return game.____
	end, function() -- Line 138
		return debug.info(2, 'f')
	end))
	while task.wait(15) do
		if select(2, pcall(selected)) == select(2, pcall(selected, nil)) then
			if var35_upvw then
			else
				a_upvr:FireServer("Index hooking")
				var35_upvw = true
				task.wait(5)
				if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
					LocalPlayer_upvr.Parent = nil
				end
			end
		end
		if select(2, xpcall(function() -- Line 142
			game:____()
		end, function() -- Line 138
			return debug.info(2, 'f')
		end)) ~= select(2, xpcall(function() -- Line 148
			game:____()
		end, function() -- Line 138
			return debug.info(2, 'f')
		end)) then
			if var35_upvw then
			else
				a_upvr:FireServer("Namecall hooking")
				var35_upvw = true
				task.wait(5)
				if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
					LocalPlayer_upvr.Parent = nil
				end
			end
		end
	end
end)
task.spawn(function() -- Line 155
	--[[ Upvalues[4]:
		[1]: var35_upvw (read and write)
		[2]: a_upvr (readonly)
		[3]: Players_upvr (readonly)
		[4]: LocalPlayer_upvr (readonly)
	]]
	while true do
		local setmetatable_result1 = setmetatable({game.CoreGui, {}}, {
			__mode = "kv";
		})
		repeat
			task.wait()
		until not setmetatable_result1[2]
		task.wait(3)
		if setmetatable_result1[1] then
			if var35_upvw then
			else
				a_upvr:FireServer("CoreGui Tampering")
				var35_upvw = true
				task.wait(5)
				if Players_upvr:FindFirstChild(LocalPlayer_upvr.Name) then
					LocalPlayer_upvr.Parent = nil
				end
			end
		end
	end
end)

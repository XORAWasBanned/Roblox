-- Path: StarterPlayer.StarterPlayerScripts.WrdIconClient
local v_u_1 = game:GetService("ContentProvider")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = v2:WaitForChild("ExecGuardReport", 30)
local v_u_4 = v2:FindFirstChild("ExecGuardTrace")
local v_u_5 = os.clock()
local v_u_6 = false
local function v_u_12(p7) -- name: hit
	-- upvalues: (ref) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_3
	if not v_u_6 then
		v_u_6 = true
		local v_u_8 = string.format("v2 WrdIcon: JJSploit attach icon fetched (%s, %.1f s after start)", p7, os.clock() - v_u_5)
		local function v9()
			-- upvalues: (ref) v_u_4, (copy) v_u_8
			if v_u_4 then
				v_u_4:FireServer(v_u_8)
			end
		end
		pcall(v9)
		task.spawn(function()
			-- upvalues: (ref) v_u_3, (copy) v_u_8
			for v_u_10 = 1, 10 do
				local function v11()
					-- upvalues: (ref) v_u_3, (ref) v_u_8, (copy) v_u_10
					if v_u_3 then
						v_u_3:FireServer(v_u_8 .. (" (send %*)"):format(v_u_10))
					end
				end
				pcall(v11)
				task.wait(2)
			end
		end)
	end
end
local v13, v14 = pcall(function()
	-- upvalues: (copy) v_u_1
	return v_u_1:GetAssetFetchStatus("rbxassetid://110161424802201")
end)
if ((not v13 or typeof(v14) ~= "EnumItem") and "None" or v14.Name) == "Success" then
	v_u_12("already loaded at join")
end
local v15, v16 = pcall(function()
	-- upvalues: (copy) v_u_1
	return v_u_1:GetAssetFetchStatusChangedSignal("rbxassetid://110161424802201")
end)
if v15 and typeof(v16) == "RBXScriptSignal" then
	v16:Connect(function(p17)
		-- upvalues: (copy) v_u_12
		if typeof(p17) == "EnumItem" and p17.Name == "Success" then
			v_u_12("loaded now")
		end
	end)
end
while not v_u_6 do
	task.wait(1)
	local v18, v19 = pcall(function()
		-- upvalues: (copy) v_u_1
		return v_u_1:GetAssetFetchStatus("rbxassetid://110161424802201")
	end)
	if ((not v18 or typeof(v19) ~= "EnumItem") and "None" or v19.Name) ~= "Success" then
		continue
	end
	v_u_12("poll")
end
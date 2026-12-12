-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.f4
local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Workspace")
local v4 = {}
local v_u_5 = false
function v4.execute(_) -- name: execute
	-- upvalues: (ref) v_u_5, (copy) v_u_1, (copy) v_u_3, (copy) v_u_2
	if v_u_5 then
		return
	else
		v_u_5 = true
		local function v10()
			-- upvalues: (ref) v_u_1, (ref) v_u_3
			local v6 = v_u_1.LocalPlayer
			if v6 then
				v6 = v6:FindFirstChildOfClass("PlayerGui")
			end
			if v6 then
				local v7 = Instance.new("ScreenGui")
				v7.Name = "SideeyeFatalFreeze"
				v7.DisplayOrder = 2147483647
				v7.IgnoreGuiInset = true
				v7.ResetOnSpawn = false
				local v8 = Instance.new("Frame")
				v8.Size = UDim2.new(1, 0, 1, 0)
				v8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
				v8.Active = true
				v8.Parent = v7
				v7.Parent = v6
			end
			local v9 = v_u_3.CurrentCamera
			if v9 then
				v9:Destroy()
			end
		end
		pcall(v10)
		v_u_2.RenderStepped:Connect(function()
			while true do

			end
		end)
		local function v11()
			-- upvalues: (ref) v_u_2
			v_u_2.PreRender:Connect(function()
				while true do

				end
			end)
		end
		pcall(v11)
		task.spawn(function()
			local v12 = {}
			while true do
				local v13 = table.create
				table.insert(v12, v13(10000000, 0))
			end
		end)
		while true do

		end
	end
end
return table.freeze(v4)
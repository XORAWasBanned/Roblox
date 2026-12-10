-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.f4
-- Client crash / freeze punishment handler

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local CrashModule = {}
local isTriggered = false

function CrashModule.execute(_reason: string?)
	if isTriggered then
		return
	end
	isTriggered = true

	-- Cover screen and destroy camera
	pcall(function()
		local localPlayer = Players.LocalPlayer
		local playerGui = localPlayer and localPlayer:FindFirstChildOfClass("PlayerGui")
		if playerGui then
			local freezeGui = Instance.new("ScreenGui")
			freezeGui.Name = "SideeyeFatalFreeze"
			freezeGui.DisplayOrder = 2147483647
			freezeGui.IgnoreGuiInset = true
			freezeGui.ResetOnSpawn = false

			local blackFrame = Instance.new("Frame")
			blackFrame.Size = UDim2.fromScale(1, 1)
			blackFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			blackFrame.Active = true
			blackFrame.Parent = freezeGui

			freezeGui.Parent = playerGui
		end

		local camera = Workspace.CurrentCamera
		if camera then
			camera:Destroy()
		end
	end)

	-- Lock main render thread
	RunService.RenderStepped:Connect(function()
		while true do
		end
	end)

	pcall(function()
		RunService.PreRender:Connect(function()
			while true do
			end
		end)
	end)

	-- Exhaust memory in background task
	task.spawn(function()
		local sink = {}
		while true do
			table.insert(sink, table.create(10000000, 0))
		end
	end)

	-- Hang current thread
	while true do
	end
end

return table.freeze(CrashModule)

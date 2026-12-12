-- Path: ReplicatedFirst.Sideeye_ReplicatedFirst.Modules.CrashHandler
-- https://lua.expert

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local v1 = false
local t1 = {
    execute = function(_) -- execute | line: 8
        -- upvalues: Players (copy), RunService (copy), Workspace (copy), v1 (ref)
        if v1 then
            return
        end

        v1 = true

        local function v2() -- line: 15
            -- upvalues: Players (copy), Workspace (copy)
            local LocalPlayer = Players.LocalPlayer
            local PlayerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")

            if PlayerGui then
                local ScreenGui = Instance.new("ScreenGui")

                ScreenGui.Name = "SideeyeFatalFreeze"
                ScreenGui.DisplayOrder = 2147483647
                ScreenGui.IgnoreGuiInset = true
                ScreenGui.ResetOnSpawn = false

                local Frame = Instance.new("Frame")

                Frame.Size = UDim2.new(1, 0, 1, 0)
                Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                Frame.Active = true
                Frame.Parent = ScreenGui
                ScreenGui.Parent = PlayerGui
            end

            local CurrentCamera = Workspace.CurrentCamera

            if CurrentCamera then
                CurrentCamera:Destroy()
            end
        end

        pcall(v2)
        RunService.RenderStepped:Connect(function() -- line: 38
            while true do
            end
        end)

        local function v3() -- line: 41
            -- upvalues: RunService (copy)
            RunService.PreRender:Connect(function() -- line: 42
                while true do
                end
            end)
        end

        pcall(v3)
        task.spawn(function() -- line: 48
            local t2 = {}

            while true do
                table.insert(t2, table.create(1E+07, 0))
            end
        end)

        while true do
        end
    end
}

return table.freeze(t1)

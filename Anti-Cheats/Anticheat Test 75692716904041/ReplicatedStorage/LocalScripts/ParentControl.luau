-- Path: ReplicatedStorage.InfiniteYieldModel.Hawk.Holder.ParentControl
-- https://lua.expert

game:GetService("RunService").Heartbeat:Wait()

local Name = script.Parent.Name

if game:GetService("Players").LocalPlayer.PlayerScripts:FindFirstChild(Name) ~= nil then
    return
end

local clone = script.Parent:Clone()

clone.Parent = game:GetService("Players").LocalPlayer.PlayerScripts
game:GetService("RunService").Heartbeat:wait()

for _, child in pairs(clone:GetChildren()) do
    if child ~= script then
        child.Disabled = false
    end
end

-- Path: ReplicatedStorage.InfiniteYieldModel.Hawk.Holder.LocalScript.CamShake
-- https://lua.expert

VT = Vector3.new
MRANDOM = math.random
COS = math.cos

local Humanoid = script.Parent:FindFirstChildOfClass("Humanoid")
local Value, v1

for _, child in pairs(script:GetChildren()) do
    if child.Name == "Timer" then
        Value = child.Value
    elseif child.Name == "Shake" then
        v1 = child.Value * 2
    elseif child.Name == "DoesFade" then
        local _ = child.Value
    end
end

local v2 = Value or 35
local v3 = v1 or 5

if Humanoid and game.Players:FindFirstChild(script.Parent.Name) then
    local v4 = v3 / v2

    for i = 1, v2 do
        wait()
        Humanoid.CameraOffset = VT(MRANDOM(-(v3 - v4 * i), v3 - v4 * i) / 44, MRANDOM(-(v3 - v4 * i), v3 - v4 * i) / 45, MRANDOM(-(v3 - v4 * i), v3 - v4 * i) / 10)
    end

    Humanoid.CameraOffset = VT(0, 0, 0)
end

script:remove()

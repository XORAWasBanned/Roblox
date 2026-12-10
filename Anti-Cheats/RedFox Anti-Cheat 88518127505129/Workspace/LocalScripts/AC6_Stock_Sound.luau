-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.AC6_Stock_Sound
-- https://lua.expert

local FilteringEnabled = workspace.FilteringEnabled
local Value = script.Parent.Car.Value
local v1 = require(Value["A-Chassis Tune"])

script:WaitForChild("Rev")

if FilteringEnabled then
    local AC6_FE_Sounds = Value.AC6_FE_Sounds

    AC6_FE_Sounds:FireServer("newSound", "Rev", Value.DriveSeat, script.Rev.SoundId, 0, script.Rev.Volume, true)
    AC6_FE_Sounds:FireServer("playSound", "Rev")

    local n1 = 0

    while wait() do
        local Value = script.Parent.Values.RPM.Value

        n1 = if script.Parent.IsOn.Value then 1 else math.max(n1 - 0.015, 0)

        local v3 = (script.Rev.SetPitch.Value + script.Rev.SetRev.Value * Value / v1.Redline) * n1 ^ 2

        AC6_FE_Sounds:FireServer("updateSound", "Rev", script.Rev.SoundId, v3, script.Rev.Volume)
    end
else
    for _, child in pairs(Value.DriveSeat:GetChildren()) do
        for _, child2 in pairs(script:GetChildren()) do
            if child.Name == child2.Name then
                child:Stop()
                wait()
                child:Destroy()
            end
        end
    end

    for _, child in pairs(script:GetChildren()) do
        child.Parent = Value.DriveSeat
    end

    Value.DriveSeat.Rev:Play()

    local n2 = 0

    while wait() do
        local Value2 = script.Parent.Values.RPM.Value

        n2 = if script.Parent.IsOn.Value then 1 else math.max(n2 - 0.015, 0)
        Value.DriveSeat.Rev.Pitch = (Value.DriveSeat.Rev.SetPitch.Value + Value.DriveSeat.Rev.SetRev.Value * Value2 / v1.Redline) * n2 ^ 2
    end
end

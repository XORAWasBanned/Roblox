-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune.A-Chassis Interface.Ignition
-- https://lua.expert

local Value = script.Parent.Car.Value

script:WaitForChild("Start1")
script:WaitForChild("Start2")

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

Value.DriveSeat.Start1:Play()
wait(5)
Value.DriveSeat.Start2:Play()
script.Parent.IsOn.Value = true
wait(0)
Value.DriveSeat.Start1:Stop()
Value.DriveSeat.Start2:Stop()

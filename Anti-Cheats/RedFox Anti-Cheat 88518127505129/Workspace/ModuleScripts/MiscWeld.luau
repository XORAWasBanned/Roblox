-- Path: Workspace.Model.TK's Vision GT.A-Chassis Tune. Initialize.MiscWeld
-- https://lua.expert

local t1 = {}

function MakeWeld(p1, p2, p3, p4) -- line: 3
    local v1 = if p3 == nil then "Weld" else p3
    local v2 = Instance.new(v1)

    v2.Part0 = p1
    v2.Part1 = p2
    v2.C0 = p1.CFrame:inverse() * p1.CFrame
    v2.C1 = p2.CFrame:inverse() * p1.CFrame
    v2.Parent = p1

    if v1 == "Motor" and p4 ~= nil then
        v2.MaxVelocity = p4
    end

    return v2
end

function ModelWeld(p5, p6) -- line: 15
    if p5:IsA("BasePart") then
        MakeWeld(p6, p5, "Weld")
    elseif p5:IsA("Model") then
        for _, child in pairs(p5:GetChildren()) do
            ModelWeld(child, p6)
        end
    end
end

car = script.Parent.Parent.Parent
misc = car:FindFirstChild("Misc")
car.DriveSeat.ChildAdded:connect(function(p7) -- line: 51
    if p7.Name == "SeatWeld" and p7:IsA("Weld") and game.Players:GetPlayerFromCharacter(p7.Part1.Parent) ~= nil then
        p7.C0 = CFrame.new(0, -0.5, 0) * CFrame.fromEulerAnglesXYZ(-1.5707963267948966, 0, 0)
    end
end)

return t1
